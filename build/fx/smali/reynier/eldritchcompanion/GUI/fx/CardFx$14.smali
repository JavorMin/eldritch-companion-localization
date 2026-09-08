.class Lreynier/eldritchcompanion/GUI/fx/CardFx$14;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/CardFx;->flipIn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 2

    .line 863
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 868
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->access$1200(Lreynier/eldritchcompanion/GUI/fx/CardFx;)Landroid/support/v4/view/ViewPager;

    move-result-object v0

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$14;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->access$1200(Lreynier/eldritchcompanion/GUI/fx/CardFx;)Landroid/support/v4/view/ViewPager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setPivotX(F)V

    .line 869
    return-void
.end method
