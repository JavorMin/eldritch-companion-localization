.class Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/SetupFx;->cell(Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 454
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    iput p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 457
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$100(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Landroid/widget/Spinner;

    move-result-object p1

    iget v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$3;->val$index:I

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 458
    return-void
.end method
