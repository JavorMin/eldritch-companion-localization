.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;
.super Ljava/lang/Object;
.source "Fx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Rnd"
.end annotation


# instance fields
.field private s:J


# direct methods
.method public constructor <init>(J)V
    .registers 3

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 273
    iput-wide p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->s:J

    .line 274
    return-void
.end method


# virtual methods
.method public next()D
    .registers 5

    .line 277
    iget-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->s:J

    const-wide/16 v2, 0x41a7

    mul-long v0, v0, v2

    const-wide/32 v2, 0x7fffffff

    rem-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->s:J

    .line 278
    iget-wide v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->s:J

    long-to-double v0, v0

    const-wide v2, 0x41dfffffffc00000L    # 2.147483647E9

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public range(DD)D
    .registers 7

    .line 282
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    move-result-wide v0

    sub-double/2addr p3, p1

    mul-double v0, v0, p3

    add-double/2addr p1, v0

    return-wide p1
.end method
