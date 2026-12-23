package io.github.gkeyes.themeimport;

import android.util.Log;
import java.io.File;
import java.lang.reflect.Method;
import java.util.concurrent.atomic.AtomicBoolean;

import io.github.libxposed.api.XposedInterface.ExceptionMode;
import io.github.libxposed.api.XposedModule;

/** Bypasses hyperOS theme DRM verification for imported local themes. */
public final class DrmHook extends XposedModule {
    private static final String TAG = "ThemeDrmBypass";
    private static final String TARGET = "com.android.thememanager";
    private static final String DRM_MANAGER = "miui.drm.DrmManager";

    private final AtomicBoolean installed = new AtomicBoolean();
    private boolean targetProcess;
    private Object success;

    public DrmHook() { }

    @Override public void onModuleLoaded(ModuleLoadedParam param) {
        targetProcess = !param.isSystemServer() && TARGET.equals(param.getProcessName());
    }

    @Override public void onPackageReady(PackageReadyParam param) {
        if (!targetProcess || !param.isFirstPackage() || !TARGET.equals(param.getPackageName())) return;
        if (!installed.compareAndSet(false, true)) return;
        try {
            ClassLoader loader = param.getClassLoader();
            Class<?> manager = Class.forName(DRM_MANAGER, false, loader);
            Class<?> resultType = Class.forName(DRM_MANAGER + "$DrmResult", false, loader);
            success = resultType.getField("DRM_SUCCESS").get(null);
            if (success == null) return;
            hookOne(manager.getDeclaredMethod("isLegal",
                    android.content.Context.class, File.class, File.class));
            hookOne(manager.getDeclaredMethod("isLegal",
                    android.content.Context.class, String.class, File.class));
            log(Log.INFO, TAG, "isLegal hooks installed");
        } catch (Throwable error) {
            log(Log.WARN, TAG, "hook install failed: " + error);
        }
    }

    private void hookOne(Method method) {
        hook(method)
                .setId("themedrm.isLegal")
                .setExceptionMode(ExceptionMode.PROTECTIVE)
                .intercept(chain -> {
                    // The theme manager probes its free/trial logic with a dummy
                    // resource whose hash is null/empty; forcing DRM_SUCCESS there
                    // makes font-only applies fail ("apply failed") and revert
                    // to MiSans. Only bypass checks for real assets.
                    Object asset = chain.getArg(1);
                    if (asset == null || (asset instanceof String && ((String) asset).isEmpty())) {
                        return chain.proceed();
                    }
                    return success;
                });
    }
}
