.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"


# static fields
.field private static final ENTER:Landroid/view/animation/PathInterpolator;

.field private static final GOLD:I = -0x1c3ea6

.field private static final GOLD_TINT:I = 0x29e3c15a

.field private static final HELP:I = -0x8a8674

.field private static final ROW_BG:I = -0xdcdace

.field private static final RULE:I = -0xa6a294

.field private static final SIDE_DP:I = 0x17c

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

.field private final rail:Z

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

.field private final tablet:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 52
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f4ccccd    # 0.8f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v3, v1, v3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->ENTER:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->strikes:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->labels:Ljava/util/List;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

    .line 77
    const/4 v0, -0x1

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    .line 86
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    .line 87
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    .line 88
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tablet(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    .line 89
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->landscape(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    .line 90
    const-string v0, "rd_exp_maps"

    invoke-static {p1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->maps:Ljava/lang/String;

    .line 91
    sget-object p1, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lio/github/javormin/eldritchcompanion/Decks;->getRemovedExpeditionLocations()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->removed:Ljava/util/Set;

    .line 92
    sget-object p1, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lio/github/javormin/eldritchcompanion/Decks;->getExpeditionLocation()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    .line 93
    return-void
.end method

.method static synthetic access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)V
    .registers 1

    .line 42
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->fillRows()V

    return-void
.end method

.method static synthetic access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;I)V
    .registers 2

    .line 42
    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->select(I)V

    return-void
.end method

.method static synthetic access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/app/Activity;
    .registers 1

    .line 42
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)I
    .registers 1

    .line 42
    iget p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    return p0
.end method

.method static synthetic access$400(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/widget/TextView;
    .registers 1

    .line 42
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/widget/ImageView;
    .registers 1

    .line 42
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotThumb:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$600(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 3

    .line 42
    invoke-direct {p0, p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->setThumb(Landroid/widget/ImageView;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)Landroid/view/View;
    .registers 1

    .line 42
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slot:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)V
    .registers 1

    .line 42
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->setNext()V

    return-void
.end method

.method static synthetic access$900(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)V
    .registers 1

    .line 42
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->toggleRemove()V

    return-void
.end method

.method private action(Ljava/lang/CharSequence;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 8

    .line 643
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v1, :cond_d

    const/high16 v1, 0x41700000    # 15.0f

    goto :goto_f

    :cond_d
    const/high16 v1, 0x41600000    # 14.0f

    .line 644
    :goto_f
    const v2, -0x6e7b27

    if-eqz p2, :cond_18

    const v3, -0x6e7b27

    goto :goto_1b

    :cond_18
    const v3, -0x161613

    .line 643
    :goto_1b
    invoke-static {v0, p1, v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 645
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 646
    if-eqz p2, :cond_27

    goto :goto_2a

    :cond_27
    const v2, -0xc0bdb3

    :goto_2a
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p2

    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v2, p2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 647
    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p2

    int-to-float p2, p2

    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$8;

    invoke-direct {v0, p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$8;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Ljava/lang/Runnable;)V

    const/16 p3, 0x78

    invoke-static {p1, p2, p3, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 653
    return-object p1
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 80
    const-string v0, "eldritch.fx"

    const-string v1, "ExpeditionFx.attach"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->orient(Landroid/app/Activity;)V

    .line 82
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-direct {v0, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->build()V

    .line 83
    return-void
.end method

.method private body()Landroid/widget/LinearLayout;
    .registers 7

    .line 285
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 286
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 287
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 288
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    if-nez v3, :cond_20

    .line 289
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slot()Landroid/view/View;

    move-result-object v3

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 292
    :cond_20
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->sectionRule()Landroid/widget/LinearLayout;

    move-result-object v3

    iget-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    const/16 v5, 0xe

    if-eqz v4, :cond_2c

    const/4 v4, 0x6

    goto :goto_2e

    :cond_2c
    const/16 v4, 0xe

    :goto_2e
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 294
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    .line 295
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    iget-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    xor-int/2addr v1, v4

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 296
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 297
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    if-nez v1, :cond_63

    .line 300
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->help()Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    :cond_63
    return-object v0
.end method

.method private build()V
    .registers 14

    .line 107
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 108
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 110
    :cond_11
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 111
    const-string v1, "removeScroll"

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 112
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 113
    const-string v4, "expeditionGroup"

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioGroup;

    iput-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    .line 114
    const-string v4, "zLangEn"

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 115
    if-nez v4, :cond_3f

    const/4 v4, 0x0

    goto :goto_45

    :cond_3f
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 119
    :goto_45
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 121
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    :goto_56
    if-ltz v6, :cond_75

    .line 122
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 123
    instance-of v9, v8, Landroid/widget/Button;

    if-eqz v9, :cond_68

    .line 124
    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    move-object v10, v8

    check-cast v10, Landroid/widget/Button;

    invoke-interface {v9, v2, v10}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 126
    :cond_68
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 127
    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v8, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 121
    add-int/lit8 v6, v6, -0x1

    goto :goto_56

    .line 129
    :cond_75
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->body()Landroid/widget/LinearLayout;

    move-result-object v6

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-static {v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v3, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    invoke-static {v8, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x41c00000    # 24.0f

    const/high16 v10, 0x41400000    # 12.0f

    if-eqz v3, :cond_9b

    .line 133
    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-virtual {v1, v2, v2, v2, v3}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_ca

    .line 134
    :cond_9b
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v3, :cond_b3

    .line 135
    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v11

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v12

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v10

    invoke-virtual {v1, v3, v11, v12, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_ca

    .line 137
    :cond_b3
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {p0, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v12

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v10

    invoke-virtual {v1, v11, v12, v3, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 140
    :goto_ca
    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 141
    if-eqz v4, :cond_d2

    .line 142
    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 146
    :cond_d2
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 147
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 148
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->header()Landroid/widget/LinearLayout;

    move-result-object v10

    invoke-static {v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    iget-boolean v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    const/high16 v11, 0x3f800000    # 1.0f

    if-eqz v10, :cond_171

    .line 153
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v12, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v10, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 155
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slot()Landroid/view/View;

    move-result-object v7

    invoke-static {v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v10, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->help()Landroid/widget/TextView;

    move-result-object v7

    const/16 v12, 0x16

    invoke-direct {p0, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v10, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v7, Landroid/view/View;

    iget-object v12, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v7, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {v8, v2, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v10, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->footer(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 160
    invoke-virtual {v7, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 161
    invoke-static {v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v10, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 165
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 166
    const/high16 v9, 0x41e00000    # 28.0f

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v12

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-virtual {v7, v12, v5, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 167
    const/high16 v5, 0x43be0000    # 380.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-static {v5, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    invoke-static {v2, v8, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 169
    const/high16 v6, 0x42000000    # 32.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 170
    invoke-virtual {v7, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    invoke-static {v8, v2, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    goto :goto_18f

    .line 173
    :cond_171
    invoke-static {v8, v2, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v1, :cond_182

    const/high16 v1, 0x44020000    # 520.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v8

    .line 174
    :cond_182
    invoke-static {v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 177
    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 178
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->footer(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    :goto_18f
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 182
    const v2, -0xe9e7da

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 183
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->worldMap()Landroid/widget/ImageView;

    move-result-object v5

    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v5, Landroid/view/View;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 185
    const v6, 0x33161826

    const v7, -0x40e9e7da

    filled-new-array {v6, v7, v2}, [I

    move-result-object v2

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_1e4

    invoke-static {v2, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 187
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    nop

    .line 194
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;

    invoke-direct {v1, p0, v4, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 206
    return-void

    :array_1e4
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f59999a    # 0.85f
    .end array-data
.end method

.method private compass()Landroid/widget/FrameLayout;
    .registers 8

    .line 257
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 258
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 259
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 260
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 261
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    .line 262
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setGradientRadius(F)V

    .line 263
    const v3, 0x59e3c15a

    const v4, 0xe3c15a

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 264
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    const/16 v6, 0x11

    invoke-direct {v3, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 267
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 268
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v3, "rd_token_expedition"

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 269
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {v2, v4, v3, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    if-nez v2, :cond_93

    .line 271
    const/4 v2, 0x2

    new-array v3, v2, [F

    fill-array-data v3, :array_94

    const-string v4, "rotation"

    invoke-static {v1, v4, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 272
    const-wide/16 v3, 0x9c4

    invoke-virtual {v1, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 273
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 274
    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 275
    new-instance v2, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 276
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    .line 278
    :cond_93
    return-object v0

    :array_94
    .array-data 4
        -0x3f400000    # -6.0f
        0x40e00000    # 7.0f
    .end array-data
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 209
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 96
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private enable(Landroid/widget/TextView;Z)V
    .registers 3

    .line 542
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 543
    if-eqz p2, :cond_8

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_8
    const p2, 0x3ee66666    # 0.45f

    :goto_b
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 544
    return-void
.end method

.method private fillRows()V
    .registers 12

    .line 316
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    div-int/lit8 v1, v1, 0x2

    .line 317
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    .line 318
    iget-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_45

    .line 319
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 320
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 321
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v5, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    invoke-static {v5, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 325
    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 326
    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    :cond_45
    const/4 v4, 0x0

    :goto_46
    if-ge v4, v0, :cond_a2

    .line 329
    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v7, v4}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    .line 330
    invoke-virtual {v7}, Landroid/widget/RadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v4, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->row(ILjava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 331
    iget-object v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    if-eqz v4, :cond_6c

    iget-boolean v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    if-eqz v8, :cond_6a

    if-ne v4, v1, :cond_6a

    goto :goto_6c

    :cond_6a
    const/4 v8, 0x0

    goto :goto_6d

    :cond_6c
    :goto_6c
    const/4 v8, 0x1

    .line 333
    :goto_6d
    nop

    .line 334
    iget-boolean v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v9, :cond_75

    const/high16 v9, 0x42600000    # 56.0f

    goto :goto_77

    :cond_75
    const/high16 v9, 0x42500000    # 52.0f

    :goto_77
    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    .line 333
    const/4 v10, -0x1

    invoke-static {v10, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 335
    if-eqz v8, :cond_84

    const/4 v8, 0x0

    goto :goto_91

    :cond_84
    iget-boolean v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v8, :cond_8b

    const/high16 v8, 0x41000000    # 8.0f

    goto :goto_8d

    :cond_8b
    const/high16 v8, 0x40800000    # 4.0f

    :goto_8d
    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v8

    :goto_91
    iput v8, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 336
    iget-boolean v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    if-eqz v8, :cond_9b

    if-lt v4, v1, :cond_9b

    move-object v8, v3

    goto :goto_9c

    :cond_9b
    move-object v8, v2

    :goto_9c
    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    add-int/lit8 v4, v4, 0x1

    goto :goto_46

    .line 338
    :cond_a2
    return-void
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 100
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 101
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private footer(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;
    .registers 9

    .line 608
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 609
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 610
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 612
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    invoke-virtual {v2}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    new-instance v5, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$6;

    invoke-direct {v5, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$6;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    invoke-direct {p0, v2, v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->action(Ljava/lang/CharSequence;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->setNextBtn:Landroid/widget/TextView;

    .line 618
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$7;

    invoke-direct {v2, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$7;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    invoke-direct {p0, v1, v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->action(Ljava/lang/CharSequence;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    .line 624
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v1, :cond_5a

    const/high16 v1, 0x42480000    # 50.0f

    goto :goto_5c

    :cond_5a
    const/high16 v1, 0x42300000    # 44.0f

    :goto_5c
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    .line 625
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 626
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->setNextBtn:Landroid/widget/TextView;

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v3, v1, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 628
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v3, :cond_7e

    const/high16 v3, 0x41200000    # 10.0f

    goto :goto_80

    :cond_7e
    const/high16 v3, 0x41000000    # 8.0f

    :goto_80
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 629
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    const/4 v1, -0x2

    const/4 v3, -0x1

    invoke-static {v3, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    if-eqz p1, :cond_b7

    .line 634
    nop

    .line 635
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v1, :cond_9e

    const/high16 v1, 0x42200000    # 40.0f

    goto :goto_a0

    :cond_9e
    const/high16 v1, 0x42080000    # 34.0f

    :goto_a0
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    .line 634
    invoke-static {v3, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 636
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v2, :cond_ae

    const/high16 v4, 0x41400000    # 12.0f

    :cond_ae
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 637
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 639
    :cond_b7
    return-object v0
.end method

.method private gap(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 341
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 343
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 344
    return-object v0
.end method

.method private header()Landroid/widget/LinearLayout;
    .registers 9

    .line 227
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 228
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 230
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 231
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 232
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v5, "rd_ic_arrow_left"

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 233
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    const/16 v7, 0x11

    invoke-direct {v4, v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v4, "rd_back"

    invoke-static {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 235
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    int-to-float v3, v3

    new-instance v4, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$2;

    invoke-direct {v4, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$2;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    const/16 v5, 0x78

    invoke-static {v2, v3, v5, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 241
    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-static {v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v4, "title_activity_remove_expedition"

    invoke-static {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 244
    iget-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v4, :cond_8a

    const/high16 v4, 0x41e00000    # 28.0f

    goto :goto_8c

    :cond_8a
    const/high16 v4, 0x41a80000    # 21.0f

    .line 243
    :goto_8c
    const v5, -0x161613

    invoke-static {v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 245
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 246
    const v3, 0x3ca3d70a    # 0.02f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 247
    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {v5, v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 248
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 249
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->compass()Landroid/widget/FrameLayout;

    move-result-object v1

    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    invoke-static {v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    return-object v0
.end method

.method private help()Landroid/widget/TextView;
    .registers 5

    .line 306
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v2, "rd_exp_help"

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v2, :cond_11

    const/high16 v2, 0x41600000    # 14.0f

    goto :goto_13

    :cond_11
    const/high16 v2, 0x41400000    # 12.0f

    :goto_13
    const v3, -0x8a8674

    invoke-static {v0, v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 307
    const/4 v1, 0x0

    const v2, 0x3fb9999a    # 1.45f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 308
    return-object v0
.end method

.method private isRemoved(I)Z
    .registers 4

    .line 538
    if-ltz p1, :cond_12

    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->removed:Ljava/util/Set;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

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
    .registers 10

    .line 414
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 415
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 416
    const v3, 0x595d6c

    const/4 v4, 0x1

    const v5, -0xa6a294

    const/4 v6, 0x0

    const/4 v7, 0x2

    if-eqz p1, :cond_1d

    new-array p1, v7, [I

    aput v3, p1, v6

    aput v5, p1, v4

    goto :goto_23

    :cond_1d
    new-array p1, v7, [I

    aput v5, p1, v6

    aput v3, p1, v4

    :goto_23
    invoke-direct {v1, v2, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 415
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 417
    return-object v0
.end method

.method private row(ILjava/lang/String;)Landroid/view/View;
    .registers 19

    .line 422
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 423
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->removed:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 425
    iget-object v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 426
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v4, v6, v8, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 427
    invoke-direct {v0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rowBackground(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 428
    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v3, :cond_35

    const/high16 v7, 0x3f000000    # 0.5f

    goto :goto_37

    :cond_35
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_37
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 430
    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    add-int/lit8 v9, v1, 0x1

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    iget-boolean v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    const/high16 v11, 0x41880000    # 17.0f

    if-eqz v10, :cond_4b

    const/high16 v10, 0x41880000    # 17.0f

    goto :goto_4d

    :cond_4b
    const/high16 v10, 0x41700000    # 15.0f

    :goto_4d
    const v12, -0x6c6855

    invoke-static {v7, v9, v10, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    .line 431
    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 432
    const/16 v9, 0x11

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 433
    iget-boolean v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v9, :cond_69

    const/high16 v9, 0x41b00000    # 22.0f

    goto :goto_6b

    :cond_69
    const/high16 v9, 0x41800000    # 16.0f

    :goto_6b
    invoke-direct {v0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    const/4 v10, -0x2

    invoke-static {v9, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    iget-boolean v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v7, :cond_7e

    const/high16 v7, 0x42100000    # 36.0f

    goto :goto_80

    :cond_7e
    const/high16 v7, 0x42000000    # 32.0f

    :goto_80
    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v7

    invoke-static {v9, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 436
    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 437
    new-instance v9, Landroid/widget/ImageView;

    iget-object v12, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v9, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v9, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->thumb(Landroid/widget/ImageView;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v4, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    new-instance v7, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v7, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 442
    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-boolean v12, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v12, :cond_af

    const/high16 v11, 0x41a00000    # 20.0f

    :cond_af
    const v12, -0x161613

    invoke-static {v9, v2, v11, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    .line 443
    iget-object v11, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 444
    const/4 v11, 0x1

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 445
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 446
    const/16 v13, 0x10

    if-eqz v3, :cond_d4

    .line 447
    invoke-virtual {v9}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v14

    or-int/2addr v14, v13

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 449
    :cond_d4
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v10, v10, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v7, v9, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    new-instance v14, Landroid/view/View;

    iget-object v15, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v14, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 453
    const v15, -0x4d4936

    invoke-virtual {v14, v15}, Landroid/view/View;->setBackgroundColor(I)V

    .line 454
    const/4 v15, 0x4

    invoke-virtual {v14, v15}, Landroid/view/View;->setVisibility(I)V

    .line 455
    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/view/View;->setPivotX(F)V

    .line 456
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v12, 0x3fc00000    # 1.5f

    invoke-direct {v0, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-direct {v15, v8, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v7, v14, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    iget-object v11, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->strikes:Ljava/util/List;

    invoke-interface {v11, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 459
    iget-object v11, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->labels:Ljava/util/List;

    invoke-interface {v11, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 460
    invoke-static {v8, v10, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 461
    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 462
    invoke-virtual {v4, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_132

    .line 465
    const v2, -0xbdc596

    const v3, -0xa0b01

    const-string v5, "rd_exp_current"

    invoke-direct {v0, v5, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tag(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_143

    .line 466
    :cond_132
    if-eqz v3, :cond_143

    .line 467
    const-string v2, "rd_exp_removed"

    const v3, -0xc0bdb3

    const v5, -0x161613

    invoke-direct {v0, v2, v3, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tag(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 470
    :cond_143
    :goto_143
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;

    invoke-direct {v3, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$3;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;I)V

    invoke-static {v4, v2, v8, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 476
    return-object v4
.end method

.method private rowBackground(Z)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 514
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

    .line 515
    :goto_11
    if-eqz p1, :cond_19

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    :cond_19
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p1

    .line 514
    invoke-static {v0, v2, v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    return-object p1
.end method

.method private sectionRule()Landroid/widget/LinearLayout;
    .registers 8

    .line 400
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 401
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->line(Z)Landroid/view/View;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v5, "rd_exp_order"

    invoke-static {v3, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v5, -0x4a5404

    invoke-static {v1, v3, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 403
    const v3, 0x3e0f5c29    # 0.14f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 404
    const/4 v3, -0x2

    invoke-static {v3, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 406
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 407
    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 408
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->line(Z)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-static {v4, v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    return-object v0
.end method

.method private select(I)V
    .registers 6

    .line 522
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    .line 523
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_4
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_23

    .line 524
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-ne v1, p1, :cond_18

    goto :goto_19

    :cond_18
    const/4 v3, 0x0

    :goto_19
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rowBackground(Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 523
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 526
    :cond_23
    if-gez p1, :cond_2b

    .line 527
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_3a

    .line 529
    :cond_2b
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v2, p1}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/RadioGroup;->check(I)V

    .line 531
    :goto_3a
    if-ltz p1, :cond_3d

    const/4 v0, 0x1

    .line 532
    :cond_3d
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->setNextBtn:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->enable(Landroid/widget/TextView;Z)V

    .line 533
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->enable(Landroid/widget/TextView;Z)V

    .line 534
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->removeBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->isRemoved(I)Z

    move-result p1

    if-eqz p1, :cond_52

    const/4 v3, 0x2

    :cond_52
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 535
    return-void
.end method

.method private setNext()V
    .registers 7

    .line 550
    iget v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    if-gez v0, :cond_5

    .line 551
    return-void

    .line 553
    :cond_5
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 554
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    if-eqz v1, :cond_16

    .line 555
    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 556
    return-void

    .line 558
    :cond_16
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rows:Ljava/util/List;

    iget v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 559
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->locations:Ljava/util/List;

    iget v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 560
    const/4 v3, 0x2

    new-array v4, v3, [I

    new-array v3, v3, [I

    .line 561
    invoke-virtual {v1, v4}, Landroid/view/View;->getLocationInWindow([I)V

    .line 562
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slot:Landroid/view/View;

    invoke-virtual {v5, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 565
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    if-eqz v5, :cond_41

    const/4 v3, 0x0

    goto :goto_48

    :cond_41
    const/4 v5, 0x1

    aget v3, v3, v5

    aget v4, v4, v5

    sub-int/2addr v3, v4

    int-to-float v3, v3

    :goto_48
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

    .line 566
    const-wide/16 v3, 0x17c

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    sget-object v3, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->ENTER:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;

    invoke-direct {v3, p0, v2, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$4;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Ljava/lang/String;Landroid/widget/Button;)V

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 579
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 580
    return-void
.end method

.method private setThumb(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 6

    .line 507
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->maps:Ljava/lang/String;

    invoke-static {p2, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->expMap(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 508
    if-nez p2, :cond_a

    const/4 p2, 0x0

    goto :goto_23

    :cond_a
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rd_map_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 509
    :goto_23
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 510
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

    .line 511
    return-void
.end method

.method private slot()Landroid/view/View;
    .registers 12

    .line 348
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 349
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 350
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    if-eqz v3, :cond_24

    .line 351
    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    goto :goto_26

    :cond_24
    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    :goto_26
    const v4, 0x29e3c15a

    const v5, -0x66e9e7da

    filled-new-array {v4, v5, v5}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 353
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    if-eqz v3, :cond_3a

    const/high16 v3, 0x41400000    # 12.0f

    goto :goto_3c

    :cond_3a
    const/high16 v3, 0x41000000    # 8.0f

    :goto_3c
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 354
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v4

    const v5, -0x1c3ea6

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 355
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 357
    new-instance v2, Landroid/widget/ImageView;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotThumb:Landroid/widget/ImageView;

    .line 358
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotThumb:Landroid/widget/ImageView;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct {p0, v2, v4, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->thumb(Landroid/widget/ImageView;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    .line 359
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v8, "rd_exp_active"

    invoke-static {v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 360
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->active:Ljava/lang/String;

    iget-boolean v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    const/high16 v9, 0x41d00000    # 26.0f

    if-eqz v8, :cond_80

    const/high16 v8, 0x42180000    # 38.0f

    goto :goto_89

    :cond_80
    iget-boolean v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v8, :cond_87

    const/high16 v8, 0x41d00000    # 26.0f

    goto :goto_89

    :cond_87
    const/high16 v8, 0x41b00000    # 22.0f

    :goto_89
    const v10, -0x161613

    invoke-static {v5, v7, v8, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    .line 361
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 362
    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slot:Landroid/view/View;

    .line 364
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->rail:Z

    const/4 v7, -0x1

    const/4 v8, 0x1

    const/4 v10, -0x2

    if-eqz v5, :cond_ff

    .line 366
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 368
    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 369
    const/high16 v1, 0x42e00000    # 112.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    invoke-static {v3, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    const/16 v1, 0x11

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 371
    invoke-static {v10, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 373
    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 374
    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 375
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 376
    invoke-static {v7, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 378
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 379
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 380
    return-object v0

    .line 383
    :cond_ff
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->tablet:Z

    if-eqz v5, :cond_106

    const/high16 v5, 0x42500000    # 52.0f

    goto :goto_108

    :cond_106
    const/high16 v5, 0x42300000    # 44.0f

    :goto_108
    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v5

    .line 384
    invoke-static {v5, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 387
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 388
    nop

    .line 389
    invoke-static {v10, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 388
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->slotName:Landroid/widget/TextView;

    invoke-static {v7, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    invoke-static {v6, v10, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 393
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 394
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    return-object v0
.end method

.method private tag(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 480
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-static {v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, p1, v1, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 481
    const p3, 0x3ca3d70a    # 0.02f

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 482
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {p2, v0, v0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 483
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p2

    const/high16 p3, 0x40400000    # 3.0f

    invoke-direct {p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v0

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    invoke-direct {p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result p3

    invoke-virtual {p1, p2, v0, v1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 484
    return-object p1
.end method

.method private thumb(Landroid/widget/ImageView;Ljava/lang/String;Z)Landroid/view/View;
    .registers 8

    .line 489
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 490
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 491
    if-eqz p3, :cond_1f

    .line 492
    new-instance p3, Landroid/graphics/ColorMatrix;

    invoke-direct {p3}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 493
    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 494
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, p3}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 496
    :cond_1f
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->circle(Landroid/view/View;)V

    .line 497
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p1, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 498
    new-instance p3, Landroid/view/View;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    invoke-direct {p3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 499
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    const v3, -0xa6a294

    invoke-static {v2, v3, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 500
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    invoke-direct {p0, p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->setThumb(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 502
    return-object v0
.end method

.method private toggleRemove()V
    .registers 6

    .line 584
    iget v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    if-gez v0, :cond_5

    .line 585
    return-void

    .line 587
    :cond_5
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->handlers:Ljava/util/List;

    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->isRemoved(I)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x2

    goto :goto_12

    :cond_11
    const/4 v1, 0x1

    :goto_12
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 588
    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->isRemoved(I)Z

    move-result v1

    if-nez v1, :cond_6f

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->reduced:Z

    if-eqz v1, :cond_25

    goto :goto_6f

    .line 592
    :cond_25
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->strikes:Ljava/util/List;

    iget v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 593
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->labels:Ljava/util/List;

    iget v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->selected:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getWidth()I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 594
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 595
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 596
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 597
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$5;

    invoke-direct {v2, p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx$5;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/widget/Button;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 602
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 603
    return-void

    .line 589
    :cond_6f
    :goto_6f
    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 590
    return-void
.end method

.method private worldMap()Landroid/widget/ImageView;
    .registers 5

    .line 214
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 215
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/ExpeditionFx;->a:Landroid/app/Activity;

    const-string v3, "rd_world_map"

    invoke-static {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 216
    const v1, 0x3e3851ec    # 0.18f

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 217
    new-instance v1, Landroid/graphics/ColorMatrix;

    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 218
    invoke-virtual {v1, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 219
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 220
    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 221
    return-object v0
.end method
