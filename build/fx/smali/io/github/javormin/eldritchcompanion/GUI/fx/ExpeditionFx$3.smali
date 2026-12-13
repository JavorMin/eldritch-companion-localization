.class Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->row(ILjava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;I)V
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

    .line 470
    iput p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;->val$index:I

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 473
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$300(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)I

    move-result v1

    iget v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;->val$index:I

    if-ne v1, v2, :cond_e

    const/4 v1, -0x1

    goto :goto_10

    :cond_e
    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;->val$index:I

    :goto_10
    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;I)V

    .line 474
    return-void
.end method
