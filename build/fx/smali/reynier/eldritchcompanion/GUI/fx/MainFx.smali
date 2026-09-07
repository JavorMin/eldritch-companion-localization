.class public final Lreynier/eldritchcompanion/GUI/fx/MainFx;
.super Ljava/lang/Object;
.source "MainFx.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 14
    const-string v0, "eldritch.fx"

    const-string v1, "MainFx.attach"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    sget-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    if-eqz v0, :cond_1a

    .line 16
    const/4 v0, 0x0

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 17
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lreynier/eldritchcompanion/GUI/fx/IrisView;->open(Landroid/view/ViewGroup;)V

    .line 19
    :cond_1a
    return-void
.end method

.method public static resume(Landroid/app/Activity;)V
    .registers 2

    .line 23
    const-string p0, "eldritch.fx"

    const-string v0, "MainFx.resume"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    return-void
.end method
