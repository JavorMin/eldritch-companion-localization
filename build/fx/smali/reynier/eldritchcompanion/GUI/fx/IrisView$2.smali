.class Lreynier/eldritchcompanion/GUI/fx/IrisView$2;
.super Ljava/lang/Object;
.source "IrisView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/IrisView;->run(FFILandroid/view/animation/PathInterpolator;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/IrisView;

.field final synthetic val$easing:Landroid/view/animation/PathInterpolator;

.field final synthetic val$from:F

.field final synthetic val$ms:I

.field final synthetic val$then:Ljava/lang/Runnable;

.field final synthetic val$to:F


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/IrisView;FFILandroid/view/animation/PathInterpolator;Ljava/lang/Runnable;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->this$0:Lreynier/eldritchcompanion/GUI/fx/IrisView;

    iput p2, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$from:F

    iput p3, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$to:F

    iput p4, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$ms:I

    iput-object p5, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$easing:Landroid/view/animation/PathInterpolator;

    iput-object p6, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$then:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 77
    const/4 v0, 0x2

    new-array v0, v0, [F

    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$from:F

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$to:F

    const/4 v2, 0x1

    aput v1, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 78
    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$ms:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 79
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$easing:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 80
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/IrisView$2$1;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/IrisView$2$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/IrisView$2;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 87
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/IrisView$2$2;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/IrisView$2$2;-><init>(Lreynier/eldritchcompanion/GUI/fx/IrisView$2;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 93
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 94
    return-void
.end method
