.class Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$1;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .line 249
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$1;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {p1, p2}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->access$000(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Landroid/view/View;)V

    .line 250
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .line 254
    return-void
.end method
