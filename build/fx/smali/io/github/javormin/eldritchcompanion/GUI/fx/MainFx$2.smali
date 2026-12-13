.class Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;
.super Ljava/lang/Object;
.source "MainFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->endGameButton()Landroid/widget/TextView;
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

    .line 337
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 340
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2$1;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;)V

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 346
    return-void
.end method
