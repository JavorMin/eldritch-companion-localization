.class Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;
.super Ljava/lang/Object;
.source "Reveal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->play(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private frame:I

.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$keepSame:Z

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;IZLandroid/os/Handler;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 145
    iput p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->val$total:I

    iput-boolean p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->val$keepSame:Z

    iput-object p4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->val$handler:Landroid/os/Handler;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 150
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$600(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 151
    return-void

    .line 153
    :cond_9
    iget v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->frame:I

    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->val$total:I

    if-lt v0, v1, :cond_15

    .line 154
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$700(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)V

    .line 155
    return-void

    .line 157
    :cond_15
    const/4 v0, 0x0

    :goto_16
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$800(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5b

    .line 158
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$800(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$900(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    iget v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->frame:I

    int-to-float v5, v5

    iget v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->val$total:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    iget-boolean v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->val$keepSame:Z

    invoke-static {v2, v3, v4, v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->access$1000(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 161
    :cond_5b
    iget v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->frame:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->frame:I

    .line 162
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x1e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 163
    return-void
.end method
