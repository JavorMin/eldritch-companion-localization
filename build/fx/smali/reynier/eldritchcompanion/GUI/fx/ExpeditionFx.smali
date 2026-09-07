.class public final Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 2

    .line 13
    const-string p0, "eldritch.fx"

    const-string v0, "ExpeditionFx.attach"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    return-void
.end method
