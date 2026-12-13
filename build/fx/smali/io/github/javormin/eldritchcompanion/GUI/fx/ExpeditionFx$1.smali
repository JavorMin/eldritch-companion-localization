.class Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$seg:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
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

    .line 194
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$seg:Landroid/view/ViewGroup;

    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$content:Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 197
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    .line 198
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;I)V

    .line 199
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$seg:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1b

    .line 200
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$seg:Landroid/view/ViewGroup;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 201
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$seg:Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->arm(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 203
    :cond_1b
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->replay(Landroid/view/View;)V

    .line 204
    return-void
.end method
