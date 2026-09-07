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

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method

.method public static caslon(Landroid/content/Context;)Landroid/graphics/Typeface;
    .registers 2

    .line 57
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon:Landroid/graphics/Typeface;

    if-nez v0, :cond_10

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/se-caslon-ant.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon:Landroid/graphics/Typeface;

    .line 60
    :cond_10
    sget-object p0, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static circle(Landroid/view/View;)V
    .registers 2

    .line 161
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Ui$2;

    invoke-direct {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 167
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 168
    return-void
.end method

.method public static detach(Landroid/view/View;)V
    .registers 2

    .line 181
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 182
    if-eqz v0, :cond_b

    .line 183
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 185
    :cond_b
    return-void
.end method

.method public static dp(Landroid/content/Context;F)I
    .registers 2

    .line 52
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

    .line 83
    const-string v0, "drawable"

    invoke-static {p0, v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 84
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

    .line 139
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

    .line 140
    const p1, 0x3dcccccd    # 0.1f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 141
    return-object p0
.end method

.method public static lighten(Landroid/view/View;)V
    .registers 4

    .line 175
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 176
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->LIGHTEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 177
    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 178
    return-void
.end method

.method public static lp(II)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 152
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public static lp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 156
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method public static oval(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 101
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 102
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 103
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 104
    if-lez p2, :cond_11

    .line 105
    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 107
    :cond_11
    return-object v0
.end method

.method public static rect(IIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 90
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 91
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 92
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 93
    int-to-float p0, p3

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 94
    if-lez p2, :cond_15

    .line 95
    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 97
    :cond_15
    return-object v0
.end method

.method public static reducedMotion(Landroid/content/Context;)Z
    .registers 3

    .line 65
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

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static row(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 2

    .line 145
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 146
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 147
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 148
    return-object v0
.end method

.method public static selectionRing(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;
    .registers 7

    .line 189
    const/4 v0, 0x0

    if-nez p1, :cond_11

    .line 190
    const p1, -0xc0bdb3

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v0, p1, p0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->oval(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0

    .line 192
    :cond_11
    new-instance p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/graphics/drawable/Drawable;

    const v2, 0x469184d9

    const/high16 v3, 0x40a00000    # 5.0f

    .line 193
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

    .line 194
    return-object p1
.end method

.method public static str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 79
    const-string v0, "string"

    invoke-static {p0, v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->resId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static streak(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFI)V
    .registers 16

    .line 244
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 245
    invoke-virtual {p0, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 246
    const/high16 p2, 0x43340000    # 180.0f

    add-float/2addr p4, p2

    invoke-virtual {p0, p4}, Landroid/graphics/Canvas;->rotate(F)V

    .line 247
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

    .line 250
    invoke-virtual {p1, p7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 251
    neg-float p2, p6

    const/high16 p3, 0x40000000    # 2.0f

    div-float v2, p2, p3

    div-float v4, p6, p3

    move-object v0, p0

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 252
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 253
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

.method public static text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .registers 5

    .line 129
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 132
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 133
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 134
    return-object v0
.end method

.method public static vGradient([I[F)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 115
    new-instance v0, Landroid/graphics/drawable/PaintDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/PaintDrawable;-><init>()V

    .line 116
    new-instance v1, Landroid/graphics/drawable/shapes/RectShape;

    invoke-direct {v1}, Landroid/graphics/drawable/shapes/RectShape;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/PaintDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 117
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Ui$1;

    invoke-direct {v1, p0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$1;-><init>([I[F)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/PaintDrawable;->setShaderFactory(Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;)V

    .line 123
    return-object v0
.end method
