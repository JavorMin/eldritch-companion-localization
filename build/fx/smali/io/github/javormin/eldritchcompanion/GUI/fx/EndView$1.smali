.class Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$1;
.super Ljava/lang/Object;
.source "EndView.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 129
    const/4 p1, 0x4

    if-ne p2, p1, :cond_11

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_b

    goto :goto_11

    .line 132
    :cond_b
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    .line 133
    return p2

    .line 130
    :cond_11
    :goto_11
    const/4 p1, 0x0

    return p1
.end method
