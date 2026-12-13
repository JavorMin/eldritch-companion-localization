.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;
.super Ljava/lang/Object;
.source "CardFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;
    }
.end annotation


# static fields
.field private static final DECKS:[Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

.field private static final GLOSS_LABEL_TAG:Ljava/lang/String; = "rd_gloss_label"

.field private static final GLOSS_TAG:Ljava/lang/String; = "rd_gloss"

.field private static final INK:I = -0xd5dbe0

.field private static final INK_MUTED:I = -0x94a0b8

.field private static final KICKER_TAG:Ljava/lang/String; = "rd_kicker"

.field private static final MEASURE_DP:I = 0x258

.field private static final PANEL_BG:I = 0x148a7a5a

.field private static final PANEL_INK:I = -0xb5c0d0

.field private static final PAPER:I = -0x10192d

.field private static final PASS:Ljava/lang/String; = "PASS"

.field private static final RULE:I = -0x7585a6

.field private static final SHEET_MARGIN_DP:I = 0x1c

.field private static final SHEET_RADIUS_DP:I = 0xe


# instance fields
.field private final a:Landroid/app/Activity;

.field private bookBtn:Landroid/view/View;

.field private bookIcon:Landroid/widget/ImageView;

.field private content:Landroid/view/ViewGroup;

.field private final d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

.field private discardBtn:Landroid/widget/TextView;

.field private final discardPile:Z

.field private glossOpen:Z

.field private host:Landroid/widget/FrameLayout;

.field private final key:Ljava/lang/String;

.field private langRow:Landroid/view/ViewGroup;

.field private meta:Landroid/widget/TextView;

.field private pager:Landroid/support/v4/view/ViewPager;

.field private final rail:Z

.field private final reduced:Z

.field private running:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

.field private shuffleBtn:Landroid/widget/TextView;

.field private final tablet:Z

.field private termsMap:Ljava/lang/String;

.field private thumb:Landroid/widget/ImageView;

.field private title:Landroid/widget/TextView;

.field private toggle:Landroid/widget/Button;


# direct methods
.method static constructor <clinit>()V
    .registers 20

    .line 96
    const/16 v0, 0x15

    new-array v0, v0, [Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const-string v2, "AMERICAS"

    const-string v3, "rd_deck_americas"

    const-string v4, "americas"

    const v5, -0xc22396

    const/16 v6, 0xbe

    const v7, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v1 .. v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const-string v4, "EUROPE"

    const-string v5, "rd_deck_europe"

    const-string v6, "europe"

    const/16 v7, -0x5bb9

    const/16 v8, 0xbe

    const v9, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v3 .. v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const-string v5, "ASIA"

    const-string v6, "rd_deck_asia"

    const-string v7, "asia"

    const v8, -0x3f8201

    const/16 v9, 0xbe

    const v10, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v4 .. v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x2

    aput-object v4, v0, v1

    new-instance v5, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    const-string v6, "GENERAL"

    const-string v7, "rd_deck_general"

    const-string v8, "general"

    const v9, -0x161613

    const/16 v10, 0xbe

    const/high16 v11, 0x3e800000    # 0.25f

    invoke-direct/range {v5 .. v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x3

    aput-object v5, v0, v1

    new-instance v6, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const-string v7, "ANTARCTICA-WEST"

    const-string v8, "rd_deck_ant_west"

    const-string v9, "mountain"

    const v10, -0x2b4c29

    const/16 v11, 0xbe

    const v12, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v6 .. v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x4

    aput-object v6, v0, v1

    new-instance v7, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    const-string v8, "ANTARCTICA-EAST"

    const-string v9, "rd_deck_ant_east"

    const-string v10, "outpost"

    const v11, -0x2b4cd2

    const/16 v12, 0xbe

    const v13, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v7 .. v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x5

    aput-object v7, v0, v1

    new-instance v8, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const v15, 0x3e99999a    # 0.3f

    const/16 v16, 0x0

    const-string v9, "ANTARCTICA-RESEARCH"

    const-string v10, "rd_deck_ant_research"

    const-string v11, "ant_research"

    const v12, -0x1f75b6

    const/16 v13, 0x118

    const v14, 0x3ecccccd    # 0.4f

    invoke-direct/range {v8 .. v16}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x6

    aput-object v8, v0, v1

    new-instance v9, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v17, 0x0

    const-string v10, "AFRICA"

    const-string v11, "rd_deck_africa"

    const-string v12, "africa"

    const v13, -0x2665c6

    const/16 v14, 0xbe

    const v15, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v9 .. v17}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x7

    aput-object v9, v0, v1

    new-instance v10, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x0

    const-string v11, "EGYPT"

    const-string v12, "rd_deck_egypt"

    const-string v13, "egypt"

    const v14, -0xfa9b2

    const/16 v15, 0xbe

    const v16, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v10 .. v18}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0x8

    aput-object v10, v0, v1

    new-instance v11, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v18, 0x3f800000    # 1.0f

    const/16 v19, 0x0

    const-string v12, "DREAMLANDS"

    const-string v13, "rd_deck_dreamlands"

    const-string v14, "dreamlands"

    const v15, -0x4323b3

    const/16 v16, 0xbe

    const v17, 0x3e8f5c29    # 0.28f

    invoke-direct/range {v11 .. v19}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0x9

    aput-object v11, v0, v1

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v10, 0x0

    const-string v3, "GATE"

    const-string v4, "rd_deck_gate"

    const-string v5, "gate"

    const v6, -0x6e7b27

    const/16 v7, 0x12c

    const v8, 0x3ee66666    # 0.45f

    invoke-direct/range {v2 .. v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0xa

    aput-object v2, v0, v1

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v10, 0x3f000000    # 0.5f

    const/4 v11, 0x1

    const-string v4, "EXPEDITION"

    const-string v5, "rd_deck_expedition"

    const-string v6, "expedition"

    const v7, -0x1c3ea6

    const/16 v8, 0xf0

    const v9, 0x3e99999a    # 0.3f

    invoke-direct/range {v3 .. v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0xb

    aput-object v3, v0, v1

    new-instance v4, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const v11, 0x3f19999a    # 0.6f

    const/4 v12, 0x0

    const-string v5, "RESEARCH"

    const-string v6, "rd_deck_research"

    const-string v7, "research"

    const v8, -0x161613

    const/16 v9, 0x118

    const v10, 0x3ecccccd    # 0.4f

    invoke-direct/range {v4 .. v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0xc

    aput-object v4, v0, v1

    new-instance v5, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const v12, 0x3e6147ae    # 0.22f

    const/4 v13, 0x0

    const-string v6, "MYSTIC_RUINS"

    const-string v7, "rd_deck_mystic"

    const-string v8, "mystic_ruins"

    const v9, -0xb07201

    const/16 v10, 0xaa

    const v11, 0x3eb33333    # 0.35f

    invoke-direct/range {v5 .. v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0xd

    aput-object v5, v0, v1

    new-instance v6, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v13, 0x3f000000    # 0.5f

    const/4 v14, 0x1

    const-string v7, "DREAM-QUEST"

    const-string v8, "rd_deck_dreamq"

    const-string v9, "dream_quest"

    const v10, -0xf8530

    const/16 v11, 0x104

    const v12, 0x3eb33333    # 0.35f

    invoke-direct/range {v6 .. v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0xe

    aput-object v6, v0, v1

    new-instance v7, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v14, 0x3f000000    # 0.5f

    const/4 v15, 0x0

    const-string v8, "DISASTER"

    const-string v9, "rd_deck_disaster"

    const-string v10, "disaster"

    const v11, -0x1fd7d1

    const/16 v12, 0x140

    invoke-direct/range {v7 .. v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0xf

    aput-object v7, v0, v1

    new-instance v8, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v15, 0x3f800000    # 1.0f

    const/16 v16, 0x0

    const-string v9, "DEVASTATION"

    const-string v10, "rd_deck_devastation"

    const-string v11, "devastation"

    const v12, -0x175789

    const/16 v13, 0x12c

    const v14, 0x3ecccccd    # 0.4f

    invoke-direct/range {v8 .. v16}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0x10

    aput-object v8, v0, v1

    new-instance v9, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v17, 0x0

    const-string v10, "SPECIAL-1"

    const-string v11, "rd_deck_special"

    const-string v12, "general"

    const v13, -0x802f3a

    const/16 v14, 0xbe

    const/high16 v15, 0x3e800000    # 0.25f

    invoke-direct/range {v9 .. v17}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0x11

    aput-object v9, v0, v1

    new-instance v10, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x0

    const-string v11, "SPECIAL-2"

    const-string v12, "rd_deck_special"

    const-string v13, "general"

    const v14, -0xb02e73

    const/16 v15, 0xbe

    const/high16 v16, 0x3e800000    # 0.25f

    invoke-direct/range {v10 .. v18}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0x12

    aput-object v10, v0, v1

    new-instance v11, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v18, 0x3f800000    # 1.0f

    const-string v12, "SPECIAL-3"

    const-string v13, "rd_deck_special"

    const-string v14, "general"

    const v15, -0xca3b81

    const/16 v16, 0xbe

    const/high16 v17, 0x3e800000    # 0.25f

    invoke-direct/range {v11 .. v19}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0x13

    aput-object v11, v0, v1

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const-string v3, "DISCARD"

    const-string v4, "rd_deck_discard"

    const-string v5, "general"

    const v6, -0xa6a294

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v1, 0x14

    aput-object v2, v0, v1

    sput-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    .line 172
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    .line 173
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tablet(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    .line 174
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->landscape(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->rail:Z

    .line 175
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "DECK"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 176
    if-nez p1, :cond_2a

    sget-object p1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    iget-object p1, p1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->key:Ljava/lang/String;

    :cond_2a
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    .line 177
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->deck(Ljava/lang/String;)Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    move-result-object p1

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    .line 178
    const-string p1, "DISCARD"

    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    .line 179
    return-void
.end method

.method static synthetic access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Landroid/view/View;)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->skin(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->ready()V

    return-void
.end method

.method static synthetic access$1000(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->reshuffle()V

    return-void
.end method

.method static synthetic access$1100(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)Landroid/app/Activity;
    .registers 1

    .line 56
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;I)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->page(I)V

    return-void
.end method

.method static synthetic access$300(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->back()V

    return-void
.end method

.method static synthetic access$400(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 56
    invoke-direct {p0, p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->menu(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->shuffle()V

    return-void
.end method

.method static synthetic access$600(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardCard()V

    return-void
.end method

.method static synthetic access$700(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggleGlossary()V

    return-void
.end method

.method static synthetic access$800(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 56
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->switchTerms()V

    return-void
.end method

.method static synthetic access$900(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;)V
    .registers 2

    .line 56
    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->switchLang(Ljava/lang/String;)V

    return-void
.end method

.method private art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 419
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rd_deck_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CardFx.attach "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "eldritch.fx"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->orient(Landroid/app/Activity;)V

    .line 167
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {v0, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->build()V

    .line 168
    return-void
.end method

.method private back()V
    .registers 4

    .line 924
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_a

    .line 925
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 926
    return-void

    .line 928
    :cond_a
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->spine()V

    .line 929
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 930
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$13;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$13;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    .line 931
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 937
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 938
    return-void
.end method

.method private body(Landroid/widget/TextView;Z)V
    .registers 5

    .line 790
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v0, :cond_c

    if-eqz p2, :cond_9

    const/high16 v0, 0x41840000    # 16.5f

    goto :goto_e

    :cond_9
    const/high16 v0, 0x41780000    # 15.5f

    goto :goto_e

    :cond_c
    const/high16 v0, 0x41580000    # 13.5f

    :goto_e
    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 791
    const v0, -0xd5dbe0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 792
    const/4 v0, 0x0

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 793
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 794
    if-eqz p2, :cond_26

    const/4 p2, 0x1

    goto :goto_29

    :cond_26
    const p2, 0x800003

    :goto_29
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 795
    return-void
.end method

.method private build()V
    .registers 8

    .line 193
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 194
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 196
    :cond_11
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "rd_terms_map"

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    .line 197
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    .line 198
    const-string v0, "viewpager"

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    .line 200
    const-string v0, "zLangEn"

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 201
    if-nez v0, :cond_3c

    const/4 v0, 0x0

    goto :goto_42

    :cond_3c
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :goto_42
    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    .line 202
    const-string v0, "zGlossaryToggle"

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    .line 203
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    if-eqz v0, :cond_57

    .line 204
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 207
    :cond_57
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 208
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-static {v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 209
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    if-eqz v2, :cond_6e

    .line 210
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-static {v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 212
    :cond_6e
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 213
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    const v2, -0xe9e7da

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 216
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->header()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-static {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v2, Landroid/view/View;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 220
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget v5, v5, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->hue:I

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 221
    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-static {v3, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    .line 224
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v3, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 226
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v2, :cond_f7

    .line 228
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 229
    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 230
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 231
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    if-nez v5, :cond_e1

    .line 232
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 234
    :cond_e1
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-static {v2, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->round(Landroid/view/View;F)V

    .line 235
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 237
    :cond_f7
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    if-eqz v1, :cond_10b

    .line 240
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->footer()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    :cond_10b
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$1;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 257
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$2;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$2;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 263
    return-void
.end method

.method private cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 3

    .line 297
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static deck(Ljava/lang/String;)Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;
    .registers 7

    .line 130
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_15

    aget-object v4, v0, v3

    .line 131
    iget-object v5, v4, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->key:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 132
    return-object v4

    .line 130
    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 135
    :cond_15
    sget-object p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    aget-object p0, p0, v2

    return-object p0
.end method

.method private deckTitle()Ljava/lang/String;
    .registers 5

    .line 412
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    const-string v1, "SPECIAL-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v2, v2, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->title:Ljava/lang/String;

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    const/16 v3, 0x2d

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 415
    :cond_34
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v1, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->title:Ljava/lang/String;

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private discardCard()V
    .registers 4

    .line 905
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_c

    .line 906
    const-string v0, "menu_card_actions"

    const-string v1, "action_discard_card"

    invoke-direct {p0, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->menu(Ljava/lang/String;Ljava/lang/String;)V

    .line 907
    return-void

    .line 911
    :cond_c
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setPivotX(F)V

    .line 912
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x43d20000    # 420.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, -0x3f000000    # -8.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 913
    const-wide/16 v1, 0x17c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$12;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$12;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    .line 914
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 919
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 920
    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 182
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private enter()Landroid/view/animation/PathInterpolator;
    .registers 5

    .line 960
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f4ccccd    # 0.8f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v3, v1, v3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-object v0
.end method

.method private fill(Landroid/view/View;)I
    .registers 11

    .line 831
    const-string v0, "rd_gloss"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 832
    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 833
    return v1

    .line 835
    :cond_c
    :goto_c
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_17

    .line 836
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_c

    .line 838
    :cond_17
    const-string v2, "rd_gloss_label"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 839
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v6, "rd_glossary"

    invoke-static {v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->upper(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 840
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 841
    const-string v4, "middleEncounter"

    const-string v5, "bottomEncounter"

    const-string v6, "topEncounter"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    :goto_40
    const/4 v6, 0x3

    if-ge v5, v6, :cond_59

    aget-object v6, v4, v5

    .line 842
    invoke-direct {p0, p1, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x20

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 841
    add-int/lit8 v5, v5, 0x1

    goto :goto_40

    .line 844
    :cond_59
    nop

    .line 845
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->tokens(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :goto_67
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 846
    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->swapTerm(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 847
    if-nez v5, :cond_7c

    .line 848
    goto :goto_67

    .line 850
    :cond_7c
    new-instance v6, Landroid/text/SpannableStringBuilder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "]"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 851
    new-instance v4, Landroid/text/style/StyleSpan;

    invoke-direct {v4, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v8, 0x21

    invoke-virtual {v6, v4, v1, v7, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 853
    const-string v4, "  \u2014  ["

    invoke-virtual {v6, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    const/16 v5, 0x5d

    invoke-virtual {v4, v5}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 854
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const/high16 v5, 0x41400000    # 12.0f

    const v7, -0xb5c0d0

    const-string v8, ""

    invoke-static {v4, v8, v5, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 855
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 856
    const/4 v5, 0x0

    const v6, 0x3fb9999a    # 1.45f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 857
    const/4 v5, 0x6

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 858
    add-int/lit8 v2, v2, 0x1

    .line 859
    goto :goto_67

    .line 860
    :cond_d9
    iget-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->glossOpen:Z

    if-eqz p1, :cond_e1

    if-lez v2, :cond_e1

    const/4 p1, 0x0

    goto :goto_e3

    :cond_e1
    const/16 p1, 0x8

    :goto_e3
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 861
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 862
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f8

    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    :cond_f8
    iput v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 863
    return v2
.end method

.method private fillGlossary()V
    .registers 3

    .line 825
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 826
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->fill(Landroid/view/View;)I

    .line 825
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 828
    :cond_15
    return-void
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 186
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 187
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private flipIn()V
    .registers 4

    .line 942
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_5

    .line 943
    return-void

    .line 945
    :cond_5
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->spine()V

    .line 946
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setRotationY(F)V

    .line 947
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAlpha(F)V

    .line 948
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 949
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->enter()Landroid/view/animation/PathInterpolator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 950
    return-void
.end method

.method private footArt()Landroid/widget/ImageView;
    .registers 4

    .line 968
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget v2, v2, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footFocus:F

    invoke-direct {v0, p0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Landroid/content/Context;F)V

    .line 990
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget-boolean v1, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footContain:Z

    if-eqz v1, :cond_16

    .line 991
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 993
    :cond_16
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v1, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 994
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget v1, v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footAlpha:F

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageAlpha(I)V

    .line 995
    new-instance v1, Landroid/graphics/ColorMatrix;

    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 996
    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 997
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 998
    return-object v0
.end method

.method private footer()Landroid/widget/LinearLayout;
    .registers 10

    .line 457
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 458
    const v1, -0xe9e7da

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 459
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/high16 v2, 0x42200000    # 40.0f

    const/high16 v3, 0x42100000    # 36.0f

    const/4 v4, 0x0

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x41800000    # 16.0f

    if-eqz v1, :cond_47

    .line 461
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 462
    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v8

    invoke-virtual {v0, v1, v7, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 463
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    const/high16 v6, 0x43a50000    # 330.0f

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v7

    invoke-static {v6, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6b

    .line 465
    :cond_47
    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {p0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v8

    invoke-virtual {v0, v1, v7, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 466
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v4, v6, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    :goto_6b
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    if-eqz v1, :cond_a6

    .line 469
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v1, :cond_7e

    const/high16 v1, 0x42600000    # 56.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    goto :goto_88

    :cond_7e
    const/high16 v1, 0x42500000    # 52.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    :goto_88
    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 470
    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 471
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$9;

    invoke-direct {v3, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$9;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    invoke-static {v1, v2, v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 479
    :cond_a6
    const-string v1, "zLangEn"

    const-string v2, "en"

    invoke-direct {p0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->lang(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const-string v1, "zLangRu"

    const-string v2, "ru"

    invoke-direct {p0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->lang(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    const-string v1, "zLangBg"

    const-string v2, "bg"

    invoke-direct {p0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->lang(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    return-object v0
.end method

.method private gap(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 687
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 689
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 690
    return-object v0
.end method

.method private ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 7

    .line 404
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/high16 v2, 0x41400000    # 12.0f

    if-eqz v1, :cond_11

    const/high16 v1, 0x41700000    # 15.0f

    goto :goto_13

    :cond_11
    const/high16 v1, 0x41400000    # 12.0f

    :goto_13
    const v3, -0x161613

    invoke-static {v0, p1, v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 405
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 406
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/high16 v1, 0x41000000    # 8.0f

    if-eqz v0, :cond_28

    const/high16 v0, 0x41400000    # 12.0f

    goto :goto_2a

    :cond_28
    const/high16 v0, 0x41000000    # 8.0f

    :goto_2a
    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v0

    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v3, :cond_33

    goto :goto_35

    :cond_33
    const/high16 v2, 0x41000000    # 8.0f

    :goto_35
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 407
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v0

    int-to-float v0, v0

    const/16 v1, 0x78

    invoke-static {p1, v0, v1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 408
    return-object p1
.end method

.method private glossaryPanel()Landroid/widget/LinearLayout;
    .registers 8

    .line 800
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 801
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 802
    const-string v1, "rd_gloss"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 803
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    const v4, 0x148a7a5a

    const v5, -0x7585a6

    invoke-static {v4, v5, v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 804
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 806
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 807
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 808
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v5, "rd_ic_book"

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 809
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    const v6, -0x94a0b8

    invoke-virtual {v4, v6, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 810
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 811
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-static {v5, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 812
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v5, "rd_glossary"

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 813
    const-string v4, "rd_gloss_label"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 814
    const/4 v4, -0x2

    invoke-static {v4, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 816
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 817
    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 818
    const/4 v2, -0x1

    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 820
    return-object v0
.end method

.method private header()Landroid/widget/LinearLayout;
    .registers 17

    .line 304
    move-object/from16 v0, p0

    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 305
    const v2, -0xe9e7da

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 306
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/high16 v3, 0x41400000    # 12.0f

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41000000    # 8.0f

    if-eqz v2, :cond_30

    .line 307
    invoke-direct {v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    invoke-direct {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_43

    .line 309
    :cond_30
    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    invoke-direct {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-direct {v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    invoke-virtual {v1, v2, v4, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 311
    :goto_43
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/high16 v4, 0x42100000    # 36.0f

    if-eqz v2, :cond_4c

    const/high16 v2, 0x42300000    # 44.0f

    goto :goto_4e

    :cond_4c
    const/high16 v2, 0x42100000    # 36.0f

    :goto_4e
    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    .line 313
    invoke-direct {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    new-instance v7, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$4;

    invoke-direct {v7, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$4;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v8, "rd_ic_arrow_left"

    const/16 v9, 0x18

    invoke-direct {v0, v8, v9, v6, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->iconButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v6

    .line 320
    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v8, "rd_back"

    invoke-static {v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 321
    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    new-instance v6, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const/4 v8, 0x0

    invoke-direct {v6, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    iput-object v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    .line 324
    iget-object v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v7, v7, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 325
    iget-object v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-static {v6, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->round(Landroid/view/View;F)V

    .line 326
    iget-boolean v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/high16 v8, 0x42000000    # 32.0f

    if-eqz v6, :cond_ab

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-direct {v0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    const/high16 v9, 0x42080000    # 34.0f

    invoke-direct {v0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v9

    goto :goto_b5

    :cond_ab
    const/high16 v6, 0x41b00000    # 22.0f

    invoke-direct {v0, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    invoke-direct {v0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v9

    :goto_b5
    invoke-static {v6, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 327
    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 328
    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    invoke-virtual {v1, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v6, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 331
    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 332
    iget-object v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->deckTitle()Ljava/lang/String;

    move-result-object v11

    iget-boolean v12, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v12, :cond_dc

    const/high16 v12, 0x41880000    # 17.0f

    goto :goto_de

    :cond_dc
    const/high16 v12, 0x41700000    # 15.0f

    :goto_de
    const v13, -0x161613

    invoke-static {v10, v11, v12, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    .line 333
    iget-object v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    const-string v11, "sans-serif-medium"

    const/4 v12, 0x0

    invoke-static {v11, v12}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 334
    iget-object v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 335
    iget-object v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 336
    iget-object v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    const/4 v11, -0x1

    const/4 v13, -0x2

    invoke-static {v11, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v6, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    iget-object v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-boolean v14, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v14, :cond_113

    const/high16 v14, 0x41480000    # 12.5f

    goto :goto_115

    :cond_113
    const/high16 v14, 0x41300000    # 11.0f

    :goto_115
    const v15, -0x6c6855

    const-string v3, ""

    invoke-static {v10, v3, v14, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->meta:Landroid/widget/TextView;

    .line 339
    invoke-static {v11, v13}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 341
    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 342
    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->meta:Landroid/widget/TextView;

    invoke-virtual {v6, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v12, v13, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 344
    invoke-direct {v0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 345
    invoke-virtual {v1, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    iget-boolean v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v3, :cond_145

    const/high16 v3, 0x42300000    # 44.0f

    goto :goto_147

    :cond_145
    const/high16 v3, 0x42000000    # 32.0f

    :goto_147
    invoke-direct {v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    .line 348
    iget-boolean v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    if-eqz v5, :cond_166

    .line 349
    new-instance v5, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$5;

    invoke-direct {v5, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$5;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v6, "rd_remove"

    invoke-direct {v0, v6, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    .line 355
    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    invoke-static {v13, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_192

    .line 357
    :cond_166
    new-instance v5, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$6;

    invoke-direct {v5, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$6;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v6, "rd_shuffle"

    invoke-direct {v0, v6, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->shuffleBtn:Landroid/widget/TextView;

    .line 363
    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->shuffleBtn:Landroid/widget/TextView;

    invoke-static {v13, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    new-instance v5, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$7;

    invoke-direct {v5, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$7;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v6, "rd_discard"

    invoke-direct {v0, v6, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    .line 370
    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    invoke-static {v13, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    :goto_192
    invoke-direct {v0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    new-instance v5, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$8;

    invoke-direct {v5, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$8;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v6, "rd_ic_book"

    const/16 v7, 0x12

    invoke-direct {v0, v6, v7, v3, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->iconButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    iput-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    .line 379
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v12}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookIcon:Landroid/widget/ImageView;

    .line 380
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v6, "rd_glossary"

    invoke-static {v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 381
    invoke-direct {v0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->showBook(Z)V

    .line 382
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    iget-boolean v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v5, :cond_1cc

    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    goto :goto_1d8

    :cond_1cc
    invoke-direct {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    invoke-direct {v0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    :goto_1d8
    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    return-object v1
.end method

.method private iconButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/view/View;
    .registers 8

    .line 395
    new-instance p3, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 396
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 397
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 398
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float p2, p2

    invoke-direct {p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p2

    const/16 v2, 0x11

    invoke-direct {p1, v1, p2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p3, v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/16 p2, 0x78

    invoke-static {p3, p1, p2, p4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 400
    return-object p3
.end method

.method private kicker(Landroid/widget/TextView;)Landroid/widget/TextView;
    .registers 4

    .line 722
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x41300000    # 11.0f

    goto :goto_9

    :cond_7
    const/high16 v0, 0x41200000    # 10.0f

    :goto_9
    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 723
    const v0, -0x94a0b8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 724
    const v0, 0x3dcccccd    # 0.1f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 725
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 726
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 727
    return-object p1
.end method

.method private lang(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 491
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "id"

    invoke-static {v1, v2, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 492
    if-eqz p1, :cond_20

    .line 493
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v0

    int-to-float v0, v0

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$10;

    invoke-direct {v1, p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$10;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-static {p1, v0, p2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 500
    :cond_20
    return-void
.end method

.method private measure()I
    .registers 3

    .line 681
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    add-int/lit8 v0, v0, -0x38

    add-int/lit8 v0, v0, -0x44

    .line 683
    const/16 v1, 0x258

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v0

    return v0
.end method

.method private menu(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 875
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-direct {v0, v1, v2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    .line 876
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v1

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v3, "menu"

    invoke-static {v2, v3, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1, v0}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 877
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "id"

    invoke-static {v1, v2, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-interface {v0, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 878
    return-void
.end method

.method private page(I)V
    .registers 9

    .line 424
    sget-object v0, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/Decks;->getDeck(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 425
    if-eqz v0, :cond_9e

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_9e

    .line 428
    :cond_12
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-lt p1, v1, :cond_1e

    .line 429
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v2

    .line 431
    :cond_1e
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/javormin/eldritchcompanion/Card;

    .line 432
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->deckTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->meta:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v6, "rd_card"

    invoke-static {v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v1, Lio/github/javormin/eldritchcompanion/Card;->ID:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "  \u00b7  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 434
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->left(II)I

    move-result p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v4, "rd_left"

    invoke-static {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 433
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 435
    iget-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    if-eqz p1, :cond_8a

    .line 436
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    iget-object v0, v1, Lio/github/javormin/eldritchcompanion/Card;->region:Ljava/lang/String;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->deck(Ljava/lang/String;)Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    move-result-object v0

    iget-object v0, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 438
    :cond_8a
    iget-object p1, v1, Lio/github/javormin/eldritchcompanion/Card;->ID:Ljava/lang/String;

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pageOf(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    .line 439
    if-eqz p1, :cond_99

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->fill(Landroid/view/View;)I

    move-result p1

    if-lez p1, :cond_99

    goto :goto_9a

    :cond_99
    const/4 v2, 0x0

    :goto_9a
    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->showBook(Z)V

    .line 440
    return-void

    .line 426
    :cond_9e
    :goto_9e
    return-void
.end method

.method private pageOf(Ljava/lang/String;)Landroid/view/View;
    .registers 7

    .line 444
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2f

    .line 445
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 446
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v3, "id"

    const-string v4, "idBox"

    invoke-static {v2, v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 447
    if-eqz v2, :cond_2c

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 448
    return-object v1

    .line 444
    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 451
    :cond_2f
    const/4 p1, 0x0

    return-object p1
.end method

.method private ready()V
    .registers 4

    .line 267
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 268
    return-void

    .line 270
    :cond_9
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    check-cast v0, Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    .line 271
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;

    invoke-direct {v2, p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 288
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->page(I)V

    .line 289
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2c

    .line 290
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 291
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->styleTerms()V

    .line 293
    :cond_2c
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->flipIn()V

    .line 294
    return-void
.end method

.method private relabel()V
    .registers 5

    .line 544
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 545
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "rd_kicker"

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 546
    if-eqz v1, :cond_26

    .line 547
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->deckTitle()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->upper(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 544
    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 550
    :cond_29
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->page(I)V

    .line 551
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->shuffleBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_43

    .line 552
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->shuffleBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "rd_shuffle"

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    :cond_43
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    if-eqz v2, :cond_4e

    const-string v2, "rd_remove"

    goto :goto_50

    :cond_4e
    const-string v2, "rd_discard"

    :goto_50
    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "rd_glossary"

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 556
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->fillGlossary()V

    .line 557
    return-void
.end method

.method private reshuffle()V
    .registers 3

    .line 897
    const-string v0, "menu_card_actions"

    const-string v1, "action_shuffle_deck"

    invoke-direct {p0, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->menu(Ljava/lang/String;Ljava/lang/String;)V

    .line 898
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 899
    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 900
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 901
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 902
    return-void
.end method

.method private showBook(Z)V
    .registers 4

    .line 391
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    if-eqz p1, :cond_e

    const/4 p1, 0x0

    goto :goto_10

    :cond_e
    const/16 p1, 0x8

    :goto_10
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 392
    return-void
.end method

.method private shuffle()V
    .registers 9

    .line 882
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_8

    .line 883
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->reshuffle()V

    .line 884
    return-void

    .line 886
    :cond_8
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    .line 887
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/4 v5, 0x6

    new-array v5, v5, [F

    const/4 v6, 0x0

    const/4 v7, 0x0

    aput v7, v5, v6

    const/4 v6, 0x1

    aput v2, v5, v6

    const/4 v2, 0x2

    aput v1, v5, v2

    const/4 v1, 0x3

    aput v4, v5, v1

    const/4 v1, 0x4

    aput v3, v5, v1

    const/4 v1, 0x5

    aput v7, v5, v1

    .line 886
    const-string v1, "translationX"

    invoke-static {v0, v1, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 887
    const-wide/16 v1, 0x1c2

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 888
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$11;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$11;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V

    const-wide/16 v2, 0x1a4

    invoke-virtual {v0, v1, v2, v3}, Landroid/support/v4/view/ViewPager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 894
    return-void
.end method

.method private singleHead(Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .registers 6

    .line 695
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 696
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 697
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 698
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->deckTitle()Ljava/lang/String;

    move-result-object v2

    const v3, -0x94a0b8

    invoke-static {v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 699
    const v2, 0x3e0f5c29    # 0.14f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 700
    const-string v2, "rd_kicker"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 701
    const/4 v2, -0x2

    invoke-static {v2, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 704
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v1, :cond_35

    const/high16 v1, 0x42200000    # 40.0f

    goto :goto_37

    :cond_35
    const/high16 v1, 0x41e00000    # 28.0f

    :goto_37
    const/4 v2, 0x2

    invoke-virtual {p1, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 705
    const v1, -0xd5dbe0

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 706
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 707
    const/16 v1, 0x11

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 708
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v1, :cond_56

    const/16 v1, 0x8

    goto :goto_57

    :cond_56
    const/4 v1, 0x6

    :goto_57
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 710
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x7585a6

    const v3, 0x8a7a5a

    filled-new-array {v3, v2, v3}, [I

    move-result-object v2

    invoke-direct {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 712
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 713
    invoke-virtual {v1, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 714
    const/high16 p1, 0x430c0000    # 140.0f

    invoke-direct {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    invoke-static {p1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 715
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 716
    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 717
    return-object v0
.end method

.method private skin(Landroid/view/View;)V
    .registers 19

    .line 584
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v3, "cardScroll"

    const-string v4, "id"

    invoke-static {v2, v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 585
    if-eqz v2, :cond_22e

    const-string v3, "rd_gloss"

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_20

    goto/16 :goto_22e

    .line 588
    :cond_20
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 589
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 590
    iget-object v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v7, "idBox"

    invoke-static {v6, v4, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 591
    const-string v6, "topName"

    invoke-direct {v0, v1, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const-string v7, "middleName"

    invoke-direct {v0, v1, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    const-string v8, "bottomName"

    invoke-direct {v0, v1, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v9, 0x3

    new-array v10, v9, [Landroid/widget/TextView;

    aput-object v6, v10, v3

    const/4 v6, 0x1

    aput-object v7, v10, v6

    const/4 v7, 0x2

    aput-object v8, v10, v7

    .line 592
    const-string v8, "topEncounter"

    invoke-direct {v0, v1, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const-string v11, "middleEncounter"

    invoke-direct {v0, v1, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    .line 593
    const-string v12, "bottomEncounter"

    invoke-direct {v0, v1, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v12

    new-array v13, v9, [Landroid/widget/TextView;

    aput-object v8, v13, v3

    aput-object v11, v13, v6

    aput-object v12, v13, v7

    .line 595
    invoke-virtual {v1, v3, v3, v3, v3}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    .line 596
    const v8, -0x10192d

    invoke-virtual {v1, v8}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 597
    new-instance v8, Landroid/widget/ImageView;

    iget-object v11, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v8, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 598
    iget-object v11, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v12, "rd_paper"

    invoke-static {v11, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 599
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 600
    new-instance v11, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v12}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v3, v11}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 602
    iget-boolean v8, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    const/16 v11, 0xc

    const/high16 v14, 0x3f800000    # 1.0f

    if-nez v8, :cond_cd

    iget-object v8, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget v8, v8, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footHeight:I

    if-lez v8, :cond_cd

    .line 603
    new-instance v8, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v15, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->d:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;

    iget v15, v15, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footHeight:I

    int-to-float v15, v15

    .line 604
    iget-boolean v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v7, :cond_b8

    const v7, 0x3fcccccd    # 1.6f

    goto :goto_ba

    :cond_b8
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_ba
    mul-float v15, v15, v7

    invoke-direct {v0, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v7

    invoke-direct {v8, v12, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 605
    invoke-virtual {v8, v11}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 606
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->footArt()Landroid/widget/ImageView;

    move-result-object v7

    invoke-virtual {v1, v7, v6, v8}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 609
    :cond_cd
    new-instance v7, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v7, v12, v12}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 611
    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 612
    iget-boolean v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/high16 v8, 0x42f00000    # 120.0f

    if-eqz v7, :cond_f3

    .line 613
    const/high16 v7, 0x42080000    # 34.0f

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v15

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {v0, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v11

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v7

    invoke-direct {v0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v8

    invoke-virtual {v2, v15, v11, v7, v8}, Landroid/widget/ScrollView;->setPadding(IIII)V

    goto :goto_108

    .line 615
    :cond_f3
    const/high16 v7, 0x41b00000    # 22.0f

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v11

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v15

    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v7

    invoke-direct {v0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v8

    invoke-virtual {v2, v11, v15, v7, v8}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 617
    :goto_108
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 619
    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 620
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 624
    aget-object v2, v10, v6

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    const-string v7, "PASS"

    invoke-virtual {v7, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 627
    iget-boolean v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->rail:Z

    if-eqz v7, :cond_125

    if-nez v2, :cond_125

    const/4 v7, 0x1

    goto :goto_126

    :cond_125
    const/4 v7, 0x0

    .line 628
    :goto_126
    iget-boolean v8, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    const/4 v11, -0x2

    if-eqz v8, :cond_139

    if-nez v7, :cond_139

    .line 629
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->measure()I

    move-result v15

    invoke-direct {v8, v15, v11, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    :cond_139
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->glossaryPanel()Landroid/widget/LinearLayout;

    move-result-object v8

    invoke-static {v12, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v5, v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 636
    const/4 v8, 0x4

    if-eqz v2, :cond_192

    .line 637
    aget-object v2, v10, v3

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->singleHead(Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {v12, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 639
    nop

    :goto_155
    if-ge v3, v9, :cond_20f

    .line 640
    if-lez v3, :cond_16f

    .line 641
    aget-object v2, v10, v3

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->kicker(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    iget-boolean v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v7, :cond_166

    const/16 v7, 0x1a

    goto :goto_168

    :cond_166
    const/16 v7, 0x12

    :goto_168
    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    :cond_16f
    aget-object v2, v13, v3

    invoke-direct {v0, v2, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->body(Landroid/widget/TextView;Z)V

    .line 644
    aget-object v2, v13, v3

    iget-boolean v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-nez v3, :cond_182

    if-eqz v7, :cond_17f

    const/16 v7, 0x16

    goto :goto_188

    :cond_17f
    const/16 v7, 0xc

    goto :goto_188

    :cond_182
    if-eqz v7, :cond_187

    const/16 v7, 0x8

    goto :goto_188

    :cond_187
    const/4 v7, 0x4

    :goto_188
    invoke-direct {v0, v7}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 639
    add-int/lit8 v3, v3, 0x1

    goto :goto_155

    .line 646
    :cond_192
    if-eqz v7, :cond_1f3

    .line 647
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 648
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 649
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 650
    const/4 v7, 0x0

    :goto_1a2
    if-ge v7, v9, :cond_1eb

    .line 651
    if-lez v7, :cond_1be

    .line 652
    new-instance v15, Landroid/view/View;

    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v15, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 653
    const v9, 0x478a7a5a

    invoke-virtual {v15, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 654
    invoke-direct {v0, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v9

    invoke-static {v9, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 656
    :cond_1be
    aget-object v9, v10, v7

    aget-object v15, v13, v7

    invoke-direct {v0, v9, v15, v7, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->station(Landroid/widget/TextView;Landroid/widget/TextView;IZ)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 657
    const/high16 v15, 0x41e00000    # 28.0f

    if-nez v7, :cond_1cc

    const/4 v6, 0x0

    goto :goto_1d2

    :cond_1cc
    invoke-direct {v0, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v16

    move/from16 v6, v16

    :goto_1d2
    const/4 v12, 0x2

    if-ne v7, v12, :cond_1d7

    const/4 v12, 0x0

    goto :goto_1db

    :cond_1d7
    invoke-direct {v0, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v12

    :goto_1db
    invoke-virtual {v9, v6, v3, v12, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 658
    invoke-static {v3, v11, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x1

    const/4 v9, 0x3

    const/4 v12, -0x1

    goto :goto_1a2

    .line 660
    :cond_1eb
    invoke-direct {v0, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 661
    goto :goto_20f

    .line 662
    :cond_1f3
    const/4 v2, 0x0

    :goto_1f4
    const/4 v6, 0x3

    if-ge v2, v6, :cond_20f

    .line 663
    aget-object v7, v10, v2

    aget-object v9, v13, v2

    invoke-direct {v0, v7, v9, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->station(Landroid/widget/TextView;Landroid/widget/TextView;IZ)Landroid/widget/LinearLayout;

    move-result-object v7

    if-nez v2, :cond_203

    const/4 v9, 0x4

    goto :goto_205

    :cond_203
    const/16 v9, 0x12

    :goto_205
    invoke-direct {v0, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f4

    .line 667
    :cond_20f
    :goto_20f
    const/high16 v2, 0x41300000    # 11.0f

    const/4 v12, 0x2

    invoke-virtual {v4, v12, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 668
    const v2, -0x94a0b8

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 669
    const v2, 0x800005

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 670
    const/16 v2, 0x12

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 672
    invoke-direct {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->fill(Landroid/view/View;)I

    .line 673
    return-void

    .line 586
    :cond_22e
    :goto_22e
    return-void
.end method

.method private spine()V
    .registers 4

    .line 955
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setPivotX(F)V

    .line 956
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x44610000    # 900.0f

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setCameraDistance(F)V

    .line 957
    return-void
.end method

.method private start()Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;
    .registers 3

    .line 534
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->running:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    if-eqz v0, :cond_9

    .line 535
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->running:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-virtual {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->stop()V

    .line 537
    :cond_9
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;-><init>()V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->running:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    .line 538
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->running:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 539
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->running:Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    return-object v0
.end method

.method private station(Landroid/widget/TextView;Landroid/widget/TextView;IZ)Landroid/widget/LinearLayout;
    .registers 12

    .line 735
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 736
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 738
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_12

    move-object p3, v3

    goto :goto_18

    :cond_12
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    invoke-static {v2, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->mapKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    .line 739
    :goto_18
    if-nez p3, :cond_1b

    goto :goto_34

    :cond_1b
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rd_map_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v2, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 740
    :goto_34
    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    if-eqz v3, :cond_9e

    .line 741
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 742
    new-instance v5, Landroid/widget/ImageView;

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 743
    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 744
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 745
    invoke-static {v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->circle(Landroid/view/View;)V

    .line 746
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 748
    new-instance v3, Landroid/view/View;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 749
    const v5, -0x7585a6

    invoke-direct {p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    invoke-static {v1, v5, v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 750
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 752
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v3, :cond_7e

    const/high16 v3, 0x42700000    # 60.0f

    goto :goto_80

    :cond_7e
    const/high16 v3, 0x42600000    # 56.0f

    :goto_80
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    invoke-static {v5, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 753
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v5, :cond_93

    const/high16 v5, 0x41800000    # 16.0f

    goto :goto_95

    :cond_93
    const/high16 v5, 0x41400000    # 12.0f

    :goto_95
    invoke-direct {p0, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 754
    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 757
    :cond_9e
    iget-boolean v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->tablet:Z

    if-eqz v3, :cond_a5

    const/high16 v3, 0x41e00000    # 28.0f

    goto :goto_a7

    :cond_a5
    const/high16 v3, 0x41c00000    # 24.0f

    :goto_a7
    const/4 v4, 0x2

    invoke-virtual {p1, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 758
    const v3, -0xd5dbe0

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 759
    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 760
    const v3, 0x800003

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 761
    invoke-direct {p0, p2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->body(Landroid/widget/TextView;Z)V

    .line 762
    const/4 v3, 0x1

    const/4 v4, -0x2

    if-eqz p4, :cond_ee

    .line 763
    const/16 p4, 0x10

    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 764
    invoke-static {v1, v4, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p1, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 766
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 767
    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 769
    const/16 p3, 0xe

    invoke-direct {p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 770
    return-object p1

    .line 773
    :cond_ee
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 774
    invoke-virtual {p4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 775
    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p4, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 779
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 780
    invoke-virtual {p4, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 781
    invoke-static {v1, v4, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 782
    return-object v0
.end method

.method private styleTerms()V
    .registers 15

    .line 564
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    if-nez v0, :cond_5

    .line 565
    return-void

    .line 567
    :cond_5
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "app"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "glossary_on"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 568
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->isEnabled()Z

    move-result v1

    .line 569
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v5, "rd_elder_sign"

    invoke-static {v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 570
    const v5, -0x6e7b27

    if-eqz v0, :cond_30

    const v6, -0xe9e7da

    goto :goto_33

    :cond_30
    const v6, -0x6e7b27

    :goto_33
    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 571
    new-instance v8, Landroid/graphics/drawable/LayerDrawable;

    const/4 v6, 0x2

    new-array v6, v6, [Landroid/graphics/drawable/Drawable;

    .line 572
    if-eqz v0, :cond_43

    const v7, -0x6e7b27

    goto :goto_44

    :cond_43
    const/4 v7, 0x0

    :goto_44
    if-eqz v0, :cond_47

    goto :goto_4a

    :cond_47
    const v5, -0xc0bdb3

    :goto_4a
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v10

    invoke-static {v7, v5, v9, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    aput-object v5, v6, v2

    aput-object v4, v6, v3

    invoke-direct {v8, v6}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 573
    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v10

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v11

    invoke-direct {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v12

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v13

    const/4 v9, 0x1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 574
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 575
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 576
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    if-eqz v1, :cond_8a

    goto :goto_8d

    :cond_8a
    const v0, 0x3ee66666    # 0.45f

    :goto_8d
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setAlpha(F)V

    .line 577
    return-void
.end method

.method private switchLang(Ljava/lang/String;)V
    .registers 7

    .line 503
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->start()Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    move-result-object v0

    .line 505
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "app"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "glossary_on"

    const/4 v4, 0x1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 506
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    check-cast v1, Lio/github/javormin/eldritchcompanion/GUI/DeckGallery;

    .line 507
    const-string v2, "ru"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 508
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-virtual {v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/DeckGallery;->setLangRu(Landroid/view/View;)V

    goto :goto_40

    .line 509
    :cond_2d
    const-string v2, "bg"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 510
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-virtual {v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/DeckGallery;->setLangBg(Landroid/view/View;)V

    goto :goto_40

    .line 512
    :cond_3b
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-virtual {v1, p1}, Lio/github/javormin/eldritchcompanion/GUI/DeckGallery;->setLangEn(Landroid/view/View;)V

    .line 514
    :goto_40
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "rd_terms_map"

    invoke-static {p1, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    .line 515
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->relabel()V

    .line 516
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 517
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->styleTerms()V

    .line 518
    const/16 p1, 0x13

    invoke-virtual {v0, p1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->play(IZ)V

    .line 519
    return-void
.end method

.method private switchTerms()V
    .registers 4

    .line 522
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    .line 523
    return-void

    .line 525
    :cond_9
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->start()Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;

    move-result-object v0

    .line 526
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    check-cast v1, Lio/github/javormin/eldritchcompanion/GUI/DeckGallery;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/DeckGallery;->setGlossaryToggle(Landroid/view/View;)V

    .line 527
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->styleTerms()V

    .line 528
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->fillGlossary()V

    .line 529
    const/16 v1, 0xc

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->play(IZ)V

    .line 530
    return-void
.end method

.method private text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 676
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method

.method private toggleGlossary()V
    .registers 4

    .line 867
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->glossOpen:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->glossOpen:Z

    .line 868
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->bookIcon:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->glossOpen:Z

    if-eqz v1, :cond_10

    const v1, -0x6e7b27

    goto :goto_13

    :cond_10
    const v1, -0x161613

    :goto_13
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 869
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->fillGlossary()V

    .line 870
    return-void
.end method
