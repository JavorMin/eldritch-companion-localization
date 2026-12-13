.class Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;
.super Ljava/lang/Object;
.source "CardFx.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->ready()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

.field final synthetic val$inner:Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# direct methods
.method constructor <init>(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V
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

    .line 271
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;->val$inner:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .registers 3

    .line 285
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;->val$inner:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-interface {v0, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    .line 286
    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 5

    .line 274
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;->val$inner:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-interface {v0, p1, p2, p3}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    .line 275
    return-void
.end method

.method public onPageSelected(I)V
    .registers 3

    .line 279
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;->val$inner:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-interface {v0, p1}, Landroid/support/v4/view/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    .line 280
    iget-object v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$3;->this$0:Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;

    invoke-static {v0, p1}, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;->access$200(Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;I)V

    .line 281
    return-void
.end method
