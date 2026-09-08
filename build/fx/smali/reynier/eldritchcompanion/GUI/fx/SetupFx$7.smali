.class Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lreynier/eldritchcompanion/GUI/fx/SetupFx;->expansionRows(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 644
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 10

    .line 647
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v0, p1, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$700(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V

    .line 648
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$300()[[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v0, :cond_40

    aget-object v3, p1, v2

    .line 649
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->val$key:Ljava/lang/String;

    const/4 v5, 0x2

    aget-object v5, v3, v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    .line 650
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$800(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;

    move-result-object v5

    aget-object v6, v3, v1

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-static {v4, v5, p2}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$900(Lreynier/eldritchcompanion/GUI/fx/SetupFx;Landroid/view/View;Z)V

    .line 651
    iget-object v4, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$400(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;

    move-result-object v4

    aget-object v3, v3, v1

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    invoke-virtual {v3, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 648
    :cond_3d
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 654
    :cond_40
    iget-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/SetupFx$7;->this$0:Lreynier/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/SetupFx;->access$500(Lreynier/eldritchcompanion/GUI/fx/SetupFx;)V

    .line 655
    return-void
.end method
