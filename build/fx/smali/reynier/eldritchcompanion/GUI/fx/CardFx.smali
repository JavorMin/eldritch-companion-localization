.class public final Lreynier/eldritchcompanion/GUI/fx/CardFx;
.super Ljava/lang/Object;
.source "CardFx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lreynier/eldritchcompanion/GUI/fx/CardFx$D;
    }
.end annotation


# static fields
.field private static final DECKS:[Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

.field private static final GLOSS_LABEL_TAG:Ljava/lang/String; = "rd_gloss_label"

.field private static final GLOSS_TAG:Ljava/lang/String; = "rd_gloss"

.field private static final INK:I = -0xd5dbe0

.field private static final INK_MUTED:I = -0x94a0b8

.field private static final PANEL_BG:I = 0x148a7a5a

.field private static final PANEL_INK:I = -0xb5c0d0

.field private static final PAPER:I = -0x10192d

.field private static final PASS:Ljava/lang/String; = "PASS"

.field private static final RULE:I = -0x7585a6


# instance fields
.field private final a:Landroid/app/Activity;

.field private bookBtn:Landroid/view/View;

.field private bookIcon:Landroid/widget/ImageView;

.field private content:Landroid/view/ViewGroup;

.field private final d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

.field private discardBtn:Landroid/widget/TextView;

.field private final discardPile:Z

.field private glossOpen:Z

.field private host:Landroid/widget/FrameLayout;

.field private final key:Ljava/lang/String;

.field private langRow:Landroid/view/ViewGroup;

.field private meta:Landroid/widget/TextView;

.field private pager:Landroid/support/v4/view/ViewPager;

.field private final reduced:Z

.field private shuffleBtn:Landroid/widget/TextView;

.field private termsMap:Ljava/lang/String;

.field private thumb:Landroid/widget/ImageView;

.field private title:Landroid/widget/TextView;

.field private toggle:Landroid/widget/Button;


# direct methods
.method static constructor <clinit>()V
    .registers 20

    .line 94
    const/16 v0, 0x15

    new-array v0, v0, [Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    new-instance v10, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v2, "AMERICAS"

    const-string v3, "rd_deck_americas"

    const-string v4, "americas"

    const v5, -0xc22396

    const/16 v6, 0xbe

    const v7, 0x3e8f5c29    # 0.28f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v1, 0x0

    aput-object v10, v0, v1

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v12, "EUROPE"

    const-string v13, "rd_deck_europe"

    const-string v14, "europe"

    const/16 v15, -0x5bb9

    const/16 v16, 0xbe

    const v17, 0x3e8f5c29    # 0.28f

    const/high16 v18, 0x3f800000    # 1.0f

    const/16 v19, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v19}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "ASIA"

    const-string v5, "rd_deck_asia"

    const-string v6, "asia"

    const v7, -0x3f8201

    const/16 v8, 0xbe

    const v9, 0x3e8f5c29    # 0.28f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "GENERAL"

    const-string v5, "rd_deck_general"

    const-string v6, "general"

    const v7, -0x161613

    const/high16 v9, 0x3e800000    # 0.25f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "ANTARCTICA-WEST"

    const-string v5, "rd_deck_ant_west"

    const-string v6, "mountain"

    const v7, -0x2b4c29

    const v9, 0x3e8f5c29    # 0.28f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "ANTARCTICA-EAST"

    const-string v5, "rd_deck_ant_east"

    const-string v6, "outpost"

    const v7, -0x2b4cd2

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "ANTARCTICA-RESEARCH"

    const-string v5, "rd_deck_ant_research"

    const-string v6, "ant_research"

    const v7, -0x1f75b6

    const/16 v8, 0x118

    const v9, 0x3ecccccd    # 0.4f

    const v10, 0x3e99999a    # 0.3f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "AFRICA"

    const-string v5, "rd_deck_africa"

    const-string v6, "africa"

    const v7, -0x2665c6

    const/16 v8, 0xbe

    const v9, 0x3e8f5c29    # 0.28f

    const/high16 v10, 0x3f800000    # 1.0f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "EGYPT"

    const-string v5, "rd_deck_egypt"

    const-string v6, "egypt"

    const v7, -0xfa9b2

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "DREAMLANDS"

    const-string v5, "rd_deck_dreamlands"

    const-string v6, "dreamlands"

    const v7, -0x4323b3

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "GATE"

    const-string v5, "rd_deck_gate"

    const-string v6, "gate"

    const v7, -0x6e7b27

    const/16 v8, 0x12c

    const v9, 0x3ee66666    # 0.45f

    const/high16 v10, 0x3f000000    # 0.5f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "EXPEDITION"

    const-string v5, "rd_deck_expedition"

    const-string v6, "expedition"

    const v7, -0x1c3ea6

    const/16 v8, 0xf0

    const v9, 0x3e99999a    # 0.3f

    const/4 v11, 0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "RESEARCH"

    const-string v5, "rd_deck_research"

    const-string v6, "research"

    const v7, -0x161613

    const/16 v8, 0x118

    const v9, 0x3ecccccd    # 0.4f

    const v10, 0x3f19999a    # 0.6f

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "MYSTIC_RUINS"

    const-string v5, "rd_deck_mystic"

    const-string v6, "mystic_ruins"

    const v7, -0xb07201

    const/16 v8, 0xaa

    const v9, 0x3eb33333    # 0.35f

    const v10, 0x3e6147ae    # 0.22f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "DREAM-QUEST"

    const-string v5, "rd_deck_dreamq"

    const-string v6, "dream_quest"

    const v7, -0xf8530

    const/16 v8, 0x104

    const/high16 v10, 0x3f000000    # 0.5f

    const/4 v11, 0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "DISASTER"

    const-string v5, "rd_deck_disaster"

    const-string v6, "disaster"

    const v7, -0x1fd7d1

    const/16 v8, 0x140

    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "DEVASTATION"

    const-string v5, "rd_deck_devastation"

    const-string v6, "devastation"

    const v7, -0x175789

    const/16 v8, 0x12c

    const v9, 0x3ecccccd    # 0.4f

    const/high16 v10, 0x3f800000    # 1.0f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "SPECIAL-1"

    const-string v5, "rd_deck_special"

    const-string v6, "general"

    const v7, -0x802f3a

    const/16 v8, 0xbe

    const/high16 v9, 0x3e800000    # 0.25f

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "SPECIAL-2"

    const-string v5, "rd_deck_special"

    const-string v6, "general"

    const v7, -0xb02e73

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "SPECIAL-3"

    const-string v5, "rd_deck_special"

    const-string v6, "general"

    const v7, -0xca3b81

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const-string v4, "DISCARD"

    const-string v5, "rd_deck_discard"

    const-string v6, "general"

    const v7, -0xa6a294

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sput-object v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    .line 161
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    .line 162
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "DECK"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 163
    if-nez p1, :cond_1e

    sget-object p1, Lreynier/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    iget-object p1, p1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->key:Ljava/lang/String;

    :cond_1e
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    .line 164
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->deck(Ljava/lang/String;)Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    move-result-object v0

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    .line 165
    const-string v0, "DISCARD"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    .line 166
    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/CardFx;Landroid/view/View;)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->skin(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->ready()V

    return-void
.end method

.method static synthetic access$1000(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->reshuffle()V

    return-void
.end method

.method static synthetic access$1100(Lreynier/eldritchcompanion/GUI/fx/CardFx;)Landroid/app/Activity;
    .registers 1

    .line 55
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1200(Lreynier/eldritchcompanion/GUI/fx/CardFx;)Landroid/widget/FrameLayout;
    .registers 1

    .line 55
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/CardFx;I)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->page(I)V

    return-void
.end method

.method static synthetic access$300(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->back()V

    return-void
.end method

.method static synthetic access$400(Lreynier/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 55
    invoke-direct {p0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->menu(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->shuffle()V

    return-void
.end method

.method static synthetic access$600(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardCard()V

    return-void
.end method

.method static synthetic access$700(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggleGlossary()V

    return-void
.end method

.method static synthetic access$800(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 1

    .line 55
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->switchTerms()V

    return-void
.end method

.method static synthetic access$900(Lreynier/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;)V
    .registers 2

    .line 55
    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->switchLang(Ljava/lang/String;)V

    return-void
.end method

.method private art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 382
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rd_deck_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 155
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

    .line 156
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {v0, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->build()V

    .line 157
    return-void
.end method

.method private back()V
    .registers 5

    .line 800
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_a

    .line 801
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 802
    return-void

    .line 804
    :cond_a
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->deckBack()Landroid/view/View;

    move-result-object v0

    .line 805
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 806
    const/high16 v1, -0x3d4c0000    # -90.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setRotationY(F)V

    .line 807
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->rotationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x104

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 808
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 809
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xf0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x118

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 810
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->enter()Landroid/view/animation/PathInterpolator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$13;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$13;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 816
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 817
    return-void
.end method

.method private body(Landroid/widget/TextView;Z)V
    .registers 5

    .line 671
    const/4 v0, 0x2

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 672
    const v0, -0xd5dbe0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 673
    const/4 v0, 0x0

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 674
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 675
    if-eqz p2, :cond_1a

    const/4 p2, 0x1

    goto :goto_1d

    :cond_1a
    const p2, 0x800003

    :goto_1d
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 676
    return-void
.end method

.method private build()V
    .registers 8

    .line 180
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 181
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 183
    :cond_11
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "rd_terms_map"

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    .line 184
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    .line 185
    const-string v0, "viewpager"

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    .line 187
    const-string v0, "zLangEn"

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 188
    if-nez v0, :cond_3c

    const/4 v0, 0x0

    goto :goto_42

    :cond_3c
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :goto_42
    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    .line 189
    const-string v0, "zGlossaryToggle"

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->find(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    .line 190
    if-eqz v0, :cond_53

    .line 191
    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 194
    :cond_53
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 195
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-static {v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 196
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    if-eqz v2, :cond_68

    .line 197
    invoke-static {v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 199
    :cond_68
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 200
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 201
    const v2, -0xe9e7da

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 203
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->header()Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    new-instance v2, Landroid/view/View;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 207
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget v5, v5, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->hue:I

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 208
    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-static {v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    .line 211
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v1, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    if-eqz v1, :cond_c9

    .line 215
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->footer()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    :cond_c9
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$1;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 232
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$2;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$2;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 238
    return-void
.end method

.method private cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 3

    .line 272
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static deck(Ljava/lang/String;)Lreynier/eldritchcompanion/GUI/fx/CardFx$D;
    .registers 7

    .line 128
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_15

    aget-object v4, v0, v3

    .line 129
    iget-object v5, v4, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->key:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 130
    return-object v4

    .line 128
    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 133
    :cond_15
    sget-object p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->DECKS:[Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    aget-object p0, p0, v2

    return-object p0
.end method

.method private deckBack()Landroid/view/View;
    .registers 5

    .line 838
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 839
    const v1, -0xe9e7da

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 840
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const v3, 0x3e99999a    # 0.3f

    invoke-direct {v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 841
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v2, v2, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 842
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 843
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x44610000    # 900.0f

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setCameraDistance(F)V

    .line 844
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float v3, v3, v2

    invoke-virtual {v1, v3}, Landroid/support/v4/view/ViewPager;->setCameraDistance(F)V

    .line 845
    return-object v0
.end method

.method private deckTitle()Ljava/lang/String;
    .registers 4

    .line 375
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    const-string v1, "SPECIAL-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v2, v2, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->title:Ljava/lang/String;

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    const/16 v2, 0x2d

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 378
    :cond_32
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v1, v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->title:Ljava/lang/String;

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private discardCard()V
    .registers 4

    .line 785
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_c

    .line 786
    const-string v0, "menu_card_actions"

    const-string v1, "action_discard_card"

    invoke-direct {p0, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->menu(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    return-void

    .line 789
    :cond_c
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x43d20000    # 420.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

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

    const-wide/16 v1, 0x17c

    .line 790
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$12;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$12;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    .line 791
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 796
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 797
    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 169
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private enter()Landroid/view/animation/PathInterpolator;
    .registers 5

    .line 849
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    const v2, 0x3f4ccccd    # 0.8f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v1, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    return-object v0
.end method

.method private fill(Landroid/view/View;)V
    .registers 11

    .line 712
    const-string v0, "rd_gloss"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 713
    if-nez v0, :cond_b

    .line 714
    return-void

    .line 716
    :cond_b
    :goto_b
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_16

    .line 717
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_b

    .line 719
    :cond_16
    const-string v1, "rd_gloss_label"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 720
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v4, "rd_glossary"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->upper(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 722
    const/4 v3, 0x3

    const-string v4, "topEncounter"

    const-string v5, "middleEncounter"

    const-string v6, "bottomEncounter"

    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_3f
    if-ge v6, v3, :cond_57

    aget-object v7, v4, v6

    .line 723
    invoke-direct {p0, p1, v7}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x20

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 722
    add-int/lit8 v6, v6, 0x1

    goto :goto_3f

    .line 725
    :cond_57
    nop

    .line 726
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Fx;->tokens(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_65
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 727
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Fx;->swapTerm(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 728
    if-nez v4, :cond_7a

    .line 729
    goto :goto_65

    .line 731
    :cond_7a
    new-instance v6, Landroid/text/SpannableStringBuilder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "]"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 732
    new-instance v3, Landroid/text/style/StyleSpan;

    invoke-direct {v3, v2}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v8, 0x21

    invoke-virtual {v6, v3, v5, v7, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 734
    const-string v3, "  \u2014  ["

    invoke-virtual {v6, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const/16 v4, 0x5d

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 735
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const/high16 v4, 0x41400000    # 12.0f

    const v7, -0xb5c0d0

    const-string v8, ""

    invoke-static {v3, v8, v4, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    .line 736
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 737
    const/4 v4, 0x0

    const v6, 0x3fb9999a    # 1.45f

    invoke-virtual {v3, v4, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 738
    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 739
    add-int/lit8 v1, v1, 0x1

    .line 740
    goto :goto_65

    .line 741
    :cond_d7
    iget-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->glossOpen:Z

    if-eqz p1, :cond_df

    if-lez v1, :cond_df

    const/4 p1, 0x0

    goto :goto_e1

    :cond_df
    const/16 p1, 0x8

    :goto_e1
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 742
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 743
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f6

    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    :cond_f6
    iput v5, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 744
    return-void
.end method

.method private fillGlossary()V
    .registers 3

    .line 706
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_15

    .line 707
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->fill(Landroid/view/View;)V

    .line 706
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 709
    :cond_15
    return-void
.end method

.method private find(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 173
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 174
    if-nez p1, :cond_c

    const/4 p1, 0x0

    goto :goto_12

    :cond_c
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_12
    return-object p1
.end method

.method private flipIn()V
    .registers 5

    .line 821
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_5

    .line 822
    return-void

    .line 824
    :cond_5
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->deckBack()Landroid/view/View;

    move-result-object v0

    .line 825
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->host:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 826
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    const/high16 v2, -0x3d4c0000    # -90.0f

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setRotationY(F)V

    .line 827
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->rotationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x154

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->enter()Landroid/view/animation/PathInterpolator;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 828
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->rotationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x104

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 829
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;

    invoke-direct {v2, p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 834
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 835
    return-void
.end method

.method private footArt()Landroid/widget/ImageView;
    .registers 4

    .line 857
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/CardFx$15;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget v2, v2, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->footFocus:F

    invoke-direct {v0, p0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx$15;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;Landroid/content/Context;F)V

    .line 879
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget-boolean v1, v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->footContain:Z

    if-eqz v1, :cond_16

    .line 880
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 882
    :cond_16
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v1, v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 883
    const/high16 v1, 0x437f0000    # 255.0f

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget v2, v2, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->footAlpha:F

    mul-float v2, v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageAlpha(I)V

    .line 884
    new-instance v1, Landroid/graphics/ColorMatrix;

    invoke-direct {v1}, Landroid/graphics/ColorMatrix;-><init>()V

    .line 885
    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 886
    new-instance v2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 887
    return-object v0
.end method

.method private footer()Landroid/widget/LinearLayout;
    .registers 8

    .line 406
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 407
    const v1, -0xe9e7da

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 408
    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 409
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v4, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    if-eqz v1, :cond_63

    .line 411
    const/high16 v1, 0x42500000    # 52.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 412
    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 413
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/CardFx$9;

    invoke-direct {v3, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$9;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    invoke-static {v1, v2, v5, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 421
    :cond_63
    const-string v1, "zLangEn"

    const-string v2, "en"

    invoke-direct {p0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->lang(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    const-string v1, "zLangRu"

    const-string v2, "ru"

    invoke-direct {p0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->lang(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    const-string v1, "zLangBg"

    const-string v2, "bg"

    invoke-direct {p0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->lang(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    return-object v0
.end method

.method private gap(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 583
    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 585
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 586
    return-object v0
.end method

.method private ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 7

    .line 367
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0x161613

    invoke-static {v0, p1, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 368
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 369
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 370
    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v0

    int-to-float v0, v0

    const/16 v1, 0x78

    invoke-static {p1, v0, v1, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 371
    return-object p1
.end method

.method private glossaryPanel()Landroid/widget/LinearLayout;
    .registers 8

    .line 681
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 682
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 683
    const-string v1, "rd_gloss"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 684
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    const v4, 0x148a7a5a

    const v5, -0x7585a6

    invoke-static {v4, v5, v1, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 685
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 687
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 688
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 689
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v5, "rd_ic_book"

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 690
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    const v6, -0x94a0b8

    invoke-virtual {v4, v6, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 691
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 692
    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-static {v5, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v4, "rd_glossary"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 694
    const-string v4, "rd_gloss_label"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 695
    const/4 v4, -0x2

    invoke-static {v4, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 697
    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 698
    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 699
    const/4 v2, -0x1

    invoke-static {v2, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 701
    return-object v0
.end method

.method private header()Landroid/widget/LinearLayout;
    .registers 14

    .line 279
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 280
    const v1, -0xe9e7da

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 281
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 283
    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    new-instance v4, Lreynier/eldritchcompanion/GUI/fx/CardFx$4;

    invoke-direct {v4, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$4;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v5, "rd_ic_arrow_left"

    const/16 v6, 0x18

    invoke-direct {p0, v5, v6, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->iconButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    .line 288
    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 283
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    iput-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    .line 291
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget-object v4, v4, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 292
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->round(Landroid/view/View;F)V

    .line 293
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    invoke-static {v3, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 294
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 295
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    invoke-virtual {v0, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 298
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 299
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->deckTitle()Ljava/lang/String;

    move-result-object v8

    const/high16 v9, 0x41700000    # 15.0f

    const v10, -0x161613

    invoke-static {v7, v8, v9, v10}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    .line 300
    const-string v8, "sans-serif-medium"

    const/4 v9, 0x0

    invoke-static {v8, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 301
    iget-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 302
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 303
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-static {v7, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v3, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v10, ""

    const/high16 v11, 0x41300000    # 11.0f

    const v12, -0x6c6855

    invoke-static {v6, v10, v11, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->meta:Landroid/widget/TextView;

    .line 306
    invoke-static {v7, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    .line 308
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 309
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->meta:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 310
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v9, v8, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 311
    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 312
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    iget-boolean v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    if-eqz v1, :cond_10a

    .line 315
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$5;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$5;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v3, "rd_remove"

    invoke-direct {p0, v3, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    .line 321
    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    invoke-static {v8, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_13a

    .line 323
    :cond_10a
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$6;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$6;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v3, "rd_shuffle"

    invoke-direct {p0, v3, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->shuffleBtn:Landroid/widget/TextView;

    .line 329
    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    invoke-static {v8, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$7;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$7;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v3, "rd_discard"

    invoke-direct {p0, v3, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->ghost(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    .line 336
    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    invoke-static {v8, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    :goto_13a
    const/16 v1, 0x12

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    new-instance v4, Lreynier/eldritchcompanion/GUI/fx/CardFx$8;

    invoke-direct {v4, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$8;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    const-string v6, "rd_ic_book"

    invoke-direct {p0, v6, v1, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->iconButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    .line 345
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->bookIcon:Landroid/widget/ImageView;

    .line 346
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v4, "rd_glossary"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 347
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->showBook()V

    .line 348
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    return-object v0
.end method

.method private iconButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/view/View;
    .registers 8

    .line 358
    new-instance p3, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 359
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 360
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 361
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float p2, p2

    invoke-direct {p0, p2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p2

    const/16 v2, 0x11

    invoke-direct {p1, v1, p2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p3, v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    const/high16 p1, 0x41000000    # 8.0f

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/16 p2, 0x78

    invoke-static {p3, p1, p2, p4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 363
    return-object p3
.end method

.method private kicker(Landroid/widget/TextView;)Landroid/widget/TextView;
    .registers 4

    .line 617
    const/4 v0, 0x2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 618
    const v0, -0x94a0b8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 619
    const v0, 0x3dcccccd    # 0.1f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 620
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 621
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 622
    return-object p1
.end method

.method private lang(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 433
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "id"

    invoke-static {v1, v2, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 434
    if-eqz p1, :cond_20

    .line 435
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/CardFx$10;

    invoke-direct {v2, p0, p2}, Lreynier/eldritchcompanion/GUI/fx/CardFx$10;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;Ljava/lang/String;)V

    invoke-static {p1, v0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 442
    :cond_20
    return-void
.end method

.method private menu(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 755
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-direct {v0, v1, v2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    .line 756
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v1

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v3, "menu"

    invoke-static {v2, v3, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1, v0}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 757
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {p1, v1, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-interface {v0, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    .line 758
    return-void
.end method

.method private page(I)V
    .registers 8

    .line 387
    sget-object v0, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/Decks;->getDeck(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 388
    if-eqz v0, :cond_8a

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_8a

    .line 391
    :cond_11
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_1d

    .line 392
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 394
    :cond_1d
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lreynier/eldritchcompanion/Card;

    .line 395
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->title:Landroid/widget/TextView;

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->deckTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->meta:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v5, "rd_card"

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v1, Lreynier/eldritchcompanion/Card;->ID:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "  \u00b7  "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 397
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Fx;->left(II)I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v3, "rd_left"

    invoke-static {v0, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 396
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 398
    iget-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    if-eqz p1, :cond_89

    .line 399
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->thumb:Landroid/widget/ImageView;

    iget-object v0, v1, Lreynier/eldritchcompanion/Card;->region:Ljava/lang/String;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->deck(Ljava/lang/String;)Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    move-result-object v0

    iget-object v0, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->art(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 401
    :cond_89
    return-void

    .line 389
    :cond_8a
    :goto_8a
    return-void
.end method

.method private ready()V
    .registers 4

    .line 242
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 243
    return-void

    .line 245
    :cond_9
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    check-cast v0, Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    .line 246
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/CardFx$3;

    invoke-direct {v2, p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$3;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 263
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->page(I)V

    .line 264
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2a

    .line 265
    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 266
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->styleTerms()V

    .line 268
    :cond_2a
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->flipIn()V

    .line 269
    return-void
.end method

.method private relabel()V
    .registers 4

    .line 479
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->page(I)V

    .line 480
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->shuffleBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_18

    .line 481
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "rd_shuffle"

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 483
    :cond_18
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    iget-boolean v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    if-eqz v2, :cond_23

    const-string v2, "rd_remove"

    goto :goto_25

    :cond_23
    const-string v2, "rd_discard"

    :goto_25
    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 484
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v2, "rd_glossary"

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 485
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->fillGlossary()V

    .line 486
    return-void
.end method

.method private reshuffle()V
    .registers 3

    .line 777
    const-string v0, "menu_card_actions"

    const-string v1, "action_shuffle_deck"

    invoke-direct {p0, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->menu(Ljava/lang/String;Ljava/lang/String;)V

    .line 778
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 779
    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 780
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 781
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 782
    return-void
.end method

.method private showBook()V
    .registers 3

    .line 354
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->bookBtn:Landroid/view/View;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    const/16 v1, 0x8

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 355
    return-void
.end method

.method private shuffle()V
    .registers 7

    .line 762
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->reduced:Z

    if-eqz v0, :cond_8

    .line 763
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->reshuffle()V

    .line 764
    return-void

    .line 766
    :cond_8
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x6

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v2, 0x1

    .line 767
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    aput v5, v1, v2

    const/4 v2, 0x2

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    int-to-float v4, v4

    aput v4, v1, v2

    const/4 v2, 0x3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    aput v5, v1, v2

    const/4 v2, 0x4

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v4

    int-to-float v4, v4

    aput v4, v1, v2

    const/4 v2, 0x5

    aput v3, v1, v2

    .line 766
    const-string v2, "translationX"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1c2

    .line 767
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 768
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->pager:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/CardFx$11;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$11;-><init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V

    const-wide/16 v2, 0x1a4

    invoke-virtual {v0, v1, v2, v3}, Landroid/support/v4/view/ViewPager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 774
    return-void
.end method

.method private singleHead(Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .registers 6

    .line 591
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 592
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 593
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 594
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->deckTitle()Ljava/lang/String;

    move-result-object v2

    const v3, -0x94a0b8

    invoke-static {v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 595
    const v2, 0x3e0f5c29    # 0.14f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 596
    const/4 v2, -0x2

    invoke-static {v2, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 599
    const/4 v1, 0x2

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 600
    const v1, -0xd5dbe0

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 601
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 602
    const/16 v1, 0x11

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 603
    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x3

    new-array v2, v2, [I

    fill-array-data v2, :array_7e

    invoke-direct {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 607
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 608
    invoke-virtual {v1, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 609
    const/high16 p1, 0x430c0000    # 140.0f

    invoke-direct {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    invoke-static {p1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 610
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 611
    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 612
    return-object v0

    :array_7e
    .array-data 4
        0x8a7a5a
        -0x7585a6
        0x8a7a5a
    .end array-data
.end method

.method private skin(Landroid/view/View;)V
    .registers 18

    .line 513
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v3, "id"

    const-string v4, "cardScroll"

    invoke-static {v2, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 514
    if-eqz v2, :cond_171

    const-string v4, "rd_gloss"

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_20

    goto/16 :goto_171

    .line 517
    :cond_20
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 518
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 519
    iget-object v6, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v7, "idBox"

    invoke-static {v6, v3, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 520
    const/4 v6, 0x3

    new-array v7, v6, [Landroid/widget/TextView;

    const-string v8, "topName"

    invoke-direct {v0, v1, v8}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    aput-object v8, v7, v4

    const-string v8, "middleName"

    invoke-direct {v0, v1, v8}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v7, v9

    const-string v8, "bottomName"

    invoke-direct {v0, v1, v8}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    const/4 v10, 0x2

    aput-object v8, v7, v10

    .line 521
    new-array v8, v6, [Landroid/widget/TextView;

    const-string v11, "topEncounter"

    invoke-direct {v0, v1, v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    aput-object v11, v8, v4

    const-string v11, "middleEncounter"

    invoke-direct {v0, v1, v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    aput-object v11, v8, v9

    .line 522
    const-string v11, "bottomEncounter"

    invoke-direct {v0, v1, v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    aput-object v11, v8, v10

    .line 524
    invoke-virtual {v1, v4, v4, v4, v4}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    .line 525
    const v11, -0x10192d

    invoke-virtual {v1, v11}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 526
    new-instance v11, Landroid/widget/ImageView;

    iget-object v12, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v11, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 527
    iget-object v12, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v13, "rd_paper"

    invoke-static {v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 528
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 529
    new-instance v12, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v13}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v11, v4, v12}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 531
    iget-boolean v11, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    const/16 v12, 0xc

    if-nez v11, :cond_bf

    iget-object v11, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget v11, v11, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->footHeight:I

    if-lez v11, :cond_bf

    .line 532
    new-instance v11, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v14, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->d:Lreynier/eldritchcompanion/GUI/fx/CardFx$D;

    iget v14, v14, Lreynier/eldritchcompanion/GUI/fx/CardFx$D;->footHeight:I

    int-to-float v14, v14

    .line 533
    invoke-direct {v0, v14}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v14

    invoke-direct {v11, v13, v14}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 534
    invoke-virtual {v11, v12}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 535
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->footArt()Landroid/widget/ImageView;

    move-result-object v14

    invoke-virtual {v1, v14, v9, v11}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 538
    :cond_bf
    new-instance v11, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v11, v13, v13}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 540
    invoke-virtual {v2, v11}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    const/high16 v11, 0x41b00000    # 22.0f

    invoke-direct {v0, v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v14

    invoke-direct {v0, v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v15

    invoke-direct {v0, v11}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v11

    const/high16 v12, 0x42f00000    # 120.0f

    invoke-direct {v0, v12}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v12

    invoke-virtual {v2, v14, v15, v11, v12}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 542
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 544
    invoke-static {v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->detach(Landroid/view/View;)V

    .line 545
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 549
    aget-object v2, v7, v9

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    const-string v11, "PASS"

    invoke-virtual {v11, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 551
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->glossaryPanel()Landroid/widget/LinearLayout;

    move-result-object v11

    const/4 v12, -0x2

    invoke-static {v13, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 554
    const/4 v11, 0x4

    const/16 v14, 0x12

    if-eqz v2, :cond_13a

    .line 555
    aget-object v2, v7, v4

    invoke-direct {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->singleHead(Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {v13, v12}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    nop

    :goto_112
    if-ge v4, v6, :cond_155

    .line 558
    if-lez v4, :cond_123

    .line 559
    aget-object v2, v7, v4

    invoke-direct {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->kicker(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {v0, v14}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    :cond_123
    aget-object v2, v8, v4

    invoke-direct {v0, v2, v9}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->body(Landroid/widget/TextView;Z)V

    .line 562
    aget-object v2, v8, v4

    if-nez v4, :cond_12f

    const/16 v12, 0xc

    goto :goto_130

    :cond_12f
    const/4 v12, 0x4

    :goto_130
    invoke-direct {v0, v12}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    add-int/lit8 v4, v4, 0x1

    goto :goto_112

    .line 565
    :cond_13a
    nop

    :goto_13b
    if-ge v4, v6, :cond_155

    .line 566
    aget-object v2, v7, v4

    aget-object v9, v8, v4

    invoke-direct {v0, v2, v9, v4}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->station(Landroid/widget/TextView;Landroid/widget/TextView;I)Landroid/widget/LinearLayout;

    move-result-object v2

    if-nez v4, :cond_149

    const/4 v9, 0x4

    goto :goto_14b

    :cond_149
    const/16 v9, 0x12

    :goto_14b
    invoke-direct {v0, v9}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    add-int/lit8 v4, v4, 0x1

    goto :goto_13b

    .line 570
    :cond_155
    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v3, v10, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 571
    const v2, -0x94a0b8

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 572
    const v2, 0x800005

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 573
    invoke-direct {v0, v14}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->gap(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    invoke-direct {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->fill(Landroid/view/View;)V

    .line 576
    return-void

    .line 515
    :cond_171
    :goto_171
    return-void
.end method

.method private station(Landroid/widget/TextView;Landroid/widget/TextView;I)Landroid/widget/LinearLayout;
    .registers 11

    .line 627
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 628
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 630
    iget-boolean v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->discardPile:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_12

    move-object p3, v3

    goto :goto_18

    :cond_12
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->key:Ljava/lang/String;

    invoke-static {v2, p3}, Lreynier/eldritchcompanion/GUI/fx/Fx;->mapKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    .line 631
    :goto_18
    if-nez p3, :cond_1b

    goto :goto_34

    :cond_1b
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rd_map_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v2, p3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 632
    :goto_34
    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    if-eqz v3, :cond_90

    .line 633
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 634
    new-instance v5, Landroid/widget/ImageView;

    iget-object v6, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 635
    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 636
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 637
    invoke-static {v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->circle(Landroid/view/View;)V

    .line 638
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 640
    new-instance v3, Landroid/view/View;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 641
    const v5, -0x7585a6

    invoke-direct {p0, p3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v6

    invoke-static {v1, v5, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 642
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v3

    invoke-static {v5, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 645
    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 646
    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    :cond_90
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 650
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 651
    const/4 v4, 0x2

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-virtual {p1, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 652
    const v4, -0xd5dbe0

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 653
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 654
    const v4, 0x800003

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 655
    const/4 v4, -0x2

    invoke-static {v2, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 657
    invoke-direct {p0, p2, v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->body(Landroid/widget/TextView;Z)V

    .line 658
    invoke-static {v2, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    .line 660
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 661
    invoke-virtual {v3, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    invoke-static {v1, v4, p3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 663
    return-object v0
.end method

.method private styleTerms()V
    .registers 15

    .line 493
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    if-nez v0, :cond_5

    .line 494
    return-void

    .line 496
    :cond_5
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "app"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "glossary_on"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 497
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->isEnabled()Z

    move-result v1

    .line 498
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v5, "rd_elder_sign"

    invoke-static {v4, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 499
    const v5, -0x6e7b27

    if-eqz v0, :cond_30

    const v6, -0xe9e7da

    goto :goto_33

    :cond_30
    const v6, -0x6e7b27

    :goto_33
    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 500
    new-instance v6, Landroid/graphics/drawable/LayerDrawable;

    const/4 v7, 0x2

    new-array v7, v7, [Landroid/graphics/drawable/Drawable;

    .line 501
    if-eqz v0, :cond_43

    const v8, -0x6e7b27

    goto :goto_44

    :cond_43
    const/4 v8, 0x0

    :goto_44
    if-eqz v0, :cond_47

    goto :goto_4a

    :cond_47
    const v5, -0xc0bdb3

    :goto_4a
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v10

    invoke-static {v8, v5, v9, v10}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    aput-object v5, v7, v2

    aput-object v4, v7, v3

    invoke-direct {v6, v7}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 502
    const/4 v9, 0x1

    const/high16 v2, 0x41700000    # 15.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v10

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v11

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v12

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->dp(F)I

    move-result v13

    move-object v8, v6

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 503
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 504
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 505
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    if-eqz v1, :cond_8b

    goto :goto_8e

    :cond_8b
    const v0, 0x3ee66666    # 0.45f

    :goto_8e
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setAlpha(F)V

    .line 506
    return-void
.end method

.method private switchLang(Ljava/lang/String;)V
    .registers 7

    .line 445
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Reveal;

    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/Reveal;-><init>()V

    .line 446
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 448
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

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

    .line 449
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    check-cast v1, Lreynier/eldritchcompanion/GUI/DeckGallery;

    .line 450
    const-string v2, "ru"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 451
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-virtual {v1, p1}, Lreynier/eldritchcompanion/GUI/DeckGallery;->setLangRu(Landroid/view/View;)V

    goto :goto_46

    .line 452
    :cond_33
    const-string v2, "bg"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    .line 453
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-virtual {v1, p1}, Lreynier/eldritchcompanion/GUI/DeckGallery;->setLangBg(Landroid/view/View;)V

    goto :goto_46

    .line 455
    :cond_41
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-virtual {v1, p1}, Lreynier/eldritchcompanion/GUI/DeckGallery;->setLangEn(Landroid/view/View;)V

    .line 457
    :goto_46
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "rd_terms_map"

    invoke-static {p1, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->termsMap:Ljava/lang/String;

    .line 458
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->showBook()V

    .line 459
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->relabel()V

    .line 460
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->langRow:Landroid/view/ViewGroup;

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 461
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->styleTerms()V

    .line 462
    const/16 p1, 0x13

    invoke-virtual {v0, p1, v3}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->play(IZ)V

    .line 463
    return-void
.end method

.method private switchTerms()V
    .registers 4

    .line 466
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    .line 467
    return-void

    .line 469
    :cond_9
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Reveal;

    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/Reveal;-><init>()V

    .line 470
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->content:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->snap(Landroid/view/View;)V

    .line 471
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    check-cast v1, Lreynier/eldritchcompanion/GUI/DeckGallery;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->toggle:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/DeckGallery;->setGlossaryToggle(Landroid/view/View;)V

    .line 472
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->styleTerms()V

    .line 473
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->fillGlossary()V

    .line 474
    const/16 v1, 0xc

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->play(IZ)V

    .line 475
    return-void
.end method

.method private text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 579
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->a:Landroid/app/Activity;

    const-string v1, "id"

    invoke-static {v0, v1, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    return-object p1
.end method

.method private toggleGlossary()V
    .registers 4

    .line 747
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->glossOpen:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->glossOpen:Z

    .line 748
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx;->bookIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_e

    const v0, -0x6e7b27

    goto :goto_11

    :cond_e
    const v0, -0x161613

    :goto_11
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v0, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 749
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->fillGlossary()V

    .line 750
    return-void
.end method
