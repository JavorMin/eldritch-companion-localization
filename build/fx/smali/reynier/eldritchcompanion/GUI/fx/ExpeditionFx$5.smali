.class Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$5;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->toggleRemove()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

.field final synthetic val$handler:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/widget/Button;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 503
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$5;->this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$5;->val$handler:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 506
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$5;->val$handler:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 507
    return-void
.end method
