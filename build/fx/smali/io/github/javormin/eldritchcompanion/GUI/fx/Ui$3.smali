.class Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$3;
.super Landroid/view/ViewOutlineProvider;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->round(Landroid/view/View;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$radiusPx:F


# direct methods
.method constructor <init>(F)V
    .registers 2

    .line 253
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$3;->val$radiusPx:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .registers 9

    .line 256
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$3;->val$radiusPx:F

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    .line 257
    return-void
.end method
