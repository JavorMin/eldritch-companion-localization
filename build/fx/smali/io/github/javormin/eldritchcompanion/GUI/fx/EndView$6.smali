.class Lio/github/javormin/eldritchcompanion/GUI/fx/EndView$6;
.super Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;
.source "EndView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/EndView;->halo()Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 272
    invoke-direct {p0}, Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public resize(II)Landroid/graphics/Shader;
    .registers 10

    .line 275
    new-instance v0, Landroid/graphics/RadialGradient;

    int-to-float v1, p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    int-to-float v3, p2

    div-float/2addr v3, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const p2, 0x1a9184d9

    const v2, 0x9184d9

    const v4, 0x669184d9

    filled-new-array {v4, p2, v2}, [I

    move-result-object v4

    const/4 p2, 0x3

    new-array v5, p2, [F

    fill-array-data v5, :array_30

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v3

    move v3, p1

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v0

    nop

    :array_30
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method
