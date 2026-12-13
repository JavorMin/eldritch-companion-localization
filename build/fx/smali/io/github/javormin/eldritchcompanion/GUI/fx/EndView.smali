.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;
.super Landroid/widget/FrameLayout;
.source "EndView.java"


# static fields
.field private static final BAND_WEIGHT:I = 0x2a

.field private static final COLUMN_DP:I = 0x190

.field private static final DANGER_BORDER:I = -0x1fd7d1

.field private static final DANGER_FILL:I = 0x1fb3121b

.field private static final DANGER_TEXT:I = -0x8586

.field private static final HALO_DP:I = 0x44

.field private static final ICON_DP:I = 0x2c

.field private static final ICON_OVERLAP_DP:I = 0x1e

.field private static final SIDE_WEIGHT:I = 0x37


# instance fields
.field private final a:Landroid/app/Activity;

.field private final onConfirm:Ljava/lang/Runnable;

.field private final rail:Z

.field private final reduced:Z

.field private settled:Z

.field private final tablet:Z


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 4

    .line 74
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 75
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    .line 76
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->reduced:Z

    .line 77
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tablet(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    .line 78
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->landscape(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    .line 79
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->onConfirm:Ljava/lang/Runnable;

    .line 80
    const p1, -0xe9e7da

    invoke-virtual {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setBackgroundColor(I)V

    .line 81
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setClickable(Z)V

    .line 82
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setClipChildren(Z)V

    .line 83
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->build()V

    .line 84
    return-void
.end method

.method static synthetic access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->close()V

    return-void
.end method

.method static synthetic access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->confirm()V

    return-void
.end method

.method static synthetic access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)Ljava/lang/Runnable;
    .registers 1

    .line 31
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->onConfirm:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)Landroid/app/Activity;
    .registers 1

    .line 31
    iget-object p0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    return-object p0
.end method

.method private band()Landroid/view/View;
    .registers 9

    .line 141
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 142
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const v3, 0x3e99999a    # 0.3f

    invoke-direct {v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 143
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rd_ao_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lio/github/javormin/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 144
    const v2, 0x3ed70a3d    # 0.42f

    invoke-virtual {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 145
    invoke-static {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 146
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 150
    iget-boolean v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    const/4 v3, 0x2

    const/4 v4, 0x1

    const v5, 0x1a161826

    const/4 v6, 0x0

    const/4 v7, 0x3

    if-eqz v2, :cond_64

    .line 151
    new-array v2, v7, [I

    aput v5, v2, v6

    const v5, 0x40161826

    aput v5, v2, v4

    const v4, -0x66e9e7da

    aput v4, v2, v3

    goto :goto_72

    .line 152
    :cond_64
    new-array v2, v7, [I

    aput v5, v2, v6

    const v5, 0x59161826

    aput v5, v2, v4

    const v4, -0xe9e7da

    aput v4, v2, v3

    :goto_72
    new-array v3, v7, [F

    fill-array-data v3, :array_a8

    .line 150
    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    if-eqz v1, :cond_9e

    .line 155
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 156
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->hFade()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    :cond_9e
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$2;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$2;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    return-object v0

    nop

    :array_a8
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private body()Landroid/view/View;
    .registers 17

    .line 187
    move-object/from16 v0, p0

    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 191
    iget-boolean v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    const v8, -0xe9e7da

    const/4 v9, 0x0

    if-eqz v1, :cond_1a

    const/4 v1, 0x0

    goto :goto_1d

    :cond_1a
    const v1, -0xe9e7da

    :goto_1d
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 193
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 194
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 195
    const/high16 v1, 0x41c00000    # 24.0f

    invoke-direct {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    invoke-direct {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v1

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v4

    invoke-virtual {v6, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 197
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->launcherIcon()Landroid/view/View;

    move-result-object v1

    const/high16 v2, 0x42880000    # 68.0f

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    invoke-static {v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 198
    iget-boolean v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    if-eqz v3, :cond_57

    const/4 v3, 0x0

    goto :goto_59

    :cond_57
    const/16 v3, -0x2a

    .line 197
    :goto_59
    invoke-direct {v0, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rd_ao_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lio/github/javormin/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, -0x4a5404

    invoke-static {v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 202
    const/16 v11, 0x11

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 203
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v3, 0xe

    invoke-direct {v0, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v4, "rd_end_title"

    invoke-static {v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    const/high16 v12, 0x42300000    # 44.0f

    if-eqz v4, :cond_ad

    const/high16 v4, 0x42300000    # 44.0f

    goto :goto_af

    :cond_ad
    const/high16 v4, 0x42000000    # 32.0f

    :goto_af
    const v5, -0x161613

    invoke-static {v1, v2, v4, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 206
    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-static {v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 207
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 208
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/4 v4, 0x6

    invoke-direct {v0, v2, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 211
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x6e7b27

    const v13, 0x9184d9

    filled-new-array {v13, v5, v13}, [I

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 213
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    if-eqz v2, :cond_f0

    const/high16 v2, 0x43200000    # 160.0f

    goto :goto_f2

    :cond_f0
    const/high16 v2, 0x430c0000    # 140.0f

    :goto_f2
    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v5

    invoke-static {v2, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v5, 0xc

    invoke-direct {v0, v2, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v5, "rd_end_body"

    invoke-static {v2, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    const/high16 v13, 0x41700000    # 15.0f

    if-eqz v5, :cond_11c

    const/high16 v5, 0x41700000    # 15.0f

    goto :goto_11e

    :cond_11c
    const/high16 v5, 0x41500000    # 13.0f

    :goto_11e
    const v14, -0x4d4936

    invoke-static {v1, v2, v5, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 216
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 217
    const/4 v2, 0x0

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-virtual {v1, v2, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 218
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    if-eqz v2, :cond_135

    const/high16 v2, 0x43a50000    # 330.0f

    goto :goto_137

    :cond_135
    const/high16 v2, 0x438c0000    # 280.0f

    :goto_137
    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 219
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-direct {v0, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    const/4 v14, -0x1

    if-eqz v2, :cond_160

    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    invoke-static {v14, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    goto :goto_164

    .line 223
    :cond_160
    invoke-static {v14, v9, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    .line 222
    :goto_164
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v2, "rd_end_confirm"

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    const/high16 v15, 0x41800000    # 16.0f

    if-eqz v2, :cond_178

    const/high16 v2, 0x41800000    # 16.0f

    goto :goto_17a

    :cond_178
    const/high16 v2, 0x41700000    # 15.0f

    :goto_17a
    const v4, -0x1fd7d1

    const v5, 0x1fb3121b

    const v3, -0x8586

    invoke-direct/range {v0 .. v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->button(Ljava/lang/String;FIII)Landroid/widget/TextView;

    move-result-object v1

    .line 227
    invoke-direct {v0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$4;

    invoke-direct {v3, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$4;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    const/16 v4, 0xaa

    invoke-static {v1, v2, v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 233
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    if-eqz v2, :cond_19d

    const/high16 v2, 0x42480000    # 50.0f

    goto :goto_19f

    :cond_19d
    const/high16 v2, 0x42380000    # 46.0f

    :goto_19f
    invoke-direct {v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    invoke-static {v14, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-direct {v0, v2, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    iget-object v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v2, "rd_end_cancel"

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    if-eqz v2, :cond_1bd

    const/high16 v2, 0x41800000    # 16.0f

    goto :goto_1c1

    :cond_1bd
    const/high16 v15, 0x41600000    # 14.0f

    const/high16 v2, 0x41600000    # 14.0f

    :goto_1c1
    const v4, -0xc0bdb3

    const/4 v5, 0x0

    const v3, -0x161613

    invoke-direct/range {v0 .. v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->button(Ljava/lang/String;FIII)Landroid/widget/TextView;

    move-result-object v1

    .line 237
    invoke-direct {v0, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$5;

    invoke-direct {v3, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$5;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    const/16 v4, 0x78

    invoke-static {v1, v2, v4, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 243
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    if-eqz v2, :cond_1e1

    const/high16 v12, 0x42400000    # 48.0f

    :cond_1e1
    invoke-direct {v0, v12}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    invoke-static {v14, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v3, 0x8

    invoke-direct {v0, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    iget-boolean v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    if-nez v1, :cond_1f7

    .line 245
    return-object v6

    .line 248
    :cond_1f7
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 249
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    if-eqz v2, :cond_203

    const/4 v8, 0x0

    :cond_203
    invoke-virtual {v1, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 250
    invoke-virtual {v1, v9}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 251
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x43c80000    # 400.0f

    invoke-direct {v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    .line 252
    iget-boolean v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    if-eqz v4, :cond_216

    const/4 v14, -0x2

    .line 253
    :cond_216
    iget-boolean v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    if-eqz v4, :cond_21c

    const/16 v7, 0x11

    :cond_21c
    invoke-direct {v2, v3, v14, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 251
    invoke-virtual {v1, v6, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    return-object v1
.end method

.method private build()V
    .registers 8

    .line 96
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 99
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 100
    const/high16 v1, 0x42c80000    # 100.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 101
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 102
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->band()Landroid/view/View;

    move-result-object v3

    .line 105
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->body()Landroid/view/View;

    move-result-object v4

    .line 106
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->rail:Z

    const/4 v6, -0x1

    if-eqz v5, :cond_4c

    .line 108
    const/high16 v5, 0x425c0000    # 55.0f

    invoke-static {v1, v6, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    const/high16 v3, 0x42340000    # 45.0f

    invoke-static {v1, v6, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5e

    .line 112
    :cond_4c
    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v6, v1, v5}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    const/high16 v3, 0x42680000    # 58.0f

    invoke-static {v6, v1, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    :goto_5e
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    const/high16 v3, 0x42300000    # 44.0f

    const/high16 v4, 0x42100000    # 36.0f

    if-eqz v1, :cond_6b

    const/high16 v1, 0x42300000    # 44.0f

    goto :goto_6d

    :cond_6b
    const/high16 v1, 0x42100000    # 36.0f

    :goto_6d
    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v1

    .line 118
    iget-boolean v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->tablet:Z

    if-eqz v5, :cond_76

    goto :goto_78

    :cond_76
    const/high16 v3, 0x42100000    # 36.0f

    :goto_78
    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    const v4, 0x800035

    invoke-direct {v0, v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 119
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 120
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 121
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->closeButton()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    invoke-virtual {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setFocusableInTouchMode(Z)V

    .line 125
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->requestFocus()Z

    .line 126
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$1;

    invoke-direct {v0, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$1;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    invoke-virtual {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 136
    return-void
.end method

.method private button(Ljava/lang/String;FIII)Landroid/widget/TextView;
    .registers 7

    .line 284
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-static {v0, p1, p2, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 285
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 286
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result p2

    const/high16 p3, 0x41000000    # 8.0f

    invoke-direct {p0, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result p3

    invoke-static {p5, p4, p2, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 287
    return-object p1
.end method

.method private close()V
    .registers 4

    .line 315
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->settled:Z

    if-eqz v0, :cond_5

    .line 316
    return-void

    .line 318
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->settled:Z

    .line 319
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->reduced:Z

    if-eqz v1, :cond_18

    const-wide/16 v1, 0x96

    goto :goto_1a

    :cond_18
    const-wide/16 v1, 0xb4

    :goto_1a
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$7;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$7;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    .line 320
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 325
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 326
    return-void
.end method

.method private closeButton()Landroid/view/View;
    .registers 7

    .line 170
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 171
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 172
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v3, "rd_ic_close"

    invoke-static {v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 173
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    const/16 v5, 0x11

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v2, "rd_close"

    invoke-static {v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 175
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$3;

    invoke-direct {v2, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$3;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    const/16 v3, 0x78

    invoke-static {v0, v1, v3, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 181
    return-object v0
.end method

.method private confirm()V
    .registers 3

    .line 334
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->settled:Z

    if-eqz v0, :cond_5

    .line 335
    return-void

    .line 337
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->settled:Z

    .line 338
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 339
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$8;

    invoke-direct {v1, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$8;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;)V

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->close(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V

    .line 347
    return-void
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 91
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 87
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private enter()V
    .registers 6

    .line 304
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setAlpha(F)V

    .line 305
    iget-boolean v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->reduced:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_1c

    .line 306
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 307
    return-void

    .line 309
    :cond_1c
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->setTranslationY(F)V

    .line 310
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0xdc

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v3, 0x3f4ccccd    # 0.8f

    const v4, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v4, v3, v4, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 311
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 312
    return-void
.end method

.method private gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 295
    int-to-float p2, p2

    invoke-direct {p0, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 296
    const/4 p2, 0x1

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 297
    return-object p1
.end method

.method private static halo()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 270
    new-instance v0, Landroid/graphics/drawable/PaintDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/PaintDrawable;-><init>()V

    .line 271
    new-instance v1, Landroid/graphics/drawable/shapes/OvalShape;

    invoke-direct {v1}, Landroid/graphics/drawable/shapes/OvalShape;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/PaintDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 272
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$6;

    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$6;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/PaintDrawable;->setShaderFactory(Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;)V

    .line 280
    return-object v0
.end method

.method private launcherIcon()Landroid/view/View;
    .registers 7

    .line 259
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 260
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 261
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->halo()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 262
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 264
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 265
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    const/16 v5, 0x11

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    return-object v0
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 4

    .line 66
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 67
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;

    invoke-direct {v1, p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 68
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {p0, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    invoke-direct {v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->enter()V

    .line 71
    return-void
.end method

.method private wrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 2

    .line 291
    const/4 v0, -0x2

    invoke-static {v0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method
