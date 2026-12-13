.class Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$1;
.super Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;
.source "Ui.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->vGradient([I[FF)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$colors:[I

.field final synthetic val$stops:[F


# direct methods
.method constructor <init>([I[F)V
    .registers 3

    .line 163
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$1;->val$colors:[I

    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$1;->val$stops:[F

    invoke-direct {p0}, Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public resize(II)Landroid/graphics/Shader;
    .registers 11

    .line 166
    new-instance v0, Landroid/graphics/LinearGradient;

    int-to-float v4, p2

    iget-object v5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$1;->val$colors:[I

    iget-object v6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$1;->val$stops:[F

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v0
.end method
