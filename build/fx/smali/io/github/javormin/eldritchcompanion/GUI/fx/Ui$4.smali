.class Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$4;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$reduced:Z

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(ZLandroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 272
    iput-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$4;->val$reduced:Z

    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$4;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 275
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 276
    iget-boolean p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$4;->val$reduced:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_12

    if-nez p1, :cond_12

    .line 277
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$4;->val$v:Landroid/view/View;

    invoke-static {p1, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->access$000(Landroid/view/View;Z)V

    goto :goto_1c

    .line 278
    :cond_12
    if-eq p1, v1, :cond_17

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1c

    .line 280
    :cond_17
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$4;->val$v:Landroid/view/View;

    invoke-static {p1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->access$000(Landroid/view/View;Z)V

    .line 282
    :cond_1c
    :goto_1c
    return v0
.end method
