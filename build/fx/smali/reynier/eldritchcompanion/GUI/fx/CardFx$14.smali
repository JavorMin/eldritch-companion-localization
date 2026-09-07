.class Lreynier/eldritchcompanion/GUI/fx/CardFx$14;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/CardFx;->flipIn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

.field final synthetic val$deckBack:Landroid/view/View;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 829
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->val$deckBack:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 832
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->access$1200(Lreynier/eldritchcompanion/GUI/fx/CardFx;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->val$deckBack:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 833
    return-void
.end method
