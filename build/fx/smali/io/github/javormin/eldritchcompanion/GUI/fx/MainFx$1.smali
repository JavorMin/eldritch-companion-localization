.class Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;
.super Ljava/lang/Object;
.source "MainFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$seg:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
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

    .line 251
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;->val$seg:Landroid/view/ViewGroup;

    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;->val$content:Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 254
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;->val$seg:Landroid/view/ViewGroup;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 255
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;->val$seg:Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->arm(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 256
    return-void
.end method
