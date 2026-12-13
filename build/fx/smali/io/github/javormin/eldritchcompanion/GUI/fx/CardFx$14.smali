.class Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;
.super Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;
.source "CardFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->footArt()Landroid/widget/ImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final mask:Landroid/graphics/Paint;

.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Landroid/content/Context;F)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 968
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0, p2, p3}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 969
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;->mask:Landroid/graphics/Paint;

    .line 972
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;->mask:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 968
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 977
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;->getHeight()I

    move-result v1

    .line 978
    if-eqz v0, :cond_46

    if-nez v1, :cond_d

    goto :goto_46

    .line 981
    :cond_d
    int-to-float v5, v0

    int-to-float v6, v1

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result p1

    .line 982
    invoke-super {p0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$CoverImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 983
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;->mask:Landroid/graphics/Paint;

    move v10, v6

    new-instance v6, Landroid/graphics/LinearGradient;

    const/high16 v1, -0x4d000000

    const/high16 v3, -0x1000000

    const/4 v4, 0x0

    filled-new-array {v4, v1, v3}, [I

    move-result-object v11

    const/4 v1, 0x3

    new-array v12, v1, [F

    fill-array-data v12, :array_48

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object v1, v6

    move v6, v10

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 986
    const/4 v4, 0x0

    iget-object v7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$14;->mask:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 987
    invoke-virtual {v2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 988
    return-void

    .line 979
    :cond_46
    :goto_46
    return-void

    nop

    :array_48
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method
