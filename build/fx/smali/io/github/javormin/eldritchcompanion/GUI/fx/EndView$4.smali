.class Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$4;
.super Ljava/lang/Object;
.source "EndView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->body()Landroid/view/View;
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

    .line 227
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 230
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    .line 231
    return-void
.end method
