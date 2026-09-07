.class Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SetupFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/SetupFx;->collapse(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$cancelled:[Z

.field final synthetic val$full:I

.field final synthetic val$lp:Landroid/view/ViewGroup$LayoutParams;

.field final synthetic val$row:Landroid/view/View;

.field final synthetic val$show:Z


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;[ZZLandroid/view/View;Landroid/view/ViewGroup$LayoutParams;I)V
    .registers 7

    .line 591
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$cancelled:[Z

    iput-boolean p3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$show:Z

    iput-object p4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$row:Landroid/view/View;

    iput-object p5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    iput p6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$full:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 4

    .line 594
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$cancelled:[Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 595
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 599
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$cancelled:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-nez p1, :cond_21

    iget-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$show:Z

    if-eqz p1, :cond_c

    goto :goto_21

    .line 602
    :cond_c
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$row:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 603
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$full:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 604
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$row:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 605
    return-void

    .line 600
    :cond_21
    :goto_21
    return-void
.end method
