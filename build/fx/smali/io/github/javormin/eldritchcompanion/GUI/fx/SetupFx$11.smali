.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->startGame(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Landroid/view/ViewGroup;)V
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

    .line 872
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->val$v:Landroid/view/View;

    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->val$content:Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 875
    const/4 v0, 0x1

    sput-boolean v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 876
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$1100(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lio/github/javormin/eldritchcompanion/GUI/Setup;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->val$v:Landroid/view/View;

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/Setup;->startGame(Landroid/view/View;)V

    .line 877
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$1100(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 880
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->val$content:Landroid/view/ViewGroup;

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->val$content:Landroid/view/ViewGroup;

    invoke-direct {v1, p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;Landroid/view/ViewGroup;)V

    const-wide/16 v2, 0x258

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 891
    return-void
.end method
