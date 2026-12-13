.class Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$6;
.super Ljava/lang/Object;
.source "MainFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 733
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$6;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 736
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$6;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)Landroid/widget/TextView;

    move-result-object v0

    const v1, -0x6c6855

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 737
    return-void
.end method
