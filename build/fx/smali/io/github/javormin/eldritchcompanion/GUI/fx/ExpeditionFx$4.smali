.class Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->setNext()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

.field final synthetic val$handler:Landroid/widget/Button;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Ljava/lang/String;Landroid/widget/Button;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 566
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->val$handler:Landroid/widget/Button;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 569
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$400(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->val$name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 570
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$500(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/widget/ImageView;

    move-result-object v1

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->val$name:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$600(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 571
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$700(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/app/Activity;

    move-result-object v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->ring(Landroid/view/View;F)V

    .line 572
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->access$700(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;->val$handler:Landroid/widget/Button;

    invoke-direct {v1, p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;Landroid/widget/Button;)V

    const-wide/16 v2, 0x208

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 578
    return-void
.end method
