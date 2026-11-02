.class Lreynier/eldritchcompanion/GUI/fx/EndView$5;
.super Ljava/lang/Object;
.source "EndView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/EndView;->body()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/EndView;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 237
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView$5;->this$0:Lreynier/eldritchcompanion/GUI/fx/EndView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 240
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView$5;->this$0:Lreynier/eldritchcompanion/GUI/fx/EndView;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->access$000(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    .line 241
    return-void
.end method
