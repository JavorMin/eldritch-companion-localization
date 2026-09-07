.class public final Lreynier/eldritchcompanion/GUI/fx/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;
    }
.end annotation


# static fields
.field public static final ACCENT:I = -0x6e7b27

.field public static final ACCENT_LIGHT:I = -0x4a5404

.field public static final ACCENT_TINT:I = 0x1f9184d9

.field public static final BG:I = -0xe9e7da

.field public static final BORDER:I = -0xc0bdb3

.field public static final MUTED:I = -0x6c6855

.field public static final SEG_ACTIVE:I = -0xbdc596

.field public static final SEG_TEXT:I = -0xa0b01

.field public static final TEXT:I = -0x161613

.field public static final TEXT2:I = -0x4d4936

.field private static caslon:Landroid/graphics/Typeface;

.field public static irisPending:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Z)V
    .registers 2

    .line 30
    invoke-static {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->press(Landroid/view/View;Z)V

    return-void
.end method

.method public static caslon(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 58
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon:Landroid/graphics/Typeface;

    if-nez v0, :cond_10

    .line 59
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/se-caslon-ant.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon:Landroid/graphics/Typeface;

    .line 61
    :cond_10
    sget-object p0, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static circle(Landroid/view/View;)V
    .registers 2

    .line 203
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$2;

    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 209
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 210
    return-void
.end method

.method public static detach(Landroid/view/View;)V
    .registers 2

    .line 313
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 314
    if-eqz v0, :cond_b

    .line 315
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 317
    :cond_b
    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
    .registers 2

    .line 53
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 84
    const-string v0, "drawable"

    invoke-static {p0, v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 85
    if-nez p1, :cond_a

    const/4 p0, 0x0

    goto :goto_12

    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_12
    return-object p0
.end method

.method public static kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 4

    .line 159
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, p1, v0, p2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p0

    .line 160
    const p1, 0x3dcccccd    # 0.1f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 161
    return-object p0
.end method

.method public static leftEdge(IF)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 140
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 141
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 142
    const/16 p0, 0x8

    new-array p0, p0, [F

    const/4 v1, 0x0

    aput p1, p0, v1

    const/4 v1, 0x1

    aput p1, p0, v1

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput v2, p0, v1

    const/4 v1, 0x3

    aput v2, p0, v1

    const/4 v1, 0x4

    aput v2, p0, v1

    const/4 v1, 0x5

    aput v2, p0, v1

    const/4 v1, 0x6

    aput p1, p0, v1

    const/4 v1, 0x7

    aput p1, p0, v1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 143
    return-object v0
.end method

.method public static lighten(Landroid/view/View;)V
    .registers 4

    .line 307
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 308
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->LIGHTEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 309
    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 310
    return-void
.end method

.method public static lp(II)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 172
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public static lp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 176
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method public static oval(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 102
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 103
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 104
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 105
    if-lez p2, :cond_11

    .line 106
    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 108
    :cond_11
    return-object v0
.end method

.method private static press(Landroid/view/View;Z)V
    .registers 7

    .line 262
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 263
    const v2, 0x3f75c28f    # 0.96f

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1a

    const v4, 0x3f75c28f    # 0.96f

    goto :goto_1c

    :cond_1a
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_1c
    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_23

    goto :goto_25

    :cond_23
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_25
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 264
    if-nez p1, :cond_39

    .line 265
    const/4 p1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 266
    return-void

    .line 268
    :cond_39
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    .line 269
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    const/16 v1, 0x14

    new-array v1, v1, [F

    fill-array-data v1, :array_52

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 271
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 272
    return-void

    :array_52
    .array-data 4
        0x3f8f5c29    # 1.12f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f8f5c29    # 1.12f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f8f5c29    # 1.12f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public static rect(IIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 91
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 92
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 93
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 94
    int-to-float p0, p3

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 95
    if-lez p2, :cond_15

    .line 96
    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 98
    :cond_15
    return-object v0
.end method

.method public static reducedMotion(Landroid/content/Context;)Z
    .registers 3

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "animator_duration_scale"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p0

    const/4 v0, 0x0

    cmpl-float p0, p0, v0

    if-nez p0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method public static resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 71
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static ring(Landroid/view/View;F)V
    .registers 10

    .line 276
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 277
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    const v2, 0x1020002

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 278
    instance-of v2, v1, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_a1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    if-nez v2, :cond_1b

    goto/16 :goto_a1

    .line 281
    :cond_1b
    check-cast v1, Landroid/widget/FrameLayout;

    .line 282
    const/4 v2, 0x2

    new-array v3, v2, [I

    new-array v2, v2, [I

    .line 283
    invoke-virtual {p0, v3}, Landroid/view/View;->getLocationInWindow([I)V

    .line 284
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    .line 286
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 287
    const v5, -0x736e7b27

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v0, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v7, 0x0

    invoke-static {v7, v5, v6, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 288
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v6

    invoke-direct {p1, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 289
    aget v5, v3, v7

    aget v6, v2, v7

    sub-int/2addr v5, v6

    iput v5, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 290
    const/4 v5, 0x1

    aget v3, v3, v5

    aget v2, v2, v5

    sub-int/2addr v3, v2

    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 291
    invoke-virtual {v1, v4, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 292
    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v3, v5

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 293
    invoke-static {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    add-float/2addr v0, v5

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v2, 0x1c2

    invoke-virtual {p0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Lreynier/eldritchcompanion/GUI/fx/Ui$6;

    invoke-direct {p1, v1, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui$6;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;)V

    .line 294
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 299
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 300
    return-void

    .line 279
    :cond_a1
    :goto_a1
    return-void
.end method

.method public static round(Landroid/view/View;F)V
    .registers 3

    .line 214
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$3;

    invoke-direct {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$3;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 220
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setClipToOutline(Z)V

    .line 221
    return-void
.end method

.method public static row(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 2

    .line 165
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 166
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 167
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 168
    return-object v0
.end method

.method public static segmented(Landroid/view/ViewGroup;)V
    .registers 8

    .line 184
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 185
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x0

    const v4, -0xc0bdb3

    invoke-static {v3, v4, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 186
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v2, v4, v5, v1}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 187
    const/4 v1, 0x0

    :goto_31
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_78

    .line 188
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 189
    invoke-virtual {v2}, Landroid/widget/Button;->isEnabled()Z

    move-result v4

    .line 190
    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_53

    const v5, -0xbdc596

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v0, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v5, v3, v3, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    goto :goto_54

    :cond_53
    const/4 v5, 0x0

    :goto_54
    invoke-virtual {v2, v5}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 191
    if-eqz v4, :cond_5d

    const v4, -0xa0b01

    goto :goto_60

    :cond_5d
    const v4, -0x161613

    :goto_60
    invoke-virtual {v2, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 192
    const/4 v4, 0x2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v4, v5}, Landroid/widget/Button;->setTextSize(IF)V

    .line 193
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 194
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 195
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setMinWidth(I)V

    .line 196
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setMinHeight(I)V

    .line 187
    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    .line 198
    :cond_78
    invoke-virtual {p0}, Landroid/view/ViewGroup;->requestLayout()V

    .line 199
    return-void
.end method

.method public static selectionRing(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;
    .registers 7

    .line 321
    const/4 v0, 0x0

    if-nez p1, :cond_11

    .line 322
    const p1, -0xc0bdb3

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v0, p1, p0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0

    .line 324
    :cond_11
    new-instance p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/graphics/drawable/Drawable;

    const v2, 0x469184d9

    const/high16 v3, 0x40a00000    # 5.0f

    .line 325
    invoke-static {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    aput-object v2, v1, v0

    const/4 v2, 0x1

    const v3, -0x6e7b27

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v0, v3, p0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    aput-object p0, v1, v2

    invoke-direct {p1, v1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 326
    return-object p1
.end method

.method public static str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 80
    const-string v0, "string"

    invoke-static {p0, v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static streak(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFI)V
    .registers 16

    .line 376
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 377
    invoke-virtual {p0, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 378
    const/high16 p2, 0x43340000    # 180.0f

    add-float/2addr p4, p2

    invoke-virtual {p0, p4}, Landroid/graphics/Canvas;->rotate(F)V

    .line 379
    new-instance p2, Landroid/graphics/LinearGradient;

    const/4 p3, 0x3

    new-array v5, p3, [I

    fill-array-data v5, :array_3a

    new-array v6, p3, [F

    fill-array-data v6, :array_44

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v0, p2

    move v3, p5

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 382
    invoke-virtual {p1, p7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 383
    neg-float p2, p6

    const/high16 p3, 0x40000000    # 2.0f

    div-float v2, p2, p3

    div-float v4, p6, p3

    move-object v0, p0

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 384
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 385
    return-void

    nop

    :array_3a
    .array-data 4
        -0xa0b01
        -0x662a3103
        0xd5cefd
    .end array-data

    :array_44
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static tap(Landroid/view/View;FILjava/lang/Runnable;)V
    .registers 11

    .line 232
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v2

    .line 233
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$4;

    invoke-direct {v0, v2, p0}, Lreynier/eldritchcompanion/GUI/fx/Ui$4;-><init>(ZLandroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 246
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$5;

    move-object v1, v0

    move-object v3, p3

    move-object v4, p0

    move v5, p1

    move v6, p2

    invoke-direct/range {v1 .. v6}, Lreynier/eldritchcompanion/GUI/fx/Ui$5;-><init>(ZLjava/lang/Runnable;Landroid/view/View;FI)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    return-void
.end method

.method public static text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .registers 5

    .line 149
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 152
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 153
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 154
    return-object v0
.end method

.method public static vGradient([I[F)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 116
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[FF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static vGradient([I[FF)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 121
    new-instance v0, Landroid/graphics/drawable/PaintDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/PaintDrawable;-><init>()V

    .line 124
    const/4 v1, 0x0

    cmpl-float v1, p2, v1

    if-lez v1, :cond_e

    .line 125
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/PaintDrawable;->setCornerRadius(F)V

    goto :goto_16

    .line 127
    :cond_e
    new-instance p2, Landroid/graphics/drawable/shapes/RectShape;

    invoke-direct {p2}, Landroid/graphics/drawable/shapes/RectShape;-><init>()V

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/PaintDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 129
    :goto_16
    new-instance p2, Lreynier/eldritchcompanion/GUI/fx/Ui$1;

    invoke-direct {p2, p0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$1;-><init>([I[F)V

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/PaintDrawable;->setShaderFactory(Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;)V

    .line 135
    return-object v0
.end method
