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

.field private all:Landroid/widget/Switch;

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

.field private syncing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 21

    .line 49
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

    .line 67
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

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    .line 96
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    .line 97
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    .line 109
    const/4 v0, -0x1

    iput v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    .line 147
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    .line 148
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    .line 149
    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Z
    .registers 1

    .line 46
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncPicker()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Landroid/widget/Spinner;
    .registers 1

    .line 46
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic access$1000(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;)V
    .registers 2

    .line 46
    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->startGame(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1100(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Landroid/app/Activity;
    .registers 1

    .line 46
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Z
    .registers 1

    .line 46
    iget-boolean p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    return p0
.end method

.method static synthetic access$202(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Z)Z
    .registers 2

    .line 46
    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    return p1
.end method

.method static synthetic access$300()[[Ljava/lang/String;
    .registers 1

    .line 46
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;
    .registers 1

    .line 46
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$500(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V
    .registers 1

    .line 46
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncAll()V

    return-void
.end method

.method static synthetic access$600(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Landroid/widget/Switch;
    .registers 1

    .line 46
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$700(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V
    .registers 3

    .line 46
    invoke-direct {p0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->pop(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$800(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;
    .registers 1

    .line 46
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$900(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V
    .registers 3

    .line 46
    invoke-direct {p0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->collapse(Landroid/view/View;Z)V

    return-void
.end method

.method private actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;
    .registers 10

    .line 722
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 723
    invoke-static {p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 724
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->button(Landroid/widget/Button;Z)V

    .line 725
    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->button(Landroid/widget/Button;Z)V

    .line 727
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 728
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

    .line 729
    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v0, v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 730
    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 731
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 732
    invoke-virtual {v1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 734
    new-instance p2, Lreynier/eldritchcompanion/GUI/fx/SetupFx$10;

    invoke-direct {p2, p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$10;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 745
    return-object v1
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 2

    .line 112
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {v0, p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;-><init>(Landroid/app/Activity;)V

    .line 113
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->current:Ljava/lang/ref/WeakReference;

    .line 114
    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->build()V

    .line 115
    return-void
.end method

.method private build()V
    .registers 18

    .line 162
    move-object/from16 v6, p0

    const/4 v0, 0x0

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 163
    iget-object v1, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    if-eqz v1, :cond_16

    .line 164
    iget-object v1, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ActionBar;->hide()V

    .line 167
    :cond_16
    iget-object v1, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v2, 0x1020002

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/view/ViewGroup;

    .line 168
    const-string v1, "setupScrollView"

    invoke-direct {v6, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 169
    const-string v2, "linearLayout"

    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 170
    const-string v3, "spinner"

    invoke-direct {v6, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Spinner;

    iput-object v3, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    .line 171
    const-string v3, "startButton"

    invoke-direct {v6, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 172
    const-string v4, "continueButton"

    invoke-direct {v6, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 173
    const-string v5, "expanHeader"

    invoke-direct {v6, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 174
    const-string v8, "ancientHeader"

    invoke-direct {v6, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 175
    const-string v9, "zLangEn"

    invoke-direct {v6, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 176
    if-nez v9, :cond_62

    const/4 v9, 0x0

    goto :goto_68

    :cond_62
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    .line 178
    :goto_68
    sget-object v10, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v11, v10

    const/4 v12, 0x0

    :goto_6c
    if-ge v12, v11, :cond_91

    aget-object v13, v10, v12

    .line 179
    aget-object v14, v13, v0

    invoke-direct {v6, v14}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/CheckBox;

    .line 180
    iget-object v15, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    move-object/from16 v16, v10

    aget-object v10, v13, v0

    invoke-interface {v15, v10, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    iget-object v10, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    aget-object v13, v13, v0

    invoke-virtual {v14}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-interface {v10, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v10, v16

    goto :goto_6c

    .line 184
    :cond_91
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 185
    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v6, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v6, v12}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    invoke-virtual {v2, v0, v11, v0, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 186
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 188
    iget-object v11, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v12, "rd_hdr_ancient_one"

    invoke-static {v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const v13, -0x4a5404

    invoke-static {v11, v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v11

    invoke-direct {v6, v11}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->pad(Landroid/view/View;)Landroid/view/View;

    move-result-object v11

    .line 189
    const/4 v12, -0x1

    const/4 v13, -0x2

    invoke-static {v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    .line 188
    invoke-virtual {v2, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->picker()Landroid/widget/HorizontalScrollView;

    move-result-object v11

    invoke-static {v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v2, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object v11, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const/high16 v14, 0x41300000    # 11.0f

    const v15, -0x6c6855

    const-string v0, ""

    invoke-static {v11, v0, v14, v15}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    .line 194
    invoke-direct {v6, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->pad(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    invoke-static {v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v2, v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    invoke-static {v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 199
    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v6, v11}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    iput v11, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 200
    invoke-direct {v6, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    iput v10, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 201
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->expansionsHeader()Landroid/widget/LinearLayout;

    move-result-object v10

    invoke-virtual {v2, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->expansionRows(Landroid/widget/LinearLayout;)V

    .line 203
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncAll()V

    .line 206
    invoke-direct {v6, v2, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->hide(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 207
    invoke-direct {v6, v2, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->hide(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 208
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 209
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 210
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    const/4 v5, 0x0

    invoke-static {v12, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 216
    if-eqz v9, :cond_129

    .line 217
    invoke-static {v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 219
    :cond_129
    invoke-virtual {v7}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 220
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;

    iget-object v2, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/SkyView;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sky:Lreynier/eldritchcompanion/GUI/fx/SkyView;

    .line 221
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 225
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 226
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->hero()Landroid/widget/FrameLayout;

    move-result-object v2

    const/high16 v5, 0x43160000    # 150.0f

    invoke-direct {v6, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-static {v12, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {v12, v5, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    invoke-direct {v6, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    if-eqz v9, :cond_19b

    .line 233
    const/high16 v1, 0x42080000    # 34.0f

    .line 234
    invoke-direct {v6, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    invoke-static {v12, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 235
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 236
    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 237
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v6, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 238
    invoke-virtual {v0, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    :cond_19b
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncPicker()Z

    .line 242
    iget-object v0, v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$1;

    invoke-direct {v1, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 252
    nop

    .line 253
    new-instance v8, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v9

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 265
    return-void
.end method

.method private button(Landroid/widget/Button;Z)V
    .registers 8

    .line 775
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

    .line 776
    if-eqz p2, :cond_23

    goto :goto_26

    :cond_23
    const v0, -0x161613

    :goto_26
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 777
    const/4 p2, 0x2

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p1, p2, v0}, Landroid/widget/Button;->setTextSize(IF)V

    .line 778
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 779
    invoke-virtual {p1, v4, v4, v4, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 780
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setMinWidth(I)V

    .line 781
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setMinHeight(I)V

    .line 782
    return-void
.end method

.method private cell(Ljava/lang/String;I)Landroid/view/View;
    .registers 16

    .line 423
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 424
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 425
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 426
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

    .line 428
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 429
    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    .line 430
    const/16 v5, 0x11

    const v6, -0x4d4936

    const-string v7, "rd_ao_"

    if-nez p2, :cond_78

    .line 431
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const/high16 v9, 0x41b00000    # 22.0f

    const-string v10, "?"

    invoke-static {v8, v10, v9, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 432
    iget-object v9, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 433
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 434
    const/4 v9, 0x0

    const v10, -0x6c6855

    invoke-static {v9, v10, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    .line 435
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

    .line 436
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 437
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    goto :goto_b1

    .line 439
    :cond_78
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v9, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 440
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

    .line 441
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->circle(Landroid/view/View;)V

    .line 442
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    :goto_b1
    new-instance v1, Landroid/view/View;

    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 445
    const-string v8, "ring"

    invoke-virtual {v1, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 446
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    invoke-static {v4, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    if-nez p2, :cond_d1

    goto :goto_ea

    .line 451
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

    .line 450
    invoke-static {v1, p1, v2, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 452
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 453
    const-string v1, "label"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 454
    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 456
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 457
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    new-instance p1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;

    invoke-direct {p1, p0, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 465
    return-object v0
.end method

.method private collapse(Landroid/view/View;Z)V
    .registers 13

    .line 671
    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v7

    .line 672
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 673
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_22

    .line 674
    iput v7, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 675
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 676
    if-eqz p2, :cond_19

    goto :goto_1b

    :cond_19
    const/16 v2, 0x8

    :goto_1b
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 677
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 678
    return-void

    .line 682
    :cond_22
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_33

    .line 683
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 685
    :cond_33
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3c

    iget v0, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_3d

    :cond_3c
    const/4 v0, 0x0

    .line 686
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

    .line 687
    const-wide/16 v8, 0x118

    invoke-virtual {v0, v8, v9}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 688
    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v5, 0x3f4ccccd    # 0.8f

    const v8, 0x3e4ccccd    # 0.2f

    invoke-direct {v3, v8, v5, v8, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 689
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 690
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 691
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;

    invoke-direct {v1, p0, v6, p1, v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 699
    new-array v3, v4, [Z

    aput-boolean v2, v3, v2

    .line 700
    new-instance v8, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;

    move-object v1, v8

    move-object v2, p0

    move v4, p2

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$9;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;[ZZLandroid/view/View;Landroid/view/ViewGroup$LayoutParams;I)V

    invoke-virtual {v0, v8}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 716
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 717
    return-void
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 323
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 152
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private expansionOf(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 9

    .line 413
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->AO_EXPANSION:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const-string v4, ""

    if-ge v3, v1, :cond_26

    aget-object v5, v0, v3

    .line 414
    aget-object v6, v5, v2

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_23

    .line 415
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    const/4 v0, 0x1

    aget-object v0, v5, v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 416
    if-nez p1, :cond_21

    goto :goto_22

    :cond_21
    move-object v4, p1

    :goto_22
    return-object v4

    .line 413
    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 419
    :cond_26
    return-object v4
.end method

.method private expansionRows(Landroid/widget/LinearLayout;)V
    .registers 15

    .line 579
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const/4 v4, 0x2

    if-ge v3, v1, :cond_10d

    aget-object v5, v0, v3

    .line 580
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v7, v5, v2

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    .line 581
    aget-object v4, v5, v4

    const/4 v7, 0x1

    if-eqz v4, :cond_1b

    const/4 v4, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    .line 583
    :goto_1c
    const-string v8, ""

    invoke-virtual {v6, v8}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 584
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/CheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 585
    invoke-virtual {v6, v2, v2, v2, v2}, Landroid/widget/CheckBox;->setPadding(IIII)V

    .line 586
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinWidth(I)V

    .line 587
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinHeight(I)V

    .line 588
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinimumWidth(I)V

    .line 589
    invoke-virtual {v6, v2}, Landroid/widget/CheckBox;->setMinimumHeight(I)V

    .line 590
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v9, "rd_checkbox"

    invoke-static {v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 591
    invoke-static {v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 593
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 594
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

    .line 595
    const/high16 v9, 0x41900000    # 18.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    invoke-static {v10, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    aget-object v9, v5, v7

    const/high16 v10, 0x41200000    # 10.0f

    if-eqz v9, :cond_b5

    .line 598
    new-instance v9, Landroid/widget/ImageView;

    iget-object v11, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v9, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 599
    iget-object v11, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    aget-object v12, v5, v7

    invoke-static {v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 600
    aget-object v7, v5, v7

    const-string v11, "rd_elder_sign"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9e

    .line 605
    new-instance v7, Landroid/graphics/ColorMatrixColorFilter;

    const/16 v11, 0x14

    new-array v11, v11, [F

    fill-array-data v11, :array_15c

    invoke-direct {v7, v11}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v9, v7}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 611
    :cond_9e
    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v7

    invoke-static {v11, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 612
    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 613
    invoke-virtual {v8, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 616
    :cond_b5
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v9, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    aget-object v11, v5, v2

    invoke-interface {v9, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    if-eqz v4, :cond_c8

    const/high16 v11, 0x41600000    # 14.0f

    goto :goto_ca

    :cond_c8
    const/high16 v11, 0x41700000    # 15.0f

    .line 617
    :goto_ca
    if-eqz v4, :cond_d0

    const v12, -0x4d4936

    goto :goto_d3

    :cond_d0
    const v12, -0x161613

    .line 616
    :goto_d3
    invoke-static {v7, v9, v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    .line 618
    const/4 v9, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v2, v9, v11}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 619
    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 620
    invoke-virtual {v8, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 622
    new-instance v7, Lreynier/eldritchcompanion/GUI/fx/SetupFx$6;

    invoke-direct {v7, p0, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$6;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/CheckBox;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 631
    const/4 v6, -0x1

    if-eqz v4, :cond_f5

    const/high16 v4, 0x42100000    # 36.0f

    goto :goto_f7

    :cond_f5
    const/high16 v4, 0x42280000    # 42.0f

    :goto_f7
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-static {v6, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p1, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 632
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    aget-object v5, v5, v2

    invoke-interface {v4, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 579
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5

    .line 635
    :cond_10d
    sget-object p1, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_111
    if-ge v1, v0, :cond_15a

    aget-object v3, p1, v1

    .line 636
    aget-object v5, v3, v4

    if-eqz v5, :cond_145

    .line 637
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    invoke-virtual {v5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    .line 638
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    aget-object v7, v3, v2

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    if-eqz v5, :cond_133

    const/4 v7, 0x0

    goto :goto_135

    :cond_133
    const/16 v7, 0x8

    :goto_135
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 641
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v7, v3, v2

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    invoke-virtual {v6, v5}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 643
    :cond_145
    aget-object v3, v3, v2

    .line 644
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    new-instance v6, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;

    invoke-direct {v6, p0, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 635
    add-int/lit8 v1, v1, 0x1

    goto :goto_111

    .line 658
    :cond_15a
    return-void

    nop

    :array_15c
    .array-data 4
        -0x4099999a    # -0.9f
        0x0
        0x0
        0x0
        0x43690000    # 233.0f
        0x0
        -0x4099999a    # -0.9f
        0x0
        0x0
        0x43690000    # 233.0f
        0x0
        0x0
        -0x4099999a    # -0.9f
        0x0
        0x43690000    # 233.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private expansionsHeader()Landroid/widget/LinearLayout;
    .registers 14

    .line 485
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 486
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 487
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v2, "rd_hdr_expansions"

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v4, -0x4a5404

    invoke-static {v1, v2, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 488
    const/4 v2, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v2, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 487
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v5, "rd_all"

    invoke-static {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41400000    # 12.0f

    const v7, -0x6c6855

    invoke-static {v1, v5, v6, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 491
    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 493
    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 494
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    new-instance v1, Landroid/widget/Switch;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    .line 497
    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setShowText(Z)V

    .line 498
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setSplitTrack(Z)V

    .line 499
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/Switch;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 500
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 501
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setThumbTextPadding(I)V

    .line 505
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/widget/Switch;->setSwitchMinWidth(I)V

    .line 506
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    .line 507
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {p0, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    const v10, 0x1f9184d9

    const v11, -0x6e7b27

    invoke-static {v10, v11, v6, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    invoke-static {v6, v9, v12}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 508
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v8

    const v9, -0xc0bdb3

    invoke-static {v3, v9, v4, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v8

    invoke-static {v4, v5, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 506
    invoke-static {v6, v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->states(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 509
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    .line 510
    invoke-static {v11, v3, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v8

    invoke-static {v4, v6, v8}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 511
    invoke-static {v7, v3, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-static {v3, v6, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 509
    invoke-static {v4, v3}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->states(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 512
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/SetupFx$4;

    invoke-direct {v3, p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$4;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 534
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 537
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$5;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$5;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 543
    return-object v0
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 156
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 157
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

    .line 270
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 271
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroArt()Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 272
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroArt()Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 273
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 274
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 278
    const/4 v2, 0x3

    new-array v3, v2, [I

    fill-array-data v3, :array_f8

    new-array v2, v2, [F

    fill-array-data v2, :array_102

    invoke-static {v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 280
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 283
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 285
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 286
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 287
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

    .line 288
    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-static {v6, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v5, "app_name"

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, -0x4a5404

    invoke-static {v4, v5, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 291
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 292
    const/4 v2, -0x2

    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 294
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 295
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v4, "rd_new_game"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41f00000    # 30.0f

    const v6, -0x161613

    invoke-static {v3, v4, v5, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 300
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 301
    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 303
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 304
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const v4, 0x800053

    invoke-direct {v3, v2, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 309
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 310
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 311
    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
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

    .line 316
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v2, 0x3eb33333    # 0.35f

    invoke-direct {v0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 317
    const v1, 0x3f266666    # 0.65f

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 318
    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 319
    return-object v0
.end method

.method private hide(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 5

    .line 792
    invoke-static {p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 793
    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 794
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 795
    return-void
.end method

.method private mark(Landroid/view/View;Z)V
    .registers 7

    .line 469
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

    .line 470
    const-string v1, "ring"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 471
    if-eqz v1, :cond_27

    .line 472
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v2, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->selectionRing(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 474
    :cond_27
    const-string v1, "label"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 475
    if-eqz p1, :cond_40

    .line 476
    if-eqz p2, :cond_37

    const v1, -0x161613

    goto :goto_3a

    :cond_37
    const v1, -0x4d4936

    :goto_3a
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 477
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 479
    :cond_40
    return-void
.end method

.method private pad(Landroid/view/View;)Landroid/view/View;
    .registers 6

    .line 787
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

    .line 788
    return-object p1
.end method

.method private picker()Landroid/widget/HorizontalScrollView;
    .registers 6

    .line 355
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 356
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 357
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 358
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

    .line 359
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    .line 360
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    return-object v0
.end method

.method private pop(Landroid/view/View;Z)V
    .registers 5

    .line 661
    if-eqz p2, :cond_33

    iget-boolean p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    if-eqz p2, :cond_7

    goto :goto_33

    .line 664
    :cond_7
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 665
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 666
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

    .line 667
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 668
    return-void

    .line 662
    :cond_33
    :goto_33
    return-void
.end method

.method private static recreatePending(Landroid/app/Activity;)Z
    .registers 5

    .line 141
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 142
    const/4 v1, 0x0

    if-eqz v0, :cond_25

    .line 143
    const-string v2, "app"

    invoke-virtual {p0, v2, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "lang"

    const-string v3, "en"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    const/4 v1, 0x1

    goto :goto_26

    :cond_25
    nop

    .line 142
    :goto_26
    return v1
.end method

.method public static resume(Landroid/app/Activity;)V
    .registers 3

    .line 122
    sget-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->endPending:Z

    if-eqz v0, :cond_34

    invoke-static {p0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->recreatePending(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_34

    .line 125
    :cond_b
    const/4 v0, 0x0

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->endPending:Z

    .line 126
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->current:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_14

    const/4 v0, 0x0

    goto :goto_1a

    :cond_14
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    .line 127
    :goto_1a
    if-eqz v0, :cond_33

    iget-object v1, v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    if-eq v1, p0, :cond_21

    goto :goto_33

    .line 130
    :cond_21
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lreynier/eldritchcompanion/GUI/fx/IrisView;->open(Landroid/view/ViewGroup;)V

    .line 131
    iget-object p0, v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->sky:Lreynier/eldritchcompanion/GUI/fx/SkyView;

    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->fadeIn()V

    .line 132
    return-void

    .line 128
    :cond_33
    :goto_33
    return-void

    .line 123
    :cond_34
    :goto_34
    return-void
.end method

.method private setHero(Ljava/lang/String;)V
    .registers 5

    .line 329
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 330
    return-void

    .line 332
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

    .line 333
    if-nez v0, :cond_29

    .line 335
    return-void

    .line 337
    :cond_29
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    if-nez v1, :cond_2f

    const/4 v1, 0x1

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    .line 338
    :goto_30
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    .line 339
    const p1, 0x3f266666    # 0.65f

    if-nez v1, :cond_6b

    iget-boolean v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    if-eqz v1, :cond_3c

    goto :goto_6b

    .line 344
    :cond_3c
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 345
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iput-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 346
    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 347
    invoke-virtual {v1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 348
    invoke-virtual {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x258

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 349
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 350
    return-void

    .line 340
    :cond_6b
    :goto_6b
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {v1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 341
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 342
    return-void
.end method

.method private static sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 567
    invoke-virtual {p0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 568
    return-object p0
.end method

.method private startGame(Landroid/view/View;)V
    .registers 4

    .line 750
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 751
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/SetupFx$11;

    invoke-direct {v1, p0, p1, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$11;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Landroid/view/ViewGroup;)V

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/IrisView;->close(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V

    .line 772
    return-void
.end method

.method private static states(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;
    .registers 6

    .line 572
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 573
    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a0

    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 574
    new-array p0, v3, [I

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 575
    return-object v0
.end method

.method private syncAll()V
    .registers 8

    .line 548
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    if-eqz v0, :cond_43

    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    if-eqz v0, :cond_9

    goto :goto_43

    .line 551
    :cond_9
    nop

    .line 552
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_f
    const/4 v4, 0x1

    if-ge v3, v1, :cond_2f

    aget-object v5, v0, v3

    .line 553
    const/4 v6, 0x2

    aget-object v6, v5, v6

    if-nez v6, :cond_2c

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v5, v5, v2

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    invoke-virtual {v5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    if-nez v5, :cond_2c

    .line 554
    nop

    .line 555
    const/4 v0, 0x0

    goto :goto_30

    .line 552
    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2f
    const/4 v0, 0x1

    .line 558
    :goto_30
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1}, Landroid/widget/Switch;->isChecked()Z

    move-result v1

    if-ne v0, v1, :cond_39

    .line 559
    return-void

    .line 561
    :cond_39
    iput-boolean v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    .line 562
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 563
    iput-boolean v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    .line 564
    return-void

    .line 549
    :cond_43
    :goto_43
    return-void
.end method

.method private syncPicker()Z
    .registers 12

    .line 371
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    .line 372
    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 373
    return v1

    .line 375
    :cond_a
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    .line 378
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastAdapter:Landroid/widget/SpinnerAdapter;

    const/4 v4, 0x1

    if-ne v0, v3, :cond_17

    const/4 v3, 0x1

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    .line 379
    :goto_18
    if-eqz v3, :cond_1f

    iget v5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    if-ne v2, v5, :cond_1f

    .line 380
    return v1

    .line 382
    :cond_1f
    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastAdapter:Landroid/widget/SpinnerAdapter;

    .line 383
    iput v2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    .line 385
    invoke-interface {v0}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result v5

    .line 386
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 387
    const/4 v7, 0x0

    :goto_2d
    if-ge v7, v5, :cond_3d

    .line 388
    invoke-interface {v0, v7}, Landroid/widget/SpinnerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 387
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 391
    :cond_3d
    if-nez v3, :cond_64

    .line 392
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 393
    const/4 v0, 0x0

    :goto_45
    if-ge v0, v5, :cond_64

    .line 394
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

    .line 393
    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    .line 398
    :cond_64
    const/4 v0, 0x0

    :goto_65
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    if-ge v0, v7, :cond_7e

    .line 399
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

    .line 398
    add-int/lit8 v0, v0, 0x1

    goto :goto_65

    .line 401
    :cond_7e
    if-ltz v2, :cond_a5

    if-ge v2, v5, :cond_a5

    .line 402
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 404
    if-nez v2, :cond_8d

    const-string v1, "Azathoth"

    goto :goto_8e

    :cond_8d
    move-object v1, v0

    :goto_8e
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->setHero(Ljava/lang/String;)V

    .line 405
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    if-nez v2, :cond_9e

    .line 406
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v2, "rd_ao_random_sub"

    invoke-static {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a2

    .line 407
    :cond_9e
    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->expansionOf(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 405
    :goto_a2
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 409
    :cond_a5
    xor-int/lit8 v0, v3, 0x1

    return v0
.end method
