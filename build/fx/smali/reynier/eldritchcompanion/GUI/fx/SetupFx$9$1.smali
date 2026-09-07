.class Lreynier/eldritchcompanion/GUI/fx/SetupFx$9$1;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;)V
    .registers 2

    .line 638
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 641
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;

    iget-object v0, v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_a
    if-ltz v0, :cond_22

    .line 642
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;

    iget-object v1, v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Lreynier/eldritchcompanion/GUI/fx/IrisView;

    if-eqz v1, :cond_1f

    .line 643
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;

    iget-object v1, v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 641
    :cond_1f
    add-int/lit8 v0, v0, -0x1

    goto :goto_a

    .line 646
    :cond_22
    const/4 v0, 0x0

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 647
    return-void
.end method
