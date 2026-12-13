.class Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$1;
.super Ljava/lang/Object;
.source "IrisView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;->open(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$root:Landroid/view/ViewGroup;

.field final synthetic val$v:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$1;->val$root:Landroid/view/ViewGroup;

    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$1;->val$v:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 65
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$1;->val$root:Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView$1;->val$v:Lio/github/javormin/eldritchcompanion/GUI/fx/IrisView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 66
    return-void
.end method
