.class Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$8;
.super Ljava/lang/Object;
.source "ExpeditionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;->action(Ljava/lang/CharSequence;ZLjava/lang/Runnable;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

.field final synthetic val$run:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 548
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$8;->this$0:Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$8;->val$run:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 551
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/ExpeditionFx$8;->val$run:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 552
    return-void
.end method
