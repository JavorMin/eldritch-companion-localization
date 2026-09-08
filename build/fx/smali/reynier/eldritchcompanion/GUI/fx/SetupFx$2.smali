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

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$fCont:Landroid/widget/Button;

.field final synthetic val$fStart:Landroid/widget/Button;

.field final synthetic val$footer:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fStart:Landroid/widget/Button;

    iput-object p3, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fCont:Landroid/widget/Button;

    iput-object p4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    iput-object p5, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$content:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 256
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fStart:Landroid/widget/Button;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 257
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$fCont:Landroid/widget/Button;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 258
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1c

    .line 259
    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 260
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->arm(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 262
    :cond_1c
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$2;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Reveal;->replay(Landroid/view/View;)V

    .line 263
    return-void
.end method
