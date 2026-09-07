.class public final Lreynier/eldritchcompanion/GUI/fx/Reveal;
.super Ljava/lang/Object;
.source "Reveal.java"


# static fields
.field private static final FRAME_MS:I = 0x1e

.field private static final GLYPH:I = -0x336e7b27


# instance fields
.field private final after:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private final before:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private final rnd:Ljava/util/Random;

.field private stopped:Z

.field private final views:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    .line 31
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->rnd:Ljava/util/Random;

    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    return p0
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/Reveal;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->settle()V

    return-void
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 23
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 23
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 23
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lreynier/eldritchcompanion/GUI/fx/Reveal;Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;
    .registers 5

    .line 23
    invoke-direct {p0, p1, p2, p3, p4}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->frame(Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method private frame(Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;
    .registers 8

    .line 119
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->rnd:Ljava/util/Random;

    invoke-static {p1, p2, p3, p4, v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    move-result-object p1

    .line 120
    new-instance p2, Landroid/text/SpannableString;

    iget-object p3, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->text:Ljava/lang/String;

    invoke-direct {p2, p3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 121
    const/4 p3, 0x0

    :goto_16
    add-int/lit8 p4, p3, 0x1

    iget-object v0, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    array-length v0, v0

    if-ge p4, v0, :cond_35

    .line 122
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const v1, -0x336e7b27    # -7.6293832E7f

    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget-object v1, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    aget v1, v1, p3

    iget-object v2, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    aget p4, v2, p4

    const/16 v2, 0x21

    invoke-virtual {p2, v0, v1, p4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 121
    add-int/lit8 p3, p3, 0x2

    goto :goto_16

    .line 125
    :cond_35
    return-object p2
.end method

.method private settle()V
    .registers 5

    .line 111
    const/4 v0, 0x1

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    .line 112
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 113
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v3, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 112
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 116
    :cond_2f
    return-void
.end method


# virtual methods
.method public play(IZ)V
    .registers 9

    .line 60
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 61
    return-void

    .line 63
    :cond_9
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 64
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    goto :goto_f

    .line 66
    :cond_25
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 67
    return-void

    .line 69
    :cond_39
    nop

    .line 70
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 71
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_45
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 72
    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x669184d9

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v5, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 73
    goto :goto_45

    .line 74
    :cond_64
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;

    invoke-direct {v1, p0, p1, p2, v0}, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/Reveal;IZLandroid/os/Handler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 94
    return-void
.end method

.method public snap(Landroid/view/View;)V
    .registers 4

    .line 36
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_18

    .line 37
    check-cast p1, Landroid/view/ViewGroup;

    .line 38
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 39
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 38
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 41
    :cond_17
    return-void

    .line 43
    :cond_18
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_42

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_42

    .line 44
    check-cast p1, Landroid/widget/TextView;

    .line 45
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_42

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_42

    .line 46
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    :cond_42
    return-void
.end method

.method public stop()V
    .registers 2

    .line 104
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 105
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->settle()V

    .line 107
    :cond_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    .line 108
    return-void
.end method
