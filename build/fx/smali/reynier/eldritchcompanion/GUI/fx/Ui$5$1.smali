.class Lreynier/eldritchcompanion/GUI/fx/Ui$5$1;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/Ui$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/Ui$5;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/Ui$5;)V
    .registers 2

    .line 269
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/Ui$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 272
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/Ui$5;

    iget-object v0, v0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$pending:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 273
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$5$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/Ui$5;

    iget-object v0, v0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;->val$action:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 274
    return-void
.end method
