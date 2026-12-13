.class Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$1;
.super Ljava/lang/Object;
.source "IrisView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 83
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;

    iget-object v0, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;

    iget-object v1, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;)F

    move-result v1

    mul-float p1, p1, v1

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->access$002(Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;F)F

    .line 84
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;

    iget-object p1, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    invoke-virtual {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->invalidate()V

    .line 85
    return-void
.end method
