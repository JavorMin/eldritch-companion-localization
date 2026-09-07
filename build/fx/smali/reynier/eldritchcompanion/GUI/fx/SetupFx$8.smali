.class Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/SetupFx;->actions(Landroid/widget/Button;Landroid/widget/Button;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V
    .registers 2

    .line 613
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 616
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8$1;

    invoke-direct {v0, p0, p1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;Landroid/view/View;)V

    const-wide/16 v1, 0x78

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 622
    return-void
.end method
