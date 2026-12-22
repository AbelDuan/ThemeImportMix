.class public final Lio/github/gkeyes/themeimport/ImportHook;
.super Lio/github/libxposed/api/XposedModule;
.source "ImportHook.java"


# static fields
.field private static final FOOTER_LAYOUT:I = 0x7f0e01b8

.field private static final FRAGMENT:Ljava/lang/String; = "com.android.thememanager.mine.local.view.fragment.LocalThemeFragment"

.field private static final IMPORT_ID:I = 0x7f0b0486

.field private static final TAG:Ljava/lang/String; = "ThemeImportRestore"

.field private static final TARGET:Ljava/lang/String; = "com.android.thememanager"


# instance fields
.field private final attached:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private inTarget:Z


# direct methods
.method public static synthetic $r8$lambda$Kzcesxco070JPOFKQU3AKYQt-Zg(Lio/github/gkeyes/themeimport/ImportHook;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->lambda$onPackageReady$0(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QupjWSCA3MeCQddyAPtGshxPLds(Lio/github/gkeyes/themeimport/ImportHook;Ljava/lang/reflect/Method;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 8

    invoke-direct/range {p0 .. p7}, Lio/github/gkeyes/themeimport/ImportHook;->lambda$install$1(Ljava/lang/reflect/Method;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Ry_Jzvbj2ea-nNFGPdUhDQr_ves(Lio/github/gkeyes/themeimport/ImportHook;Ljava/lang/reflect/Field;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/github/gkeyes/themeimport/ImportHook;->lambda$install$3(Ljava/lang/reflect/Field;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gsv-GQ7___gV9Gv0TSCb6j6QNpI(Lio/github/gkeyes/themeimport/ImportHook;Ljava/lang/reflect/Field;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/github/gkeyes/themeimport/ImportHook;->lambda$install$2(Ljava/lang/reflect/Field;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Lio/github/libxposed/api/XposedModule;-><init>()V

    .line 29
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lio/github/gkeyes/themeimport/ImportHook;->attached:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private static field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 p1, 0x1

    .line 183
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    return-object p0
.end method

.method private static find(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 188
    invoke-static {p0, v0, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method private install(Landroid/content/Context;Ljava/lang/ClassLoader;)V
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const-string v8, "refresh deoptimized: "

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "target version "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Lio/github/gkeyes/themeimport/ImportHook;->version(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (no allowlist)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    .line 61
    :try_start_22
    const-string v2, "com.android.thememanager.mine.local.view.fragment.LocalThemeFragment"

    invoke-static {v2, v0}, Lio/github/gkeyes/themeimport/ImportHook;->find(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_16e

    .line 78
    :try_start_28
    const-string v3, "u"

    invoke-static {v2, v3}, Lio/github/gkeyes/themeimport/ImportHook;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 79
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3

    const-string v5, "r"

    invoke-static {v3, v5}, Lio/github/gkeyes/themeimport/ImportHook;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 80
    const-string v5, "erbd"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-static {v2, v5, v7}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 81
    const-string v7, "t8r"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-static {v2, v7, v9}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 82
    const-string v7, "y"

    new-array v10, v6, [Ljava/lang/Class;

    invoke-static {v2, v7, v10}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 83
    const-string v7, "ki"

    const/4 v11, 0x1

    new-array v12, v11, [Ljava/lang/Class;

    const-class v13, Ljava/util/List;

    aput-object v13, v12, v6

    invoke-static {v2, v7, v12}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    .line 84
    const-string v7, "getActivity"

    new-array v13, v6, [Ljava/lang/Class;

    invoke-virtual {v2, v7, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 85
    invoke-virtual {v2, v11}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 86
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    const-string v13, "c"

    new-array v14, v11, [Ljava/lang/Class;

    const-class v15, Landroid/view/View;

    aput-object v15, v14, v6

    invoke-static {v7, v13, v14}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 87
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v13

    const-string v14, "e"

    new-array v11, v6, [Ljava/lang/Class;

    invoke-static {v13, v14, v11}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    .line 88
    const-string v13, "dr.k"

    invoke-static {v13, v0}, Lio/github/gkeyes/themeimport/ImportHook;->find(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    const-string v13, "i"

    const/4 v14, 0x1

    new-array v14, v14, [Ljava/lang/Class;

    aput-object v15, v14, v6

    invoke-static {v0, v13, v14}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 89
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v13, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v6, v13, :cond_152

    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v13, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v6, v13, :cond_152

    .line 90
    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    sget-object v13, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v6, v13, :cond_152

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6
    :try_end_b2
    .catchall {:try_start_28 .. :try_end_b2} :catchall_15a

    if-ne v6, v15, :cond_152

    .line 105
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 107
    :try_start_b9
    invoke-virtual {v1, v5}, Lio/github/gkeyes/themeimport/ImportHook;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v5

    const-string v6, "themeimport.footer"

    invoke-interface {v5, v6}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setId(Ljava/lang/String;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v5

    sget-object v6, Lio/github/libxposed/api/XposedInterface$ExceptionMode;->PROTECTIVE:Lio/github/libxposed/api/XposedInterface$ExceptionMode;

    .line 108
    invoke-interface {v5, v6}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setExceptionMode(Lio/github/libxposed/api/XposedInterface$ExceptionMode;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v14

    move-object v6, v7

    move-object v7, v0

    new-instance v0, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda0;

    move-object v5, v11

    invoke-direct/range {v0 .. v7}, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda0;-><init>(Lio/github/gkeyes/themeimport/ImportHook;Ljava/lang/reflect/Method;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    .line 109
    invoke-interface {v14, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    move-result-object v0

    .line 107
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    invoke-virtual {v1, v9}, Lio/github/gkeyes/themeimport/ImportHook;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    const-string v2, "themeimport.show"

    invoke-interface {v0, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setId(Ljava/lang/String;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    sget-object v2, Lio/github/libxposed/api/XposedInterface$ExceptionMode;->PROTECTIVE:Lio/github/libxposed/api/XposedInterface$ExceptionMode;

    .line 134
    invoke-interface {v0, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setExceptionMode(Lio/github/libxposed/api/XposedInterface$ExceptionMode;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    new-instance v2, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v4}, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda1;-><init>(Lio/github/gkeyes/themeimport/ImportHook;Ljava/lang/reflect/Field;)V

    .line 135
    invoke-interface {v0, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    move-result-object v0

    .line 133
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    invoke-virtual {v1, v10}, Lio/github/gkeyes/themeimport/ImportHook;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    const-string v2, "themeimport.hide"

    invoke-interface {v0, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setId(Ljava/lang/String;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    sget-object v2, Lio/github/libxposed/api/XposedInterface$ExceptionMode;->PROTECTIVE:Lio/github/libxposed/api/XposedInterface$ExceptionMode;

    .line 142
    invoke-interface {v0, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setExceptionMode(Lio/github/libxposed/api/XposedInterface$ExceptionMode;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object v0

    new-instance v2, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1, v4}, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda2;-><init>(Lio/github/gkeyes/themeimport/ImportHook;Ljava/lang/reflect/Field;)V

    .line 143
    invoke-interface {v0, v2}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;

    move-result-object v0

    .line 141
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Lio/github/gkeyes/themeimport/ImportHook;->deoptimize(Ljava/lang/reflect/Executable;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    .line 150
    const-string v0, "hooks installed (version/signature gate removed)"

    invoke-direct {v1, v0}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V
    :try_end_129
    .catchall {:try_start_b9 .. :try_end_129} :catchall_12a

    return-void

    :catchall_12a
    move-exception v0

    .line 152
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/libxposed/api/XposedInterface$HookHandle;

    invoke-interface {v3}, Lio/github/libxposed/api/XposedInterface$HookHandle;->unhook()V

    goto :goto_12f

    .line 153
    :cond_13f
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "hook installation rolled back: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    return-void

    .line 91
    :cond_152
    :try_start_152
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "signature mismatch"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_15a
    .catchall {:try_start_152 .. :try_end_15a} :catchall_15a

    :catchall_15a
    move-exception v0

    .line 94
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "required members missing, cannot patch: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    return-void

    :catchall_16e
    move-exception v0

    .line 63
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "LocalThemeFragment not found; nothing to patch: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$install$1(Ljava/lang/reflect/Method;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 110
    invoke-interface {p7}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 111
    invoke-interface {p7}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p7

    const/4 v1, 0x0

    .line 113
    :try_start_9
    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p7, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 114
    invoke-virtual {p2, p7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 115
    instance-of v2, p1, Landroid/content/Context;

    if-eqz v2, :cond_8c

    if-eqz p2, :cond_8c

    .line 116
    invoke-virtual {p3, p7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-eqz v2, :cond_27

    .line 117
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-nez v3, :cond_8c

    .line 118
    :cond_27
    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {p4, p2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    if-nez p4, :cond_8c

    .line 119
    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const/4 p4, 0x0

    move-object v3, p4

    check-cast v3, Landroid/view/ViewGroup;

    const v3, 0x7f0e01b8

    invoke-virtual {p1, v3, p4, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const v1, 0x7f0b0486

    .line 120
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_71

    .line 122
    move-object v3, p7

    check-cast v3, Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    invoke-virtual {p3, p7, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_58
    .catchall {:try_start_9 .. :try_end_58} :catchall_79

    .line 124
    :try_start_58
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p5, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5f
    .catchall {:try_start_58 .. :try_end_5f} :catchall_6c

    .line 126
    :try_start_5f
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p6, p4, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_66
    .catchall {:try_start_5f .. :try_end_66} :catchall_66

    .line 128
    :catchall_66
    :try_start_66
    const-string p1, "import footer restored"

    invoke-direct {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    goto :goto_8c

    :catchall_6c
    move-exception p1

    .line 125
    invoke-virtual {p3, p7, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    throw p1

    .line 121
    :cond_71
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "import button missing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_79
    .catchall {:try_start_66 .. :try_end_79} :catchall_79

    :catchall_79
    move-exception p1

    .line 129
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "footer restore failed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    :cond_8c
    :goto_8c
    return-object v0
.end method

.method private synthetic lambda$install$2(Ljava/lang/reflect/Field;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 136
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 137
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1}, Lio/github/gkeyes/themeimport/ImportHook;->setVisible(Ljava/lang/reflect/Field;Ljava/lang/Object;I)V

    return-object v0
.end method

.method private synthetic lambda$install$3(Ljava/lang/reflect/Field;Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 144
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 145
    invoke-interface {p2}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1}, Lio/github/gkeyes/themeimport/ImportHook;->setVisible(Ljava/lang/reflect/Field;Ljava/lang/Object;I)V

    return-object v0
.end method

.method private synthetic lambda$onPackageReady$0(Lio/github/libxposed/api/XposedInterface$Chain;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 46
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->proceed()Ljava/lang/Object;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lio/github/gkeyes/themeimport/ImportHook;->attached:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 48
    invoke-interface {p1}, Lio/github/libxposed/api/XposedInterface$Chain;->getThisObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    .line 49
    :try_start_14
    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lio/github/gkeyes/themeimport/ImportHook;->install(Landroid/content/Context;Ljava/lang/ClassLoader;)V
    :try_end_1b
    .catchall {:try_start_14 .. :try_end_1b} :catchall_1c

    return-object v0

    :catchall_1c
    move-exception p1

    .line 50
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "install failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    :cond_2f
    return-object v0
.end method

.method private static varargs method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .line 173
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_1e

    aget-object v3, v0, v2

    .line 174
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterCount()I

    move-result v4

    array-length v5, p2

    if-eq v4, v5, :cond_1f

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1e
    const/4 v3, 0x0

    :cond_1f
    if-eqz v3, :cond_26

    const/4 p0, 0x1

    .line 177
    invoke-virtual {v3, p0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    return-object v3

    .line 176
    :cond_26
    new-instance v0, Ljava/lang/NoSuchMethodException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "#"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    array-length p1, p2

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private note(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x4

    .line 191
    const-string v1, "ThemeImportRestore"

    invoke-virtual {p0, v0, v1, p1}, Lio/github/gkeyes/themeimport/ImportHook;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setVisible(Ljava/lang/reflect/Field;Ljava/lang/Object;I)V
    .registers 4

    .line 159
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p1, :cond_11

    .line 160
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-eq p2, p3, :cond_11

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    :cond_11
    return-void

    :catchall_12
    move-exception p1

    .line 161
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "visibility update failed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    return-void
.end method

.method private static version(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 166
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "com.android.thememanager"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    return-object p0

    .line 168
    :catchall_2f
    const-string p0, "unknown"

    return-object p0
.end method


# virtual methods
.method public onModuleLoaded(Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;)V
    .registers 4

    .line 35
    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->isSystemServer()Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "com.android.thememanager"

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->getProcessName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    iput-boolean v0, p0, Lio/github/gkeyes/themeimport/ImportHook;->inTarget:Z

    if-eqz v0, :cond_2f

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "module loaded in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$ModuleLoadedParam;->getProcessName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    :cond_2f
    return-void
.end method

.method public onPackageReady(Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;)V
    .registers 4

    .line 40
    iget-boolean v0, p0, Lio/github/gkeyes/themeimport/ImportHook;->inTarget:Z

    if-eqz v0, :cond_4d

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->isFirstPackage()Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string v0, "com.android.thememanager"

    invoke-interface {p1}, Lio/github/libxposed/api/XposedModuleInterface$PackageReadyParam;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4d

    .line 42
    :try_start_16
    const-class p1, Landroid/app/Application;

    const-string v0, "onCreate"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-static {p1, v0, v1}, Lio/github/gkeyes/themeimport/ImportHook;->method(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->hook(Ljava/lang/reflect/Executable;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    const-string v0, "themeimport.boot"

    .line 43
    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setId(Ljava/lang/String;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    sget-object v0, Lio/github/libxposed/api/XposedInterface$ExceptionMode;->PROTECTIVE:Lio/github/libxposed/api/XposedInterface$ExceptionMode;

    .line 44
    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->setExceptionMode(Lio/github/libxposed/api/XposedInterface$ExceptionMode;)Lio/github/libxposed/api/XposedInterface$HookBuilder;

    move-result-object p1

    new-instance v0, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lio/github/gkeyes/themeimport/ImportHook$$ExternalSyntheticLambda3;-><init>(Lio/github/gkeyes/themeimport/ImportHook;)V

    .line 45
    invoke-interface {p1, v0}, Lio/github/libxposed/api/XposedInterface$HookBuilder;->intercept(Lio/github/libxposed/api/XposedInterface$Hooker;)Lio/github/libxposed/api/XposedInterface$HookHandle;
    :try_end_39
    .catchall {:try_start_16 .. :try_end_39} :catchall_3a

    return-void

    :catchall_3a
    move-exception p1

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bootstrap failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/gkeyes/themeimport/ImportHook;->note(Ljava/lang/String;)V

    :cond_4d
    return-void
.end method
