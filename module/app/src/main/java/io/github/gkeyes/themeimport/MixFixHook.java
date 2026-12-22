package io.github.gkeyes.themeimport;

import android.content.Context;
import android.util.Log;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.List;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;

import io.github.libxposed.api.XposedInterface.Chain;
import io.github.libxposed.api.XposedInterface.ExceptionMode;
import io.github.libxposed.api.XposedModule;

/**
 * Makes legacy statusbar resources work in HyperOS 4 "module mix".
 *
 * Imported themes carry statusbar resources under the legacy codes
 * com.android.systemui / framework-res, while HyperOS 4 applies them through
 * [miui.systemui.plugin, framework, statusbar]. The framework rewrites unknown
 * codes to "thirdapp", so statusbar resources are never written.
 *
 * This hook is scoped to a statusbar mix call (x2.x2 with "statusbar" in the
 * applyCodeSet): it remaps the legacy codes, writes the matching runtime
 * entries under the new codes, and adds the statusbar apply flag (0x2000) so
 * SystemUI receives a theme configuration change without a restart.
 */
public final class MixFixHook extends XposedModule {
    private static final String TAG = "ThemeMixFix";
    private static final String TARGET = "com.android.thememanager";

    /* Marks the thread currently executing a statusbar mix ApplyThemeTask. */
    static final ThreadLocal<Boolean> ACTIVE = new ThreadLocal<>();
    /* Set when a statusbar mix starts; consumed by ApplyFlagHook. */
    static final AtomicBoolean APPLY_FLAG_PENDING = new AtomicBoolean();

    private final AtomicBoolean installed = new AtomicBoolean();
    private boolean targetProcess;

    public MixFixHook() { }

    @Override public void onModuleLoaded(ModuleLoadedParam param) {
        targetProcess = !param.isSystemServer() && TARGET.equals(param.getProcessName());
    }

    @Override public void onPackageReady(PackageReadyParam param) {
        if (!targetProcess || !param.isFirstPackage() || !TARGET.equals(param.getPackageName())) return;
        if (!installed.compareAndSet(false, true)) return;
        try {
            ClassLoader loader = param.getClassLoader();

            Class<?> toq = Class.forName("gyi.toq", false, loader);
            Method ni7 = toq.getDeclaredMethod("ni7", String.class);
            hook(ni7)
                    .setId("themefix.ni7")
                    .setExceptionMode(ExceptionMode.PROTECTIVE)
                    .intercept(chain -> {
                        if (ACTIVE.get() == null) return chain.proceed();
                        String code = (String) chain.getArg(0);
                        if ("com.android.systemui".equals(code)) return "statusbar";
                        if ("framework-res".equals(code)) return "framework";
                        return chain.proceed();
                    });

            Class<?> x2 = Class.forName("com.android.thememanager.util.x2", false, loader);
            Class<?> resource = Class.forName(
                    "com.android.thememanager.basemodule.resource.model.Resource", false, loader);
            Class<?> a9 = Class.forName("com.android.thememanager.a9", false, loader);
            Method x2Method = x2.getDeclaredMethod("x2", resource, a9, Set.class);
            hook(x2Method)
                    .setId("themefix.x2")
                    .setExceptionMode(ExceptionMode.PROTECTIVE)
                    .intercept(chain -> {
                        Set<?> codes = (Set<?>) chain.getArg(2);
                        if (codes == null || !codes.contains("statusbar")) return chain.proceed();
                        ACTIVE.set(Boolean.TRUE);
                        APPLY_FLAG_PENDING.set(true);
                        try {
                            return chain.proceed();
                        } catch (Throwable error) {
                            APPLY_FLAG_PENDING.set(false);
                            throw error;
                        } finally {
                            ACTIVE.remove();
                        }
                    });

            Class<?> a98o = Class.forName(
                    "com.android.thememanager.basemodule.utils.a98o", false, loader);
            Class<?>[] jp0yTypes = new Class<?>[7];
            Arrays.fill(jp0yTypes, String.class);
            Method jp0y = a98o.getDeclaredMethod("jp0y", jp0yTypes);
            hook(jp0y)
                    .setId("themefix.runtime_alias")
                    .setExceptionMode(ExceptionMode.PROTECTIVE)
                    .intercept(chain -> {
                        if (ACTIVE.get() == null) return chain.proceed();
                        String code = (String) chain.getArg(0);
                        String alias = null;
                        if ("com.android.systemui".equals(code)) alias = "statusbar";
                        else if ("framework-res".equals(code)) alias = "framework";
                        if (alias == null) return chain.proceed();
                        try {
                            Object[] args = chain.getArgs().toArray();
                            args[0] = alias;
                            chain.proceed(args);
                        } catch (Throwable error) {
                            log(Log.WARN, TAG, "runtime alias failed: " + error);
                        }
                        return chain.proceed();
                    });

            Class<?> applyUtils = Class.forName("uj2j.k", false, loader);
            Method apply = applyUtils.getDeclaredMethod("zy",
                    Context.class, long.class, boolean.class);
            hook(apply)
                    .setId("themefix.flag")
                    .setExceptionMode(ExceptionMode.PROTECTIVE)
                    .intercept(chain -> {
                        if (!APPLY_FLAG_PENDING.getAndSet(true)) return chain.proceed();
                        List<Object> args = chain.getArgs();
                        Object[] modified = args.toArray();
                        modified[1] = ((Long) chain.getArg(1)) | 0x2000L;
                        return chain.proceed(modified);
                    });

            log(Log.INFO, TAG, "legacy statusbar mix map installed");
            log(Log.INFO, TAG, "apply flag hook installed");
        } catch (Throwable error) {
            log(Log.WARN, TAG, "statusbar mix hook install failed: " + error);
        }
    }
}
