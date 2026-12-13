.class Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;
.super Ljava/lang/Object;
.source "SetupFx.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->expansionsHeader()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 608
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 9

    .line 611
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 612
    return-void

    .line 616
    :cond_9
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$202(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Z)Z

    .line 617
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$300()[[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v0, :cond_4c

    aget-object v3, p1, v2

    .line 618
    const/4 v4, 0x2

    aget-object v4, v3, v4

    if-nez v4, :cond_49

    if-nez p2, :cond_2c

    const-string v4, "baseBox"

    aget-object v5, v3, v1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 619
    goto :goto_49

    .line 621
    :cond_2c
    iget-object v4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {v4}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$400(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)Ljava/util/Map;

    move-result-object v4

    aget-object v3, v3, v1

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 622
    invoke-virtual {v3}, Landroid/widget/CheckBox;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_49

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    if-eq v4, p2, :cond_49

    .line 623
    invoke-virtual {v3}, Landroid/widget/CheckBox;->performClick()Z

    .line 617
    :cond_49
    :goto_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 626
    :cond_4c
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {p1, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$202(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;Z)Z

    .line 627
    iget-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx$4;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;

    invoke-static {p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;->access$500(Lio/github/javormin/eldritchcompanion/GUI/fx/SetupFx;)V

    .line 628
    return-void
.end method
