.class Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2$1;
.super Ljava/lang/Object;
.source "MainFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 340
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 343
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2$1;->this$1:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;

    iget-object v0, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)V

    .line 344
    return-void
.end method
