.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$content:Landroid/view/ViewGroup;

.field final synthetic val$fCont:Landroid/widget/Button;

.field final synthetic val$fStart:Landroid/widget/Button;

.field final synthetic val$footer:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/Button;Landroid/widget/Button;Landroid/view/ViewGroup;Landroid/view/ViewGroup;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 307
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$fStart:Landroid/widget/Button;

    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$fCont:Landroid/widget/Button;

    iput-object p4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    iput-object p5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$content:Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 310
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$fStart:Landroid/widget/Button;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 311
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$fCont:Landroid/widget/Button;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 312
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1e

    .line 313
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 314
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$footer:Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->arm(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 316
    :cond_1e
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$2;->val$content:Landroid/view/ViewGroup;

    invoke-static {v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Reveal;->replay(Landroid/view/View;)V

    .line 317
    return-void
.end method
