.class public final Lreynier/eldritchcompanion/GUI/fx/SkyView;
.super Landroid/view/View;
.source "SkyView.java"


# static fields
.field private static final COLOR:[I

.field private static final COUNT:[I

.field private static final LAYER_ALPHA:F = 0.55f

.field private static final METEOR_MAX_Y:F = 270.0f

.field private static final SIZE:[F


# instance fields
.field private final density:F

.field private mAngle:F

.field private mDur:F

.field private mTravel:F

.field private meteorAt:J

.field private final meteorPaint:Landroid/graphics/Paint;

.field private final meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

.field private mx:F

.field private my:F

.field private final paint:Landroid/graphics/Paint;

.field private final reduced:Z

.field private sky:Landroid/graphics/Shader;

.field private stars:[[F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    const/4 v0, 0x4

    new-array v1, v0, [I

    fill-array-data v1, :array_18

    sput-object v1, Lreynier/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    .line 23
    new-array v1, v0, [F

    fill-array-data v1, :array_24

    sput-object v1, Lreynier/eldritchcompanion/GUI/fx/SkyView;->SIZE:[F

    .line 24
    new-array v0, v0, [I

    fill-array-data v0, :array_30

    sput-object v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->COLOR:[I

    return-void

    nop

    :array_18
    .array-data 4
        0xf0
        0x55
        0x1e
        0xa
    .end array-data

    :array_24
    .array-data 4
        0x3f99999a    # 1.2f
        0x40000000    # 2.0f
        0x40200000    # 2.5f
        0x40400000    # 3.0f
    .end array-data

    :array_30
    .array-data 4
        -0x161613
        -0x2d3103
        -0xa0b01
        -0xa0b01
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 44
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorPaint:Landroid/graphics/Paint;

    .line 41
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x7fffffff

    and-long/2addr v1, v3

    const-wide/16 v3, 0x1

    or-long/2addr v1, v3

    invoke-direct {v0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    iput-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    .line 45
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->density:F

    .line 47
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->setWillNotDraw(Z)V

    .line 48
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->nextGap()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    .line 49
    return-void
.end method

.method private drawMeteor(Landroid/graphics/Canvas;J)Z
    .registers 20

    .line 125
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    iget v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    cmpl-float v3, v3, v5

    if-nez v3, :cond_6d

    .line 126
    iget-wide v6, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    cmp-long v3, v1, v6

    if-gez v3, :cond_13

    .line 127
    return v4

    .line 129
    :cond_13
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/high16 v6, 0x4034000000000000L    # 20.0

    const-wide/high16 v8, 0x4074000000000000L    # 320.0

    invoke-virtual {v3, v6, v7, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v10

    double-to-float v3, v10

    iget v10, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v3, v3, v10

    iput v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mx:F

    .line 130
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/high16 v10, 0x4024000000000000L    # 10.0

    const-wide v12, 0x4070e00000000000L    # 270.0

    invoke-virtual {v3, v10, v11, v12, v13}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v10

    double-to-float v3, v10

    iget v10, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v3, v3, v10

    iput v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->my:F

    .line 131
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v10, 0x4046800000000000L    # 45.0

    invoke-virtual {v3, v6, v7, v10, v11}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v6

    double-to-float v3, v6

    iput v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mAngle:F

    .line 132
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v6, 0x4066800000000000L    # 180.0

    invoke-virtual {v3, v6, v7, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v6

    double-to-float v3, v6

    iget v6, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v3, v3, v6

    iput v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mTravel:F

    .line 133
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v6, 0x408c200000000000L    # 900.0

    const-wide v8, 0x4095e00000000000L    # 1400.0

    invoke-virtual {v3, v6, v7, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v6

    double-to-float v3, v6

    iput v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    .line 134
    iput-wide v1, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    .line 136
    :cond_6d
    iget-wide v6, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    sub-long v6, v1, v6

    long-to-float v3, v6

    iget v6, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    div-float/2addr v3, v6

    .line 137
    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v7, v3, v6

    if-ltz v7, :cond_85

    .line 138
    iput v5, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mDur:F

    .line 139
    invoke-direct/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->nextGap()J

    move-result-wide v5

    add-long/2addr v1, v5

    iput-wide v1, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorAt:J

    .line 140
    return v4

    .line 142
    :cond_85
    sub-float v1, v6, v3

    mul-float v1, v1, v1

    sub-float v1, v6, v1

    .line 143
    iget v2, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mAngle:F

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 144
    iget v2, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mx:F

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v7, v7

    iget v8, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mTravel:F

    mul-float v7, v7, v8

    mul-float v7, v7, v1

    add-float v10, v2, v7

    .line 145
    iget v2, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->my:F

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    iget v5, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mTravel:F

    mul-float v4, v4, v5

    mul-float v4, v4, v1

    add-float v11, v2, v4

    .line 146
    const/high16 v2, 0x437f0000    # 255.0f

    const v4, 0x3da3d70a    # 0.08f

    div-float/2addr v3, v4

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float v3, v3, v2

    sub-float/2addr v6, v1

    mul-float v3, v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v15

    .line 147
    iget-object v9, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorPaint:Landroid/graphics/Paint;

    iget v12, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->mAngle:F

    const/high16 v1, 0x42dc0000    # 110.0f

    iget v2, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v13, v2, v1

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float v14, v2, v1

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v15}, Lreynier/eldritchcompanion/GUI/fx/Ui;->streak(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFFFI)V

    .line 148
    const/4 v1, 0x1

    return v1
.end method

.method private nextGap()J
    .registers 6

    .line 52
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->meteorRnd:Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide v1, 0x40a3880000000000L    # 2500.0

    const-wide v3, 0x40bd4c0000000000L    # 7500.0

    invoke-virtual {v0, v1, v2, v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->range(DD)D

    move-result-wide v0

    double-to-long v0, v0

    return-wide v0
.end method

.method private static twinkle(JJZ)F
    .registers 9

    .line 79
    rem-long/2addr p0, p2

    long-to-double p0, p0

    long-to-double p2, p2

    div-double/2addr p0, p2

    .line 80
    if-eqz p4, :cond_a

    .line 81
    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    sub-double p0, p2, p0

    .line 83
    :cond_a
    const-wide p2, 0x3fdccccccccccccdL    # 0.45

    const-wide v0, 0x3fe199999999999aL    # 0.55

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double p0, p0, v2

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double p0, p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double p0, p0, v2

    sub-double/2addr v2, p0

    mul-double v2, v2, v0

    add-double/2addr v2, p2

    double-to-float p0, v2

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    .line 88
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->getHeight()I

    move-result v2

    .line 89
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    if-eqz v3, :cond_da

    if-nez v1, :cond_14

    goto/16 :goto_da

    .line 92
    :cond_14
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    iget-object v4, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->sky:Landroid/graphics/Shader;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 93
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 94
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v1

    int-to-float v8, v2

    iget-object v6, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 95
    iget-object v1, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 97
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 98
    iget-boolean v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    const/4 v4, 0x4

    const/4 v5, 0x0

    if-eqz v3, :cond_47

    .line 99
    new-array v3, v4, [F

    fill-array-data v3, :array_dc

    goto :goto_67

    .line 100
    :cond_47
    new-array v3, v4, [F

    const-wide/16 v9, 0x1194

    invoke-static {v1, v2, v9, v10, v5}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->twinkle(JJZ)F

    move-result v4

    aput v4, v3, v5

    const-wide/16 v11, 0x1964

    const/4 v4, 0x1

    invoke-static {v1, v2, v11, v12, v4}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->twinkle(JJZ)F

    move-result v6

    aput v6, v3, v4

    .line 101
    invoke-static {v1, v2, v9, v10, v5}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->twinkle(JJZ)F

    move-result v4

    const/4 v6, 0x2

    aput v4, v3, v6

    const/4 v4, 0x3

    const v6, 0x3f733333    # 0.95f

    aput v6, v3, v4

    .line 103
    :goto_67
    const/4 v4, 0x0

    :goto_68
    iget-object v6, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    array-length v6, v6

    if-ge v4, v6, :cond_c6

    .line 104
    iget-object v6, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    sget-object v9, Lreynier/eldritchcompanion/GUI/fx/SkyView;->COLOR:[I

    aget v9, v9, v4

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 105
    sget-object v6, Lreynier/eldritchcompanion/GUI/fx/SkyView;->SIZE:[F

    aget v6, v6, v4

    iget v9, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->density:F

    mul-float v6, v6, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    .line 106
    iget-object v9, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    aget-object v9, v9, v4

    .line 107
    const/4 v10, 0x0

    :goto_86
    array-length v11, v9

    if-ge v10, v11, :cond_c3

    .line 109
    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f0ccccd    # 0.55f

    const/4 v13, 0x0

    add-int/lit8 v14, v10, 0x1

    aget v15, v9, v14

    div-float/2addr v15, v8

    const v16, 0x3e99999a    # 0.3f

    sub-float v15, v15, v16

    const v16, 0x3f333333    # 0.7f

    div-float v15, v15, v16

    invoke-static {v13, v15}, Ljava/lang/Math;->max(FF)F

    move-result v13

    mul-float v13, v13, v12

    sub-float/2addr v11, v13

    .line 110
    iget-object v12, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    const v13, 0x430c4000    # 140.25f

    aget v15, v3, v4

    mul-float v15, v15, v13

    mul-float v15, v15, v11

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v12, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 111
    aget v11, v9, v10

    aget v12, v9, v14

    iget-object v13, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v12, v6, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 107
    add-int/lit8 v10, v10, 0x2

    goto :goto_86

    .line 103
    :cond_c3
    add-int/lit8 v4, v4, 0x1

    goto :goto_68

    .line 115
    :cond_c6
    iget-boolean v3, v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->reduced:Z

    if-eqz v3, :cond_cb

    .line 117
    return-void

    .line 119
    :cond_cb
    invoke-direct {v0, v7, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->drawMeteor(Landroid/graphics/Canvas;J)Z

    move-result v1

    .line 120
    if-eqz v1, :cond_d4

    const-wide/16 v1, 0x10

    goto :goto_d6

    :cond_d4
    const-wide/16 v1, 0x3c

    :goto_d6
    invoke-virtual {v0, v1, v2}, Lreynier/eldritchcompanion/GUI/fx/SkyView;->postInvalidateDelayed(J)V

    .line 121
    return-void

    .line 90
    :cond_da
    :goto_da
    return-void

    nop

    :array_dc
    .array-data 4
        0x3f59999a    # 0.85f
        0x3f59999a    # 0.85f
        0x3f59999a    # 0.85f
        0x3f733333    # 0.95f
    .end array-data
.end method

.method protected onSizeChanged(IIII)V
    .registers 13

    .line 57
    new-instance p3, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/16 v0, 0x539

    invoke-direct {p3, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    .line 58
    sget-object p4, Lreynier/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    array-length p4, p4

    new-array p4, p4, [[F

    iput-object p4, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    .line 59
    const/4 p4, 0x0

    const/4 v0, 0x0

    :goto_10
    sget-object v1, Lreynier/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    array-length v2, v1

    if-ge v0, v2, :cond_44

    .line 60
    aget v1, v1, v0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [F

    .line 61
    const/4 v2, 0x0

    :goto_1c
    sget-object v3, Lreynier/eldritchcompanion/GUI/fx/SkyView;->COUNT:[I

    aget v3, v3, v0

    if-ge v2, v3, :cond_3d

    .line 62
    mul-int/lit8 v3, v2, 0x2

    invoke-virtual {p3}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    move-result-wide v4

    int-to-double v6, p1

    mul-double v4, v4, v6

    double-to-float v4, v4

    aput v4, v1, v3

    .line 63
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p3}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    move-result-wide v4

    int-to-double v6, p2

    mul-double v4, v4, v6

    double-to-float v4, v4

    aput v4, v1, v3

    .line 61
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 65
    :cond_3d
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->stars:[[F

    aput-object v1, v2, v0

    .line 59
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 68
    :cond_44
    const p3, 0x3fb33333    # 1.4f

    int-to-float p1, p1

    mul-float p3, p3, p1

    const p4, 0x3f333333    # 0.7f

    int-to-float p2, p2

    mul-float p4, p4, p2

    .line 69
    new-instance v7, Landroid/graphics/RadialGradient;

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    const v0, -0x42333333    # -0.1f

    mul-float p2, p2, v0

    const/4 v0, 0x4

    new-array v4, v0, [I

    fill-array-data v4, :array_82

    new-array v5, v0, [F

    fill-array-data v5, :array_8e

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, v7

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v7, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->sky:Landroid/graphics/Shader;

    .line 72
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 73
    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr p4, p3

    invoke-virtual {v0, v1, p4, p1, p2}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 74
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SkyView;->sky:Landroid/graphics/Shader;

    invoke-virtual {p1, v0}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 75
    return-void

    nop

    :array_82
    .array-data 4
        -0xd5cfa0
        -0xe5e0c3
        -0xe9e7da
        -0xf0efe7
    .end array-data

    :array_8e
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method
