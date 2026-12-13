.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;
.super Ljava/lang/Object;
.source "Fx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public final bands:[I

.field public final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;[I)V
    .registers 3

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->text:Ljava/lang/String;

    .line 194
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    .line 195
    return-void
.end method
