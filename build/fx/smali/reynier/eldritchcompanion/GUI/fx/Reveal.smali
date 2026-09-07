.class public final Lreynier/eldritchcompanion/GUI/fx/Reveal;
.super Ljava/lang/Object;
.source "Reveal.java"


# static fields
.field private static final FRAME_MS:I = 0x1e

.field private static final GLYPH:I = -0x336e7b27


# instance fields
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
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->rnd:Ljava/util/Random;

    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 23
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 23
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/Reveal;Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;
    .registers 5

    .line 23
    invoke-direct {p0, p1, p2, p3, p4}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->frame(Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method private frame(Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;
    .registers 8

    .line 98
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->rnd:Ljava/util/Random;

    invoke-static {p1, p2, p3, p4, v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    move-result-object p1

    .line 99
    new-instance p2, Landroid/text/SpannableString;

    iget-object p3, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->text:Ljava/lang/String;

    invoke-direct {p2, p3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 100
    const/4 p3, 0x0

    :goto_16
    add-int/lit8 p4, p3, 0x1

    iget-object v0, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    array-length v0, v0

    if-ge p4, v0, :cond_35

    .line 101
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const v1, -0x336e7b27    # -7.6293832E7f

    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget-object v1, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    aget v1, v1, p3

    iget-object v2, p1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    aget p4, v2, p4

    const/16 v2, 0x21

    invoke-virtual {p2, v0, v1, p4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 100
    add-int/lit8 p3, p3, 0x2

    goto :goto_16

    .line 104
    :cond_35
    return-object p2
.end method


# virtual methods
.method public play(IZ)V
    .registers 11

    .line 58
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 59
    return-void

    .line 61
    :cond_9
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 62
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 63
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    goto :goto_14

    .line 65
    :cond_28
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 66
    return-void

    .line 68
    :cond_3c
    nop

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 70
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_48
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_67

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 71
    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const v5, 0x669184d9

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6, v6, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 72
    goto :goto_48

    .line 73
    :cond_67
    new-instance v7, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move v5, p2

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lreynier/eldritchcompanion/GUI/fx/Reveal$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/Reveal;ILjava/util/List;ZLandroid/os/Handler;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 95
    return-void
.end method

.method public snap(Landroid/view/View;)V
    .registers 4

    .line 34
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_18

    .line 35
    check-cast p1, Landroid/view/ViewGroup;

    .line 36
    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 37
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 36
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 39
    :cond_17
    return-void

    .line 41
    :cond_18
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_42

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_42

    .line 42
    check-cast p1, Landroid/widget/TextView;

    .line 43
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_42

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_42

    .line 44
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    :cond_42
    return-void
.end method
