.class Lreynier/eldritchcompanion/GUI/fx/Reveal$1;
.super Ljava/lang/Object;
.source "Reveal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/Reveal;->play(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private frame:I

.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/Reveal;

.field final synthetic val$after:Ljava/util/List;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$keepSame:Z

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/Reveal;ILjava/util/List;ZLandroid/os/Handler;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/Reveal;

    iput p2, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$total:I

    iput-object p3, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$after:Ljava/util/List;

    iput-boolean p4, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$keepSame:Z

    iput-object p5, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 78
    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->frame:I

    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$total:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 79
    :goto_b
    const/4 v1, 0x0

    :goto_c
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->access$000(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_5d

    .line 80
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->access$000(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 81
    if-eqz v0, :cond_36

    .line 82
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$after:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v5, v5, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    goto :goto_5a

    .line 85
    :cond_36
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/Reveal;

    invoke-static {v5}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->access$100(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$after:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    iget v8, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->frame:I

    int-to-float v8, v8

    iget v9, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$total:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    iget-boolean v9, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$keepSame:Z

    invoke-static {v5, v6, v7, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->access$200(Lreynier/eldritchcompanion/GUI/fx/Reveal;Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    :goto_5a
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 89
    :cond_5d
    if-nez v0, :cond_6b

    .line 90
    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->frame:I

    add-int/2addr v0, v2

    iput v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->frame:I

    .line 91
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x1e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 93
    :cond_6b
    return-void
.end method
