.class Lreynier/eldritchcompanion/GUI/fx/IrisView$2$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "IrisView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lreynier/eldritchcompanion/GUI/fx/IrisView$2;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/IrisView$2;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2$2;->this$1:Lreynier/eldritchcompanion/GUI/fx/IrisView$2;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2

    .line 90
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/IrisView$2$2;->this$1:Lreynier/eldritchcompanion/GUI/fx/IrisView$2;

    iget-object p1, p1, Lreynier/eldritchcompanion/GUI/fx/IrisView$2;->val$then:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 91
    return-void
.end method
