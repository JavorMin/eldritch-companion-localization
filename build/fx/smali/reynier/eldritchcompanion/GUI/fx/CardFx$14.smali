.class Lreynier/eldritchcompanion/GUI/fx/CardFx$14;
.super Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;
.source "CardFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/CardFx;->footArt()Landroid/widget/ImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final mask:Landroid/graphics/Paint;

.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;Landroid/content/Context;F)V
    .registers 4

    .line 885
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0, p2, p3}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 886
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->mask:Landroid/graphics/Paint;

    .line 889
    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 890
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 20

    .line 894
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->getHeight()I

    move-result v2

    .line 895
    if-eqz v1, :cond_4d

    if-nez v2, :cond_f

    goto :goto_4d

    .line 898
    :cond_f
    const/4 v4, 0x0

    const/4 v5, 0x0

    int-to-float v9, v1

    int-to-float v1, v2

    const/4 v8, 0x0

    move-object/from16 v3, p1

    move v6, v9

    move v7, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v2

    .line 899
    invoke-super/range {p0 .. p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 900
    iget-object v3, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->mask:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v5, 0x3

    new-array v15, v5, [I

    fill-array-data v15, :array_4e

    new-array v5, v5, [F

    fill-array-data v5, :array_58

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v10, v4

    move v14, v1

    move-object/from16 v16, v5

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 903
    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v11, v0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->mask:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    move v10, v1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 904
    move-object/from16 v1, p1

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 905
    return-void

    .line 896
    :cond_4d
    :goto_4d
    return-void

    :array_4e
    .array-data 4
        0x0
        -0x4d000000
        -0x1000000
    .end array-data

    :array_58
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method
