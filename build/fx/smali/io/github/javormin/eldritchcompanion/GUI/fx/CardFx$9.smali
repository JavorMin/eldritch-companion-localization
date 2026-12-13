.class Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$9;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->footer()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 472
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$9;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 475
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$9;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->access$800(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    .line 476
    return-void
.end method
