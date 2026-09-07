.class Lreynier/eldritchcompanion/GUI/fx/MainFx$3;
.super Ljava/lang/Object;
.source "MainFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/MainFx;->tile(Lreynier/eldritchcompanion/GUI/fx/MainFx$T;Landroid/widget/Button;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/MainFx;

.field final synthetic val$b:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 493
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx$3;->this$0:Lreynier/eldritchcompanion/GUI/fx/MainFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx$3;->val$b:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 496
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx$3;->val$b:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 497
    return-void
.end method
