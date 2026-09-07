.class public final Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;
.super Landroid/widget/ImageView;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lreynier/eldritchcompanion/GUI/fx/Ui;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CoverImageView"
.end annotation


# instance fields
.field private final focusY:F


# direct methods
.method public constructor <init>(Landroid/content/Context;F)V
    .registers 3

    .line 334
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 335
    iput p2, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->focusY:F

    .line 336
    sget-object p1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 337
    return-void
.end method

.method private apply()V
    .registers 7

    .line 353
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 354
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->getHeight()I

    move-result v2

    .line 355
    if-eqz v0, :cond_4e

    if-eqz v1, :cond_4e

    if-nez v2, :cond_13

    goto :goto_4e

    .line 358
    :cond_13
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    .line 359
    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    if-lez v5, :cond_4d

    cmpg-float v4, v0, v4

    if-gtz v4, :cond_27

    goto :goto_4d

    .line 362
    :cond_27
    int-to-float v1, v1

    div-float v4, v1, v3

    int-to-float v2, v2

    div-float v5, v2, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 363
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 364
    invoke-virtual {v5, v4, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 365
    mul-float v3, v3, v4

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    mul-float v0, v0, v4

    sub-float/2addr v2, v0

    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->focusY:F

    mul-float v2, v2, v0

    invoke-virtual {v5, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 366
    invoke-virtual {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 367
    return-void

    .line 360
    :cond_4d
    :goto_4d
    return-void

    .line 356
    :cond_4e
    :goto_4e
    return-void
.end method


# virtual methods
.method protected setFrame(IIII)Z
    .registers 5

    .line 341
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ImageView;->setFrame(IIII)Z

    move-result p1

    .line 342
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->apply()V

    .line 343
    return p1
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    .line 348
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 349
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->apply()V

    .line 350
    return-void
.end method
