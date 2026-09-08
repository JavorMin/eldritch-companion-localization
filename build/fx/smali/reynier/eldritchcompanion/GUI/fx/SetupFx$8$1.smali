.class Lreynier/eldritchcompanion/GUI/fx/SetupFx$8$1;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 636
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8$1;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 639
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8$1;->this$1:Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;

    iget-object v0, v0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$8$1;->val$v:Landroid/view/View;

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$700(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;)V

    .line 640
    return-void
.end method
