.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$1;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 2

    .line 301
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
