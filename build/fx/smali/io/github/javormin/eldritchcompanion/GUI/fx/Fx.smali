.class public final Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;
.super Ljava/lang/Object;
.source "Fx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;,
        Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field static final GLYPHS:Ljava/lang/String; = "\u0394\u0398\u039b\u039e\u03a0\u03a3\u03a6\u03a8\u03a9\u2020\u2021\u2727\u2609\u263d\u26b9\u2234\u2235\u00a7\u00b6\u16df\u16a6\u16c9"

.field private static final MAPS:[[Ljava/lang/String;

.field public static final TAG:Ljava/lang/String; = "eldritch.fx"


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 13
    nop

    .line 79
    const/16 v0, 0xb

    new-array v0, v0, [[Ljava/lang/String;

    const-string v1, "san_francisco"

    const-string v2, "buenos_aires"

    const-string v3, "AMERICAS"

    const-string v4, "arkham"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "rome"

    const-string v2, "istanbul"

    const-string v3, "EUROPE"

    const-string v4, "london"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "tokyo"

    const-string v2, "sydney"

    const-string v3, "ASIA"

    const-string v4, "shanghai"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "GENERAL"

    const-string v2, "city"

    const-string v3, "wilderness"

    const-string v4, "sea"

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "RESEARCH"

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "snowy_mountains"

    const-string v2, "plateau_of_leng"

    const-string v3, "ANTARCTICA-WEST"

    const-string v4, "city_of_the_elder_things"

    filled-new-array {v3, v1, v4, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "ANTARCTICA-EAST"

    const-string v2, "lake_camp"

    const-string v3, "miskatonic_outpost"

    const-string v5, "frozen_waste"

    filled-new-array {v1, v3, v2, v5}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const-string v1, "ANTARCTICA-RESEARCH"

    filled-new-array {v1, v3, v5, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    const-string v1, "tel_el_amarna"

    const-string v2, "the_nile_river"

    const-string v3, "AFRICA"

    const-string v4, "the_sahara_desert"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    const-string v1, "the_bent_pyramid"

    const-string v2, "cairo"

    const-string v3, "EGYPT"

    const-string v4, "alexandria"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    const-string v1, "ulthar"

    const-string v2, "dylath_leen"

    const-string v3, "DREAMLANDS"

    const-string v4, "celephais"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sput-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->MAPS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method private static checkMorph()V
    .registers 9

    .line 352
    new-instance v0, Ljava/util/Random;

    const-wide/16 v1, 0x4

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    .line 353
    nop

    .line 355
    const-string v1, "Americas"

    const-string v2, "\u0410\u043c\u0435\u0440\u0438\u043a\u0430"

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;

    .line 356
    nop

    .line 358
    nop

    .line 359
    nop

    .line 361
    const/4 v3, 0x0

    :goto_16
    const/16 v5, 0x13

    if-gt v3, v5, :cond_33

    .line 362
    int-to-float v5, v3

    const/high16 v6, 0x41980000    # 19.0f

    div-float/2addr v5, v6

    invoke-static {v1, v2, v5, v4, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;

    move-result-object v5

    .line 363
    nop

    .line 364
    const/4 v6, 0x0

    :goto_24
    add-int/lit8 v7, v6, 0x1

    iget-object v8, v5, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    array-length v8, v8

    if-ge v7, v8, :cond_30

    .line 365
    nop

    .line 366
    nop

    .line 364
    add-int/lit8 v6, v6, 0x2

    goto :goto_24

    .line 361
    :cond_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 370
    :cond_33
    nop

    .line 371
    const/4 v1, 0x0

    :goto_35
    const/16 v2, 0xc

    if-gt v1, v2, :cond_55

    .line 372
    int-to-float v2, v1

    const/high16 v3, 0x41400000    # 12.0f

    div-float/2addr v2, v3

    const-string v3, "x y \u00b7 z-w"

    const-string v5, "a b \u00b7 c-d"

    invoke-static {v3, v5, v2, v4, v0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;

    move-result-object v2

    iget-object v2, v2, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;->text:Ljava/lang/String;

    .line 373
    const/4 v2, 0x0

    :goto_48
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_52

    .line 374
    nop

    .line 373
    add-int/lit8 v2, v2, 0x1

    goto :goto_48

    .line 371
    :cond_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    .line 378
    :cond_55
    nop

    .line 379
    return-void
.end method

.method public static expMap(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 168
    const/4 v0, 0x0

    if-eqz p0, :cond_30

    if-nez p1, :cond_6

    goto :goto_30

    .line 171
    :cond_6
    const-string v1, "\\|"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v1, :cond_2f

    aget-object v4, p1, v3

    .line 172
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 173
    if-lez v5, :cond_2c

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2c

    .line 174
    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 171
    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 177
    :cond_2f
    return-object v0

    .line 169
    :cond_30
    :goto_30
    return-object v0
.end method

.method private static glyph(Ljava/util/Random;)C
    .registers 3

    .line 262
    const-string v0, "\u0394\u0398\u039b\u039e\u03a0\u03a3\u03a6\u03a8\u03a9\u2020\u2021\u2727\u2609\u263d\u26b9\u2234\u2235\u00a7\u00b6\u16df\u16a6\u16c9"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0
.end method

.method public static left(II)I
    .registers 2

    .line 107
    add-int/lit8 p0, p0, -0x1

    sub-int/2addr p0, p1

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static main([Ljava/lang/String;)V
    .registers 4

    .line 287
    nop

    .line 288
    nop

    .line 289
    nop

    .line 290
    nop

    .line 291
    nop

    .line 292
    nop

    .line 294
    nop

    .line 296
    nop

    .line 299
    nop

    .line 302
    nop

    .line 303
    new-instance p0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/16 v0, 0x539

    invoke-direct {p0, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;

    invoke-direct {v2, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    .line 304
    const/4 v0, 0x0

    :goto_17
    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_22

    .line 305
    invoke-virtual {p0}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    .line 306
    nop

    .line 304
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 310
    :cond_22
    nop

    .line 311
    nop

    .line 312
    nop

    .line 313
    nop

    .line 316
    nop

    .line 319
    nop

    .line 322
    nop

    .line 323
    nop

    .line 325
    nop

    .line 326
    nop

    .line 328
    nop

    .line 330
    nop

    .line 331
    nop

    .line 333
    nop

    .line 335
    nop

    .line 336
    nop

    .line 337
    nop

    .line 338
    nop

    .line 340
    nop

    .line 341
    nop

    .line 342
    nop

    .line 343
    nop

    .line 344
    nop

    .line 345
    nop

    .line 347
    invoke-static {}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->checkMorph()V

    .line 348
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Fx: ok"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 349
    return-void
.end method

.method public static mapKey(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 96
    sget-object v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->MAPS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_19

    aget-object v4, v0, v3

    .line 97
    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 98
    add-int/lit8 p1, p1, 0x1

    aget-object p0, v4, p1

    return-object p0

    .line 96
    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 101
    :cond_19
    const/4 p0, 0x0

    return-object p0
.end method

.method public static morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;
    .registers 21

    .line 207
    move-object/from16 v0, p1

    const-string v1, ""

    if-nez p0, :cond_8

    move-object v2, v1

    goto :goto_a

    :cond_8
    move-object/from16 v2, p0

    .line 208
    :goto_a
    const/4 v3, 0x0

    if-nez v0, :cond_f

    const/4 v4, 0x0

    goto :goto_13

    :cond_f
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    .line 209
    :goto_13
    if-nez v4, :cond_20

    .line 210
    new-instance v2, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;

    if-nez v0, :cond_1a

    move-object v0, v1

    :cond_1a
    new-array v1, v3, [I

    invoke-direct {v2, v0, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;-><init>(Ljava/lang/String;[I)V

    return-object v2

    .line 212
    :cond_20
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 213
    if-eqz v1, :cond_30

    if-eqz p3, :cond_30

    .line 214
    new-instance v1, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;

    new-array v2, v3, [I

    invoke-direct {v1, v0, v2}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;-><init>(Ljava/lang/String;[I)V

    return-object v1

    .line 216
    :cond_30
    nop

    .line 217
    const-wide/16 v5, 0x7

    const/4 v7, 0x0

    :goto_34
    if-ge v7, v4, :cond_49

    .line 218
    const-wide/16 v8, 0x1f

    mul-long v5, v5, v8

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    int-to-long v8, v8

    add-long/2addr v5, v8

    const-wide v8, 0xffffffffL

    and-long/2addr v5, v8

    .line 217
    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    .line 220
    :cond_49
    int-to-long v7, v4

    rem-long/2addr v5, v7

    long-to-int v6, v5

    .line 221
    sub-int v5, v4, v6

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v5, v5, 0x6

    int-to-float v5, v5

    .line 222
    mul-float v5, v5, p2

    .line 224
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 225
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 226
    nop

    .line 227
    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, -0x1

    :goto_65
    if-ge v10, v4, :cond_cc

    .line 228
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    .line 229
    sub-int v13, v10, v6

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    .line 231
    int-to-float v13, v13

    cmpg-float v14, v13, v5

    if-ltz v14, :cond_ac

    const/16 v14, 0x20

    if-eq v12, v14, :cond_ac

    invoke-static {v12}, Ljava/lang/Character;->isLetter(C)Z

    move-result v15

    if-nez v15, :cond_81

    goto :goto_ac

    .line 234
    :cond_81
    const/high16 v12, 0x40c00000    # 6.0f

    add-float/2addr v12, v5

    const/4 v15, 0x1

    cmpg-float v12, v13, v12

    if-gez v12, :cond_91

    .line 235
    invoke-static/range {p4 .. p4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->glyph(Ljava/util/Random;)C

    move-result v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 236
    goto :goto_b0

    .line 238
    :cond_91
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v10, v12, :cond_9c

    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    goto :goto_9d

    :cond_9c
    const/4 v12, 0x0

    .line 239
    :goto_9d
    if-nez v1, :cond_a4

    if-eqz v12, :cond_a4

    if-eq v12, v14, :cond_a4

    goto :goto_a8

    :cond_a4
    invoke-static/range {p4 .. p4}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx;->glyph(Ljava/util/Random;)C

    move-result v12

    :goto_a8
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 240
    goto :goto_b0

    .line 232
    :cond_ac
    :goto_ac
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 233
    const/4 v15, 0x0

    .line 242
    :goto_b0
    if-eqz v15, :cond_b6

    if-gez v11, :cond_b6

    .line 243
    move v11, v10

    goto :goto_c9

    .line 244
    :cond_b6
    if-nez v15, :cond_c9

    if-ltz v11, :cond_c9

    .line 245
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 247
    const/4 v11, -0x1

    .line 227
    :cond_c9
    :goto_c9
    add-int/lit8 v10, v10, 0x1

    goto :goto_65

    .line 250
    :cond_cc
    if-ltz v11, :cond_dc

    .line 251
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    :cond_dc
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    .line 255
    nop

    :goto_e3
    if-ge v3, v0, :cond_f4

    .line 256
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v3

    .line 255
    add-int/lit8 v3, v3, 0x1

    goto :goto_e3

    .line 258
    :cond_f4
    new-instance v0, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lio/github/javormin/eldritchcompanion/GUI/fx/Fx$Frame;-><init>(Ljava/lang/String;[I)V

    return-object v0
.end method

.method public static rows([II)[I
    .registers 8

    .line 56
    array-length v0, p0

    new-array v0, v0, [I

    .line 57
    nop

    .line 58
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    array-length v5, p0

    if-ge v2, v5, :cond_1d

    .line 59
    if-lez v3, :cond_15

    aget v5, p0, v2

    add-int/2addr v5, v3

    if-le v5, p1, :cond_15

    .line 60
    add-int/lit8 v4, v4, 0x1

    .line 61
    const/4 v3, 0x0

    .line 63
    :cond_15
    aput v4, v0, v2

    .line 64
    aget v5, p0, v2

    add-int/2addr v3, v5

    .line 58
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 66
    :cond_1d
    return-object v0
.end method

.method public static slug(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 27
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x5f

    if-ge v2, v3, :cond_47

    .line 28
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    .line 29
    const/16 v5, 0x61

    if-lt v3, v5, :cond_23

    const/16 v5, 0x7a

    if-le v3, v5, :cond_2b

    :cond_23
    const/16 v5, 0x30

    if-lt v3, v5, :cond_2f

    const/16 v5, 0x39

    if-gt v3, v5, :cond_2f

    .line 30
    :cond_2b
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_44

    .line 31
    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_44

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-eq v3, v4, :cond_44

    .line 32
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 27
    :cond_44
    :goto_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 35
    :cond_47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    .line 36
    :goto_4b
    if-lez p0, :cond_58

    add-int/lit8 v2, p0, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    if-ne v2, v4, :cond_58

    .line 37
    add-int/lit8 p0, p0, -0x1

    goto :goto_4b

    .line 39
    :cond_58
    invoke-virtual {v0, v1, p0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stations(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 48
    const-string v0, " \u2014 "

    const-string v1, " \u00b7 "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, " - "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static swapTerm(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 141
    const/4 v0, 0x0

    if-eqz p0, :cond_70

    if-eqz p1, :cond_70

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_70

    .line 144
    :cond_c
    const-string v1, "\\|"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_15
    if-ge v3, v1, :cond_6f

    aget-object v4, p1, v3

    .line 145
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 146
    if-gez v5, :cond_22

    .line 147
    goto :goto_6c

    .line 149
    :cond_22
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 150
    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4c

    .line 151
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 153
    :cond_4c
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6c

    .line 154
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 144
    :cond_6c
    :goto_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 157
    :cond_6f
    return-object v0

    .line 142
    :cond_70
    :goto_70
    return-object v0
.end method

.method public static tokens(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 113
    if-nez p0, :cond_8

    .line 114
    return-object v0

    .line 116
    :cond_8
    const/4 v1, 0x0

    .line 118
    :goto_9
    const/16 v2, 0x5b

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 119
    if-gez v1, :cond_12

    .line 120
    goto :goto_1b

    .line 122
    :cond_12
    const/16 v2, 0x5d

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 123
    if-gez v2, :cond_1c

    .line 124
    nop

    .line 132
    :goto_1b
    return-object v0

    .line 126
    :cond_1c
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 127
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_35

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    .line 128
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    :cond_35
    add-int/lit8 v1, v2, 0x1

    .line 131
    goto :goto_9
.end method
