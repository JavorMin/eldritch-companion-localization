.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;
.super Ljava/lang/Object;
.source "MainFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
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

.field private static final RAIL_DP:I = 0x154

.field private static final STATIONS:Ljava/lang/String; = "@stations"

.field private static final TABLET_HEADER_DP:I = 0xf0

.field private static final TABLET_TILE_SCALE:F = 1.5f

.field private static final TILES:[Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final a:Landroid/app/Activity;

.field private final cols:I

.field private discardCount:Landroid/widget/TextView;

.field private discardRow:Landroid/view/View;

.field private grid:Landroid/widget/LinearLayout;

.field private lastDiscard:I

.field private final rail:Z

.field private railCol:Landroid/widget/LinearLayout;

.field private final reduced:Z

.field private final shown:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;",
            ">;"
        }
    .end annotation
.end field

.field private final tablet:Z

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

    .line 84
    const/16 v0, 0x14

    new-array v0, v0, [Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    .line 85
    const-string v1, "americasButton"

    const-string v2, "rd_deck_americas"

    const-string v3, "@stations"

    const-string v4, "americas"

    const v5, -0xc22396

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 86
    const-string v1, "europeButton"

    const-string v2, "rd_deck_europe"

    const-string v4, "europe"

    const/16 v5, -0x5bb9

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 87
    const-string v1, "asiaButton"

    const-string v2, "rd_deck_asia"

    const-string v4, "asia"

    const v5, -0x3f8201

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 88
    const-string v1, "antWestButton"

    const-string v2, "rd_deck_ant_west"

    const-string v4, "mountain"

    const v5, -0x2b4c29

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 89
    const-string v1, "antEastButton"

    const-string v2, "rd_deck_ant_east"

    const-string v4, "outpost"

    const v5, -0x2b4cd2

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 90
    const-string v1, "africaButton"

    const-string v2, "rd_deck_africa"

    const-string v4, "africa"

    const v5, -0x2665c6

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 91
    const-string v1, "egyptButton"

    const-string v2, "rd_deck_egypt"

    const-string v4, "egypt"

    const v5, -0xfa9b2

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 92
    const-string v1, "dreamlandsButton"

    const-string v2, "rd_deck_dreamlands"

    const-string v4, "dreamlands"

    const v5, -0x4323b3

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 93
    const-string v1, "generalButton"

    const-string v2, "rd_deck_general"

    const-string v4, "general"

    const/high16 v5, -0x1000000

    invoke-static {v1, v2, v3, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 94
    const v2, -0x161613

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->title(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v3, 0xb3

    invoke-virtual {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->wash(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v3, 0x8

    aput-object v1, v0, v3

    .line 95
    const-string v1, "gateButton"

    const-string v3, "@button"

    const-string v5, "rd_deck_other_world"

    const-string v6, "gate"

    const v7, -0xb21c3f

    invoke-static {v1, v3, v5, v6, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 96
    invoke-virtual {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->span()Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0x58

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v5, 0x3ed70a3d    # 0.42f

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v5, 0x3f666666    # 0.9f

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->token()Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0x9

    aput-object v1, v0, v5

    .line 97
    const-string v1, "expeditionButton"

    const-string v5, "@expedition"

    const-string v6, "rd_deck_expedition"

    const-string v7, "expedition"

    const v8, -0x1c3ea6

    invoke-static {v1, v5, v6, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 98
    const/high16 v5, 0x3f000000    # 0.5f

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/high16 v6, 0x3f400000    # 0.75f

    invoke-virtual {v1, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->pencil()Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v6, 0xa

    aput-object v1, v0, v6

    .line 99
    const-string v1, "researchButton"

    const-string v6, "@ao"

    const-string v7, "research"

    invoke-static {v1, v3, v6, v7, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v2, 0x3e99999a    # 0.3f

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v6, 0xb

    aput-object v1, v0, v6

    .line 100
    const-string v1, "antResearchButton"

    const/4 v6, 0x0

    const-string v7, "ant_research"

    const v8, -0x1f75b6

    invoke-static {v1, v3, v6, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 101
    const-string v1, "mysticRuinsButton"

    const-string v2, "rd_deck_mystic"

    const-string v7, "@mystic"

    const-string v8, "mystic_ruins"

    const v9, -0xb07201

    invoke-static {v1, v2, v7, v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v2, 0x3e3851ec    # 0.18f

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 102
    const-string v1, "dreamQuestButton"

    const-string v2, "rd_deck_dreamq"

    const-string v7, "@dreamq"

    const-string v8, "dream_quest"

    const v9, -0xf8530

    invoke-static {v1, v2, v7, v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 103
    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0xe

    aput-object v1, v0, v5

    .line 104
    const-string v1, "special1Button"

    const v5, -0x802f3a

    invoke-static {v1, v3, v6, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v5, 0x4c

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v7, 0xf

    aput-object v1, v0, v7

    .line 105
    const-string v1, "special2Button"

    const v7, -0xb02e73

    invoke-static {v1, v3, v6, v4, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v7, 0x10

    aput-object v1, v0, v7

    .line 106
    const-string v1, "special3Button"

    const v7, -0xca3b81

    invoke-static {v1, v3, v6, v4, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v4, 0x11

    aput-object v1, v0, v4

    .line 107
    const-string v1, "disasterButton"

    const-string v4, "disaster"

    const v7, -0x4cede5

    invoke-static {v1, v3, v6, v4, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 108
    const v4, -0x1fd7d1

    invoke-virtual {v1, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->title(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v4, 0x3ecccccd    # 0.4f

    invoke-virtual {v1, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v4, 0x12

    aput-object v1, v0, v4

    .line 109
    const-string v1, "devastationButton"

    const-string v4, "devastation"

    const v7, -0x3685b6

    invoke-static {v1, v3, v6, v4, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    .line 110
    const v3, -0x175789

    invoke-virtual {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->title(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->h(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const v3, 0x3eb33333    # 0.35f

    invoke-virtual {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->op(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-result-object v1

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sput-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->TILES:[Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    .line 84
    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    .line 131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    .line 138
    const/4 v0, -0x1

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->lastDiscard:I

    .line 161
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    .line 162
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->reduced:Z

    .line 163
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tablet(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    .line 164
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->landscape(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    .line 165
    iget-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    if-eqz p1, :cond_2e

    const/4 p1, 0x4

    goto :goto_35

    :cond_2e
    iget-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz p1, :cond_34

    const/4 p1, 0x3

    goto :goto_35

    :cond_34
    const/4 p1, 0x2

    :goto_35
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cols:I

    .line 166
    return-void
.end method

.method static synthetic access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)Landroid/app/Activity;
    .registers 1

    .line 36
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)V
    .registers 1

    .line 36
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->endGame()V

    return-void
.end method

.method static synthetic access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)Landroid/widget/TextView;
    .registers 1

    .line 36
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    return-object p0
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 141
    const-string v0, "eldritch.fx"

    const-string v1, "MainFx.attach"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->orient(Landroid/app/Activity;)V

    .line 143
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    invoke-direct {v0, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;-><init>(Landroid/app/Activity;)V

    .line 144
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->current:Ljava/lang/ref/WeakReference;

    .line 145
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->build()V

    .line 146
    sget-boolean v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    if-eqz v0, :cond_2c

    .line 147
    const/4 v0, 0x0

    sput-boolean v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->irisPending:Z

    .line 148
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->open(Landroid/view/ViewGroup;)V

    .line 150
    :cond_2c
    return-void
.end method

.method private build()V
    .registers 15

    .line 180
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 181
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 183
    :cond_11
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 184
    const-string v1, "mainScrollView"

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    .line 185
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 186
    const-string v4, "zLangEn"

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    .line 187
    if-nez v4, :cond_35

    const/4 v4, 0x0

    goto :goto_3b

    :cond_35
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 191
    :goto_3b
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 192
    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 193
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    :goto_4c
    if-ltz v6, :cond_5f

    .line 194
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 195
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    .line 196
    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v8, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 193
    add-int/lit8 v6, v6, -0x1

    goto :goto_4c

    .line 199
    :cond_5f
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    .line 200
    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 201
    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 202
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 203
    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-static {v9, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    invoke-static {v9, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setClipChildren(Z)V

    .line 208
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    const/high16 v5, 0x41600000    # 14.0f

    const/high16 v6, 0x41400000    # 12.0f

    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v10, 0x41c00000    # 24.0f

    const/high16 v11, 0x41800000    # 16.0f

    if-eqz v3, :cond_ae

    .line 209
    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v12

    const/high16 v13, 0x41e00000    # 28.0f

    invoke-direct {p0, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v13

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v10

    invoke-virtual {v1, v3, v12, v13, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_db

    .line 210
    :cond_ae
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v3, :cond_c6

    .line 211
    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v12

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v10

    invoke-direct {p0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v13

    invoke-virtual {v1, v3, v12, v10, v13}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_db

    .line 213
    :cond_c6
    invoke-direct {p0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v10

    invoke-direct {p0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v12

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v13

    invoke-virtual {v1, v3, v10, v12, v13}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 215
    :goto_db
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 217
    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 218
    if-eqz v4, :cond_e6

    .line 219
    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 221
    :cond_e6
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 222
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 223
    iget-boolean v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    xor-int/2addr v10, v7

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 224
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    iget-boolean v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    const/high16 v12, 0x3f800000    # 1.0f

    if-eqz v10, :cond_11d

    .line 227
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->header()Landroid/widget/FrameLayout;

    move-result-object v10

    const/high16 v13, 0x43aa0000    # 340.0f

    invoke-direct {p0, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v13

    invoke-static {v13, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v3, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    invoke-static {v2, v9, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_13c

    .line 230
    :cond_11d
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->header()Landroid/widget/FrameLayout;

    move-result-object v10

    .line 231
    iget-boolean v13, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v13, :cond_128

    const/high16 v13, 0x43700000    # 240.0f

    goto :goto_12a

    :cond_128
    const/high16 v13, 0x43040000    # 132.0f

    :goto_12a
    invoke-direct {p0, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v13

    .line 230
    invoke-static {v9, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v3, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    invoke-static {v9, v2, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    :goto_13c
    if-eqz v4, :cond_193

    .line 236
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v1, :cond_14c

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    if-nez v1, :cond_14c

    const/high16 v1, 0x43b40000    # 360.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    .line 237
    :cond_14c
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v1, :cond_153

    const/high16 v1, 0x42200000    # 40.0f

    goto :goto_155

    :cond_153
    const/high16 v1, 0x42080000    # 34.0f

    :goto_155
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    .line 235
    invoke-static {v9, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 238
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    if-eqz v2, :cond_16d

    .line 239
    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 240
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->railCol:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_18a

    .line 242
    :cond_16d
    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 243
    invoke-direct {p0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 244
    invoke-direct {p0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 245
    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 246
    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 247
    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    :goto_18a
    nop

    .line 251
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;

    invoke-direct {v1, p0, v4, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 259
    :cond_193
    return-void
.end method

.method private buildGrid()V
    .registers 12

    .line 388
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->TILES:[Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_2a

    aget-object v4, v0, v3

    .line 389
    iget-object v5, v4, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->id:Ljava/lang/String;

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 390
    if-eqz v5, :cond_27

    invoke-virtual {v5}, Landroid/widget/Button;->getVisibility()I

    move-result v6

    if-nez v6, :cond_27

    .line 391
    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-direct {p0, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tile(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;Landroid/widget/Button;)Landroid/view/View;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 392
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 396
    :cond_2a
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    .line 397
    const/4 v3, 0x0

    :goto_33
    const/4 v4, 0x1

    if-ge v3, v0, :cond_4e

    .line 398
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    iget-boolean v5, v5, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->span:Z

    if-eqz v5, :cond_43

    const/4 v4, 0x2

    :cond_43
    iget v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cols:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    aput v4, v1, v3

    .line 397
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    .line 400
    :cond_4e
    iget v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cols:I

    invoke-static {v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->rows([II)[I

    move-result-object v3

    .line 401
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 402
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 403
    nop

    .line 404
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_61
    if-ge v7, v0, :cond_a6

    .line 405
    if-lez v7, :cond_71

    aget v9, v3, v7

    add-int/lit8 v10, v7, -0x1

    aget v10, v3, v10

    if-eq v9, v10, :cond_71

    .line 406
    invoke-direct {p0, v5, v6, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->flush(Ljava/util/List;Ljava/util/List;I)V

    .line 407
    const/4 v8, 0x0

    .line 409
    :cond_71
    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 410
    aget v9, v1, v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 411
    iget-object v9, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    .line 412
    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    iget v9, v9, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->height:I

    int-to-float v9, v9

    iget-boolean v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v10, :cond_97

    const/high16 v10, 0x3fc00000    # 1.5f

    goto :goto_99

    :cond_97
    const/high16 v10, 0x3f800000    # 1.0f

    :goto_99
    mul-float v9, v9, v10

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    .line 411
    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 404
    add-int/lit8 v7, v7, 0x1

    goto :goto_61

    .line 414
    :cond_a6
    invoke-direct {p0, v5, v6, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->flush(Ljava/util/List;Ljava/util/List;I)V

    .line 415
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardRow()Landroid/view/View;

    move-result-object v0

    .line 416
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    if-eqz v1, :cond_ca

    .line 417
    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    const/4 v2, -0x1

    invoke-static {v2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 418
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 419
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->railCol:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 420
    goto :goto_e0

    .line 421
    :cond_ca
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v2, :cond_d3

    const/high16 v2, 0x42500000    # 52.0f

    goto :goto_d5

    :cond_d3
    const/high16 v2, 0x42300000    # 44.0f

    :goto_d5
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rowParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    :goto_e0
    return-void
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 363
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 11

    .line 80
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method private dealIn()V
    .registers 8

    .line 475
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->reduced:Z

    if-eqz v0, :cond_5

    .line 476
    return-void

    .line 478
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 479
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    const/4 v1, 0x0

    :goto_12
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_71

    .line 481
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 482
    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v3

    .line 483
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    .line 484
    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 485
    const v5, 0x3f75c28f    # 0.96f

    invoke-virtual {v2, v5}, Landroid/view/View;->setScaleX(F)V

    .line 486
    invoke-virtual {v2, v5}, Landroid/view/View;->setScaleY(F)V

    .line 487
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

    .line 488
    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v4, 0x17c

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v4, Landroid/view/animation/PathInterpolator;

    const v5, 0x3f4ccccd    # 0.8f

    const v6, 0x3e4ccccd    # 0.2f

    invoke-direct {v4, v6, v5, v6, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 489
    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 490
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 480
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 492
    :cond_71
    return-void
.end method

.method private discard()V
    .registers 5

    .line 723
    sget-object v0, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    const-string v1, "DISCARD"

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/Decks;->getDeck(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 724
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 725
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v0, :cond_1f

    const v3, 0x3ee66666    # 0.45f

    goto :goto_21

    :cond_1f
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_21
    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 726
    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->lastDiscard:I

    if-ltz v1, :cond_2e

    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->lastDiscard:I

    if-le v0, v1, :cond_2e

    const/4 v1, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v1, 0x0

    .line 727
    :goto_2f
    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->lastDiscard:I

    .line 728
    if-eqz v1, :cond_77

    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->reduced:Z

    if-nez v0, :cond_77

    .line 729
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    const v1, -0x4a5404

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 730
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleX(F)V

    .line 731
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setScaleY(F)V

    .line 732
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$6;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$6;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)V

    .line 733
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 738
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 739
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->ring(Landroid/view/View;F)V

    .line 741
    :cond_77
    return-void
.end method

.method private discardRow()Landroid/view/View;
    .registers 11

    .line 684
    const-string v0, "discardButton"

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 685
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 686
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 687
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 688
    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    const v5, -0xc0bdb3

    invoke-static {v2, v5, v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    .line 689
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v2, v4, v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 690
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 692
    new-instance v2, Landroid/widget/ImageView;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 693
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v5, "rd_ic_trash"

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 694
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    invoke-static {v5, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 696
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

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

    invoke-static {v2, v4, v5, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 697
    const/4 v4, -0x2

    invoke-static {v4, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 699
    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 700
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v8, "0"

    invoke-static {v2, v8, v5, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    .line 703
    invoke-static {v4, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 705
    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 706
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardCount:Landroid/widget/TextView;

    invoke-virtual {v1, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 708
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$5;

    invoke-direct {v3, p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$5;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V

    const/16 v0, 0xaa

    invoke-static {v1, v2, v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 714
    iput-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discardRow:Landroid/view/View;

    .line 715
    return-object v1
.end method

.method private dp(F)I
    .registers 3

    .line 169
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private dress(Landroid/view/View;Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;)V
    .registers 6

    .line 627
    iget-object v0, p2, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->id:Ljava/lang/String;

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 628
    iget-object v1, p2, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->title:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->label(Ljava/lang/String;Landroid/widget/Button;)Ljava/lang/CharSequence;

    move-result-object v1

    const-string v2, "title"

    invoke-direct {p0, p1, v2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 629
    iget-object v1, p2, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->sub:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->label(Ljava/lang/String;Landroid/widget/Button;)Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "sub"

    invoke-direct {p0, p1, v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 631
    const-string v0, "@expedition"

    iget-object p2, p2, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->title:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_31

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->expeditionEmpty()Z

    move-result p2

    if-eqz p2, :cond_31

    const/4 p2, 0x1

    goto :goto_32

    :cond_31
    const/4 p2, 0x0

    .line 632
    :goto_32
    if-eqz p2, :cond_38

    const v1, 0x3ee66666    # 0.45f

    goto :goto_3a

    :cond_38
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_3a
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 633
    const-string v1, "tag"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_46

    goto :goto_48

    :cond_46
    const/16 v0, 0x8

    :goto_48
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 634
    return-void
.end method

.method private endGame()V
    .registers 6

    .line 357
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-direct {v0, v1, v2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    .line 358
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v1

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v3, "menu"

    const-string v4, "menu_eldritch_companion"

    invoke-static {v2, v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 359
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v3, "id"

    const-string v4, "action_end_game"

    invoke-static {v2, v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 360
    return-void
.end method

.method private endGameButton()Landroid/widget/TextView;
    .registers 5

    .line 334
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v2, "main_menu_end_game"

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v2, :cond_11

    const/high16 v2, 0x41600000    # 14.0f

    goto :goto_13

    :cond_11
    const/high16 v2, 0x41400000    # 12.0f

    :goto_13
    const v3, -0x161613

    invoke-static {v0, v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 335
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 336
    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 337
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;

    invoke-direct {v2, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$2;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;)V

    const/16 v3, 0xaa

    invoke-static {v0, v1, v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 348
    return-object v0
.end method

.method private expeditionEmpty()Z
    .registers 5

    .line 643
    sget-object v0, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {v0}, Lio/github/javormin/eldritchcompanion/Decks;->getExpeditionLocation()Ljava/lang/String;

    move-result-object v0

    .line 644
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v2, "string"

    const-string v3, "label_empty"

    invoke-static {v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 645
    const-string v2, "EMPTY"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    if-eqz v1, :cond_27

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

    .line 173
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 174
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private flush(Ljava/util/List;Ljava/util/List;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 433
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 434
    return-void

    .line 436
    :cond_7
    invoke-direct {p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->row(I)Landroid/widget/LinearLayout;

    move-result-object p3

    .line 437
    nop

    .line 438
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_61

    .line 439
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 440
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 441
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 442
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v3, v5, v0, v4, v0}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 443
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, -0x1

    invoke-static {v0, v5, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p3, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 445
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/2addr v2, v3

    .line 438
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 447
    :cond_61
    iget v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cols:I

    if-ge v2, v1, :cond_78

    .line 448
    new-instance v1, Landroid/view/View;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cols:I

    sub-int/2addr v3, v2

    int-to-float v2, v3

    const/4 v3, 0x1

    invoke-static {v0, v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p3, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    :cond_78
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 451
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 452
    return-void
.end method

.method private header()Landroid/widget/FrameLayout;
    .registers 15

    .line 262
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 263
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const v3, 0x3e99999a    # 0.3f

    invoke-direct {v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 264
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rd_ao_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lio/github/javormin/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 265
    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 266
    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 267
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->band(Landroid/content/Context;)Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

    move-result-object v1

    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v1, Landroid/view/View;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 271
    const v3, -0xe9e7da

    const v5, 0xd161826

    const v6, -0x66e9e7da

    filled-new-array {v5, v6, v3}, [I

    move-result-object v3

    .line 272
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v5, :cond_7d

    new-array v2, v9, [F

    aput v8, v2, v12

    const/high16 v5, 0x3f000000    # 0.5f

    aput v5, v2, v11

    const v5, 0x3f4ccccd    # 0.8f

    aput v5, v2, v7

    goto :goto_86

    :cond_7d
    new-array v5, v9, [F

    aput v8, v5, v12

    aput v2, v5, v11

    aput v10, v5, v7

    move-object v2, v5

    .line 271
    :goto_86
    invoke-static {v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 273
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 276
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 277
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v5, "rd_hdr_ancient_one"

    invoke-static {v3, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v5, -0x6e7b27

    invoke-static {v2, v3, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 278
    const/4 v3, -0x2

    invoke-static {v3, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 277
    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v7, Lio/github/javormin/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 280
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    const/high16 v7, 0x42200000    # 40.0f

    const/high16 v8, 0x42300000    # 44.0f

    if-eqz v5, :cond_e1

    const/high16 v5, 0x42300000    # 44.0f

    goto :goto_ea

    :cond_e1
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v5, :cond_e8

    const/high16 v5, 0x42200000    # 40.0f

    goto :goto_ea

    :cond_e8
    const/high16 v5, 0x41f00000    # 30.0f

    .line 279
    :goto_ea
    const v9, -0x161613

    invoke-static {v2, v4, v5, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 281
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 282
    const/4 v4, -0x1

    invoke-static {v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 284
    const/high16 v9, 0x40000000    # 2.0f

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 285
    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rail:Z

    const/16 v5, 0x50

    const/high16 v9, 0x41c00000    # 24.0f

    if-eqz v2, :cond_19f

    .line 289
    new-instance v2, Landroid/view/View;

    iget-object v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 290
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->hFade()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 291
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v0, v2, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->endGameButton()Landroid/widget/TextView;

    move-result-object v2

    .line 294
    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v10

    const v13, -0xc0bdb3

    invoke-static {v6, v13, v8, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 295
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    invoke-virtual {v2, v8, v12, v6, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 296
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 297
    invoke-direct {p0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    const v8, 0x800033

    invoke-direct {v6, v3, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 298
    const/high16 v7, 0x41e00000    # 28.0f

    invoke-direct {p0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 299
    const/high16 v8, 0x41b00000    # 22.0f

    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 300
    invoke-virtual {v0, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->railCol:Landroid/widget/LinearLayout;

    .line 303
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->railCol:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 304
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->railCol:Landroid/widget/LinearLayout;

    invoke-static {v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 309
    invoke-direct {p0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 310
    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 311
    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 312
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->railCol:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    return-object v0

    .line 316
    :cond_19f
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 317
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 318
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 319
    invoke-static {v12, v3, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->endGameButton()Landroid/widget/TextView;

    move-result-object v1

    .line 321
    iget-boolean v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v6, :cond_1bc

    goto :goto_1be

    :cond_1bc
    const/high16 v8, 0x42000000    # 32.0f

    :goto_1be
    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    .line 320
    invoke-static {v3, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 326
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    const/high16 v4, 0x41800000    # 16.0f

    if-eqz v3, :cond_1d7

    const/high16 v3, 0x41c00000    # 24.0f

    goto :goto_1d9

    :cond_1d7
    const/high16 v3, 0x41800000    # 16.0f

    :goto_1d9
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 327
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v3, :cond_1e4

    goto :goto_1e6

    :cond_1e4
    const/high16 v9, 0x41800000    # 16.0f

    :goto_1e6
    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 328
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v3, :cond_1f1

    goto :goto_1f3

    :cond_1f1
    const/high16 v4, 0x41200000    # 10.0f

    :goto_1f3
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 329
    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    return-object v0
.end method

.method private label(Ljava/lang/String;Landroid/widget/Button;)Ljava/lang/CharSequence;
    .registers 5

    .line 656
    if-nez p1, :cond_4

    .line 657
    const/4 p1, 0x0

    return-object p1

    .line 659
    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x40

    if-eq v0, v1, :cond_14

    .line 660
    iget-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-static {p2, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 662
    :cond_14
    const-string v0, "@stations"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 664
    invoke-virtual {p2}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->stations(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 666
    :cond_29
    const-string v0, "@button"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 667
    invoke-virtual {p2}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1

    .line 669
    :cond_36
    const-string p2, "@ao"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5e

    .line 670
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "rd_ao_"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v0, Lio/github/javormin/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 672
    :cond_5e
    const-string p2, "@expedition"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6d

    .line 673
    sget-object p1, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lio/github/javormin/eldritchcompanion/Decks;->getExpeditionLocation()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 675
    :cond_6d
    const-string p2, "@mystic"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7c

    .line 676
    sget-object p1, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lio/github/javormin/eldritchcompanion/Decks;->getMysticRuinsLocation()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 678
    :cond_7c
    sget-object p1, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {p1}, Lio/github/javormin/eldritchcompanion/Decks;->getDreamQuestLocation()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private pencil()Landroid/view/View;
    .registers 7

    .line 598
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 599
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    const v2, -0x47e9e7da

    const v3, 0x38e9e9ed

    invoke-static {v2, v3, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 600
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 601
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v3, "rd_ic_pencil"

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 602
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v3

    const/16 v5, 0x11

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    const-string v1, "removeButton"

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 604
    if-eqz v1, :cond_62

    .line 605
    invoke-virtual {v1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 606
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$4;

    invoke-direct {v3, p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$4;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V

    const/16 v1, 0xaa

    invoke-static {v0, v2, v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 613
    :cond_62
    return-object v0
.end method

.method private pencilParams()Landroid/widget/FrameLayout$LayoutParams;
    .registers 5

    .line 617
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x42300000    # 44.0f

    goto :goto_9

    :cond_7
    const/high16 v0, 0x42200000    # 40.0f

    :goto_9
    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v0

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v1, :cond_14

    const/high16 v1, 0x41200000    # 10.0f

    goto :goto_16

    :cond_14
    const/high16 v1, 0x41000000    # 8.0f

    :goto_16
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    .line 618
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800035

    invoke-direct {v2, v0, v0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 620
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 621
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 622
    return-object v2
.end method

.method private refresh()V
    .registers 5

    .line 370
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 371
    :goto_c
    if-eqz v0, :cond_12

    .line 372
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->buildGrid()V

    goto :goto_31

    .line 374
    :cond_12
    nop

    :goto_13
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 375
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->shown:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;

    invoke-direct {p0, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dress(Landroid/view/View;Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;)V

    .line 374
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 378
    :cond_31
    :goto_31
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->discard()V

    .line 379
    if-eqz v0, :cond_45

    .line 380
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dealIn()V

    .line 383
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->replay(Landroid/view/View;)V

    .line 385
    :cond_45
    return-void
.end method

.method public static resume(Landroid/app/Activity;)V
    .registers 3

    .line 154
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->current:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_e

    :cond_6
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;

    .line 155
    :goto_e
    if-eqz v0, :cond_17

    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    if-ne v1, p0, :cond_17

    .line 156
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->refresh()V

    .line 158
    :cond_17
    return-void
.end method

.method private row(I)Landroid/widget/LinearLayout;
    .registers 5

    .line 455
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 456
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 457
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 458
    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->rowParams(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 459
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v2

    neg-int v2, v2

    div-int/lit8 v2, v2, 0x2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 460
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 461
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    return-object v0
.end method

.method private rowParams(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 466
    const/4 v0, -0x1

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 467
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_15

    .line 468
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 470
    :cond_15
    return-object p1
.end method

.method private setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .registers 4

    .line 649
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 650
    if-eqz p1, :cond_d

    if-eqz p3, :cond_d

    .line 651
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 653
    :cond_d
    return-void
.end method

.method private tile(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;Landroid/widget/Button;)Landroid/view/View;
    .registers 16

    .line 497
    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    .line 498
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 499
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v3

    const v4, -0xdcdace

    const/4 v5, 0x0

    invoke-static {v4, v5, v5, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 503
    invoke-static {v2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->round(Landroid/view/View;F)V

    .line 505
    iget-object v3, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->art:Ljava/lang/String;

    if-eqz v3, :cond_60

    .line 506
    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget v6, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->focusY:F

    invoke-direct {v3, v4, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 507
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "rd_deck_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->art:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 508
    iget v4, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->artAlpha:F

    invoke-virtual {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 509
    const v4, 0x3f828f5c    # 1.02f

    invoke-virtual {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setScaleX(F)V

    .line 510
    invoke-virtual {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setScaleY(F)V

    .line 511
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    :cond_60
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 515
    const v4, -0x73e9e7da

    const v6, -0xae9e7da

    const v7, 0xd161826

    filled-new-array {v7, v4, v6}, [I

    move-result-object v4

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_26c

    invoke-static {v4, v6, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[FF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 517
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 520
    iget v4, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->hue:I

    const v6, 0xffffff

    and-int/2addr v4, v6

    .line 521
    iget v6, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->washAlpha:I

    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v6, v4

    .line 522
    filled-new-array {v4, v6}, [I

    move-result-object v4

    const/4 v6, 0x2

    new-array v6, v6, [F

    fill-array-data v6, :array_276

    invoke-static {v4, v6, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[FF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 524
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 526
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 527
    iget v4, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->hue:I

    invoke-static {v4, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->leftEdge(IF)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 528
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v4, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    new-instance v3, Landroid/view/View;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 531
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v8

    const v9, 0xfe9e9ed

    invoke-static {v5, v9, v6, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 532
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 535
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 536
    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-boolean v8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v8, :cond_107

    const/high16 v8, 0x41880000    # 17.0f

    goto :goto_109

    :cond_107
    const/high16 v8, 0x41700000    # 15.0f

    :goto_109
    iget v9, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->titleColor:I

    const-string v10, ""

    invoke-static {v6, v10, v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    .line 537
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 538
    const-string v5, "title"

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 539
    const/4 v5, -0x2

    invoke-static {v7, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    iget-object v6, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->sub:Ljava/lang/String;

    const v8, -0x4d4936

    const/high16 v9, 0x40400000    # 3.0f

    if-eqz v6, :cond_165

    .line 542
    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-boolean v11, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v11, :cond_139

    const/high16 v11, 0x41480000    # 12.5f

    goto :goto_13b

    :cond_139
    const/high16 v11, 0x41300000    # 11.0f

    :goto_13b
    invoke-static {v6, v10, v11, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    .line 543
    const-string v10, "sub"

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 544
    iget-boolean v10, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v10, :cond_14f

    .line 545
    const v10, 0x3f8ccccd    # 1.1f

    const/4 v11, 0x0

    invoke-virtual {v6, v11, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 547
    :cond_14f
    invoke-static {v7, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 549
    iget-boolean v11, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v11, :cond_15a

    const/high16 v11, 0x40400000    # 3.0f

    goto :goto_15c

    :cond_15a
    const/high16 v11, 0x40000000    # 2.0f

    :goto_15c
    invoke-direct {p0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 550
    invoke-virtual {v3, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 552
    :cond_165
    iget-boolean v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    const/high16 v10, 0x42700000    # 60.0f

    if-eqz v6, :cond_16e

    const/high16 v6, 0x42a00000    # 80.0f

    goto :goto_170

    :cond_16e
    const/high16 v6, 0x42700000    # 60.0f

    :goto_170
    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    .line 553
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v12, 0x50

    invoke-direct {v11, v7, v5, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 556
    iget-boolean v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    const/high16 v12, 0x41400000    # 12.0f

    if-eqz v7, :cond_184

    const/high16 v7, 0x41800000    # 16.0f

    goto :goto_186

    :cond_184
    const/high16 v7, 0x41400000    # 12.0f

    :goto_186
    invoke-direct {p0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    iput v7, v11, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 558
    iget-boolean v7, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->pencil:Z

    if-eqz v7, :cond_19c

    iget-boolean v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v7, :cond_195

    goto :goto_197

    :cond_195
    const/high16 v10, 0x42500000    # 52.0f

    :goto_197
    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    goto :goto_1b0

    .line 559
    :cond_19c
    iget-boolean v7, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->token:Z

    if-eqz v7, :cond_1ac

    iget-boolean v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v7, :cond_1ac

    const/high16 v7, 0x41e00000    # 28.0f

    invoke-direct {p0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    add-int/2addr v7, v6

    goto :goto_1b0

    :cond_1ac
    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    :goto_1b0
    iput v7, v11, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 560
    iget-boolean v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    const/high16 v10, 0x41600000    # 14.0f

    if-eqz v7, :cond_1bb

    const/high16 v7, 0x41600000    # 14.0f

    goto :goto_1bd

    :cond_1bb
    const/high16 v7, 0x41200000    # 10.0f

    :goto_1bd
    invoke-direct {p0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    iput v7, v11, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 561
    invoke-virtual {v2, v3, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 563
    iget-boolean v3, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->token:Z

    if-eqz v3, :cond_1f3

    .line 564
    new-instance v3, Landroid/widget/ImageView;

    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 565
    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v11, "rd_token_gate"

    invoke-static {v7, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 566
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const v11, 0x800015

    invoke-direct {v7, v6, v6, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 568
    iget-boolean v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->tablet:Z

    if-eqz v6, :cond_1ea

    const/high16 v10, 0x41a00000    # 20.0f

    :cond_1ea
    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    iput v6, v7, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 569
    invoke-virtual {v2, v3, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    :cond_1f3
    iget-boolean v3, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->pencil:Z

    if-eqz v3, :cond_202

    .line 572
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->pencil()Landroid/view/View;

    move-result-object v3

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->pencilParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v3, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    :cond_202
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->a:Landroid/app/Activity;

    const-string v7, "rd_tag_empty"

    invoke-static {v6, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 576
    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    const v6, 0x4479c000    # 999.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    const v7, -0x66e9e7da

    const v8, -0xc0bdb3

    invoke-static {v7, v8, v4, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 577
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v7

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v8

    invoke-virtual {v3, v6, v7, v4, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 578
    const-string v4, "tag"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 579
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 580
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x800033

    invoke-direct {v4, v5, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 583
    invoke-direct {p0, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 584
    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dp(F)I

    move-result v0

    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 585
    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$3;

    invoke-direct {v0, p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$3;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;Landroid/widget/Button;)V

    const/16 p2, 0xaa

    invoke-static {v2, v1, p2, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 593
    invoke-direct {p0, v2, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;->dress(Landroid/view/View;Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;)V

    .line 594
    return-object v2

    :array_26c
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data

    :array_276
    .array-data 4
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method
