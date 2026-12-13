.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;
.super Landroid/view/View;
.source "IrisView.java"


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private radius:F

.field private startFrom:F


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 25
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->paint:Landroid/graphics/Paint;

    .line 21
    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->radius:F

    .line 26
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->paint:Landroid/graphics/Paint;

    const v0, -0xfaf9f5

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 27
    return-void
.end method

.method static synthetic access$002(Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;F)F
    .registers 2

    .line 18
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->radius:F

    return p1
.end method

.method static synthetic access$100(Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;)F
    .registers 1

    .line 18
    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->full()F

    move-result p0

    return p0
.end method

.method private static add(Landroid/view/ViewGroup;)Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;
    .registers 4

    .line 40
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    return-object v0
.end method

.method public static close(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V
    .registers 9

    .line 48
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 49
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 50
    return-void

    .line 52
    :cond_e
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->add(Landroid/view/ViewGroup;)Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    move-result-object v1

    .line 53
    new-instance v5, Landroid/view/animation/PathInterpolator;

    const p0, 0x3f19999a    # 0.6f

    const/high16 v0, 0x3f800000    # 1.0f

    const v2, 0x3ecccccd    # 0.4f

    const/4 v3, 0x0

    invoke-direct {v5, v2, v3, p0, v0}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x1f4

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->run(FFILandroid/view/animation/PathInterpolator;Ljava/lang/Runnable;)V

    .line 54
    return-void
.end method

.method private full()F
    .registers 5

    .line 36
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->getWidth()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->getHeight()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const v1, 0x3f87ae14    # 1.06f

    mul-float v0, v0, v1

    return v0
.end method

.method public static open(Landroid/view/ViewGroup;)V
    .registers 8

    .line 58
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 59
    return-void

    .line 61
    :cond_b
    invoke-static {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->add(Landroid/view/ViewGroup;)Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    move-result-object v1

    .line 62
    new-instance v5, Landroid/view/animation/PathInterpolator;

    const v0, 0x3f4ccccd    # 0.8f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v5, v3, v0, v3, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    new-instance v6, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$1;

    invoke-direct {v6, p0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$1;-><init>(Landroid/view/ViewGroup;Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;)V

    const/4 v3, 0x0

    const/16 v4, 0x226

    invoke-direct/range {v1 .. v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->run(FFILandroid/view/animation/PathInterpolator;Ljava/lang/Runnable;)V

    .line 68
    return-void
.end method

.method private run(FFILandroid/view/animation/PathInterpolator;Ljava/lang/Runnable;)V
    .registers 13

    .line 72
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->startFrom:F

    .line 74
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$2;-><init>(Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;FFILandroid/view/animation/PathInterpolator;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->post(Ljava/lang/Runnable;)Z

    .line 96
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 31
    iget v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->radius:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_10

    iget v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->startFrom:F

    invoke-direct {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->full()F

    move-result v1

    mul-float v0, v0, v1

    goto :goto_12

    :cond_10
    iget v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->radius:F

    .line 32
    :goto_12
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 33
    return-void
.end method
