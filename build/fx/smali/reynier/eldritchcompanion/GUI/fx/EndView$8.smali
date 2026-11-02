.class Lreynier/eldritchcompanion/GUI/fx/EndView$8;
.super Ljava/lang/Object;
.source "EndView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/EndView;->confirm()V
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

    .line 339
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView$8;->this$0:Lreynier/eldritchcompanion/GUI/fx/EndView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 342
    const/4 v0, 0x1

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->endPending:Z

    .line 343
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView$8;->this$0:Lreynier/eldritchcompanion/GUI/fx/EndView;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->access$200(Lreynier/eldritchcompanion/GUI/fx/EndView;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 344
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView$8;->this$0:Lreynier/eldritchcompanion/GUI/fx/EndView;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->access$300(Lreynier/eldritchcompanion/GUI/fx/EndView;)Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 345
    return-void
.end method
