.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->collapse(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$full:I

.field final synthetic val$lp:Landroid/view/ViewGroup$LayoutParams;

.field final synthetic val$row:Landroid/view/View;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;I)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 811
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$row:Landroid/view/View;

    iput p4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$full:I

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 814
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 815
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$row:Landroid/view/View;

    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v0, v0

    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$full:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 816
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;->val$row:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 817
    return-void
.end method
