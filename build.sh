#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BASE="$ROOT/base/themeimport-0.13.0-api102.apk"
BUILD="$ROOT/build"
DIST="$ROOT/dist"
CP="$ROOT/tools/lib/*"

BT="${ANDROID_BUILD_TOOLS:-}"
if [ -z "$BT" ]; then
  for d in /usr/lib/android-sdk/build-tools/* "$HOME/Android/Sdk/build-tools"/*; do
    [ -x "$d/apksigner" ] && BT="$d" && break
  done
fi
if [ -z "$BT" ] || [ ! -x "$BT/apksigner" ] || [ ! -x "$BT/zipalign" ]; then
  echo "Android build-tools (zipalign/apksigner) not found; set ANDROID_BUILD_TOOLS" >&2
  exit 1
fi

rm -rf "$BUILD"
mkdir -p "$BUILD" "$DIST"

echo "[1/5] baksmali base APK"
java -cp "$CP" org.jf.baksmali.Main d "$BASE" -o "$BUILD/smali"

echo "[2/5] apply smali patches"
cp -R "$ROOT/patches/smali/." "$BUILD/smali/"

echo "[3/5] assemble dex"
java -cp "$CP" org.jf.smali.Main assemble "$BUILD/smali" -o "$BUILD/classes.dex"

echo "[4/5] compose APK"
python3 - "$BASE" "$BUILD/classes.dex" "$BUILD/unsigned.apk" <<'PY'
import sys, zipfile
base, dex, out = sys.argv[1:4]
with zipfile.ZipFile(base) as z, zipfile.ZipFile(out, 'w') as w:
    for i in z.infolist():
        name = i.filename
        if name == 'classes.dex':
            continue
        if name.startswith('META-INF/') and name.count('/') == 1 and name.rsplit('.', 1)[-1] in ('SF', 'RSA', 'MF', 'DSA', 'EC'):
            continue
        data = z.read(name)
        if name == 'META-INF/xposed/java_init.list':
            lines = [l for l in data.decode().splitlines() if l.strip()]
            for hook in ('io.github.gkeyes.themeimport.DrmHook', 'io.github.gkeyes.themeimport.MixFixHook'):
                if hook not in lines:
                    lines.append(hook)
            data = ('\n'.join(lines) + '\n').encode()
        if name.endswith('/'):
            w.writestr(zipfile.ZipInfo(name), b'')
        else:
            zi = zipfile.ZipInfo(name, date_time=i.date_time)
            zi.compress_type = zipfile.ZIP_STORED if (i.compress_type == 0 or name == 'resources.arsc') else zipfile.ZIP_DEFLATED
            zi.external_attr = i.external_attr
            w.writestr(zi, data)
    zi = zipfile.ZipInfo('classes.dex', date_time=(2026, 12, 23, 0, 0, 0))
    zi.compress_type = zipfile.ZIP_STORED
    w.writestr(zi, open(dex, 'rb').read())
PY

echo "[5/5] align + sign"
"$BT/zipalign" -f -p 4 "$BUILD/unsigned.apk" "$BUILD/aligned.apk"

if [ -n "${KEYSTORE:-}" ]; then
  OUT="$DIST/ThemeImportMix-v0.13.0-api102-mix.3.apk"
  KS_ARGS="--ks $KEYSTORE"
  [ -n "${KS_PASS:-}" ] && KS_ARGS="$KS_ARGS --ks-pass env:KS_PASS"
  [ -n "${KEY_ALIAS:-}" ] && KS_ARGS="$KS_ARGS --ks-key-alias $KEY_ALIAS"
  [ -n "${KEY_PASS:-}" ] && KS_ARGS="$KS_ARGS --key-pass env:KEY_PASS"
  # shellcheck disable=SC2086
  "$BT/apksigner" sign $KS_ARGS --out "$OUT" "$BUILD/aligned.apk"
  echo "Signed APK: $OUT"
else
  OUT="$DIST/ThemeImportMix-v0.13.0-api102-mix.3-unsigned.apk"
  cp "$BUILD/aligned.apk" "$OUT"
  echo "Unsigned APK: $OUT (set KEYSTORE/KS_PASS/KEY_ALIAS to sign)"
fi
