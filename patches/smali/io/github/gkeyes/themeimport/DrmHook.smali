.class public final Lio/github/gkeyes/themeimport/DrmHook;
.super Lio/github/libxposed/api/XposedModule;
.source "DrmHook.java"

# interfaces
.implements Lio/github/libxposed/api/XposedInterface$Hooker;


# static fields
.field private static final TAG:Ljava/lang/String; = "ThemeDrmBypass"

.field private static final TARGET:Ljava/lang/String; = "com.android.thememanager"


# instance fields
.field private final installed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private success:Ljava/lang/Object;

.field private targetProcess:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lio/github/libxposed/api/XposedModule;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lio/github/gkeyes/themeimport/DrmHook;->installed:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private hookOne(Ljava/lang/reflect/Method;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lio/github/gkeyes/themeimport/DrmHook;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    const-string v1, "themedrm.isLegal"

    invoke-interface {v0, v1}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setId(Ljava/lang/String;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    sget-object v1, Lio/github/libxposed/api/XposedInterface$ExceptionMode;->PROTECTIVE:Lio/github/libxposed/api/XposedInterface$ExceptionMode;

    invoke-interface {v0, v1}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setExceptionMode(Lio/github/libxposed/api/XposedInterface$ExceptionMode;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    invoke-interface {v0, p0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    return-void
.end method


# virtual methods
.method public intercept(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$Chain;->getArg(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_10

    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_10
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_24

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_24
    iget-object v0, p0, Lio/github/gkeyes/themeimport/DrmHook;->success:Ljava/lang/Object;

    return-object v0
.end method

.method public onModuleLoaded(Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;)V
    .registers 3

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->isSystemServer()Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "com.android.thememanager"

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->getProcessName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    iput-boolean p1, p0, Lio/github/gkeyes/themeimport/DrmHook;->targetProcess:Z

    return-void
.end method

.method public onPackageReady(Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;)V
    .registers 10

    iget-boolean v0, p0, Lio/github/gkeyes/themeimport/DrmHook;->targetProcess:Z

    if-eqz v0, :cond_d1

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->isFirstPackage()Z

    move-result v0

    if-eqz v0, :cond_d1

    const-string v0, "com.android.thememanager"

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d1

    iget-object v0, p0, Lio/github/gkeyes/themeimport/DrmHook;->installed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_d1

    const/4 v3, 0x0

    :try_start_25
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "miui.drm.DrmManager"

    const/4 v4, 0x0

    invoke-static {v1, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "miui.drm.DrmManager$DrmResult"

    invoke-static {v4, v3, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "DRM_SUCCESS"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lio/github/gkeyes/themeimport/DrmHook;->success:Ljava/lang/Object;

    if-nez v4, :cond_48

    return-void

    :cond_48
    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v3

    const-class v6, Ljava/io/File;

    aput-object v6, v5, v2

    const/4 v7, 0x2

    aput-object v6, v5, v7

    const-string v6, "isLegal"

    invoke-virtual {v1, v6, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-direct {p0, v5}, Lio/github/gkeyes/themeimport/DrmHook;->hookOne(Ljava/lang/reflect/Method;)V

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v3

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    const-class v6, Ljava/io/File;

    aput-object v6, v5, v7

    const-string v6, "isLegal"

    invoke-virtual {v1, v6, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-direct {p0, v5}, Lio/github/gkeyes/themeimport/DrmHook;->hookOne(Ljava/lang/reflect/Method;)V

    const/4 v4, 0x4

    const-string v5, "ThemeDrmBypass"

    const-string v6, "isLegal hooks installed"

    invoke-virtual {p0, v4, v5, v6}, Lio/github/gkeyes/themeimport/DrmHook;->log(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_78
    .catchall {:try_start_25 .. :try_end_78} :catchall_79

    return-void

    :catchall_79
    move-exception v0

    const/4 v1, 0x5

    const-string v2, "ThemeDrmBypass"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hook install failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v2, v0}, Lio/github/gkeyes/themeimport/DrmHook;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_d1
    return-void
.end method
