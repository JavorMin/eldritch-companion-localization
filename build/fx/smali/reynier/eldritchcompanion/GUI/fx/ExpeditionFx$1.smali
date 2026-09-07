.class Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$seg:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$seg:Landroid/view/ViewGroup;

    iput-object p3, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$content:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 156
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->access$000(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;)V

    .line 157
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->access$100(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;I)V

    .line 158
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$seg:Landroid/view/ViewGroup;

    if-eqz v0, :cond_19

    .line 159
    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 160
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$seg:Landroid/view/ViewGroup;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->arm(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 162
    :cond_19
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$1;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->replay(Landroid/view/View;)V

    .line 163
    return-void
.end method
