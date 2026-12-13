.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;
.super Ljava/lang/Object;
.source "Reveal.java"


# static fields
.field private static final FRAME_MS:I = 0x1e

.field private static final GLYPH:I = -0x336e7b27

.field private static pending:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private static pendingLang:Ljava/lang/String;

.field private static pendingScreen:Ljava/lang/String;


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

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    .line 37
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->rnd:Ljava/util/Random;

    return-void
.end method

.method static synthetic access$002(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 24
    sput-object p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pending:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 24
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1000(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;
    .registers 5

    .line 24
    invoke-direct {p0, p1, p2, p3, p4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->frame(Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 24
    sput-object p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pendingLang:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Landroid/view/View;)Ljava/lang/String;
    .registers 1

    .line 24
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->lang(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$402(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 24
    sput-object p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pendingScreen:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Landroid/view/View;)Ljava/lang/String;
    .registers 1

    .line 24
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->screen(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    return p0
.end method

.method static synthetic access$700(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)V
    .registers 1

    .line 24
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->settle()V

    return-void
.end method

.method static synthetic access$800(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 24
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$900(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;)Ljava/util/List;
    .registers 1

    .line 24
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    return-object p0
.end method

.method public static arm(Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 4

    .line 46
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$1;

    invoke-direct {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$1;-><init>(Landroid/view/View;)V

    .line 59
    const/4 p1, 0x0

    :goto_6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge p1, v1, :cond_16

    .line 60
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 59
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    .line 62
    :cond_16
    return-void
.end method

.method private frame(Ljava/lang/CharSequence;Ljava/lang/CharSequence;FZ)Ljava/lang/CharSequence;
    .registers 8

    .line 190
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->rnd:Ljava/util/Random;

    invoke-static {p1, p2, p3, p4, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;

    move-result-object p1

    .line 191
    new-instance p2, Landroid/text/SpannableString;

    iget-object p3, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->text:Ljava/lang/String;

    invoke-direct {p2, p3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 192
    const/4 p3, 0x0

    :goto_16
    add-int/lit8 p4, p3, 0x1

    iget-object v0, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    array-length v0, v0

    if-ge p4, v0, :cond_35

    .line 193
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const v1, -0x336e7b27    # -7.629383E7f

    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget-object v1, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    aget v1, v1, p3

    iget-object v2, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    aget p4, v2, p4

    const/16 v2, 0x21

    invoke-virtual {p2, v0, v1, p4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 192
    add-int/lit8 p3, p3, 0x2

    goto :goto_16

    .line 196
    :cond_35
    return-object p2
.end method

.method private static lang(Landroid/view/View;)Ljava/lang/String;
    .registers 1

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static replay(Landroid/view/View;)V
    .registers 5

    .line 73
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pending:Ljava/util/List;

    .line 74
    sget-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pendingLang:Ljava/lang/String;

    .line 75
    sget-object v2, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pendingScreen:Ljava/lang/String;

    .line 76
    const/4 v3, 0x0

    sput-object v3, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pending:Ljava/util/List;

    .line 77
    sput-object v3, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pendingLang:Ljava/lang/String;

    .line 78
    sput-object v3, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->pendingScreen:Ljava/lang/String;

    .line 79
    if-eqz v0, :cond_4a

    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->lang(Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->screen(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_4a

    .line 82
    :cond_24
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;-><init>()V

    .line 83
    invoke-virtual {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 84
    iget-object p0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-eq p0, v2, :cond_39

    .line 85
    return-void

    .line 87
    :cond_39
    iget-object p0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 88
    iget-object p0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 89
    const/16 p0, 0x13

    const/4 v0, 0x0

    invoke-virtual {v1, p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->play(IZ)V

    .line 90
    return-void

    .line 80
    :cond_4a
    :goto_4a
    return-void
.end method

.method private static screen(Landroid/view/View;)Ljava/lang/String;
    .registers 1

    .line 97
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private settle()V
    .registers 5

    .line 182
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    .line 183
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2f

    .line 184
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v3, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 183
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 187
    :cond_2f
    return-void
.end method


# virtual methods
.method public play(IZ)V
    .registers 9

    .line 131
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 132
    return-void

    .line 134
    :cond_9
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 135
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    goto :goto_f

    .line 137
    :cond_25
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 138
    return-void

    .line 140
    :cond_39
    nop

    .line 141
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 142
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_45
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 143
    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x669184d9

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v5, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 144
    goto :goto_45

    .line 145
    :cond_64
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;

    invoke-direct {v1, p0, p1, p2, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal$2;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;IZLandroid/os/Handler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 165
    return-void
.end method

.method public snap(Landroid/view/View;)V
    .registers 4

    .line 104
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_7

    .line 105
    return-void

    .line 107
    :cond_7
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1f

    .line 108
    check-cast p1, Landroid/view/ViewGroup;

    .line 109
    const/4 v0, 0x0

    :goto_e
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1e

    .line 110
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 109
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 112
    :cond_1e
    return-void

    .line 114
    :cond_1f
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_43

    .line 115
    check-cast p1, Landroid/widget/TextView;

    .line 116
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_43

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_43

    .line 117
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->views:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->before:Ljava/util/List;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    :cond_43
    return-void
.end method

.method public stop()V
    .registers 2

    .line 175
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->after:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 176
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->settle()V

    .line 178
    :cond_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->stopped:Z

    .line 179
    return-void
.end method
