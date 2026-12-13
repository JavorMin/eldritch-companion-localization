.class Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "IrisView.java"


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

.field final synthetic val$then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 87
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$2;->val$then:Ljava/lang/Runnable;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$2;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2

    .line 90
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2$2;->val$then:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 91
    return-void
.end method
