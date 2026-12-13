.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$6;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->expansionRows(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$cb:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Landroid/widget/CheckBox;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 741
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$6;->val$cb:Landroid/widget/CheckBox;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$6;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 745
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$6;->val$cb:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 746
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$6;->val$cb:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->performClick()Z

    .line 748
    :cond_d
    return-void
.end method
