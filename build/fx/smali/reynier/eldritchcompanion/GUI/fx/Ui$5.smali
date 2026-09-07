.class Lreynier/eldritchcompanion/GUI/fx/Ui$5;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$delayMs:I

.field final synthetic val$radiusPx:F

.field final synthetic val$reduced:Z

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(ZLjava/lang/Runnable;Landroid/view/View;FI)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 254
    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$reduced:Z

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$action:Ljava/lang/Runnable;

    iput-object p3, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$v:Landroid/view/View;

    iput p4, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$radiusPx:F

    iput p5, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$delayMs:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 257
    iget-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$reduced:Z

    if-eqz p1, :cond_a

    .line 258
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 259
    return-void

    .line 261
    :cond_a
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$v:Landroid/view/View;

    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$radiusPx:F

    invoke-static {p1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->ring(Landroid/view/View;F)V

    .line 262
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$v:Landroid/view/View;

    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$action:Ljava/lang/Runnable;

    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$delayMs:I

    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 263
    return-void
.end method
