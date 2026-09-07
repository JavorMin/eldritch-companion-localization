.class Lreynier/eldritchcompanion/GUI/fx/CardFx$13;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/CardFx;->back()V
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

    .line 847
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$13;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 850
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$13;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->access$1100(Lreynier/eldritchcompanion/GUI/fx/CardFx;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 851
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/CardFx$13;->this$0:Lreynier/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/CardFx;->access$1100(Lreynier/eldritchcompanion/GUI/fx/CardFx;)Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 852
    return-void
.end method
