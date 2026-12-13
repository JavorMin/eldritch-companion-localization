.class Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$4;
.super Ljava/lang/Object;
.source "MainFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->pencil()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

.field final synthetic val$remove:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V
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

    .line 606
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$4;->val$remove:Landroid/widget/Button;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 609
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$4;->val$remove:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 610
    return-void
.end method
