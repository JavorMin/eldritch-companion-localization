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

.field final synthetic val$pending:[Z

.field final synthetic val$radiusPx:F

.field final synthetic val$reduced:Z

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(ZLjava/lang/Runnable;[ZLandroid/view/View;FI)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 257
    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$reduced:Z

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$action:Ljava/lang/Runnable;

    iput-object p3, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$pending:[Z

    iput-object p4, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$v:Landroid/view/View;

    iput p5, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$radiusPx:F

    iput p6, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$delayMs:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 260
    iget-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$reduced:Z

    if-eqz p1, :cond_a

    .line 261
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 262
    return-void

    .line 264
    :cond_a
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$pending:[Z

    const/4 v0, 0x0

    aget-boolean v1, p1, v0

    if-eqz v1, :cond_12

    .line 265
    return-void

    .line 267
    :cond_12
    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 268
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$v:Landroid/view/View;

    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$radiusPx:F

    invoke-static {p1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->ring(Landroid/view/View;F)V

    .line 269
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$v:Landroid/view/View;

    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$5$1;

    invoke-direct {v0, p0}, Lreynier/eldritchcompanion/GUI/fx/Ui$5$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/Ui$5;)V

    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$delayMs:I

    int-to-long v1, v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 276
    return-void
.end method
