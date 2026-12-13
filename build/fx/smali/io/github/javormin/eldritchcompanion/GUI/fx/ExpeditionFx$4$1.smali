.class Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;

.field final synthetic val$handler:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;Landroid/widget/Button;)V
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

    .line 572
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;->val$handler:Landroid/widget/Button;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 575
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;->val$handler:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 576
    return-void
.end method
