# ThemeImportMix

LSPosed 主题导入与混搭模块（`io.github.gkeyes.themeimport`，18 Fold / HyperOS 4）的自定义改包。

基于 [gkeyes/LSPosed-Modules](https://github.com/gkeyes/LSPosed-Modules) 的 `theme-import/18fold` `0.13.0-api102`，用于让旧版 MTZ 主题的状态栏 / 通知栏资源正常参与「模块混搭」，并绕过 HyperOS 4 上主题管理器的 DRM 校验。

本仓库包含完整的模块源码工程（`module/`，含本次全部改动）、上游完整源码快照（`upstream/`）、以及可复现构建已签名 APK 的 smali 补丁与脚本。

> 上游 [Xposed-Modules-Repo/io.github.gkeyes.themeimport](https://github.com/Xposed-Modules-Repo/io.github.gkeyes.themeimport) 仅为模块发布页（README / SUMMARY / 签名指纹），完整源码在 [gkeyes/LSPosed-Modules](https://github.com/gkeyes/LSPosed-Modules)；两者都已收录在 `upstream/`。

> 仅供个人学习与自用测试。主题素材版权归原作者所有，请勿分发付费主题。

## 改动内容

### 1. 导入入口修复（`ImportHook`）

适配主题壁纸 `81.0.3.0`（81030）：`LocalThemeFragment` footer 字段 `v → u`，导入按钮布局 `0x7f0e01b7 → 0x7f0e01b8`。

### 2. DRM 校验放行（`DrmHook`）

拦截 `miui.drm.DrmManager.isLegal(Context, File, File)` 与 `isLegal(Context, String, File)`，返回 `DRM_SUCCESS`，使导入的非商店主题资源可以通过 `ApplyThemeTask` 校验。

### 3. 状态栏 / 通知栏混搭修复（`MixFixHook`）

HyperOS 4 下 `ApplyThemeTask` 传入的 `applyCodeSet` 为 `[miui.systemui.plugin, framework, statusbar]`，但旧主题的内部资源码仍是 `com.android.systemui` / `framework-res`。原代码 `gyi.toq.ni7()` 会把它们归一化成 `thirdapp`，导致资源对不上、状态栏不生效。`MixFixHook` 包含四部分：

- **ni7 映射**：仅在混搭 `applyCodeSet` 含 `statusbar` 时，将 `com.android.systemui → statusbar`、`framework-res → framework`，`miui.systemui.plugin` 保持原码。
- **运行时别名**：hook `a98o.jp0y`，同一份 meta/rights/hash/name 额外以 `statusbar`、`framework` 为键写入 `runtime_data.properties`，让「模块混搭」页的通知栏摘要正确显示主题名而非「默认」。
- **主题配置广播**：hook `uj2j.k.zy`，给状态栏混搭的 `applyFlag` 补上 `0x2000`，触发 `MiuiConfiguration` 配置变更，让 SystemUI 立即重载状态栏资源，无需手动重启 SystemUI。
- **作用域限制**：以上仅在「混搭包含 `statusbar`」的同一调用线程内生效，不影响普通整主题应用。

## 目录结构

```
module/                  完整模块源码工程（Gradle 项目，含全部改动）
  app/src/main/java/io/github/gkeyes/themeimport/
    ImportHook.java            导入入口修复
    DrmHook.java               DRM 放行
    MixFixHook.java            状态栏/通知栏混搭修复
    CatalogConfig.java、MixHook.java、PhoneCatalogHook.java、
    DesktopWidgetCatalogHook.java、SettingsActivity.java、SettingsApp.java
  app/src/main/res/、app/src/main/resources/、app/build.gradle、build.gradle 等
  FORK-NOTES.md            相对上游的修改说明
upstream/
  xposed-modules-repo/     发布页仓库快照（README、SUMMARY、签名指纹）
  lsposed-modules/modules/theme-import/18fold/   上游完整源码快照（未修改）
base/                    上游原始模块 APK（构建基底，0.13.0-api102）
patches/smali/           相对基底修改/新增的 smali 文件（与已发布 APK 一致）
  io/github/gkeyes/themeimport/
    ImportHook.smali
    DrmHook.smali
    MixFixHook.smali、MixFixHook$X2Runner.smali、MixFixHook$RuntimeAlias.smali、MixFixHook$ApplyFlagHook.smali
tools/lib/               smali / baksmali 2.5.2 及依赖
release/                 已签名发布 APK 与 SHA256SUMS
build.sh                 一键从 base + patches 构建 APK
```

## 构建

需要：Java 17+、`python3`、Android SDK build-tools（`zipalign`、`apksigner`），以及一个签名 keystore。

```sh
KEYSTORE=/path/to/key.jks KS_PASS=*** KEY_ALIAS=fix sh build.sh
```

不提供签名变量时只生成未签名 APK（`dist/` 下）。构建脚本不会、仓库也不会包含任何签名密钥。

## 安装 / 升级

1. 本包使用独立签名，无法覆盖官方 `io.github.gkeyes.themeimport`，需先卸载官方模块（不要卸载主题壁纸）。
2. 安装 `release/` 中的 APK，在 LSPosed 中启用并勾选「主题壁纸」（`com.android.thememanager`）。
3. 重启主题壁纸进程。之后在「模块混搭」中单独应用通知栏 / 状态栏，点击应用后即可直接生效，无需重启 SystemUI。

## 发布版本

- `v0.13.0-api102-mix.4`：修复仅单独应用字体时被误判 `apply failed` 并自动回退 MiSans 的问题（DRM hook 现在只对真实资源哈希生效，空/空哈希的探测调用放行原逻辑）。新增字体 v6 字重标定配套。
  - `release/ThemeImportMix-v0.13.0-api102-mix.4.apk`
  - SHA-256 见 `release/SHA256SUMS` 与 GitHub Release。
- `v0.13.0-api102-mix.3`：状态栏混搭即时生效（applyFlag + 运行时别名）。
