.class Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$1;
.super Ljava/lang/Object;
.source "Reveal.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->arm(Landroid/view/ViewGroup;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$content:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$1;->val$content:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 49
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_29

    .line 50
    new-instance p1, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-direct {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;-><init>()V

    .line 51
    iget-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$1;->val$content:Landroid/view/View;

    invoke-virtual {p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 52
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$002(Ljava/util/List;)Ljava/util/List;

    .line 53
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$1;->val$content:Landroid/view/View;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$300(Landroid/view/View;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 54
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$1;->val$content:Landroid/view/View;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$500(Landroid/view/View;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$402(Ljava/lang/String;)Ljava/lang/String;

    .line 56
    :cond_29
    const/4 p1, 0x0

    return p1
.end method
