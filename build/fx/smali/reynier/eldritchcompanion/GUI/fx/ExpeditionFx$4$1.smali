.class Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;)V
    .registers 2

    .line 476
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 479
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;

    iget-object v0, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;->val$handler:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 480
    return-void
.end method
