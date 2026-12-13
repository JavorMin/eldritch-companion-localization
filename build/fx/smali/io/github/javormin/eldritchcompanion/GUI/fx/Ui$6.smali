.class Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$6;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Ui;->ring(Landroid/view/View;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Landroid/widget/FrameLayout;

.field final synthetic val$r:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 346
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$6;->val$host:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$6;->val$r:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 349
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$6;->val$host:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Ui$6;->val$r:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 350
    return-void
.end method
