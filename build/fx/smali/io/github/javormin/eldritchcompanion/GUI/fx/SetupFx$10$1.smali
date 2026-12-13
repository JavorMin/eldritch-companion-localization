.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10$1;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;Landroid/view/View;)V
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

    .line 858
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10$1;->val$v:Landroid/view/View;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 861
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;

    iget-object v0, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10$1;->val$v:Landroid/view/View;

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$1000(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;)V

    .line 862
    return-void
.end method
