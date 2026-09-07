.class Lreynier/eldritchcompanion/GUI/fx/MainFx$1;
.super Ljava/lang/Object;
.source "MainFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/MainFx;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/MainFx;

.field final synthetic val$seg:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/MainFx;Landroid/view/ViewGroup;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx$1;->this$0:Lreynier/eldritchcompanion/GUI/fx/MainFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx$1;->val$seg:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 219
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/MainFx$1;->val$seg:Landroid/view/ViewGroup;

    invoke-static {v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->segmented(Landroid/view/ViewGroup;)V

    .line 220
    return-void
.end method
