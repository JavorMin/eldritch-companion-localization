.class Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$10;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->lang(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;)V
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

    .line 493
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$10;->val$code:Ljava/lang/String;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$10;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 496
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$10;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$10;->val$code:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->access$900(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;)V

    .line 497
    return-void
.end method
