.class Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/SetupFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$fCont:Landroid/widget/Button;

.field final synthetic val$fStart:Landroid/widget/Button;

.field final synthetic val$footer:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/ViewGroup;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fStart:Landroid/widget/Button;

    iput-object p3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fCont:Landroid/widget/Button;

    iput-object p4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 215
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fStart:Landroid/widget/Button;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 216
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fCont:Landroid/widget/Button;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 217
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_17

    .line 218
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v1, v0}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$100(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/ViewGroup;)V

    .line 220
    :cond_17
    return-void
.end method
