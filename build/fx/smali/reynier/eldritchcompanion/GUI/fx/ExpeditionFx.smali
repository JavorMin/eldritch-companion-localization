.class public final Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"


# static fields
.field private static final ENTER:Landroid/view/animation/PathInterpolator;

.field private static final GOLD:I = -0x1c3ea6

.field private static final GOLD_TINT:I = 0x29e3c15a

.field private static final HELP:I = -0x8a8674

.field private static final ROW_BG:I = -0xdcdace

.field private static final RULE:I = -0xa6a294

.field private static final TAG_BG:I = -0xc0bdb3


# instance fields
.field private final a:Landroid/app/Activity;

.field private final active:Ljava/lang/String;

.field private group:Landroid/widget/RadioGroup;

.field private final handlers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/Button;",
            ">;"
        }
    .end annotation
.end field

.field private final labels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private list:Landroid/widget/LinearLayout;

.field private final locations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final maps:Ljava/lang/String;

.field private final reduced:Z

.field private removeBtn:Landroid/widget/TextView;

.field private final removed:Ljava/util/Set;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private selected:I

.field private setNextBtn:Landroid/widget/TextView;

.field private slot:Landroid/view/View;

.field private slotName:Landroid/widget/TextView;

.field private slotThumb:Landroid/widget/ImageView;

.field private final strikes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 51
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    const v2, 0x3f4ccccd    # 0.8f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v1, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->ENTER:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->strikes:Ljava/util/List;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->labels:Ljava/util/List;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

    .line 71
    const/4 v0, -0x1

    iput v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    .line 79
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    .line 80
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    .line 81
    const-string v0, "rd_exp_maps"

    invoke-static {p1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->maps:Ljava/lang/String;

    .line 82
    sget-object p1, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lreynier/eldritchcompanion/Decks;->getRemovedExpeditionLocations()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->removed:Ljava/util/Set;

    .line 83
    sget-object p1, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lreynier/eldritchcompanion/Decks;->getExpeditionLocation()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    .line 84
    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->fillRows()V

    return-void
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;I)V
    .registers 2

    .line 41
    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->select(I)V

    return-void
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/app/Activity;
    .registers 1

    .line 41
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)I
    .registers 1

    .line 41
    iget p0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    return p0
.end method

.method static synthetic access$400(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/widget/TextView;
    .registers 1

    .line 41
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/widget/ImageView;
    .registers 1

    .line 41
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slotThumb:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$600(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->setThumb(Landroid/widget/ImageView;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/view/View;
    .registers 1

    .line 41
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slot:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->setNext()V

    return-void
.end method

.method static synthetic access$900(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->toggleRemove()V

    return-void
.end method

.method private action(Ljava/lang/CharSequence;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 8

    .line 547
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const v1, -0x6e7b27

    if-eqz p2, :cond_f

    const v2, -0x6e7b27

    goto :goto_12

    :cond_f
    const v2, -0x161613

    :goto_12
    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, p1, v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 548
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 549
    const/4 v0, 0x0

    if-eqz p2, :cond_21

    goto :goto_24

    :cond_21
    const v1, -0xc0bdb3

    :goto_24
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p2

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-static {v0, v1, p2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 550
    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p2

    int-to-float p2, p2

    const/16 v0, 0x78

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$8;

    invoke-direct {v1, p0, p3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$8;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Ljava/lang/Runnable;)V

    invoke-static {p1, p2, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 556
    return-object p1
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 74
    const-string v0, "eldritch.fx"

    const-string v1, "ExpeditionFx.attach"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-direct {v0, p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->build()V

    .line 76
    return-void
.end method

.method private body()Landroid/widget/LinearLayout;
    .registers 7

    .line 242
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 243
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 244
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 245
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slot()Landroid/view/View;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->sectionRule()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    .line 250
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 251
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v2, "rd_exp_help"

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x41400000    # 12.0f

    const v5, -0x8a8674

    invoke-static {v1, v2, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 254
    const/4 v2, 0x0

    const v4, 0x3fb9999a    # 1.45f

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 255
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    return-object v0
.end method

.method private build()V
    .registers 12

    .line 98
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 99
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 101
    :cond_11
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 102
    const-string v1, "removeScroll"

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 103
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 104
    const-string v4, "expeditionGroup"

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioGroup;

    iput-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    .line 105
    const-string v4, "zLangEn"

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 106
    if-nez v4, :cond_3f

    const/4 v4, 0x0

    goto :goto_45

    :cond_3f
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 110
    :goto_45
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 112
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    :goto_56
    if-ltz v6, :cond_75

    .line 113
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 114
    instance-of v9, v8, Landroid/widget/Button;

    if-eqz v9, :cond_68

    .line 115
    iget-object v9, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    move-object v10, v8

    check-cast v10, Landroid/widget/Button;

    invoke-interface {v9, v2, v10}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 117
    :cond_68
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 118
    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v8, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 112
    add-int/lit8 v6, v6, -0x1

    goto :goto_56

    .line 120
    :cond_75
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->body()Landroid/widget/LinearLayout;

    move-result-object v6

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-static {v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v3, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    invoke-static {v8, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/high16 v10, 0x41400000    # 12.0f

    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v10

    invoke-virtual {v1, v5, v6, v3, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 125
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 126
    if-eqz v4, :cond_aa

    .line 127
    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 131
    :cond_aa
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 132
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->header()Landroid/widget/LinearLayout;

    move-result-object v5

    invoke-static {v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v8, v2, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->footer(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 141
    const v2, -0xe9e7da

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 142
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->worldMap()Landroid/widget/ImageView;

    move-result-object v2

    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v2, Landroid/view/View;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 144
    const/4 v5, 0x3

    new-array v6, v5, [I

    fill-array-data v6, :array_126

    new-array v5, v5, [F

    fill-array-data v5, :array_130

    invoke-static {v6, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 146
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    nop

    .line 153
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;

    invoke-direct {v1, p0, v4, v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 165
    return-void

    :array_126
    .array-data 4
        0x33161826
        -0x40e9e7da
        -0xe9e7da
    .end array-data

    :array_130
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f59999a    # 0.85f
    .end array-data
.end method

.method private compass()Landroid/widget/FrameLayout;
    .registers 9

    .line 215
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 216
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 217
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 218
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 219
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 220
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 221
    const/4 v3, 0x2

    new-array v4, v3, [I

    fill-array-data v4, :array_90

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 222
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    const/16 v7, 0x11

    invoke-direct {v4, v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 225
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 226
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v4, "rd_token_expedition"

    invoke-static {v2, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 227
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42080000    # 34.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-direct {v2, v5, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    iget-boolean v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    if-nez v2, :cond_8e

    .line 229
    new-array v2, v3, [F

    fill-array-data v2, :array_98

    const-string v4, "rotation"

    invoke-static {v1, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 230
    const-wide/16 v4, 0x9c4

    invoke-virtual {v1, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 231
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 232
    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 233
    new-instance v2, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 234
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    .line 236
    :cond_8e
    return-object v0

    nop

    :array_90
    .array-data 4
        0x59e3c15a
        0xe3c15a
    .end array-data

    :array_98
    .array-data 4
        -0x3f400000    # -6.0f
        0x40e00000    # 7.0f
    .end array-data
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 168
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 87
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private enable(Landroid/widget/TextView;Z)V
    .registers 3

    .line 450
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 451
    if-eqz p2, :cond_8

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_8
    const p2, 0x3ee66666    # 0.45f

    :goto_b
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 452
    return-void
.end method

.method private fillRows()V
    .registers 6

    .line 261
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v2}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_42

    .line 262
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v2, v1}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RadioButton;

    .line 263
    invoke-virtual {v2}, Landroid/widget/RadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->row(ILjava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 264
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 265
    const/4 v3, -0x1

    const/high16 v4, 0x42500000    # 52.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 266
    if-nez v1, :cond_32

    const/4 v4, 0x0

    goto :goto_38

    :cond_32
    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    :goto_38
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 267
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 269
    :cond_42
    return-void
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 91
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 92
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private footer(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;
    .registers 10

    .line 514
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 515
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 516
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 518
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    invoke-virtual {v2}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    new-instance v5, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$6;

    invoke-direct {v5, p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$6;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    invoke-direct {p0, v2, v1, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->action(Ljava/lang/CharSequence;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->setNextBtn:Landroid/widget/TextView;

    .line 524
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$7;

    invoke-direct {v2, p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$7;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    invoke-direct {p0, v1, v3, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->action(Ljava/lang/CharSequence;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    .line 530
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 531
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->setNextBtn:Landroid/widget/TextView;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v3, v6, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v2, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 533
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 534
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    if-eqz p1, :cond_9d

    .line 539
    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    invoke-static {v2, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 540
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 541
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 543
    :cond_9d
    return-object v0
.end method

.method private gap(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 272
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 274
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 275
    return-object v0
.end method

.method private header()Landroid/widget/LinearLayout;
    .registers 9

    .line 186
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 187
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 189
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 190
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 191
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v5, "rd_ic_arrow_left"

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 192
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    const/16 v7, 0x11

    invoke-direct {v4, v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v4, "rd_back"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 194
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    int-to-float v3, v3

    new-instance v4, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$2;

    invoke-direct {v4, p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$2;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    const/16 v5, 0x78

    invoke-static {v2, v3, v5, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 200
    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-static {v4, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v3, "title_activity_remove_expedition"

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41a80000    # 21.0f

    const v5, -0x161613

    invoke-static {v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 203
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 204
    const v3, 0x3ca3d70a    # 0.02f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 205
    const/4 v3, 0x0

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 206
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 207
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->compass()Landroid/widget/FrameLayout;

    move-result-object v1

    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    invoke-static {v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    return-object v0
.end method

.method private isRemoved(I)Z
    .registers 4

    .line 446
    if-ltz p1, :cond_12

    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->removed:Ljava/util/Set;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method private line(Z)Landroid/view/View;
    .registers 6

    .line 322
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 323
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 324
    const/4 v3, 0x2

    if-eqz p1, :cond_14

    new-array p1, v3, [I

    fill-array-data p1, :array_20

    goto :goto_19

    :cond_14
    new-array p1, v3, [I

    fill-array-data p1, :array_28

    :goto_19
    invoke-direct {v1, v2, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 323
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 325
    return-object v0

    :array_20
    .array-data 4
        0x595d6c
        -0xa6a294
    .end array-data

    :array_28
    .array-data 4
        -0xa6a294
        0x595d6c
    .end array-data
.end method

.method private row(ILjava/lang/String;)Landroid/view/View;
    .registers 19

    .line 330
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->removed:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 333
    iget-object v4, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 334
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v4, v6, v8, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 335
    invoke-direct {v0, v8}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->rowBackground(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 336
    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v3, :cond_35

    const/high16 v7, 0x3f000000    # 0.5f

    goto :goto_37

    :cond_35
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_37
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 338
    iget-object v7, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    add-int/lit8 v9, v1, 0x1

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const/high16 v10, 0x41700000    # 15.0f

    const v11, -0x6c6855

    invoke-static {v7, v9, v10, v11}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    .line 339
    iget-object v9, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 340
    const/16 v9, 0x11

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 341
    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {v0, v9}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    const/4 v10, -0x2

    invoke-static {v9, v10}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    const/high16 v7, 0x42000000    # 32.0f

    invoke-direct {v0, v7}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    invoke-direct {v0, v7}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v7

    invoke-static {v9, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 344
    invoke-direct {v0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 345
    new-instance v9, Landroid/widget/ImageView;

    iget-object v11, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v9, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v9, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->thumb(Landroid/widget/ImageView;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v4, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    new-instance v7, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v7, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 350
    iget-object v9, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const/high16 v11, 0x41880000    # 17.0f

    const v12, -0x161613

    invoke-static {v9, v2, v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    .line 351
    iget-object v11, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v11}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 352
    const/4 v11, 0x1

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 353
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 354
    const/16 v13, 0x10

    if-eqz v3, :cond_b9

    .line 355
    invoke-virtual {v9}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v14

    or-int/2addr v14, v13

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 357
    :cond_b9
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v10, v10, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v7, v9, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 360
    new-instance v14, Landroid/view/View;

    iget-object v15, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v14, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 361
    const v15, -0x4d4936

    invoke-virtual {v14, v15}, Landroid/view/View;->setBackgroundColor(I)V

    .line 362
    const/4 v15, 0x4

    invoke-virtual {v14, v15}, Landroid/view/View;->setVisibility(I)V

    .line 363
    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/view/View;->setPivotX(F)V

    .line 364
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v12, 0x3fc00000    # 1.5f

    invoke-direct {v0, v12}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-direct {v15, v8, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v7, v14, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 366
    iget-object v11, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->strikes:Ljava/util/List;

    invoke-interface {v11, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 367
    iget-object v11, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->labels:Ljava/util/List;

    invoke-interface {v11, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 368
    invoke-static {v8, v10, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 369
    invoke-direct {v0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 370
    invoke-virtual {v4, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 372
    iget-object v5, v0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_117

    .line 373
    const v2, -0xbdc596

    const v3, -0xa0b01

    const-string v5, "rd_exp_current"

    invoke-direct {v0, v5, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->tag(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_128

    .line 374
    :cond_117
    if-eqz v3, :cond_128

    .line 375
    const v2, -0xc0bdb3

    const-string v3, "rd_exp_removed"

    const v5, -0x161613

    invoke-direct {v0, v3, v2, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->tag(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 378
    :cond_128
    :goto_128
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$3;

    invoke-direct {v3, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$3;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;I)V

    invoke-static {v4, v2, v8, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 384
    return-object v4
.end method

.method private rowBackground(Z)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 422
    if-eqz p1, :cond_6

    const v0, 0x1f9184d9

    goto :goto_9

    :cond_6
    const v0, -0xdcdace

    :goto_9
    const/4 v1, 0x0

    if-eqz p1, :cond_10

    const v2, -0x6e7b27

    goto :goto_11

    :cond_10
    const/4 v2, 0x0

    .line 423
    :goto_11
    if-eqz p1, :cond_19

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    :cond_19
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p1

    .line 422
    invoke-static {v0, v2, v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    return-object p1
.end method

.method private sectionRule()Landroid/widget/LinearLayout;
    .registers 8

    .line 308
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 309
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->line(Z)Landroid/view/View;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v3, "rd_exp_order"

    invoke-static {v1, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v5, -0x4a5404

    invoke-static {v1, v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 311
    const v3, 0x3e0f5c29    # 0.14f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 312
    const/4 v3, -0x2

    invoke-static {v3, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 314
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 315
    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 316
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->line(Z)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-static {v4, v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    return-object v0
.end method

.method private select(I)V
    .registers 6

    .line 430
    iput p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    .line 431
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_4
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_23

    .line 432
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-ne v1, p1, :cond_18

    goto :goto_19

    :cond_18
    const/4 v3, 0x0

    :goto_19
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->rowBackground(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 431
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 434
    :cond_23
    if-gez p1, :cond_2b

    .line 435
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_38

    .line 437
    :cond_2b
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v1, p1}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/RadioGroup;->check(I)V

    .line 439
    :goto_38
    if-ltz p1, :cond_3b

    const/4 v0, 0x1

    .line 440
    :cond_3b
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->setNextBtn:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->enable(Landroid/widget/TextView;Z)V

    .line 441
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->enable(Landroid/widget/TextView;Z)V

    .line 442
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->isRemoved(I)Z

    move-result p1

    if-eqz p1, :cond_50

    const/4 v3, 0x2

    :cond_50
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 443
    return-void
.end method

.method private setNext()V
    .registers 7

    .line 458
    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    if-gez v0, :cond_5

    .line 459
    return-void

    .line 461
    :cond_5
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 462
    iget-boolean v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    if-eqz v1, :cond_16

    .line 463
    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 464
    return-void

    .line 466
    :cond_16
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    iget v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 467
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

    iget v3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 468
    const/4 v3, 0x2

    new-array v4, v3, [I

    new-array v3, v3, [I

    .line 469
    invoke-virtual {v1, v4}, Landroid/view/View;->getLocationInWindow([I)V

    .line 470
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slot:Landroid/view/View;

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 471
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v5, 0x1

    aget v3, v3, v5

    aget v4, v4, v5

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const v3, 0x3f7ae148    # 0.98f

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const v3, 0x3e4ccccd    # 0.2f

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x17c

    .line 472
    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    sget-object v3, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->ENTER:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;

    invoke-direct {v3, p0, v2, v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$4;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Ljava/lang/String;Landroid/widget/Button;)V

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 485
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 486
    return-void
.end method

.method private setThumb(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 6

    .line 415
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->maps:Ljava/lang/String;

    invoke-static {p2, v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->expMap(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 416
    if-nez p2, :cond_a

    const/4 p2, 0x0

    goto :goto_23

    :cond_a
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rd_map_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 417
    :goto_23
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 418
    invoke-virtual {p1}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-nez p2, :cond_31

    const/16 p2, 0x8

    goto :goto_32

    :cond_31
    const/4 p2, 0x0

    :goto_32
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 419
    return-void
.end method

.method private slot()Landroid/view/View;
    .registers 11

    .line 279
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 280
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 281
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v4, 0x3

    new-array v4, v4, [I

    fill-array-data v4, :array_b4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 283
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 284
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    const v5, -0x1c3ea6

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 285
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 287
    new-instance v2, Landroid/widget/ImageView;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slotThumb:Landroid/widget/ImageView;

    .line 288
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct {p0, v2, v4, v6}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->thumb(Landroid/widget/ImageView;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    .line 289
    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-static {v7, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 293
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v7, "rd_exp_active"

    invoke-static {v4, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 294
    const/4 v5, -0x2

    invoke-static {v5, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 293
    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    const/high16 v8, 0x41b00000    # 22.0f

    const v9, -0x161613

    invoke-static {v4, v7, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    .line 296
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 297
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    const/4 v7, -0x1

    invoke-static {v7, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    invoke-static {v6, v5, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 300
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 301
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->slot:Landroid/view/View;

    .line 303
    return-object v0

    nop

    :array_b4
    .array-data 4
        0x29e3c15a
        -0x66e9e7da
        -0x66e9e7da
    .end array-data
.end method

.method private tag(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 388
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, p1, v1, p3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 389
    const p3, 0x3ca3d70a    # 0.02f

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 390
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {p2, v0, v0, p3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 391
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p2

    const/high16 p3, 0x40400000    # 3.0f

    invoke-direct {p0, p3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v0

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    invoke-direct {p0, p3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p3

    invoke-virtual {p1, p2, v0, v1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 392
    return-object p1
.end method

.method private thumb(Landroid/widget/ImageView;Ljava/lang/String;Z)Landroid/view/View;
    .registers 8

    .line 397
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 398
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 399
    if-eqz p3, :cond_1f

    .line 400
    new-instance p3, Landroid/graphics/ColorMatrix;

    invoke-direct {p3}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 401
    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 402
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, p3}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 404
    :cond_1f
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->circle(Landroid/view/View;)V

    .line 405
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p1, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    new-instance p3, Landroid/view/View;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {p3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 407
    const/4 v1, 0x0

    const v2, -0xa6a294

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 408
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    invoke-direct {p0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->setThumb(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 410
    return-object v0
.end method

.method private toggleRemove()V
    .registers 6

    .line 490
    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    if-gez v0, :cond_5

    .line 491
    return-void

    .line 493
    :cond_5
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->isRemoved(I)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_10

    :cond_f
    const/4 v0, 0x1

    :goto_10
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 494
    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->isRemoved(I)Z

    move-result v1

    if-nez v1, :cond_6d

    iget-boolean v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    if-eqz v1, :cond_23

    goto :goto_6d

    .line 498
    :cond_23
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->strikes:Ljava/util/List;

    iget v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 499
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->labels:Ljava/util/List;

    iget v4, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getWidth()I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 500
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 502
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 503
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$5;

    invoke-direct {v2, p0, v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$5;-><init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/widget/Button;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 508
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 509
    return-void

    .line 495
    :cond_6d
    :goto_6d
    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 496
    return-void
.end method

.method private worldMap()Landroid/widget/ImageView;
    .registers 5

    .line 173
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 174
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v3, "rd_world_map"

    invoke-static {v1, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 175
    const v1, 0x3e3851ec    # 0.18f

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 176
    new-instance v1, Landroid/graphics/ColorMatrix;

    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 177
    invoke-virtual {v1, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 178
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 179
    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 180
    return-object v0
.end method
