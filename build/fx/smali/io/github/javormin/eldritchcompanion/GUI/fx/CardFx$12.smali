.class Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$12;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardCard()V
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

    .line 914
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$12;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 917
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$12;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    const-string v1, "menu_card_actions"

    const-string v2, "action_discard_card"

    invoke-static {v0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->access$400(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;Ljava/lang/String;)V

    .line 918
    return-void
.end method
