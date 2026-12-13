.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;
.super Landroid/view/View;
.source "SkyView.java"


# static fields
.field private static final COLOR:[I

.field private static final COUNT:[I

.field private static final FADE_MS:I = 0x384

.field private static final FADE_STAGGER_MS:I = 0xfa

.field private static final LAYER_ALPHA:F = 0.55f

.field private static final METEOR_MAX_Y:F = 270.0f

.field private static final METEOR_MAX_Y_BAND:F = 80.0f

.field private static final SIZE:[F


# instance fields
.field private band:Z

.field private final density:F

.field private fadeAt:J

.field private mAngle:F

.field private mDur:F

.field private mTravel:F

.field private meteorAt:J

.field private final meteorPaint:Landroid/graphics/Paint;

.field private final meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

.field private mx:F

.field private my:F

.field private final paint:Landroid/graphics/Paint;

.field private final reduced:Z

.field private sky:Landroid/graphics/Shader;

.field private stars:[[F


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 22
    const/16 v0, 0x1e

    const/16 v1, 0xa

    const/16 v2, 0xf0

    const/16 v3, 0x55

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    .line 23
    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_26

    sput-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->SIZE:[F

    .line 24
    const v0, -0x2d3103

    const v1, -0xa0b01

    const v2, -0x161613

    filled-new-array {v2, v0, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COLOR:[I

    return-void

    :array_26
    .array-data 4
        0x3f99999a    # 1.2f
        0x40000000    # 2.0f
        0x40200000    # 2.5f
        0x40400000    # 3.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 90
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorPaint:Landroid/graphics/Paint;

    .line 45
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x7fffffff

    and-long/2addr v1, v3

    const-wide/16 v3, 0x1

    or-long/2addr v1, v3

    invoke-direct {v0, v1, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    .line 91
    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    .line 92
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->density:F

    .line 93
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->setWillNotDraw(Z)V

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->nextGap()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    .line 95
    return-void
.end method

.method public static band(Landroid/content/Context;)Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;
    .registers 2

    .line 84
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;

    invoke-direct {v0, p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;-><init>(Landroid/content/Context;)V

    .line 85
    const/4 p0, 0x1

    iput-boolean p0, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->band:Z

    .line 86
    return-object v0
.end method

.method private drawMeteor(Landroid/graphics/Canvas;J)Z
    .registers 20

    .line 187
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    iget v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    cmpl-float v3, v3, v5

    if-nez v3, :cond_74

    .line 188
    iget-wide v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    cmp-long v3, v1, v6

    if-gez v3, :cond_13

    .line 189
    return v4

    .line 191
    :cond_13
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/high16 v6, 0x4034000000000000L    # 20.0

    const-wide/high16 v8, 0x4074000000000000L    # 320.0

    invoke-virtual {v3, v6, v7, v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v10

    double-to-float v3, v10

    iget v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v3, v3, v10

    iput v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mx:F

    .line 192
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    iget-boolean v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->band:Z

    if-eqz v10, :cond_2d

    const-wide/high16 v10, 0x4054000000000000L    # 80.0

    goto :goto_32

    :cond_2d
    const-wide v10, 0x4070e00000000000L    # 270.0

    :goto_32
    const-wide/high16 v12, 0x4024000000000000L    # 10.0

    invoke-virtual {v3, v12, v13, v10, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v10

    double-to-float v3, v10

    iget v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v3, v3, v10

    iput v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->my:F

    .line 193
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v10, 0x4046800000000000L    # 45.0

    invoke-virtual {v3, v6, v7, v10, v11}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v6

    double-to-float v3, v6

    iput v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mAngle:F

    .line 194
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v6, 0x4066800000000000L    # 180.0

    invoke-virtual {v3, v6, v7, v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v6

    double-to-float v3, v6

    iget v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v3, v3, v6

    iput v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mTravel:F

    .line 195
    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v6, 0x408c200000000000L    # 900.0

    const-wide v8, 0x4095e00000000000L    # 1400.0

    invoke-virtual {v3, v6, v7, v8, v9}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v6

    double-to-float v3, v6

    iput v3, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    .line 196
    iput-wide v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    .line 198
    :cond_74
    iget-wide v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    sub-long v6, v1, v6

    long-to-float v3, v6

    iget v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    div-float/2addr v3, v6

    .line 199
    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v7, v3, v6

    if-ltz v7, :cond_8c

    .line 200
    iput v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    .line 201
    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->nextGap()J

    move-result-wide v5

    add-long/2addr v1, v5

    iput-wide v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    .line 202
    return v4

    .line 204
    :cond_8c
    sub-float v1, v6, v3

    mul-float v1, v1, v1

    sub-float v1, v6, v1

    .line 205
    iget v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mAngle:F

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 206
    iget v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mx:F

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    iget v8, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mTravel:F

    mul-float v7, v7, v8

    mul-float v7, v7, v1

    add-float v10, v2, v7

    .line 207
    iget v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->my:F

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    iget v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mTravel:F

    mul-float v4, v4, v5

    mul-float v4, v4, v1

    add-float v11, v2, v4

    .line 208
    const v2, 0x3da3d70a    # 0.08f

    div-float/2addr v3, v2

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float v2, v2, v3

    sub-float/2addr v6, v1

    mul-float v2, v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v15

    .line 209
    iget-object v9, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorPaint:Landroid/graphics/Paint;

    iget v12, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->mAngle:F

    const/high16 v1, 0x42dc0000    # 110.0f

    iget v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v13, v2, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    iget v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v14, v2, v1

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->streak(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFI)V

    .line 210
    const/4 v1, 0x1

    return v1
.end method

.method private fadeEnd()J
    .registers 7

    .line 79
    iget-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeAt:J

    sget-object v2, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    array-length v2, v2

    int-to-long v2, v2

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa

    mul-long v2, v2, v4

    add-long/2addr v0, v2

    const-wide/16 v2, 0x384

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private layerIn(IJ)F
    .registers 10

    .line 70
    iget-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeAt:J

    const-wide/16 v2, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    cmp-long v5, v0, v2

    if-nez v5, :cond_b

    .line 71
    return v4

    .line 73
    :cond_b
    iget-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeAt:J

    sub-long/2addr p2, v0

    int-to-long v0, p1

    const-wide/16 v2, 0xfa

    mul-long v0, v0, v2

    sub-long/2addr p2, v0

    long-to-float p1, p2

    const/high16 p2, 0x44610000    # 900.0f

    div-float/2addr p1, p2

    .line 74
    const/4 p2, 0x0

    cmpg-float p3, p1, p2

    if-gtz p3, :cond_1f

    const/4 v4, 0x0

    goto :goto_29

    :cond_1f
    cmpl-float p2, p1, v4

    if-ltz p2, :cond_24

    goto :goto_29

    :cond_24
    sub-float p1, v4, p1

    mul-float p1, p1, p1

    sub-float/2addr v4, p1

    :goto_29
    return v4
.end method

.method private nextGap()J
    .registers 6

    .line 98
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v1, 0x40a3880000000000L    # 2500.0

    const-wide v3, 0x40bd4c0000000000L    # 7500.0

    invoke-virtual {v0, v1, v2, v3, v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v0

    double-to-long v0, v0

    return-wide v0
.end method

.method private static twinkle(JJZ)F
    .registers 5

    .line 128
    rem-long/2addr p0, p2

    long-to-double p0, p0

    long-to-double p2, p2

    div-double/2addr p0, p2

    .line 129
    if-eqz p4, :cond_a

    .line 130
    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    sub-double p0, p2, p0

    .line 132
    :cond_a
    const-wide/high16 p2, 0x4000000000000000L    # 2.0

    mul-double p0, p0, p2

    const-wide p2, 0x400921fb54442d18L    # Math.PI

    mul-double p0, p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    const-wide/high16 p2, 0x3fe0000000000000L    # 0.5

    mul-double p0, p0, p2

    sub-double/2addr p2, p0

    const-wide p0, 0x3fe199999999999aL    # 0.55

    mul-double p2, p2, p0

    const-wide p0, 0x3fdccccccccccccdL    # 0.45

    add-double/2addr p2, p0

    double-to-float p0, p2

    return p0
.end method


# virtual methods
.method public fadeIn()V
    .registers 4

    .line 59
    iget-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    if-eqz v0, :cond_1c

    .line 60
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->setAlpha(F)V

    .line 61
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 62
    return-void

    .line 64
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeAt:J

    .line 65
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->invalidate()V

    .line 66
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 137
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->getHeight()I

    move-result v3

    .line 138
    iget-boolean v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->band:Z

    const-wide/16 v7, 0x10

    const-wide/16 v9, 0x3c

    if-eqz v4, :cond_2e

    .line 139
    iget-boolean v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    if-nez v2, :cond_26

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->drawMeteor(Landroid/graphics/Canvas;J)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 140
    invoke-virtual {v0, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->postInvalidateDelayed(J)V

    goto :goto_2d

    .line 141
    :cond_26
    iget-boolean v1, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    if-nez v1, :cond_2d

    .line 142
    invoke-virtual {v0, v9, v10}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->postInvalidateDelayed(J)V

    .line 144
    :cond_2d
    :goto_2d
    return-void

    .line 146
    :cond_2e
    iget-object v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    if-eqz v4, :cond_12c

    if-nez v2, :cond_36

    goto/16 :goto_12c

    .line 149
    :cond_36
    iget-object v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    iget-object v5, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->sky:Landroid/graphics/Shader;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 150
    iget-object v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 151
    int-to-float v4, v2

    int-to-float v5, v3

    iget-object v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 152
    iget-object v2, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 154
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 155
    iget-boolean v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    const v6, 0x3f733333    # 0.95f

    const/4 v11, 0x3

    const/4 v12, 0x4

    const/4 v13, 0x2

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-eqz v4, :cond_71

    .line 156
    new-array v4, v12, [F

    const v12, 0x3f59999a    # 0.85f

    aput v12, v4, v15

    aput v12, v4, v14

    aput v12, v4, v13

    aput v6, v4, v11

    goto :goto_91

    .line 157
    :cond_71
    new-array v4, v12, [F

    const v8, 0x3f733333    # 0.95f

    const-wide/16 v6, 0x1194

    invoke-static {v2, v3, v6, v7, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->twinkle(JJZ)F

    move-result v12

    aput v12, v4, v15

    const v10, 0x3f733333    # 0.95f

    const-wide/16 v8, 0x1964

    invoke-static {v2, v3, v8, v9, v14}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->twinkle(JJZ)F

    move-result v8

    aput v8, v4, v14

    .line 158
    invoke-static {v2, v3, v6, v7, v15}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->twinkle(JJZ)F

    move-result v6

    aput v6, v4, v13

    aput v10, v4, v11

    .line 160
    :goto_91
    iget-wide v6, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeAt:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-eqz v10, :cond_9a

    goto :goto_9b

    :cond_9a
    const/4 v14, 0x0

    .line 161
    :goto_9b
    const/4 v6, 0x0

    :goto_9c
    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    array-length v7, v7

    if-ge v6, v7, :cond_107

    .line 162
    iget-object v7, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    sget-object v10, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COLOR:[I

    aget v10, v10, v6

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 163
    sget-object v7, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->SIZE:[F

    aget v7, v7, v6

    iget v10, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v7, v7, v10

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v7, v10

    .line 164
    invoke-direct {v0, v6, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->layerIn(IJ)F

    move-result v10

    .line 165
    iget-object v11, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    aget-object v11, v11, v6

    .line 166
    const/4 v12, 0x0

    :goto_be
    array-length v13, v11

    if-ge v12, v13, :cond_101

    .line 168
    add-int/lit8 v13, v12, 0x1

    aget v16, v11, v13

    div-float v16, v16, v5

    const v17, 0x3e99999a    # 0.3f

    sub-float v16, v16, v17

    const v17, 0x3f333333    # 0.7f

    div-float v15, v16, v17

    const/4 v8, 0x0

    invoke-static {v8, v15}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const v9, 0x3f0ccccd    # 0.55f

    mul-float v8, v8, v9

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float/2addr v9, v8

    .line 169
    iget-object v8, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    const v15, 0x430c4000    # 140.25f

    aget v18, v4, v6

    mul-float v18, v18, v15

    mul-float v18, v18, v9

    mul-float v18, v18, v10

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 170
    aget v8, v11, v12

    aget v9, v11, v13

    iget-object v13, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9, v7, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 166
    add-int/lit8 v12, v12, 0x2

    const-wide/16 v8, 0x0

    const/4 v15, 0x0

    goto :goto_be

    .line 161
    :cond_101
    add-int/lit8 v6, v6, 0x1

    const-wide/16 v8, 0x0

    const/4 v15, 0x0

    goto :goto_9c

    .line 174
    :cond_107
    if-eqz v14, :cond_115

    invoke-direct {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeEnd()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-ltz v6, :cond_115

    .line 175
    const-wide/16 v4, 0x0

    iput-wide v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->fadeAt:J

    .line 177
    :cond_115
    iget-boolean v4, v0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    if-eqz v4, :cond_11a

    .line 179
    return-void

    .line 181
    :cond_11a
    invoke-direct {v0, v1, v2, v3}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->drawMeteor(Landroid/graphics/Canvas;J)Z

    move-result v1

    .line 182
    if-nez v1, :cond_126

    if-eqz v14, :cond_123

    goto :goto_126

    :cond_123
    const-wide/16 v7, 0x3c

    goto :goto_128

    :cond_126
    :goto_126
    const-wide/16 v7, 0x10

    :goto_128
    invoke-virtual {v0, v7, v8}, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->postInvalidateDelayed(J)V

    .line 183
    return-void

    .line 147
    :cond_12c
    :goto_12c
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 13

    .line 103
    iget-boolean p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->band:Z

    if-eqz p3, :cond_5

    .line 104
    return-void

    .line 106
    :cond_5
    new-instance p3, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/16 v0, 0x539

    invoke-direct {p3, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    .line 107
    sget-object p4, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    array-length p4, p4

    new-array p4, p4, [[F

    iput-object p4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    .line 108
    const/4 p4, 0x0

    const/4 v0, 0x0

    :goto_15
    sget-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    array-length v1, v1

    if-ge v0, v1, :cond_4b

    .line 109
    sget-object v1, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    aget v1, v1, v0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [F

    .line 110
    const/4 v2, 0x0

    :goto_23
    sget-object v3, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    aget v3, v3, v0

    if-ge v2, v3, :cond_44

    .line 111
    mul-int/lit8 v3, v2, 0x2

    invoke-virtual {p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    move-result-wide v4

    int-to-double v6, p1

    mul-double v4, v4, v6

    double-to-float v4, v4

    aput v4, v1, v3

    .line 112
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    move-result-wide v4

    int-to-double v6, p2

    mul-double v4, v4, v6

    double-to-float v4, v4

    aput v4, v1, v3

    .line 110
    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    .line 114
    :cond_44
    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    aput-object v1, v2, v0

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 117
    :cond_4b
    int-to-float p1, p1

    const p3, 0x3fb33333    # 1.4f

    mul-float v3, p1, p3

    int-to-float p2, p2

    const p3, 0x3f333333    # 0.7f

    mul-float p3, p3, p2

    .line 118
    new-instance v0, Landroid/graphics/RadialGradient;

    const/high16 p4, 0x40000000    # 2.0f

    div-float v1, p1, p4

    const p1, -0x42333333    # -0.1f

    mul-float v2, p2, p1

    const p1, -0xe9e7da

    const p2, -0xf0efe7

    const p4, -0xd5cfa0

    const v4, -0xe5e0c3

    filled-new-array {p4, v4, p1, p2}, [I

    move-result-object v4

    const/4 p1, 0x4

    new-array v5, p1, [F

    fill-array-data v5, :array_90

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->sky:Landroid/graphics/Shader;

    .line 121
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 122
    div-float/2addr p3, v3

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, p3, v1, v2}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 123
    iget-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SkyView;->sky:Landroid/graphics/Shader;

    invoke-virtual {p2, p1}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 124
    return-void

    :array_90
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method
