.class Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$2;
.super Ljava/lang/Object;
.source "EndView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->band()Landroid/view/View;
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

    .line 160
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 163
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    .line 164
    return-void
.end method
