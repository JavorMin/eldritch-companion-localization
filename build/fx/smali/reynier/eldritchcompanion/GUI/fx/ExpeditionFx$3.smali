.class Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$3;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->row(ILjava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 376
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$3;->this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    iput p2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$3;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 379
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$3;->this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->access$300(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)I

    move-result v1

    iget v2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$3;->val$index:I

    if-ne v1, v2, :cond_b

    const/4 v2, -0x1

    :cond_b
    invoke-static {v0, v2}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->access$100(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;I)V

    .line 380
    return-void
.end method
