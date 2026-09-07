.class public final Lreynier/eldritchcompanion/GUI/fx/MainFx;
.super Ljava/lang/Object;
.source "MainFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lreynier/eldritchcompanion/GUI/fx/MainFx$T;
    }
.end annotation


# static fields
.field private static final AO:Ljava/lang/String; = "@ao"

.field private static final BUTTON:Ljava/lang/String; = "@button"

.field private static final DREAM_QUEST:Ljava/lang/String; = "@dreamq"

.field private static final EXPEDITION:Ljava/lang/String; = "@expedition"

.field private static final GAP_DP:I = 0x8

.field private static final HEADER_DP:I = 0x84

.field private static final MYSTIC:Ljava/lang/String; = "@mystic"

.field private static final RADIUS_DP:I = 0xa

.field private static final STATIONS:Ljava/lang/String; = "@stations"

.field private static final TILES:[Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lreynier/eldritchcompanion/GUI/fx/MainFx;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final a:Landroid/app/Activity;

.field private discardCount:Landroid/widget/TextView;

.field private discardRow:Landroid/view/View;

.field private grid:Landroid/widget/LinearLayout;

.field private lastDiscard:I

.field private final reduced:Z

.field private final shown:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lreynier/eldritchcompanion/GUI/fx/MainFx$T;",
            ">;"
        }
    .end annotation
.end field

.field private final tiles:Ljava/util/List;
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
    .registers 10

    .line 82
    const/16 v0, 0x14

    new-array v0, v0, [Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    .line 83
    const-string v1, "americasButton"

    const-string v2, "rd_deck_americas"

    const-string v3, "@stations"

    const-string v4, "americas"

    const v5, -0xc22396

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 84
    const-string v1, "europeButton"

    const-string v2, "rd_deck_europe"

    const-string v4, "europe"

    const/16 v5, -0x5bb9

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 85
    const-string v1, "asiaButton"

    const-string v2, "rd_deck_asia"

    const-string v4, "asia"

    const v5, -0x3f8201

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 86
    const-string v1, "antWestButton"

    const-string v2, "rd_deck_ant_west"

    const-string v4, "mountain"

    const v5, -0x2b4c29

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 87
    const-string v1, "antEastButton"

    const-string v2, "rd_deck_ant_east"

    const-string v4, "outpost"

    const v5, -0x2b4cd2

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 88
    const-string v1, "africaButton"

    const-string v2, "rd_deck_africa"

    const-string v4, "africa"

    const v5, -0x2665c6

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 89
    const-string v1, "egyptButton"

    const-string v2, "rd_deck_egypt"

    const-string v4, "egypt"

    const v5, -0xfa9b2

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 90
    const-string v1, "dreamlandsButton"

    const-string v2, "rd_deck_dreamlands"

    const-string v4, "dreamlands"

    const v5, -0x4323b3

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 91
    const-string v1, "generalButton"

    const-string v2, "rd_deck_general"

    const-string v4, "general"

    const/high16 v5, -0x1000000

    invoke-static {v1, v2, v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 92
    const v2, -0x161613

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->title(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v3, 0xb3

    invoke-virtual {v1, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->wash(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v3, 0x8

    aput-object v1, v0, v3

    .line 93
    const-string v1, "gateButton"

    const-string v3, "@button"

    const-string v5, "rd_deck_other_world"

    const-string v6, "gate"

    const v7, -0xb21c3f

    invoke-static {v1, v3, v5, v6, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 94
    invoke-virtual {v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->span()Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0x58

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v5, 0x3ed70a3d    # 0.42f

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v5, 0x3f666666    # 0.9f

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->token()Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0x9

    aput-object v1, v0, v5

    .line 95
    const-string v1, "expeditionButton"

    const-string v5, "@expedition"

    const-string v6, "rd_deck_expedition"

    const-string v7, "expedition"

    const v8, -0x1c3ea6

    invoke-static {v1, v5, v6, v7, v8}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 96
    const/high16 v5, 0x3f000000    # 0.5f

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/high16 v6, 0x3f400000    # 0.75f

    invoke-virtual {v1, v6}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->pencil()Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v6, 0xa

    aput-object v1, v0, v6

    .line 97
    const-string v1, "researchButton"

    const-string v6, "@ao"

    const-string v7, "research"

    invoke-static {v1, v3, v6, v7, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v2, 0x3e99999a    # 0.3f

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v6, 0xb

    aput-object v1, v0, v6

    .line 98
    const-string v1, "antResearchButton"

    const/4 v6, 0x0

    const-string v7, "ant_research"

    const v8, -0x1f75b6

    invoke-static {v1, v3, v6, v7, v8}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 99
    const-string v1, "mysticRuinsButton"

    const-string v2, "rd_deck_mystic"

    const-string v7, "@mystic"

    const-string v8, "mystic_ruins"

    const v9, -0xb07201

    invoke-static {v1, v2, v7, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v2, 0x3e3851ec    # 0.18f

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 100
    const-string v1, "dreamQuestButton"

    const-string v2, "rd_deck_dreamq"

    const-string v7, "@dreamq"

    const-string v8, "dream_quest"

    const v9, -0xf8530

    invoke-static {v1, v2, v7, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 101
    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0xe

    aput-object v1, v0, v5

    .line 102
    const-string v1, "special1Button"

    const v5, -0x802f3a

    invoke-static {v1, v3, v6, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0x4c

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v7, 0xf

    aput-object v1, v0, v7

    .line 103
    const-string v1, "special2Button"

    const v7, -0xb02e73

    invoke-static {v1, v3, v6, v4, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v7, 0x10

    aput-object v1, v0, v7

    .line 104
    const-string v1, "special3Button"

    const v7, -0xca3b81

    invoke-static {v1, v3, v6, v4, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v4, 0x11

    aput-object v1, v0, v4

    .line 105
    const-string v1, "disasterButton"

    const-string v4, "disaster"

    const v7, -0x4cede5

    invoke-static {v1, v3, v6, v4, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 106
    const v4, -0x1fd7d1

    invoke-virtual {v1, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->title(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v4, 0x3ecccccd    # 0.4f

    invoke-virtual {v1, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v4, 0x12

    aput-object v1, v0, v4

    .line 107
    const-string v1, "devastationButton"

    const-string v4, "devastation"

    const v7, -0x3685b6

    invoke-static {v1, v3, v6, v4, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 108
    const v3, -0x175789

    invoke-virtual {v1, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->title(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v3, 0x3eb33333    # 0.35f

    invoke-virtual {v1, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sput-object v0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->TILES:[Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    .line 82
    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    .line 127
    const/4 v0, -0x1

    iput v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->lastDiscard:I

    .line 149
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    .line 150
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->reduced:Z

    .line 151
    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/MainFx;)Landroid/app/Activity;
    .registers 1

    .line 34
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/MainFx;)V
    .registers 1

    .line 34
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->endGame()V

    return-void
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/MainFx;)Landroid/widget/TextView;
    .registers 1

    .line 34
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    return-object p0
.end method

.method private addRow(Landroid/view/View;III)V
    .registers 6

    .line 367
    invoke-direct {p0, p2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->row(I)Landroid/widget/LinearLayout;

    move-result-object p2

    .line 368
    const/4 v0, -0x1

    invoke-static {p3, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    .line 369
    iput p4, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 370
    invoke-virtual {p2, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 130
    const-string v0, "eldritch.fx"

    const-string v1, "MainFx.attach"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/MainFx;

    invoke-direct {v0, p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;-><init>(Landroid/app/Activity;)V

    .line 132
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lreynier/eldritchcompanion/GUI/fx/MainFx;->current:Ljava/lang/ref/WeakReference;

    .line 133
    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->build()V

    .line 134
    sget-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    if-eqz v0, :cond_29

    .line 135
    const/4 v0, 0x0

    sput-boolean v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 136
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lreynier/eldritchcompanion/GUI/fx/IrisView;->open(Landroid/view/ViewGroup;)V

    .line 138
    :cond_29
    return-void
.end method

.method private build()V
    .registers 12

    .line 165
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 166
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 168
    :cond_11
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 169
    const-string v1, "mainScrollView"

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 170
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 171
    const-string v4, "zLangEn"

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 172
    if-nez v4, :cond_35

    const/4 v4, 0x0

    goto :goto_3b

    :cond_35
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 176
    :goto_3b
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 177
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 178
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    :goto_4c
    if-ltz v6, :cond_5f

    .line 179
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 180
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 181
    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v8, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 178
    add-int/lit8 v6, v6, -0x1

    goto :goto_4c

    .line 184
    :cond_5f
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    .line 185
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 187
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 188
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-static {v9, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    invoke-static {v9, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setClipChildren(Z)V

    .line 193
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    const/high16 v10, 0x41400000    # 12.0f

    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v10

    invoke-virtual {v1, v5, v6, v8, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 194
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 196
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 197
    if-eqz v4, :cond_ac

    .line 198
    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 200
    :cond_ac
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 201
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->header()Landroid/widget/FrameLayout;

    move-result-object v6

    const/high16 v7, 0x43040000    # 132.0f

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    invoke-static {v9, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v9, v2, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    if-eqz v4, :cond_10f

    .line 208
    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    invoke-static {v9, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 209
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 210
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 211
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 212
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 213
    invoke-virtual {v5, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    nop

    .line 216
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/MainFx$1;

    invoke-direct {v1, p0, v4, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 224
    :cond_10f
    return-void
.end method

.method private buildGrid()V
    .registers 10

    .line 322
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 323
    nop

    .line 324
    sget-object v1, Lreynier/eldritchcompanion/GUI/fx/MainFx;->TILES:[Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    if-ge v4, v2, :cond_60

    aget-object v6, v1, v4

    .line 325
    iget-object v7, v6, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->id:Ljava/lang/String;

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/Button;

    .line 326
    if-eqz v7, :cond_5d

    invoke-virtual {v7}, Landroid/widget/Button;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_21

    .line 327
    goto :goto_5d

    .line 329
    :cond_21
    invoke-direct {p0, v6, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->tile(Lreynier/eldritchcompanion/GUI/fx/MainFx$T;Landroid/widget/Button;)Landroid/view/View;

    move-result-object v7

    .line 330
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    iget-object v8, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    iget-boolean v8, v6, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->span:Z

    if-eqz v8, :cond_44

    .line 333
    invoke-direct {p0, v0, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->flush(Ljava/util/List;I)V

    .line 334
    nop

    .line 335
    iget v5, v6, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->height:I

    int-to-float v5, v5

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {p0, v7, v5, v6, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->addRow(Landroid/view/View;III)V

    const/4 v5, 0x0

    goto :goto_5d

    .line 337
    :cond_44
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 338
    iget v6, v6, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->height:I

    int-to-float v6, v6

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 339
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_5d

    .line 340
    invoke-direct {p0, v0, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->flush(Ljava/util/List;I)V

    .line 341
    const/4 v5, 0x0

    .line 324
    :cond_5d
    :goto_5d
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 345
    :cond_60
    invoke-direct {p0, v0, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->flush(Ljava/util/List;I)V

    .line 346
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardRow()Landroid/view/View;

    move-result-object v1

    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->rowParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    return-void
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 297
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lreynier/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 12

    .line 78
    new-instance v6, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v6
.end method

.method private dealIn()V
    .registers 8

    .line 391
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->reduced:Z

    if-eqz v0, :cond_5

    .line 392
    return-void

    .line 394
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 395
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 396
    const/4 v1, 0x0

    :goto_12
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_71

    .line 397
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 398
    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v3

    .line 399
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 400
    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 401
    const v5, 0x3f75c28f    # 0.96f

    invoke-virtual {v2, v5}, Landroid/view/View;->setScaleX(F)V

    .line 402
    invoke-virtual {v2, v5}, Landroid/view/View;->setScaleY(F)V

    .line 403
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    mul-int/lit8 v4, v1, 0x2d

    int-to-long v4, v4

    .line 404
    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v4, 0x17c

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v4, Landroid/view/animation/PathInterpolator;

    const v5, 0x3f4ccccd    # 0.8f

    const v6, 0x3e4ccccd    # 0.2f

    invoke-direct {v4, v6, v5, v6, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 405
    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 406
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 396
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 408
    :cond_71
    return-void
.end method

.method private discard()V
    .registers 5

    .line 632
    sget-object v0, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    const-string v1, "DISCARD"

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/Decks;->getDeck(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 633
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 634
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v0, :cond_1f

    const v3, 0x3ee66666    # 0.45f

    goto :goto_21

    :cond_1f
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_21
    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 635
    iget v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->lastDiscard:I

    if-ltz v1, :cond_2c

    if-le v0, v1, :cond_2c

    const/4 v1, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    .line 636
    :goto_2d
    iput v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->lastDiscard:I

    .line 637
    if-eqz v1, :cond_75

    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->reduced:Z

    if-nez v0, :cond_75

    .line 638
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    const v1, -0x4a5404

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 639
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 640
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleY(F)V

    .line 641
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/MainFx$6;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx$6;-><init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;)V

    .line 642
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 647
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 648
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->ring(Landroid/view/View;F)V

    .line 650
    :cond_75
    return-void
.end method

.method private discardRow()Landroid/view/View;
    .registers 11

    .line 593
    const-string v0, "discardButton"

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 594
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 595
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 596
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 597
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    const v5, -0xc0bdb3

    invoke-static {v2, v5, v2, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 598
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v2, v4, v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 599
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 601
    new-instance v2, Landroid/widget/ImageView;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 602
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v5, "rd_ic_trash"

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 603
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    invoke-static {v5, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "  \u00b7"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41500000    # 13.0f

    const v7, -0x6c6855

    invoke-static {v2, v4, v5, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 606
    const/4 v4, -0x2

    invoke-static {v4, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 608
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 609
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v8, "0"

    invoke-static {v2, v8, v5, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    .line 612
    invoke-static {v4, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 614
    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 615
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-virtual {v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/MainFx$5;

    invoke-direct {v3, p0, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx$5;-><init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V

    const/16 v0, 0xaa

    invoke-static {v1, v2, v0, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 623
    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    .line 624
    return-object v1
.end method

.method private dp(F)I
    .registers 3

    .line 154
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private dress(Landroid/view/View;Lreynier/eldritchcompanion/GUI/fx/MainFx$T;)V
    .registers 6

    .line 536
    iget-object v0, p2, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->id:Ljava/lang/String;

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 537
    iget-object v1, p2, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->title:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->label(Ljava/lang/String;Landroid/widget/Button;)Ljava/lang/CharSequence;

    move-result-object v1

    const-string v2, "title"

    invoke-direct {p0, p1, v2, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 538
    iget-object v1, p2, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->sub:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->label(Ljava/lang/String;Landroid/widget/Button;)Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "sub"

    invoke-direct {p0, p1, v1, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 540
    iget-object p2, p2, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->title:Ljava/lang/String;

    const-string v0, "@expedition"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_31

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->expeditionEmpty()Z

    move-result p2

    if-eqz p2, :cond_31

    const/4 p2, 0x1

    goto :goto_32

    :cond_31
    const/4 p2, 0x0

    .line 541
    :goto_32
    if-eqz p2, :cond_38

    const v1, 0x3ee66666    # 0.45f

    goto :goto_3a

    :cond_38
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_3a
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 542
    const-string v1, "tag"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_46

    goto :goto_48

    :cond_46
    const/16 v0, 0x8

    :goto_48
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 543
    return-void
.end method

.method private endGame()V
    .registers 6

    .line 291
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-direct {v0, v1, v2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    .line 292
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v1

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v3, "menu"

    const-string v4, "menu_eldritch_companion"

    invoke-static {v2, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 293
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v2, "id"

    const-string v3, "action_end_game"

    invoke-static {v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 294
    return-void
.end method

.method private endGameButton()Landroid/widget/TextView;
    .registers 5

    .line 268
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v1, "main_menu_end_game"

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x161613

    invoke-static {v0, v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 269
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 270
    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 271
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/MainFx$2;

    invoke-direct {v2, p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx$2;-><init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;)V

    const/16 v3, 0xaa

    invoke-static {v0, v1, v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 282
    return-object v0
.end method

.method private expeditionEmpty()Z
    .registers 5

    .line 552
    sget-object v0, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    invoke-virtual {v0}, Lreynier/eldritchcompanion/Decks;->getExpeditionLocation()Ljava/lang/String;

    move-result-object v0

    .line 553
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v2, "string"

    const-string v3, "label_empty"

    invoke-static {v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 554
    const-string v2, "EMPTY"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    if-eqz v1, :cond_27

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_29

    :cond_27
    const/4 v0, 0x0

    goto :goto_2a

    :cond_29
    :goto_29
    const/4 v0, 0x1

    :goto_2a
    return v0
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 158
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 159
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private flush(Ljava/util/List;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;I)V"
        }
    .end annotation

    .line 351
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 352
    return-void

    .line 354
    :cond_7
    invoke-direct {p0, p2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->row(I)Landroid/widget/LinearLayout;

    move-result-object p2

    .line 355
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-ge v1, v2, :cond_32

    .line 356
    const/4 v2, -0x1

    invoke-static {v0, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 357
    if-nez v1, :cond_1e

    const/4 v3, 0x0

    goto :goto_24

    :cond_1e
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    :goto_24
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 358
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {p2, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 360
    :cond_32
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_47

    .line 361
    new-instance v1, Landroid/view/View;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    :cond_47
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 364
    return-void
.end method

.method private header()Landroid/widget/FrameLayout;
    .registers 11

    .line 227
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 228
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const v3, 0x3e99999a    # 0.3f

    invoke-direct {v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 229
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rd_ao_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lreynier/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v5}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 230
    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 231
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 232
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->band(Landroid/content/Context;)Lreynier/eldritchcompanion/GUI/fx/SkyView;

    move-result-object v1

    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 236
    const/4 v2, 0x3

    new-array v3, v2, [I

    fill-array-data v3, :array_11a

    new-array v2, v2, [F

    fill-array-data v2, :array_124

    invoke-static {v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 238
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 241
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 242
    const/16 v3, 0x50

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 244
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 245
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 246
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v7, "rd_hdr_ancient_one"

    invoke-static {v6, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const v8, -0x6e7b27

    invoke-static {v6, v7, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v6

    .line 247
    const/4 v7, -0x2

    invoke-static {v7, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 246
    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v8, Lreynier/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v8}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v8, 0x41f00000    # 30.0f

    const v9, -0x161613

    invoke-static {v6, v4, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 249
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 250
    const/4 v6, -0x1

    invoke-static {v6, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 252
    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 253
    invoke-virtual {v5, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v7, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->endGameButton()Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x42000000    # 32.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    invoke-static {v7, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v6, v7, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 260
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 261
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 262
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 263
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    return-object v0

    :array_11a
    .array-data 4
        0xd161826
        -0x66e9e7da
        -0xe9e7da
    .end array-data

    :array_124
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private label(Ljava/lang/String;Landroid/widget/Button;)Ljava/lang/CharSequence;
    .registers 5

    .line 565
    if-nez p1, :cond_4

    .line 566
    const/4 p1, 0x0

    return-object p1

    .line 568
    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x40

    if-eq v0, v1, :cond_14

    .line 569
    iget-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {p2, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 571
    :cond_14
    const-string v0, "@stations"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 573
    invoke-virtual {p2}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Fx;->stations(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 575
    :cond_29
    const-string v0, "@button"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 576
    invoke-virtual {p2}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 578
    :cond_36
    const-string p2, "@ao"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5e

    .line 579
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "rd_ao_"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v0, Lreynier/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 581
    :cond_5e
    const-string p2, "@expedition"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6d

    .line 582
    sget-object p1, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lreynier/eldritchcompanion/Decks;->getExpeditionLocation()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 584
    :cond_6d
    const-string p2, "@mystic"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7c

    .line 585
    sget-object p1, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lreynier/eldritchcompanion/Decks;->getMysticRuinsLocation()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 587
    :cond_7c
    sget-object p1, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lreynier/eldritchcompanion/Decks;->getDreamQuestLocation()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private pencil()Landroid/view/View;
    .registers 7

    .line 508
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 509
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    const v2, -0x47e9e7da

    const v3, 0x38e9e9ed

    invoke-static {v2, v3, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 510
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 511
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v3, "rd_ic_pencil"

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 512
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    const/16 v5, 0x11

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 513
    const-string v1, "removeButton"

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 514
    if-eqz v1, :cond_62

    .line 515
    invoke-virtual {v1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 516
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/16 v3, 0xaa

    new-instance v4, Lreynier/eldritchcompanion/GUI/fx/MainFx$4;

    invoke-direct {v4, p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx$4;-><init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V

    invoke-static {v0, v2, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 523
    :cond_62
    return-object v0
.end method

.method private pencilParams()Landroid/widget/FrameLayout$LayoutParams;
    .registers 5

    .line 527
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    const v3, 0x800035

    invoke-direct {v0, v2, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 529
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 530
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 531
    return-object v0
.end method

.method private refresh()V
    .registers 5

    .line 304
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 305
    :goto_c
    if-eqz v0, :cond_12

    .line 306
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->buildGrid()V

    goto :goto_31

    .line 308
    :cond_12
    nop

    :goto_13
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 309
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;

    invoke-direct {p0, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dress(Landroid/view/View;Lreynier/eldritchcompanion/GUI/fx/MainFx$T;)V

    .line 308
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 312
    :cond_31
    :goto_31
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->discard()V

    .line 313
    if-eqz v0, :cond_45

    .line 314
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dealIn()V

    .line 317
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->replay(Landroid/view/View;)V

    .line 319
    :cond_45
    return-void
.end method

.method public static resume(Landroid/app/Activity;)V
    .registers 3

    .line 142
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->current:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lreynier/eldritchcompanion/GUI/fx/MainFx;

    .line 143
    :goto_c
    if-eqz v0, :cond_15

    iget-object v1, v0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    if-ne v1, p0, :cond_15

    .line 144
    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->refresh()V

    .line 146
    :cond_15
    return-void
.end method

.method private row(I)Landroid/widget/LinearLayout;
    .registers 4

    .line 374
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 375
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 376
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 377
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->rowParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    return-object v0
.end method

.method private rowParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 382
    const/4 v0, -0x1

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 383
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_15

    .line 384
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 386
    :cond_15
    return-object p1
.end method

.method private setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .registers 4

    .line 558
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 559
    if-eqz p1, :cond_d

    if-eqz p3, :cond_d

    .line 560
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 562
    :cond_d
    return-void
.end method

.method private tile(Lreynier/eldritchcompanion/GUI/fx/MainFx$T;Landroid/widget/Button;)Landroid/view/View;
    .registers 15

    .line 413
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    .line 414
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 415
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v3

    const v4, -0xdcdace

    const/4 v5, 0x0

    invoke-static {v4, v5, v5, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 419
    invoke-static {v2, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->round(Landroid/view/View;F)V

    .line 421
    iget-object v3, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->art:Ljava/lang/String;

    if-eqz v3, :cond_60

    .line 422
    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget v6, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->focusY:F

    invoke-direct {v3, v4, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 423
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "rd_deck_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->art:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 424
    iget v4, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->artAlpha:F

    invoke-virtual {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 425
    const v4, 0x3f828f5c    # 1.02f

    invoke-virtual {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setScaleX(F)V

    .line 426
    invoke-virtual {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setScaleY(F)V

    .line 427
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    :cond_60
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 431
    const/4 v4, 0x3

    new-array v6, v4, [I

    fill-array-data v6, :array_210

    new-array v4, v4, [F

    fill-array-data v4, :array_21a

    invoke-static {v6, v4, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[FF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 433
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 435
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 436
    iget v4, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->hue:I

    const v6, 0xffffff

    and-int/2addr v4, v6

    .line 437
    iget v6, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->washAlpha:I

    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v6, v4

    .line 438
    const/4 v7, 0x2

    new-array v8, v7, [I

    aput v4, v8, v5

    const/4 v4, 0x1

    aput v6, v8, v4

    new-array v6, v7, [F

    fill-array-data v6, :array_224

    invoke-static {v8, v6, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[FF)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 440
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance v3, Landroid/view/View;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 443
    iget v6, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->hue:I

    invoke-static {v6, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->leftEdge(IF)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 444
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    new-instance v3, Landroid/view/View;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 447
    const v6, 0xfe9e9ed

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v5, v6, v9, v10}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 448
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 451
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 452
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const/high16 v6, 0x41700000    # 15.0f

    iget v9, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->titleColor:I

    const-string v10, ""

    invoke-static {v4, v10, v6, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 453
    const-string v6, "sans-serif-medium"

    invoke-static {v6, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 454
    const-string v5, "title"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 455
    const/4 v5, -0x2

    invoke-static {v8, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    iget-object v4, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->sub:Ljava/lang/String;

    const v6, -0x4d4936

    if-eqz v4, :cond_13d

    .line 458
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const/high16 v9, 0x41300000    # 11.0f

    invoke-static {v4, v10, v9, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 459
    const-string v9, "sub"

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 460
    invoke-static {v8, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    .line 462
    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 463
    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    :cond_13d
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x50

    invoke-direct {v4, v8, v5, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 468
    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {p0, v8}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 469
    iget-boolean v9, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->pencil:Z

    if-eqz v9, :cond_153

    const/high16 v9, 0x42500000    # 52.0f

    goto :goto_155

    :cond_153
    const/high16 v9, 0x41200000    # 10.0f

    :goto_155
    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 470
    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 471
    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 473
    iget-boolean v3, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->token:Z

    if-eqz v3, :cond_197

    .line 474
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 475
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v9, "rd_token_gate"

    invoke-static {v4, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 476
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v9, 0x42700000    # 60.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v10

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    const v11, 0x800015

    invoke-direct {v4, v10, v9, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 478
    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 479
    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    :cond_197
    iget-boolean v3, p1, Lreynier/eldritchcompanion/GUI/fx/MainFx$T;->pencil:Z

    if-eqz v3, :cond_1a6

    .line 482
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->pencil()Landroid/view/View;

    move-result-object v3

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->pencilParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 485
    :cond_1a6
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v4, "rd_tag_empty"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 486
    const v4, -0x66e9e7da

    const v6, -0xc0bdb3

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    const v9, 0x4479c000    # 999.0f

    invoke-direct {p0, v9}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    invoke-static {v4, v6, v7, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 487
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    const/high16 v7, 0x40400000    # 3.0f

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    invoke-virtual {v3, v6, v9, v4, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 488
    const-string v4, "tag"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 489
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 490
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x800033

    invoke-direct {v4, v5, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 493
    invoke-direct {p0, v8}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 494
    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v0

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 495
    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    const/16 v0, 0xaa

    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/MainFx$3;

    invoke-direct {v3, p0, p2}, Lreynier/eldritchcompanion/GUI/fx/MainFx$3;-><init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V

    invoke-static {v2, v1, v0, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 503
    invoke-direct {p0, v2, p1}, Lreynier/eldritchcompanion/GUI/fx/MainFx;->dress(Landroid/view/View;Lreynier/eldritchcompanion/GUI/fx/MainFx$T;)V

    .line 504
    return-object v2

    :array_210
    .array-data 4
        0xd161826
        -0x73e9e7da
        -0xae9e7da
    .end array-data

    :array_21a
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_224
    .array-data 4
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method
