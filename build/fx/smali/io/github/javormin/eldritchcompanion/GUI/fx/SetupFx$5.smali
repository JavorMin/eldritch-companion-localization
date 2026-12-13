.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$5;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->expansionsHeader()Landroid/widget/LinearLayout;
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

    .line 633
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$5;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 636
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$5;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$600(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Landroid/widget/Switch;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Switch;->performClick()Z

    .line 637
    return-void
.end method
