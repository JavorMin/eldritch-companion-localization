.class public final Lreynier/eldritchcompanion/GUI/fx/SetupFx;
.super Ljava/lang/Object;
.source "SetupFx.java"


# static fields
.field private static final AO_EXPANSION:[[Ljava/lang/String;

.field private static final CELL_DP:I = 0x5c

.field private static final EXPANSIONS:[[Ljava/lang/String;

.field private static final HERO_DP:I = 0x96

.field private static final PORTRAIT_DP:I = 0x40

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lreynier/eldritchcompanion/GUI/fx/SetupFx;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final a:Landroid/app/Activity;

.field private aoRow:Landroid/widget/LinearLayout;

.field private final boxes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/CheckBox;",
            ">;"
        }
    .end annotation
.end field

.field private heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

.field private heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

.field private heroKey:Ljava/lang/String;

.field private final labels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private lastAdapter:Landroid/widget/SpinnerAdapter;

.field private lastSelection:I

.field private final reduced:Z

.field private final rows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private sky:Lreynier/eldritchcompanion/GUI/fx/SkyView;

.field private spinner:Landroid/widget/Spinner;

.field private subline:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .registers 21

    .line 46
    const/16 v0, 0xe

    new-array v1, v0, [[Ljava/lang/String;

    const-string v2, "baseBox"

    const-string v3, "rd_elder_sign"

    const/4 v4, 0x0

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v1, v5

    const-string v3, "forsakenLoreBox"

    const-string v6, "rd_exp_fl"

    filled-new-array {v3, v6, v4}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v1, v7

    const-string v6, "mountainsOfMadnessBox"

    const-string v8, "rd_exp_mom"

    filled-new-array {v6, v8, v4}, [Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    aput-object v8, v1, v9

    const-string v8, "antarcticaBox"

    filled-new-array {v8, v4, v6}, [Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x3

    aput-object v8, v1, v10

    const-string v8, "strangeRemnantsBox"

    const-string v11, "rd_exp_sr"

    filled-new-array {v8, v11, v4}, [Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x4

    aput-object v11, v1, v12

    const-string v11, "cosmicAlignmentBox"

    filled-new-array {v11, v4, v8}, [Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x5

    aput-object v11, v1, v13

    const-string v11, "underThePyramidsBox"

    const-string v14, "rd_exp_utp"

    filled-new-array {v11, v14, v4}, [Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x6

    aput-object v14, v1, v15

    const-string v14, "egyptBox"

    filled-new-array {v14, v4, v11}, [Ljava/lang/String;

    move-result-object v14

    const/16 v16, 0x7

    aput-object v14, v1, v16

    const-string v14, "litanyOfSecretsBox"

    filled-new-array {v14, v4, v11}, [Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0x8

    aput-object v14, v1, v17

    const-string v14, "signsOfCarcosaBox"

    const-string v0, "rd_exp_soc"

    filled-new-array {v14, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    const/16 v18, 0x9

    aput-object v0, v1, v18

    const-string v0, "theDreamlandsBox"

    const-string v15, "rd_exp_td"

    filled-new-array {v0, v15, v4}, [Ljava/lang/String;

    move-result-object v15

    const/16 v19, 0xa

    aput-object v15, v1, v19

    const-string v15, "dreamlandsBoardBox"

    filled-new-array {v15, v4, v0}, [Ljava/lang/String;

    move-result-object v15

    const/16 v20, 0xb

    aput-object v15, v1, v20

    const-string v15, "citiesInRuinBox"

    const-string v13, "rd_exp_cir"

    filled-new-array {v15, v13, v4}, [Ljava/lang/String;

    move-result-object v13

    const/16 v15, 0xc

    aput-object v13, v1, v15

    const-string v13, "masksOfNyarlathotepBox"

    const-string v15, "rd_exp_mon"

    filled-new-array {v13, v15, v4}, [Ljava/lang/String;

    move-result-object v4

    const/16 v15, 0xd

    aput-object v4, v1, v15

    sput-object v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    .line 64
    const/16 v1, 0x10

    new-array v1, v1, [[Ljava/lang/String;

    const-string v4, "Azathoth"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v5

    const-string v4, "Yog-Sothoth"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v7

    const-string v4, "Shub-Niggurath"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v9

    const-string v4, "Cthulhu"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v10

    const-string v2, "Yig"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v12

    const-string v2, "Rise of the Elder Things"

    filled-new-array {v2, v6}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    const-string v2, "Ithaqua"

    filled-new-array {v2, v6}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    const-string v2, "Syzygy"

    filled-new-array {v2, v8}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v16

    const-string v2, "Abhoth"

    filled-new-array {v2, v11}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v17

    const-string v2, "Nephren-Ka"

    filled-new-array {v2, v11}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v18

    const-string v2, "Hastur"

    filled-new-array {v2, v14}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v19

    const-string v2, "Hypnos"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v20

    const-string v2, "Atlach-Nacha"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xc

    aput-object v0, v1, v2

    const-string v0, "Shudde M\'ell"

    const-string v2, "citiesInRuinBox"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xd

    aput-object v0, v1, v2

    const-string v0, "Nyarlathotep"

    filled-new-array {v0, v13}, [Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xe

    aput-object v0, v1, v2

    const-string v0, "Antediluvium"

    filled-new-array {v0, v13}, [Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xf

    aput-object v0, v1, v2

    sput-object v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->AO_EXPANSION:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    .line 93
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    .line 94
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    .line 103
    const/4 v0, -0x1

    iput v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    .line 129
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    .line 130
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    .line 131
    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Z
    .registers 1

    .line 43
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncPicker()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Landroid/widget/Spinner;
    .registers 1

    .line 43
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V
    .registers 3

    .line 43
    invoke-direct {p0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->pop(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$300()[[Ljava/lang/String;
    .registers 1

    .line 43
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;
    .registers 1

    .line 43
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$500(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V
    .registers 3

    .line 43
    invoke-direct {p0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->collapse(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$600(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;
    .registers 1

    .line 43
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$700(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->startGame(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$800(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Landroid/app/Activity;
    .registers 1

    .line 43
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method private actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;
    .registers 10

    .line 601
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 602
    invoke-static {p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 603
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->button(Landroid/widget/Button;Z)V

    .line 604
    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->button(Landroid/widget/Button;Z)V

    .line 606
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 607
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-virtual {v1, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 608
    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 609
    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 610
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 611
    invoke-virtual {v1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    new-instance p2, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;

    invoke-direct {p2, p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 624
    return-object v1
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 2

    .line 106
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {v0, p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;-><init>(Landroid/app/Activity;)V

    .line 107
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->current:Ljava/lang/ref/WeakReference;

    .line 108
    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->build()V

    .line 109
    return-void
.end method

.method private build()V
    .registers 18

    .line 144
    move-object/from16 v6, p0

    const/4 v0, 0x0

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 145
    iget-object v1, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    if-eqz v1, :cond_16

    .line 146
    iget-object v1, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ActionBar;->hide()V

    .line 149
    :cond_16
    iget-object v1, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v2, 0x1020002

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/view/ViewGroup;

    .line 150
    const-string v1, "setupScrollView"

    invoke-direct {v6, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 151
    const-string v2, "linearLayout"

    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 152
    const-string v3, "spinner"

    invoke-direct {v6, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    iput-object v3, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    .line 153
    const-string v3, "startButton"

    invoke-direct {v6, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 154
    const-string v4, "continueButton"

    invoke-direct {v6, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 155
    const-string v5, "expanHeader"

    invoke-direct {v6, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 156
    const-string v8, "ancientHeader"

    invoke-direct {v6, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 157
    const-string v9, "zLangEn"

    invoke-direct {v6, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 158
    if-nez v9, :cond_62

    const/4 v9, 0x0

    goto :goto_68

    :cond_62
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    .line 160
    :goto_68
    sget-object v10, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v11, v10

    const/4 v12, 0x0

    :goto_6c
    if-ge v12, v11, :cond_91

    aget-object v13, v10, v12

    .line 161
    aget-object v14, v13, v0

    invoke-direct {v6, v14}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/CheckBox;

    .line 162
    iget-object v15, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    move-object/from16 v16, v10

    aget-object v10, v13, v0

    invoke-interface {v15, v10, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    iget-object v10, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    aget-object v13, v13, v0

    invoke-virtual {v14}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-interface {v10, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v10, v16

    goto :goto_6c

    .line 166
    :cond_91
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 167
    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v6, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v6, v11}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    invoke-virtual {v2, v0, v10, v0, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 168
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 170
    iget-object v10, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v11, "rd_hdr_ancient_one"

    invoke-static {v10, v11}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const v12, -0x4a5404

    invoke-static {v10, v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v10

    invoke-direct {v6, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->pad(Landroid/view/View;)Landroid/view/View;

    move-result-object v10

    .line 171
    const/4 v11, -0x1

    const/4 v13, -0x2

    invoke-static {v11, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    .line 170
    invoke-virtual {v2, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->picker()Landroid/widget/HorizontalScrollView;

    move-result-object v10

    invoke-static {v11, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v2, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object v10, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const/high16 v14, 0x41300000    # 11.0f

    const v15, -0x6c6855

    const-string v0, ""

    invoke-static {v10, v0, v14, v15}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    .line 176
    invoke-direct {v6, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->pad(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    invoke-static {v11, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v10, "rd_hdr_expansions"

    invoke-static {v0, v10}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    .line 181
    invoke-static {v11, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 183
    const/high16 v12, 0x41900000    # 18.0f

    invoke-direct {v6, v12}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 184
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v6, v12}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 185
    invoke-direct {v6, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->pad(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v2, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->expansionRows(Landroid/widget/LinearLayout;)V

    .line 189
    invoke-direct {v6, v2, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->hide(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 190
    invoke-direct {v6, v2, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->hide(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 191
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 192
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 193
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    const/4 v5, 0x0

    invoke-static {v11, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 199
    if-eqz v9, :cond_134

    .line 200
    invoke-static {v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 202
    :cond_134
    invoke-virtual {v7}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 203
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;

    iget-object v2, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/SkyView;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sky:Lreynier/eldritchcompanion/GUI/fx/SkyView;

    .line 204
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 208
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 209
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->hero()Landroid/widget/FrameLayout;

    move-result-object v2

    const/high16 v5, 0x43160000    # 150.0f

    invoke-direct {v6, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-static {v11, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {v11, v5, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    invoke-direct {v6, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {v11, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    if-eqz v9, :cond_1a6

    .line 216
    const/high16 v1, 0x42080000    # 34.0f

    .line 217
    invoke-direct {v6, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    invoke-static {v11, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 218
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 219
    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 220
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 221
    invoke-virtual {v0, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    :cond_1a6
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncPicker()Z

    .line 225
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$1;

    invoke-direct {v1, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 235
    nop

    .line 236
    new-instance v8, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v9

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 248
    return-void
.end method

.method private button(Landroid/widget/Button;Z)V
    .registers 8

    .line 654
    const v0, -0x6e7b27

    if-eqz p2, :cond_9

    const v1, -0x6e7b27

    goto :goto_c

    :cond_9
    const v1, -0xc0bdb3

    :goto_c
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 655
    if-eqz p2, :cond_23

    goto :goto_26

    :cond_23
    const v0, -0x161613

    :goto_26
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 656
    const/4 p2, 0x2

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTextSize(IF)V

    .line 657
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 658
    invoke-virtual {p1, v4, v4, v4, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 659
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setMinWidth(I)V

    .line 660
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setMinHeight(I)V

    .line 661
    return-void
.end method

.method private cell(Ljava/lang/String;I)Landroid/view/View;
    .registers 16

    .line 406
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 407
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 408
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 409
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 411
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 412
    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    .line 413
    const/16 v5, 0x11

    const v6, -0x4d4936

    const-string v7, "rd_ao_"

    if-nez p2, :cond_78

    .line 414
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const/high16 v9, 0x41b00000    # 22.0f

    const-string v10, "?"

    invoke-static {v8, v10, v9, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 415
    iget-object v9, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 416
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 417
    const/4 v9, 0x0

    const v10, -0x6c6855

    invoke-static {v9, v10, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    .line 418
    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {p0, v11}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v9, v11, v10, v12, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 419
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 420
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    goto :goto_b1

    .line 422
    :cond_78
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v9, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 423
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "_sm"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v1, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 424
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->circle(Landroid/view/View;)V

    .line 425
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 427
    :goto_b1
    new-instance v1, Landroid/view/View;

    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 428
    const-string v8, "ring"

    invoke-virtual {v1, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 429
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    invoke-static {v4, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 433
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    if-nez p2, :cond_d1

    goto :goto_ea

    .line 434
    :cond_d1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_ea
    const/high16 v2, 0x41300000    # 11.0f

    .line 433
    invoke-static {v1, p1, v2, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 435
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 436
    const-string v1, "label"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 437
    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 439
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 440
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance p1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;

    invoke-direct {p1, p0, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 448
    return-object v0
.end method

.method private collapse(Landroid/view/View;Z)V
    .registers 13

    .line 550
    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v7

    .line 551
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 552
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_22

    .line 553
    iput v7, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 554
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 555
    if-eqz p2, :cond_19

    goto :goto_1b

    :cond_19
    const/16 v2, 0x8

    :goto_1b
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 556
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 557
    return-void

    .line 561
    :cond_22
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_33

    .line 562
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 564
    :cond_33
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3c

    iget v0, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_3d

    :cond_3c
    const/4 v0, 0x0

    .line 565
    :goto_3d
    const/4 v3, 0x2

    new-array v3, v3, [I

    aput v0, v3, v2

    if-eqz p2, :cond_46

    move v0, v7

    goto :goto_47

    :cond_46
    const/4 v0, 0x0

    :goto_47
    const/4 v4, 0x1

    aput v0, v3, v4

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 566
    const-wide/16 v8, 0x118

    invoke-virtual {v0, v8, v9}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 567
    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v5, 0x3f4ccccd    # 0.8f

    const v8, 0x3e4ccccd    # 0.2f

    invoke-direct {v3, v8, v5, v8, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 568
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 569
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 570
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$6;

    invoke-direct {v1, p0, v6, p1, v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$6;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 578
    new-array v3, v4, [Z

    aput-boolean v2, v3, v2

    .line 579
    new-instance v8, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;

    move-object v1, v8

    move-object v2, p0

    move v4, p2

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;[ZZLandroid/view/View;Landroid/view/ViewGroup$LayoutParams;I)V

    invoke-virtual {v0, v8}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 595
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 596
    return-void
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 306
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 134
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private expansionOf(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 9

    .line 396
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->AO_EXPANSION:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const-string v4, ""

    if-ge v3, v1, :cond_26

    aget-object v5, v0, v3

    .line 397
    aget-object v6, v5, v2

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_23

    .line 398
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    const/4 v0, 0x1

    aget-object v0, v5, v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 399
    if-nez p1, :cond_21

    goto :goto_22

    :cond_21
    move-object v4, p1

    :goto_22
    return-object v4

    .line 396
    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 402
    :cond_26
    return-object v4
.end method

.method private expansionRows(Landroid/widget/LinearLayout;)V
    .registers 15

    .line 467
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const/4 v4, 0x2

    if-ge v3, v1, :cond_106

    aget-object v5, v0, v3

    .line 468
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v7, v5, v2

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    .line 469
    aget-object v4, v5, v4

    const/4 v7, 0x1

    if-eqz v4, :cond_1b

    const/4 v4, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    .line 471
    :goto_1c
    const-string v8, ""

    invoke-virtual {v6, v8}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 472
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/CheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 473
    invoke-virtual {v6, v2, v2, v2, v2}, Landroid/widget/CheckBox;->setPadding(IIII)V

    .line 474
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinWidth(I)V

    .line 475
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinHeight(I)V

    .line 476
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinimumWidth(I)V

    .line 477
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinimumHeight(I)V

    .line 478
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v9, "rd_checkbox"

    invoke-static {v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 479
    invoke-static {v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 481
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 482
    const/high16 v9, 0x41800000    # 16.0f

    if-eqz v4, :cond_4f

    const/high16 v10, 0x42380000    # 46.0f

    goto :goto_51

    :cond_4f
    const/high16 v10, 0x41800000    # 16.0f

    :goto_51
    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    invoke-virtual {v8, v10, v2, v9, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 483
    const/high16 v9, 0x41900000    # 18.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    invoke-static {v10, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 485
    aget-object v9, v5, v7

    const/high16 v10, 0x41200000    # 10.0f

    if-eqz v9, :cond_ae

    .line 486
    new-instance v9, Landroid/widget/ImageView;

    iget-object v11, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v9, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 487
    iget-object v11, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    aget-object v12, v5, v7

    invoke-static {v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 488
    aget-object v7, v5, v7

    const-string v11, "rd_elder_sign"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_97

    .line 489
    const v7, -0x19161613

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v9, v7, v11}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 491
    :cond_97
    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v7

    invoke-static {v11, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 492
    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 493
    invoke-virtual {v8, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    :cond_ae
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v9, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    aget-object v11, v5, v2

    invoke-interface {v9, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    if-eqz v4, :cond_c1

    const/high16 v11, 0x41600000    # 14.0f

    goto :goto_c3

    :cond_c1
    const/high16 v11, 0x41700000    # 15.0f

    .line 497
    :goto_c3
    if-eqz v4, :cond_c9

    const v12, -0x4d4936

    goto :goto_cc

    :cond_c9
    const v12, -0x161613

    .line 496
    :goto_cc
    invoke-static {v7, v9, v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    .line 498
    const/4 v9, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v2, v9, v11}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 499
    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 500
    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 502
    new-instance v7, Lreynier/eldritchcompanion/GUI/fx/SetupFx$4;

    invoke-direct {v7, p0, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$4;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/CheckBox;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 511
    const/4 v6, -0x1

    if-eqz v4, :cond_ee

    const/high16 v4, 0x42100000    # 36.0f

    goto :goto_f0

    :cond_ee
    const/high16 v4, 0x42280000    # 42.0f

    :goto_f0
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-static {v6, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p1, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    aget-object v5, v5, v2

    invoke-interface {v4, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5

    .line 515
    :cond_106
    sget-object p1, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_10a
    if-ge v1, v0, :cond_153

    aget-object v3, p1, v1

    .line 516
    aget-object v5, v3, v4

    if-eqz v5, :cond_13e

    .line 517
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    invoke-virtual {v5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    .line 518
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    aget-object v7, v3, v2

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-eqz v5, :cond_12c

    const/4 v7, 0x0

    goto :goto_12e

    :cond_12c
    const/16 v7, 0x8

    :goto_12e
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 521
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v7, v3, v2

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    invoke-virtual {v6, v5}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 523
    :cond_13e
    aget-object v3, v3, v2

    .line 524
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    new-instance v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx$5;

    invoke-direct {v6, p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$5;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 515
    add-int/lit8 v1, v1, 0x1

    goto :goto_10a

    .line 537
    :cond_153
    return-void
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 138
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 139
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private hero()Landroid/widget/FrameLayout;
    .registers 8

    .line 253
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 254
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroArt()Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 255
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroArt()Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 256
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 257
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 261
    const/4 v2, 0x3

    new-array v3, v2, [I

    fill-array-data v3, :array_f8

    new-array v2, v2, [F

    fill-array-data v2, :array_102

    invoke-static {v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 263
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 266
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 268
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 269
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 270
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 271
    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-static {v6, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v5, "app_name"

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, -0x4a5404

    invoke-static {v4, v5, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 274
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 275
    const/4 v2, -0x2

    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 277
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 278
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v4, "rd_new_game"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41f00000    # 30.0f

    const v6, -0x161613

    invoke-static {v3, v4, v5, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 283
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 284
    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 286
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 287
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const v4, 0x800053

    invoke-direct {v3, v2, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 292
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 293
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 294
    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    return-object v0

    nop

    :array_f8
    .array-data 4
        0x26161826
        -0x73e9e7da
        -0x26e9e7da
    .end array-data

    :array_102
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private heroArt()Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;
    .registers 4

    .line 299
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v2, 0x3eb33333    # 0.35f

    invoke-direct {v0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 300
    const v1, 0x3f266666    # 0.65f

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 301
    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 302
    return-object v0
.end method

.method private hide(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 5

    .line 671
    invoke-static {p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 672
    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 673
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 674
    return-void
.end method

.method private mark(Landroid/view/View;Z)V
    .registers 7

    .line 452
    const/4 v0, 0x0

    if-eqz p2, :cond_12

    const v1, 0x1f9184d9

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_13

    :cond_12
    move-object v1, v0

    :goto_13
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 453
    const-string v1, "ring"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 454
    if-eqz v1, :cond_27

    .line 455
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v2, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->selectionRing(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 457
    :cond_27
    const-string v1, "label"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 458
    if-eqz p1, :cond_40

    .line 459
    if-eqz p2, :cond_37

    const v1, -0x161613

    goto :goto_3a

    :cond_37
    const v1, -0x4d4936

    :goto_3a
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 460
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 462
    :cond_40
    return-void
.end method

.method private pad(Landroid/view/View;)Landroid/view/View;
    .registers 6

    .line 666
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 667
    return-object p1
.end method

.method private picker()Landroid/widget/HorizontalScrollView;
    .registers 6

    .line 338
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 339
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 340
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 341
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 342
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    .line 343
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    return-object v0
.end method

.method private pop(Landroid/view/View;Z)V
    .registers 5

    .line 540
    if-eqz p2, :cond_33

    iget-boolean p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    if-eqz p2, :cond_7

    goto :goto_33

    .line 543
    :cond_7
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 544
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 545
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xfa

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const/high16 v0, 0x40400000    # 3.0f

    invoke-direct {p2, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 546
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 547
    return-void

    .line 541
    :cond_33
    :goto_33
    return-void
.end method

.method public static resume(Landroid/app/Activity;)V
    .registers 3

    .line 116
    sget-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->endPending:Z

    if-nez v0, :cond_5

    .line 117
    return-void

    .line 119
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->endPending:Z

    .line 120
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->current:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_e

    const/4 v0, 0x0

    goto :goto_14

    :cond_e
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    .line 121
    :goto_14
    if-eqz v0, :cond_2d

    iget-object v1, v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    if-eq v1, p0, :cond_1b

    goto :goto_2d

    .line 124
    :cond_1b
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lreynier/eldritchcompanion/GUI/fx/IrisView;->open(Landroid/view/ViewGroup;)V

    .line 125
    iget-object p0, v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sky:Lreynier/eldritchcompanion/GUI/fx/SkyView;

    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->fadeIn()V

    .line 126
    return-void

    .line 122
    :cond_2d
    :goto_2d
    return-void
.end method

.method private setHero(Ljava/lang/String;)V
    .registers 5

    .line 312
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 313
    return-void

    .line 315
    :cond_9
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rd_ao_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 316
    if-nez v0, :cond_29

    .line 318
    return-void

    .line 320
    :cond_29
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    if-nez v1, :cond_2f

    const/4 v1, 0x1

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    .line 321
    :goto_30
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    .line 322
    const p1, 0x3f266666    # 0.65f

    if-nez v1, :cond_6b

    iget-boolean v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    if-eqz v1, :cond_3c

    goto :goto_6b

    .line 327
    :cond_3c
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 328
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iput-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 329
    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 330
    invoke-virtual {v1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 331
    invoke-virtual {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x258

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 332
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 333
    return-void

    .line 323
    :cond_6b
    :goto_6b
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {v1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 324
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 325
    return-void
.end method

.method private startGame(Landroid/view/View;)V
    .registers 4

    .line 629
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 630
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;

    invoke-direct {v1, p0, p1, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Landroid/view/ViewGroup;)V

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/IrisView;->close(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V

    .line 651
    return-void
.end method

.method private syncPicker()Z
    .registers 12

    .line 354
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    .line 355
    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 356
    return v1

    .line 358
    :cond_a
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    .line 361
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastAdapter:Landroid/widget/SpinnerAdapter;

    const/4 v4, 0x1

    if-ne v0, v3, :cond_17

    const/4 v3, 0x1

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    .line 362
    :goto_18
    if-eqz v3, :cond_1f

    iget v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    if-ne v2, v5, :cond_1f

    .line 363
    return v1

    .line 365
    :cond_1f
    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastAdapter:Landroid/widget/SpinnerAdapter;

    .line 366
    iput v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    .line 368
    invoke-interface {v0}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result v5

    .line 369
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 370
    const/4 v7, 0x0

    :goto_2d
    if-ge v7, v5, :cond_3d

    .line 371
    invoke-interface {v0, v7}, Landroid/widget/SpinnerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 370
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 374
    :cond_3d
    if-nez v3, :cond_64

    .line 375
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 376
    const/4 v0, 0x0

    :goto_45
    if-ge v0, v5, :cond_64

    .line 377
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {p0, v8, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cell(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v8

    const/high16 v9, 0x42b80000    # 92.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    const/4 v10, -0x2

    invoke-static {v9, v10}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 376
    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    .line 381
    :cond_64
    const/4 v0, 0x0

    :goto_65
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    if-ge v0, v7, :cond_7e

    .line 382
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-ne v0, v2, :cond_77

    const/4 v8, 0x1

    goto :goto_78

    :cond_77
    const/4 v8, 0x0

    :goto_78
    invoke-direct {p0, v7, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->mark(Landroid/view/View;Z)V

    .line 381
    add-int/lit8 v0, v0, 0x1

    goto :goto_65

    .line 384
    :cond_7e
    if-ltz v2, :cond_a5

    if-ge v2, v5, :cond_a5

    .line 385
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 387
    if-nez v2, :cond_8d

    const-string v1, "Azathoth"

    goto :goto_8e

    :cond_8d
    move-object v1, v0

    :goto_8e
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->setHero(Ljava/lang/String;)V

    .line 388
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    if-nez v2, :cond_9e

    .line 389
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v2, "rd_ao_random_sub"

    invoke-static {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a2

    .line 390
    :cond_9e
    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->expansionOf(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 388
    :goto_a2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 392
    :cond_a5
    xor-int/lit8 v0, v3, 0x1

    return v0
.end method
