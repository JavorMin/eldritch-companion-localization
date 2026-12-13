.class Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5$1;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5;

.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$pending:[Z


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5;[ZLjava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5$1;->val$pending:[Z

    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5$1;->val$action:Ljava/lang/Runnable;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 303
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5$1;->val$pending:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 304
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$5$1;->val$action:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 305
    return-void
.end method
