.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;

.field final synthetic val$content:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;Landroid/view/ViewGroup;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 880
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;->val$content:Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 883
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_1c

    .line 884
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    if-eqz v1, :cond_19

    .line 885
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11$1;->val$content:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 883
    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 888
    :cond_1c
    const/4 v0, 0x0

    sput-boolean v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 889
    return-void
.end method
