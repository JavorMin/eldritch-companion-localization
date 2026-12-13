.class Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$5;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->header()Landroid/widget/LinearLayout;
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

    .line 349
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$5;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 352
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$5;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    const-string v1, "menu_discard_pile"

    const-string v2, "action_remove_card"

    invoke-static {v0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->access$400(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    return-void
.end method
