.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;
.super Ljava/lang/Object;
.source "SetupFx.java"


# static fields
.field private static final AO_EXPANSION:[[Ljava/lang/String;

.field private static final CELL_DP:I = 0x5c

.field private static final EXPANSIONS:[[Ljava/lang/String;

.field private static final HERO_DP:I = 0x96

.field private static final PORTRAIT_DP:I = 0x40

.field private static final RAIL_DP:I = 0x1a4

.field private static final SECOND_COLUMN:Ljava/lang/String; = "underThePyramidsBox"

.field private static final TABLET_HERO_DP:I = 0xdc

.field private static final TABLET_PORTRAIT_DP:I = 0x4c

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final a:Landroid/app/Activity;

.field private all:Landroid/widget/Switch;

.field private aoRow:Landroid/view/ViewGroup;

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

.field private heroBack:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

.field private heroCap:Landroid/widget/LinearLayout;

.field private heroFront:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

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

.field private final rail:Z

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

.field private sky:Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

.field private spinner:Landroid/widget/Spinner;

.field private subline:Landroid/widget/TextView;

.field private syncing:Z

.field private final tablet:Z


# direct methods
.method static constructor <clinit>()V
    .registers 24

    .line 52
    const/16 v0, 0xe

    new-array v1, v0, [[Ljava/lang/String;

    const-string v2, "baseBox"

    const-string v3, "rd_elder_sign"

    const/4 v4, 0x0

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v1, v5

    const-string v3, "rd_exp_fl"

    const-string v6, "forsakenLoreBox"

    filled-new-array {v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x1

    aput-object v3, v1, v7

    const-string v3, "rd_exp_mom"

    const-string v8, "mountainsOfMadnessBox"

    filled-new-array {v8, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x2

    aput-object v3, v1, v9

    const-string v3, "antarcticaBox"

    filled-new-array {v3, v4, v8}, [Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x3

    aput-object v3, v1, v10

    const-string v3, "rd_exp_sr"

    const-string v11, "strangeRemnantsBox"

    filled-new-array {v11, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v12, 0x4

    aput-object v3, v1, v12

    const-string v3, "cosmicAlignmentBox"

    filled-new-array {v3, v4, v11}, [Ljava/lang/String;

    move-result-object v3

    const/4 v13, 0x5

    aput-object v3, v1, v13

    const-string v3, "rd_exp_utp"

    const-string v14, "underThePyramidsBox"

    filled-new-array {v14, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v15, 0x6

    aput-object v3, v1, v15

    const-string v3, "egyptBox"

    filled-new-array {v3, v4, v14}, [Ljava/lang/String;

    move-result-object v3

    const/16 v16, 0x7

    aput-object v3, v1, v16

    const-string v3, "litanyOfSecretsBox"

    filled-new-array {v3, v4, v14}, [Ljava/lang/String;

    move-result-object v3

    const/16 v17, 0x8

    aput-object v3, v1, v17

    const-string v3, "rd_exp_soc"

    const/16 v18, 0xe

    const-string v0, "signsOfCarcosaBox"

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/16 v19, 0x9

    aput-object v3, v1, v19

    const-string v3, "rd_exp_td"

    const/16 v20, 0x0

    const-string v5, "theDreamlandsBox"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/16 v21, 0xa

    aput-object v3, v1, v21

    const-string v3, "dreamlandsBoardBox"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    const/16 v22, 0xb

    aput-object v3, v1, v22

    const-string v3, "citiesInRuinBox"

    const/16 v23, 0x1

    const-string v7, "rd_exp_cir"

    filled-new-array {v3, v7, v4}, [Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0xc

    aput-object v3, v1, v7

    const-string v3, "rd_exp_mon"

    const-string v7, "masksOfNyarlathotepBox"

    filled-new-array {v7, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    aput-object v3, v1, v4

    sput-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    .line 70
    const/16 v1, 0x10

    new-array v1, v1, [[Ljava/lang/String;

    const-string v3, "Azathoth"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v20

    const-string v3, "Yog-Sothoth"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v23

    const-string v3, "Shub-Niggurath"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v9

    const-string v3, "Cthulhu"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v10

    const-string v2, "Yig"

    filled-new-array {v2, v6}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v12

    const-string v2, "Rise of the Elder Things"

    filled-new-array {v2, v8}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v13

    const-string v2, "Ithaqua"

    filled-new-array {v2, v8}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v15

    const-string v2, "Syzygy"

    filled-new-array {v2, v11}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v16

    const-string v2, "Abhoth"

    filled-new-array {v2, v14}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v17

    const-string v2, "Nephren-Ka"

    filled-new-array {v2, v14}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v19

    const-string v2, "Hastur"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v21

    const-string v0, "Hypnos"

    filled-new-array {v0, v5}, [Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v22

    const-string v0, "Atlach-Nacha"

    filled-new-array {v0, v5}, [Ljava/lang/String;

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

    filled-new-array {v0, v7}, [Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v18

    const-string v0, "Antediluvium"

    filled-new-array {v0, v7}, [Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xf

    aput-object v0, v1, v2

    sput-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->AO_EXPANSION:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    .line 107
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    .line 108
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    .line 122
    const/4 v0, -0x1

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    .line 161
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    .line 162
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    .line 163
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tablet(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    .line 164
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->landscape(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    .line 165
    return-void
.end method

.method static synthetic access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Z
    .registers 1

    .line 49
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncPicker()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Landroid/widget/Spinner;
    .registers 1

    .line 49
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    return-object p0
.end method

.method static synthetic access$1000(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->startGame(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1100(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Landroid/app/Activity;
    .registers 1

    .line 49
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    return p0
.end method

.method static synthetic access$202(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    return p1
.end method

.method static synthetic access$300()[[Ljava/lang/String;
    .registers 1

    .line 49
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;
    .registers 1

    .line 49
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$500(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncAll()V

    return-void
.end method

.method static synthetic access$600(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Landroid/widget/Switch;
    .registers 1

    .line 49
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$700(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V
    .registers 3

    .line 49
    invoke-direct {p0, p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->pop(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$800(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;
    .registers 1

    .line 49
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$900(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V
    .registers 3

    .line 49
    invoke-direct {p0, p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->collapse(Landroid/view/View;Z)V

    return-void
.end method

.method private actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;
    .registers 10

    .line 842
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 843
    invoke-static {p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 844
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->button(Landroid/widget/Button;Z)V

    .line 845
    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->button(Landroid/widget/Button;Z)V

    .line 847
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 848
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-virtual {v1, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 849
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v2, :cond_34

    const/high16 v2, 0x42500000    # 52.0f

    goto :goto_36

    :cond_34
    const/high16 v2, 0x42300000    # 44.0f

    :goto_36
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    .line 850
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v0, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 851
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 852
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 853
    invoke-virtual {v1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 855
    new-instance p2, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;

    invoke-direct {p2, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$10;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 866
    return-object v1
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 2

    .line 125
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->orient(Landroid/app/Activity;)V

    .line 126
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {v0, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;-><init>(Landroid/app/Activity;)V

    .line 127
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->current:Ljava/lang/ref/WeakReference;

    .line 128
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->build()V

    .line 129
    return-void
.end method

.method private build()V
    .registers 18

    .line 178
    move-object/from16 v1, p0

    const/4 v0, 0x0

    sput-boolean v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 179
    iget-object v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v2

    if-eqz v2, :cond_16

    .line 180
    iget-object v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/ActionBar;->hide()V

    .line 183
    :cond_16
    iget-object v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v3, 0x1020002

    invoke-virtual {v2, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/view/ViewGroup;

    .line 184
    const-string v2, "setupScrollView"

    invoke-direct {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 185
    const-string v3, "linearLayout"

    invoke-direct {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 186
    const-string v4, "spinner"

    invoke-direct {v1, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Spinner;

    iput-object v4, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    .line 187
    const-string v4, "startButton"

    invoke-direct {v1, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 188
    const-string v6, "continueButton"

    invoke-direct {v1, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    .line 189
    const-string v7, "expanHeader"

    invoke-direct {v1, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 190
    const-string v8, "ancientHeader"

    invoke-direct {v1, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 191
    const-string v9, "zLangEn"

    invoke-direct {v1, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 192
    if-nez v9, :cond_62

    const/4 v9, 0x0

    goto :goto_68

    :cond_62
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    .line 194
    :goto_68
    sget-object v10, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v11, v10

    const/4 v12, 0x0

    :goto_6c
    if-ge v12, v11, :cond_90

    aget-object v13, v10, v12

    .line 195
    aget-object v14, v13, v0

    invoke-direct {v1, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/CheckBox;

    .line 196
    iget-object v15, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    const/16 v16, 0x0

    aget-object v0, v13, v16

    invoke-interface {v15, v0, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    iget-object v0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    aget-object v13, v13, v16

    invoke-virtual {v14}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-interface {v0, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    add-int/lit8 v12, v12, 0x1

    const/4 v0, 0x0

    goto :goto_6c

    .line 200
    :cond_90
    const/16 v16, 0x0

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 201
    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v1, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v3, v13, v10, v13, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 202
    iget-boolean v10, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    const/high16 v12, 0x41f00000    # 30.0f

    const/high16 v13, 0x41800000    # 16.0f

    if-eqz v10, :cond_c5

    .line 203
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {v1, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    invoke-direct {v1, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v14

    const/high16 v15, 0x41e00000    # 28.0f

    invoke-direct {v1, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v15

    invoke-direct {v1, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    invoke-virtual {v2, v10, v14, v15, v11}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_e0

    .line 204
    :cond_c5
    iget-boolean v10, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v10, :cond_dc

    .line 205
    invoke-direct {v1, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v10

    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {v1, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    invoke-direct {v1, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v2, v10, v11, v14, v15}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_e0

    .line 207
    :cond_dc
    const/4 v15, 0x0

    invoke-virtual {v2, v15, v15, v15, v15}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 210
    :goto_e0
    iget-object v10, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v11, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v14, "rd_hdr_ancient_one"

    invoke-static {v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const v14, -0x4a5404

    invoke-static {v10, v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v10

    invoke-direct {v1, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->pad(Landroid/view/View;)Landroid/view/View;

    move-result-object v10

    .line 211
    const/4 v11, -0x1

    const/4 v14, -0x2

    invoke-static {v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    .line 210
    invoke-virtual {v3, v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->picker()Landroid/view/View;

    move-result-object v10

    invoke-static {v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v3, v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    iget-object v10, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-boolean v15, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v15, :cond_112

    const/high16 v15, 0x41700000    # 15.0f

    goto :goto_114

    :cond_112
    const/high16 v15, 0x41300000    # 11.0f

    :goto_114
    iget-boolean v13, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v13, :cond_11c

    const v13, -0x4d4936

    goto :goto_11f

    :cond_11c
    const v13, -0x6c6855

    :goto_11f
    const-string v12, ""

    invoke-static {v10, v12, v15, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    .line 217
    iget-boolean v10, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-nez v10, :cond_138

    .line 218
    iget-object v10, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    invoke-direct {v1, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->pad(Landroid/view/View;)Landroid/view/View;

    move-result-object v10

    invoke-static {v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v3, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    :cond_138
    invoke-static {v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 224
    iget-boolean v12, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v12, :cond_143

    const/high16 v12, 0x41d00000    # 26.0f

    goto :goto_145

    :cond_143
    const/high16 v12, 0x41900000    # 18.0f

    :goto_145
    invoke-direct {v1, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 225
    invoke-direct {v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v0

    iput v0, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 226
    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->expansionsHeader()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v3, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    invoke-direct {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->expansionRows(Landroid/widget/LinearLayout;)V

    .line 228
    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncAll()V

    .line 231
    invoke-direct {v1, v3, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->hide(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 232
    invoke-direct {v1, v3, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->hide(Landroid/widget/LinearLayout;Landroid/view/View;)V

    .line 233
    iget-object v0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 234
    iget-object v0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    const/4 v7, 0x4

    invoke-virtual {v0, v7}, Landroid/widget/Spinner;->setVisibility(I)V

    .line 235
    iget-object v0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    const/4 v15, 0x0

    invoke-static {v11, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    invoke-static {v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 241
    if-eqz v9, :cond_181

    .line 242
    invoke-static {v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 244
    :cond_181
    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 245
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

    iget-object v3, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->sky:Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

    .line 246
    iget-object v0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->sky:Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 250
    iget-boolean v3, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    const/4 v7, 0x1

    xor-int/2addr v3, v7

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 251
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    iget-boolean v3, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    const/high16 v8, 0x42200000    # 40.0f

    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz v3, :cond_213

    .line 256
    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->hero()Landroid/widget/FrameLayout;

    move-result-object v3

    const/high16 v7, 0x43d20000    # 420.0f

    invoke-direct {v1, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v7

    invoke-static {v7, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    const/4 v15, 0x0

    invoke-static {v15, v11, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    invoke-static {v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 260
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 261
    iget-object v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroCap:Landroid/widget/LinearLayout;

    iget-object v3, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    invoke-direct {v1, v4, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 263
    const/4 v15, 0x0

    invoke-virtual {v0, v15, v15, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 264
    invoke-static {v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 266
    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 267
    iget-object v3, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroCap:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    if-eqz v9, :cond_212

    .line 269
    nop

    .line 270
    invoke-direct {v1, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v0

    invoke-static {v11, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 271
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 272
    iget-object v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroCap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    :cond_212
    goto :goto_282

    .line 275
    :cond_213
    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->hero()Landroid/widget/FrameLayout;

    move-result-object v3

    .line 276
    iget-boolean v12, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v12, :cond_21e

    const/high16 v12, 0x435c0000    # 220.0f

    goto :goto_220

    :cond_21e
    const/high16 v12, 0x43160000    # 150.0f

    :goto_220
    invoke-direct {v1, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    .line 275
    invoke-static {v11, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v0, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    const/4 v15, 0x0

    invoke-static {v11, v15, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    iget-boolean v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v2, :cond_23e

    const/high16 v2, 0x43f00000    # 480.0f

    invoke-direct {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    goto :goto_23f

    :cond_23e
    const/4 v2, -0x1

    .line 278
    :goto_23f
    invoke-static {v2, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 281
    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 282
    invoke-direct {v1, v4, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    if-eqz v9, :cond_282

    .line 285
    iget-boolean v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v2, :cond_258

    const/high16 v2, 0x43b40000    # 360.0f

    invoke-direct {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    .line 286
    :cond_258
    iget-boolean v2, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v2, :cond_25d

    goto :goto_25f

    :cond_25d
    const/high16 v8, 0x42080000    # 34.0f

    :goto_25f
    invoke-direct {v1, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    .line 284
    invoke-static {v11, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 287
    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 288
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 289
    invoke-direct {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 290
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 291
    invoke-virtual {v0, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    :cond_282
    :goto_282
    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncPicker()Z

    .line 296
    iget-object v0, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$1;

    invoke-direct {v2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 306
    nop

    .line 307
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;

    move-object v2, v4

    move-object v3, v6

    move-object v4, v9

    invoke-direct/range {v0 .. v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v5, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 319
    return-void
.end method

.method private button(Landroid/widget/Button;Z)V
    .registers 8

    .line 896
    const v0, -0x6e7b27

    if-eqz p2, :cond_9

    const v1, -0x6e7b27

    goto :goto_c

    :cond_9
    const v1, -0xc0bdb3

    :goto_c
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 897
    if-eqz p2, :cond_23

    goto :goto_26

    :cond_23
    const v0, -0x161613

    :goto_26
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 898
    iget-boolean p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz p2, :cond_30

    const/high16 p2, 0x41800000    # 16.0f

    goto :goto_32

    :cond_30
    const/high16 p2, 0x41600000    # 14.0f

    :goto_32
    const/4 v0, 0x2

    invoke-virtual {p1, v0, p2}, Landroid/widget/Button;->setTextSize(IF)V

    .line 899
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 900
    invoke-virtual {p1, v4, v4, v4, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 901
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setMinWidth(I)V

    .line 902
    invoke-virtual {p1, v4}, Landroid/widget/Button;->setMinHeight(I)V

    .line 903
    return-void
.end method

.method private cell(Ljava/lang/String;I)Landroid/view/View;
    .registers 16

    .line 510
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 511
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 512
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 513
    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 515
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 516
    iget-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v4, :cond_33

    const/high16 v4, 0x42980000    # 76.0f

    goto :goto_35

    :cond_33
    const/high16 v4, 0x42800000    # 64.0f

    :goto_35
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    .line 517
    const v5, -0x4d4936

    const-string v6, "rd_ao_"

    const v7, -0x6c6855

    const/16 v8, 0x11

    if-nez p2, :cond_86

    .line 518
    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-boolean v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v10, :cond_4e

    const/high16 v10, 0x41d00000    # 26.0f

    goto :goto_50

    :cond_4e
    const/high16 v10, 0x41b00000    # 22.0f

    :goto_50
    const-string v11, "?"

    invoke-static {v9, v11, v10, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    .line 519
    iget-object v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 520
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 521
    const/4 v10, 0x0

    invoke-static {v10, v7, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    .line 522
    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {p0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v11

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v10, v11, v7, v12, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 523
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 524
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v9, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 525
    goto :goto_bf

    .line 526
    :cond_86
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v10, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v9, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 527
    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "_sm"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v1, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 528
    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->circle(Landroid/view/View;)V

    .line 529
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    :goto_bf
    new-instance v1, Landroid/view/View;

    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 532
    const-string v9, "ring"

    invoke-virtual {v1, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 533
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    invoke-static {v4, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 537
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    if-nez p2, :cond_e0

    move-object v2, p1

    goto :goto_fb

    .line 538
    :cond_e0
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_fb
    iget-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v4, :cond_102

    const/high16 v4, 0x41480000    # 12.5f

    goto :goto_104

    :cond_102
    const/high16 v4, 0x41300000    # 11.0f

    .line 537
    :goto_104
    invoke-static {v1, v2, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 539
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 540
    const-string v2, "label"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 541
    const/4 v2, -0x1

    const/4 v4, -0x2

    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 543
    iget-boolean v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v6, :cond_11c

    const/high16 v3, 0x41200000    # 10.0f

    :cond_11c
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 544
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 545
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v1, :cond_14d

    if-lez p2, :cond_14d

    .line 547
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->expansionOf(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static {v1, p1, v3, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 548
    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 549
    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 551
    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 552
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 555
    :cond_14d
    new-instance p1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$3;

    invoke-direct {p1, p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$3;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 561
    return-object v0
.end method

.method private cellParams()Landroid/view/ViewGroup$LayoutParams;
    .registers 6

    .line 440
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-nez v0, :cond_10

    .line 441
    const/high16 v0, 0x42b80000    # 92.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v0

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0

    .line 443
    :cond_10
    new-instance v0, Landroid/widget/GridLayout$LayoutParams;

    sget-object v1, Landroid/widget/GridLayout;->FILL:Landroid/widget/GridLayout$Alignment;

    .line 444
    const/high16 v2, -0x80000000

    invoke-static {v2, v1}, Landroid/widget/GridLayout;->spec(ILandroid/widget/GridLayout$Alignment;)Landroid/widget/GridLayout$Spec;

    move-result-object v1

    sget-object v3, Landroid/widget/GridLayout;->FILL:Landroid/widget/GridLayout$Alignment;

    .line 445
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v3, v4}, Landroid/widget/GridLayout;->spec(ILandroid/widget/GridLayout$Alignment;F)Landroid/widget/GridLayout$Spec;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V

    .line 446
    const/4 v1, 0x0

    iput v1, v0, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 447
    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/GridLayout$LayoutParams;->setMargins(IIII)V

    .line 448
    return-object v0
.end method

.method private childRowDp()I
    .registers 2

    .line 676
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v0, :cond_7

    const/16 v0, 0x28

    goto :goto_9

    :cond_7
    const/16 v0, 0x24

    :goto_9
    return v0
.end method

.method private collapse(Landroid/view/View;Z)V
    .registers 11

    .line 791
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->childRowDp()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v7

    .line 792
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 793
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_25

    .line 794
    iput v7, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 795
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 796
    if-eqz p2, :cond_1c

    goto :goto_1e

    :cond_1c
    const/16 v2, 0x8

    :goto_1e
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 797
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 798
    return-void

    .line 802
    :cond_25
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_36

    .line 803
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 805
    :cond_36
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3f

    iget v0, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_40

    :cond_3f
    const/4 v0, 0x0

    .line 806
    :goto_40
    if-eqz p2, :cond_44

    move v3, v7

    goto :goto_45

    :cond_44
    const/4 v3, 0x0

    :goto_45
    filled-new-array {v0, v3}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 807
    const-wide/16 v3, 0x118

    invoke-virtual {v0, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 808
    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3f4ccccd    # 0.8f

    const v5, 0x3e4ccccd    # 0.2f

    invoke-direct {v3, v5, v4, v5, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v0, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 809
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 810
    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 811
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;

    invoke-direct {v1, p0, v6, p1, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$8;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 819
    const/4 v1, 0x1

    new-array v3, v1, [Z

    aput-boolean v2, v3, v2

    .line 820
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$9;

    move-object v2, p0

    move-object v5, p1

    move v4, p2

    invoke-direct/range {v1 .. v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$9;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;[ZZLandroid/view/View;Landroid/view/ViewGroup$LayoutParams;I)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 836
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 837
    return-void
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 388
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 168
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private expansionOf(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 9

    .line 500
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->AO_EXPANSION:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const-string v4, ""

    if-ge v3, v1, :cond_26

    aget-object v5, v0, v3

    .line 501
    aget-object v6, v5, v2

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_23

    .line 502
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    const/4 v0, 0x1

    aget-object v0, v5, v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 503
    if-nez p1, :cond_21

    goto :goto_22

    :cond_21
    move-object v4, p1

    :goto_22
    return-object v4

    .line 500
    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 506
    :cond_26
    return-object v4
.end method

.method private expansionRows(Landroid/widget/LinearLayout;)V
    .registers 20

    .line 681
    move-object/from16 v0, p0

    .line 682
    iget-boolean v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_46

    .line 683
    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 684
    const/16 v7, 0x30

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 685
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 686
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 687
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 688
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 689
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 690
    invoke-static {v6, v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v1, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 691
    invoke-static {v6, v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 692
    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    move-object/from16 v10, p1

    invoke-virtual {v10, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4a

    .line 682
    :cond_46
    move-object/from16 v10, p1

    move-object v7, v10

    move-object v8, v7

    .line 695
    :goto_4a
    sget-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v9, v1

    const/4 v10, 0x0

    :goto_4e
    const/4 v11, 0x2

    if-ge v10, v9, :cond_17d

    aget-object v12, v1, v10

    .line 696
    iget-object v13, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v14, v12, v6

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/widget/CheckBox;

    .line 697
    aget-object v11, v12, v11

    if-eqz v11, :cond_63

    const/4 v11, 0x1

    goto :goto_64

    :cond_63
    const/4 v11, 0x0

    .line 698
    :goto_64
    const-string v14, "underThePyramidsBox"

    aget-object v15, v12, v6

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6f

    .line 699
    move-object v7, v8

    .line 702
    :cond_6f
    const-string v14, ""

    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 703
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 704
    invoke-virtual {v13, v6, v6, v6, v6}, Landroid/widget/CheckBox;->setPadding(IIII)V

    .line 705
    invoke-virtual {v13, v6}, Landroid/widget/CheckBox;->setMinWidth(I)V

    .line 706
    invoke-virtual {v13, v6}, Landroid/widget/CheckBox;->setMinHeight(I)V

    .line 707
    invoke-virtual {v13, v6}, Landroid/widget/CheckBox;->setMinimumWidth(I)V

    .line 708
    invoke-virtual {v13, v6}, Landroid/widget/CheckBox;->setMinimumHeight(I)V

    .line 709
    iget-object v14, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v15, "rd_checkbox"

    invoke-static {v14, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 710
    invoke-static {v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 712
    iget-object v14, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v14

    .line 713
    const/16 v16, 0x1

    const/high16 v5, 0x41800000    # 16.0f

    if-eqz v11, :cond_a4

    const/high16 v15, 0x42380000    # 46.0f

    goto :goto_a6

    :cond_a4
    const/high16 v15, 0x41800000    # 16.0f

    :goto_a6
    invoke-direct {v0, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v15

    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    invoke-virtual {v14, v15, v6, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 714
    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v15

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    invoke-static {v15, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v14, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 716
    aget-object v2, v12, v16

    const/high16 v15, 0x41200000    # 10.0f

    if-eqz v2, :cond_10a

    .line 717
    new-instance v2, Landroid/widget/ImageView;

    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 718
    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    aget-object v3, v12, v16

    invoke-static {v5, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 719
    const-string v3, "rd_elder_sign"

    aget-object v5, v12, v16

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f3

    .line 724
    new-instance v3, Landroid/graphics/ColorMatrixColorFilter;

    const/16 v5, 0x14

    new-array v5, v5, [F

    fill-array-data v5, :array_1ce

    invoke-direct {v3, v5}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 730
    :cond_f3
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    invoke-static {v5, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 731
    invoke-direct {v0, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 732
    invoke-virtual {v14, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    :cond_10a
    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->labels:Ljava/util/Map;

    aget-object v5, v12, v6

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 736
    if-eqz v11, :cond_11d

    const/high16 v5, 0x41600000    # 14.0f

    goto :goto_126

    :cond_11d
    iget-boolean v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v5, :cond_124

    const/high16 v5, 0x41800000    # 16.0f

    goto :goto_126

    :cond_124
    const/high16 v5, 0x41700000    # 15.0f

    :goto_126
    if-eqz v11, :cond_12f

    const v17, -0x4d4936

    const v15, -0x4d4936

    goto :goto_135

    :cond_12f
    const v17, -0x161613

    const v15, -0x161613

    .line 735
    :goto_135
    invoke-static {v2, v3, v5, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 737
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v6, v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 738
    const/high16 v15, 0x41200000    # 10.0f

    invoke-direct {v0, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v15

    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 739
    invoke-virtual {v14, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$6;

    invoke-direct {v2, v0, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$6;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/CheckBox;)V

    invoke-virtual {v14, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 750
    nop

    .line 751
    if-eqz v11, :cond_15b

    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->childRowDp()I

    move-result v2

    int-to-float v15, v2

    goto :goto_164

    :cond_15b
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v2, :cond_162

    const/high16 v15, 0x42380000    # 46.0f

    goto :goto_164

    :cond_162
    const/high16 v15, 0x42280000    # 42.0f

    :goto_164
    invoke-direct {v0, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    .line 750
    const/4 v5, -0x1

    invoke-static {v5, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v7, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 752
    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    aget-object v11, v12, v6

    invoke-interface {v2, v11, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    add-int/lit8 v10, v10, 0x1

    const/4 v2, -0x1

    const/4 v5, 0x1

    goto/16 :goto_4e

    .line 755
    :cond_17d
    sget-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_181
    if-ge v3, v2, :cond_1cc

    aget-object v4, v1, v3

    .line 756
    aget-object v5, v4, v11

    if-eqz v5, :cond_1b7

    .line 757
    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v7, v4, v11

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    invoke-virtual {v5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    .line 758
    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rows:Ljava/util/Map;

    aget-object v8, v4, v6

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    if-eqz v5, :cond_1a5

    const/4 v8, 0x0

    goto :goto_1a7

    :cond_1a5
    const/16 v8, 0x8

    :goto_1a7
    invoke-virtual {v7, v8}, Landroid/view/View;->setVisibility(I)V

    .line 761
    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v8, v4, v6

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckBox;

    invoke-virtual {v7, v5}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 763
    :cond_1b7
    aget-object v4, v4, v6

    .line 764
    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    new-instance v7, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$7;

    invoke-direct {v7, v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$7;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 755
    add-int/lit8 v3, v3, 0x1

    goto :goto_181

    .line 778
    :cond_1cc
    return-void

    nop

    :array_1ce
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

    .line 581
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 582
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 583
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v4, "rd_hdr_expansions"

    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v4, -0x4a5404

    invoke-static {v1, v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 584
    const/4 v2, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 583
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 586
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v6, "rd_all"

    invoke-static {v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41400000    # 12.0f

    const v7, -0x6c6855

    invoke-static {v1, v5, v6, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 587
    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 589
    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 590
    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 592
    new-instance v1, Landroid/widget/Switch;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v5}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    .line 593
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setShowText(Z)V

    .line 594
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setSplitTrack(Z)V

    .line 595
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/widget/Switch;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 596
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 597
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setThumbTextPadding(I)V

    .line 601
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/widget/Switch;->setSwitchMinWidth(I)V

    .line 602
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    .line 603
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    const v10, 0x1f9184d9

    const v11, -0x6e7b27

    invoke-static {v10, v11, v6, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v9

    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v12

    invoke-static {v6, v9, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 604
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v8

    const v9, -0xc0bdb3

    invoke-static {v3, v9, v4, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v8

    invoke-static {v4, v5, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 602
    invoke-static {v6, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->states(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 605
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    .line 606
    invoke-static {v11, v3, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v8

    invoke-static {v4, v6, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 607
    invoke-static {v7, v3, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-static {v3, v6, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 605
    invoke-static {v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->states(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 608
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;

    invoke-direct {v3, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {v1, v3}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 630
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$5;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$5;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 639
    return-object v0
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 172
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 173
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private hero()Landroid/widget/FrameLayout;
    .registers 8

    .line 324
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 325
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroArt()Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    move-result-object v1

    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 326
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroArt()Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    move-result-object v1

    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 327
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 328
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 332
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    const/4 v3, 0x3

    const v4, -0x73e9e7da

    if-eqz v2, :cond_4e

    .line 333
    const v2, 0x1f161826

    const v5, -0x8e9e7da

    filled-new-array {v2, v4, v5}, [I

    move-result-object v2

    new-array v3, v3, [F

    fill-array-data v3, :array_176

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_61

    .line 335
    :cond_4e
    const v2, 0x26161826

    const v5, -0x26e9e7da

    filled-new-array {v2, v4, v5}, [I

    move-result-object v2

    new-array v3, v3, [F

    fill-array-data v3, :array_180

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 332
    :goto_61
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 337
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v1, :cond_84

    .line 339
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 340
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->hFade()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 341
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    :cond_84
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 345
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 347
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 348
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 349
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 350
    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    invoke-static {v6, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v6, "app_name"

    invoke-static {v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, -0x4a5404

    invoke-static {v4, v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 353
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 354
    const/4 v2, -0x2

    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 356
    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 357
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v5, "rd_new_game"

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 362
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v5, :cond_fe

    const/high16 v5, 0x42380000    # 46.0f

    goto :goto_107

    :cond_fe
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v5, :cond_105

    const/high16 v5, 0x42180000    # 38.0f

    goto :goto_107

    :cond_105
    const/high16 v5, 0x41f00000    # 30.0f

    .line 361
    :goto_107
    const v6, -0x161613

    invoke-static {v3, v4, v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 363
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 364
    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 366
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 367
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 370
    iget-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v4, :cond_12e

    const/4 v4, -0x1

    goto :goto_12f

    :cond_12e
    const/4 v4, -0x2

    :goto_12f
    const v5, 0x800053

    invoke-direct {v3, v4, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 372
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    const/high16 v4, 0x42000000    # 32.0f

    if-eqz v2, :cond_13e

    const/high16 v2, 0x42000000    # 32.0f

    goto :goto_147

    :cond_13e
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v2, :cond_145

    const/high16 v2, 0x41c00000    # 24.0f

    goto :goto_147

    :cond_145
    const/high16 v2, 0x41800000    # 16.0f

    :goto_147
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 373
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v2, :cond_156

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    goto :goto_157

    :cond_156
    const/4 v2, 0x0

    :goto_157
    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 374
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v2, :cond_160

    const/high16 v2, 0x41e00000    # 28.0f

    goto :goto_169

    :cond_160
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    if-eqz v2, :cond_167

    const/high16 v2, 0x41600000    # 14.0f

    goto :goto_169

    :cond_167
    const/high16 v2, 0x41000000    # 8.0f

    :goto_169
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 375
    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 376
    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroCap:Landroid/widget/LinearLayout;

    .line 377
    return-object v0

    nop

    :array_176
    .array-data 4
        0x0
        0x3ef5c28f    # 0.48f
        0x3f47ae14    # 0.78f
    .end array-data

    :array_180
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private heroArt()Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;
    .registers 4

    .line 381
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v2, 0x3eb33333    # 0.35f

    invoke-direct {v0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 382
    const v1, 0x3f266666    # 0.65f

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 383
    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 384
    return-object v0
.end method

.method private hide(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 5

    .line 913
    invoke-static {p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 914
    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 915
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 916
    return-void
.end method

.method private mark(Landroid/view/View;Z)V
    .registers 7

    .line 565
    const/4 v0, 0x0

    if-eqz p2, :cond_12

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    const v2, 0x1f9184d9

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    goto :goto_13

    :cond_12
    move-object v1, v0

    :goto_13
    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 566
    const-string v1, "ring"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    .line 567
    if-eqz v1, :cond_27

    .line 568
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v2, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->selectionRing(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 570
    :cond_27
    const-string v1, "label"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 571
    if-eqz p1, :cond_40

    .line 572
    if-eqz p2, :cond_37

    const v1, -0x161613

    goto :goto_3a

    :cond_37
    const v1, -0x4d4936

    :goto_3a
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 573
    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 575
    :cond_40
    return-void
.end method

.method private pad(Landroid/view/View;)Landroid/view/View;
    .registers 6

    .line 908
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 909
    return-object p1
.end method

.method private picker()Landroid/view/View;
    .registers 6

    .line 421
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->tablet:Z

    const/high16 v1, 0x40800000    # 4.0f

    if-eqz v0, :cond_31

    .line 422
    new-instance v0, Landroid/widget/GridLayout;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    .line 423
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v2, :cond_13

    const/4 v2, 0x6

    goto :goto_14

    :cond_13
    const/4 v2, 0x7

    :goto_14
    invoke-virtual {v0, v2}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 424
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    invoke-virtual {v0, v3, v4, v2, v1}, Landroid/widget/GridLayout;->setPadding(IIII)V

    .line 425
    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    .line 426
    return-object v0

    .line 428
    :cond_31
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 429
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 430
    invoke-virtual {v0, v2}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 431
    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->dp(F)I

    move-result v1

    invoke-virtual {v0, v3, v4, v2, v1}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 432
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    .line 433
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    return-object v0
.end method

.method private pop(Landroid/view/View;Z)V
    .registers 5

    .line 781
    if-eqz p2, :cond_33

    iget-boolean p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    if-eqz p2, :cond_7

    goto :goto_33

    .line 784
    :cond_7
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 785
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 786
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

    .line 787
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 788
    return-void

    .line 782
    :cond_33
    :goto_33
    return-void
.end method

.method private static recreatePending(Landroid/app/Activity;)Z
    .registers 5

    .line 155
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 156
    const/4 v1, 0x0

    if-eqz v0, :cond_25

    .line 157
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

    .line 156
    :goto_26
    return v1
.end method

.method public static resume(Landroid/app/Activity;)V
    .registers 3

    .line 136
    sget-boolean v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->endPending:Z

    if-eqz v0, :cond_36

    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->recreatePending(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_36

    .line 139
    :cond_b
    const/4 v0, 0x0

    sput-boolean v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->endPending:Z

    .line 140
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->current:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_14

    const/4 v0, 0x0

    goto :goto_1c

    :cond_14
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    .line 141
    :goto_1c
    if-eqz v0, :cond_35

    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    if-eq v1, p0, :cond_23

    goto :goto_35

    .line 144
    :cond_23
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->open(Landroid/view/ViewGroup;)V

    .line 145
    iget-object p0, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->sky:Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeIn()V

    .line 146
    return-void

    .line 142
    :cond_35
    :goto_35
    return-void

    .line 137
    :cond_36
    :goto_36
    return-void
.end method

.method private setHero(Ljava/lang/String;)V
    .registers 5

    .line 394
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 395
    return-void

    .line 397
    :cond_9
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rd_ao_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 398
    if-nez v0, :cond_29

    .line 400
    return-void

    .line 402
    :cond_29
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    if-nez v1, :cond_2f

    const/4 v1, 0x1

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    .line 403
    :goto_30
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroKey:Ljava/lang/String;

    .line 404
    const p1, 0x3f266666    # 0.65f

    if-nez v1, :cond_6b

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->reduced:Z

    if-eqz v1, :cond_3c

    goto :goto_6b

    .line 409
    :cond_3c
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 410
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iput-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 411
    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    .line 412
    invoke-virtual {v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 413
    invoke-virtual {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x258

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 414
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroBack:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 415
    return-void

    .line 405
    :cond_6b
    :goto_6b
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 406
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->heroFront:Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    invoke-virtual {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 407
    return-void
.end method

.method private static sized(Landroid/graphics/drawable/GradientDrawable;II)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 663
    invoke-virtual {p0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 664
    return-object p0
.end method

.method private startGame(Landroid/view/View;)V
    .registers 4

    .line 871
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 872
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;

    invoke-direct {v1, p0, p1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$11;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Landroid/view/ViewGroup;)V

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->close(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V

    .line 893
    return-void
.end method

.method private static states(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;
    .registers 4

    .line 668
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 669
    const v1, 0x10100a0

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 670
    const/4 p0, 0x0

    new-array p0, p0, [I

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 671
    return-object v0
.end method

.method private syncAll()V
    .registers 8

    .line 644
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    if-eqz v0, :cond_43

    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    if-eqz v0, :cond_9

    goto :goto_43

    .line 647
    :cond_9
    nop

    .line 648
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->EXPANSIONS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_f
    const/4 v4, 0x1

    if-ge v3, v1, :cond_2f

    aget-object v5, v0, v3

    .line 649
    const/4 v6, 0x2

    aget-object v6, v5, v6

    if-nez v6, :cond_2c

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->boxes:Ljava/util/Map;

    aget-object v5, v5, v2

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    invoke-virtual {v5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    if-nez v5, :cond_2c

    .line 650
    nop

    .line 651
    const/4 v0, 0x0

    goto :goto_30

    .line 648
    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2f
    const/4 v0, 0x1

    .line 654
    :goto_30
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1}, Landroid/widget/Switch;->isChecked()Z

    move-result v1

    if-ne v0, v1, :cond_39

    .line 655
    return-void

    .line 657
    :cond_39
    iput-boolean v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    .line 658
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->all:Landroid/widget/Switch;

    invoke-virtual {v1, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 659
    iput-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->syncing:Z

    .line 660
    return-void

    .line 645
    :cond_43
    :goto_43
    return-void
.end method

.method private syncPicker()Z
    .registers 11

    .line 457
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    .line 458
    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 459
    return v1

    .line 461
    :cond_a
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    .line 464
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->lastAdapter:Landroid/widget/SpinnerAdapter;

    const/4 v4, 0x1

    if-ne v0, v3, :cond_17

    const/4 v3, 0x1

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    .line 465
    :goto_18
    if-eqz v3, :cond_1f

    iget v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    if-ne v2, v5, :cond_1f

    .line 466
    return v1

    .line 468
    :cond_1f
    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->lastAdapter:Landroid/widget/SpinnerAdapter;

    .line 469
    iput v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->lastSelection:I

    .line 471
    invoke-interface {v0}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result v5

    .line 472
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 473
    const/4 v7, 0x0

    :goto_2d
    if-ge v7, v5, :cond_3d

    .line 474
    invoke-interface {v0, v7}, Landroid/widget/SpinnerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 473
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 477
    :cond_3d
    if-nez v3, :cond_5d

    .line 478
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 479
    const/4 v0, 0x0

    :goto_45
    if-ge v0, v5, :cond_5d

    .line 480
    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {p0, v8, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->cell(Ljava/lang/String;I)Landroid/view/View;

    move-result-object v8

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->cellParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    .line 483
    :cond_5d
    const/4 v0, 0x0

    :goto_5e
    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-ge v0, v7, :cond_77

    .line 484
    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->aoRow:Landroid/view/ViewGroup;

    invoke-virtual {v7, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-ne v0, v2, :cond_70

    const/4 v8, 0x1

    goto :goto_71

    :cond_70
    const/4 v8, 0x0

    :goto_71
    invoke-direct {p0, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->mark(Landroid/view/View;Z)V

    .line 483
    add-int/lit8 v0, v0, 0x1

    goto :goto_5e

    .line 486
    :cond_77
    if-ltz v2, :cond_db

    if-ge v2, v5, :cond_db

    .line 487
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 489
    if-nez v2, :cond_86

    const-string v1, "Azathoth"

    goto :goto_87

    :cond_86
    move-object v1, v0

    :goto_87
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->setHero(Ljava/lang/String;)V

    .line 490
    if-nez v2, :cond_95

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    const-string v5, "rd_ao_random_sub"

    invoke-static {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_99

    :cond_95
    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->expansionOf(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 492
    :goto_99
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->subline:Landroid/widget/TextView;

    iget-boolean v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->rail:Z

    if-eqz v6, :cond_d7

    .line 493
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v2, :cond_a7

    goto :goto_c4

    :cond_a7
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->a:Landroid/app/Activity;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "rd_ao_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_c4
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u00b7  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_d8

    .line 494
    :cond_d7
    nop

    .line 492
    :goto_d8
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 496
    :cond_db
    xor-int/lit8 v0, v3, 0x1

    return v0
.end method
