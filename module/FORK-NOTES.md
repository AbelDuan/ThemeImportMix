# Fork notes (relative to upstream 0.13.0-api102)

This directory is the complete module project for this fork, based on
`gkeyes/LSPosed-Modules` → `modules/theme-import/18fold` (0.13.0-api102).

Changes vs upstream:

- `ImportHook`: footer field `v` → `u`; footer layout `0x7f0e01b7` → `0x7f0e01b8` (Theme Manager 81.0.3.0).
- `DrmHook` (new): bypass `miui.drm.DrmManager.isLegal(...)` (both overloads), returns `DRM_SUCCESS` for real asset hashes. When the hash argument is null/empty (theme manager's internal probe for free/trial font logic), the original method runs; forcing success there makes standalone font apply fail and revert to MiSans.
- `MixFixHook` (new):
  - `gyi.toq.ni7`: during a statusbar mix, map `com.android.systemui` → `statusbar`, `framework-res` → `framework`.
  - `x2.x2`: mark active statusbar mix when `applyCodeSet` contains `statusbar`.
  - `a98o.jp0y`: write runtime alias entries (`statusbar`, `framework`) so the mix page shows the applied theme.
  - `uj2j.k.zy`: add apply flag `0x2000` so SystemUI gets the theme configuration change immediately.
- `META-INF/xposed/java_init.list`: register `DrmHook` and `MixFixHook`.

The shipped APK is built from `base/themeimport-0.13.0-api102.apk` + `patches/smali/`
via `build.sh` (smali bytecode patches), which matches the tested behavior; this
Gradle project is the source-level equivalent.
