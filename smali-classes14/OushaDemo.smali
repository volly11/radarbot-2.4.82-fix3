.class public LOushaDemo;
.super Ljava/lang/Object;
.source "OushaDemo.java"


# static fields
.field private static final ACCEL:D = 2.0

.field private static final ARRIVE_EPS_M:D = 15.0

.field private static final MIN_SIM_S:D = 60.0

.field private static final MIN_TARGET_M:D = 200.0

.field private static final PACE_MS:D = 5.56

.field private static final ROAD_FACTOR:D = 1.25

.field private static final ROUTE_FLOOR_S:D = 120.0

.field private static sBaseSpeed:D

.field private static sCum:[D

.field private static sLastStep:J

.field private static sOn:Z

.field private static sPath:Ljava/util/ArrayList;

.field private static sProgress:D

.field private static sRoutePath:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[D>;"
        }
    .end annotation
.end field

.field private static sSpeed:D

.field private static sSpeedMult:D

.field private static sTargetName:Ljava/lang/String;

.field private static sTotalLen:D


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 47
    const/4 v0, 0x0

    sput-boolean v0, LOushaDemo;->sOn:Z

    .line 48
    const/4 v0, 0x0

    sput-object v0, LOushaDemo;->sPath:Ljava/util/ArrayList;

    .line 49
    sput-object v0, LOushaDemo;->sCum:[D

    .line 50
    const-wide/16 v0, 0x0

    sput-wide v0, LOushaDemo;->sTotalLen:D

    .line 51
    sput-wide v0, LOushaDemo;->sProgress:D

    .line 52
    sput-wide v0, LOushaDemo;->sSpeed:D

    sput-wide v0, LOushaDemo;->sBaseSpeed:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sput-wide v0, LOushaDemo;->sSpeedMult:D

    .line 53
    const-wide/16 v0, 0x0

    sput-wide v0, LOushaDemo;->sLastStep:J

    .line 54
    const-string v0, ""

    sput-object v0, LOushaDemo;->sTargetName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fmtDur(J)Ljava/lang/String;
    .registers 8

    .line 149
    const-wide/32 v0, 0xea60

    div-long/2addr p0, v0

    .line 150
    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    const-string v3, " \u062f"

    if-gez v2, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 151
    :cond_1e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long v4, p0, v0

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u0633 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rem-long/2addr p0, v0

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSpeedMult()D
    .registers 2

    sget-wide v0, LOushaDemo;->sSpeedMult:D

    return-wide v0
.end method

.method public static isOn()Z
    .registers 1

    .line 56
    sget-boolean v0, LOushaDemo;->sOn:Z

    return v0
.end method

.method public static setRoute(Lcom/here/sdk/routing/Route;)V
    .registers 11

    :try_start_0
    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Lcom/here/sdk/routing/Route;->getGeometry()Lcom/here/sdk/core/GeoPolyline;

    move-result-object v0

    if-eqz v0, :cond_3b

    iget-object v0, v0, Lcom/here/sdk/core/GeoPolyline;->vertices:Ljava/util/List;

    if-eqz v0, :cond_3b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_3b

    const/4 v8, 0x0

    const/4 v9, 0x1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/here/sdk/core/GeoCoordinates;

    iget-wide v4, v2, Lcom/here/sdk/core/GeoCoordinates;->latitude:D

    iget-wide v6, v2, Lcom/here/sdk/core/GeoCoordinates;->longitude:D

    const/4 v2, 0x2

    new-array v3, v2, [D

    aput-wide v4, v3, v8

    aput-wide v6, v3, v9

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_39
    sput-object v1, LOushaDemo;->sRoutePath:Ljava/util/ArrayList;
    :try_end_3b
    .catchall {:try_start_0 .. :try_end_3b} :catchall_3b

    :catchall_3b
    :cond_3b
    return-void
.end method

.method public static setSpeedMult(D)V
    .registers 6

    sput-wide p0, LOushaDemo;->sSpeedMult:D

    sget-boolean v0, LOushaDemo;->sOn:Z

    if-eqz v0, :cond_b

    sget-wide v0, LOushaDemo;->sBaseSpeed:D

    mul-double/2addr v0, p0

    sput-wide v0, LOushaDemo;->sSpeed:D

    :cond_b
    return-void
.end method

.method public static start(Landroid/content/Context;)Z
    .registers 26

    .line 71
    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v12, 0x0

    const-wide/high16 v13, 0x4069000000000000L    # 200.0

    const-wide/16 v15, 0x0

    const/4 v3, 0x1

    :try_start_9
    invoke-static {v0}, LOushaPort;->realLocation(Landroid/content/Context;)Landroid/location/Location;

    move-result-object v2

    if-nez v2, :cond_19

    const-string v2, "\u0645\u0641\u064a\u0634 \u0645\u0648\u0642\u0639 \u062d\u0627\u0644\u064a \u0644\u0623\u062f\u0627\u0621 \u0627\u0644\u062a\u062c\u0631\u0628\u0629"

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v1

    :cond_19
    sget-object v2, LOushaDemo;->sRoutePath:Ljava/util/ArrayList;

    if-eqz v2, :cond_3d

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x2

    if-lt v2, v4, :cond_3d

    new-instance v2, Ljava/util/ArrayList;

    sget-object v4, LOushaDemo;->sRoutePath:Ljava/util/ArrayList;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v2, LOushaDemo;->sPath:Ljava/util/ArrayList;

    invoke-static {v0}, LOushaDemo;->targetName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_39

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_3b

    :cond_39
    const-string v2, "\u0627\u0644\u0648\u062c\u0647\u0629"

    :cond_3b
    const/4 v4, 0x0

    goto :goto_47

    :cond_3d
    const-string v2, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0645\u0644\u0627\u062d\u0629 \u0644\u0648\u062c\u0647\u0629 \u0627\u0644\u0623\u0648\u0644\u060c \u0648\u0628\u0639\u062f\u064a\u0646 \u0627\u062e\u062a\u0627\u0631 \u0627\u0644\u0642\u064a\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0631\u064a\u0628\u064a\u0629"

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v1

    :goto_47
    sget-object v4, LOushaDemo;->sPath:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [D

    sput-object v4, LOushaDemo;->sCum:[D

    .line 105
    sput-wide v15, LOushaDemo;->sTotalLen:D

    .line 106
    move v4, v3

    :goto_54
    sget-object v5, LOushaDemo;->sPath:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_88

    .line 107
    sget-object v5, LOushaDemo;->sPath:Ljava/util/ArrayList;

    add-int/lit8 v6, v4, -0x1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    sget-object v6, LOushaDemo;->sPath:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [D

    .line 108
    sget-wide v7, LOushaDemo;->sTotalLen:D

    aget-wide v17, v5, v1

    aget-wide v19, v5, v3

    aget-wide v21, v6, v1

    aget-wide v23, v6, v3

    invoke-static/range {v17 .. v24}, LOushaPack;->haversine(DDDD)D

    move-result-wide v5

    add-double/2addr v7, v5

    sput-wide v7, LOushaDemo;->sTotalLen:D

    .line 109
    sget-object v5, LOushaDemo;->sCum:[D

    sget-wide v6, LOushaDemo;->sTotalLen:D

    aput-wide v6, v5, v4

    .line 106
    add-int/lit8 v4, v4, 0x1

    goto :goto_54

    .line 111
    :cond_88
    sget-wide v4, LOushaDemo;->sTotalLen:D

    cmpg-double v4, v4, v13

    if-gez v4, :cond_9a

    .line 112
    sput-object v12, LOushaDemo;->sPath:Ljava/util/ArrayList;

    .line 113
    const-string v2, "\u0627\u0644\u0648\u062c\u0647\u0629 \u0642\u0631\u064a\u0628\u0629 \u062c\u062f\u064b\u0627 \u0644\u0644\u062a\u062c\u0631\u0628\u0629"

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 114
    return v1

    .line 119
    :cond_9a
    sget-wide v4, LOushaDemo;->sTotalLen:D

    const-wide/high16 v6, 0x3ff4000000000000L    # 1.25

    mul-double/2addr v4, v6

    .line 120
    const-wide v6, 0x40163d70a3d70a3dL    # 5.56

    div-double v6, v4, v6

    .line 121
    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v6, v8

    .line 122
    const-wide v8, 0x4097700000000000L    # 1500.0

    cmpl-double v8, v4, v8

    if-ltz v8, :cond_b8

    const-wide/high16 v8, 0x405e000000000000L    # 120.0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 123
    :cond_b8
    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    .line 124
    sget-wide v8, LOushaDemo;->sTotalLen:D

    div-double/2addr v8, v6

    sput-wide v8, LOushaDemo;->sBaseSpeed:D

    sget-wide v10, LOushaDemo;->sSpeedMult:D

    mul-double/2addr v8, v10

    sput-wide v8, LOushaDemo;->sSpeed:D

    .line 125
    sput-wide v15, LOushaDemo;->sProgress:D

    .line 126
    sput-object v2, LOushaDemo;->sTargetName:Ljava/lang/String;

    .line 127
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sput-wide v8, LOushaDemo;->sLastStep:J

    .line 128
    sput-boolean v3, LOushaDemo;->sOn:Z

    .line 129
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0628\u062f\u0623\u062a \u0627\u0644\u0642\u064a\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0631\u064a\u0628\u064a\u0629 \u0625\u0644\u0649 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, " \u2014 "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 130
    invoke-static {v4, v5}, LOushaPort;->fmtDist(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 \u062d\u0648\u0627\u0644\u064a "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, v4

    double-to-long v4, v6

    invoke-static {v4, v5}, LOushaDemo;->fmtDur(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 129
    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 131
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_111
    .catchall {:try_start_9 .. :try_end_111} :catchall_112

    .line 132
    return v3

    .line 133
    :catchall_112
    move-exception v0

    return v1
.end method

.method public static stop(Landroid/content/Context;Z)V
    .registers 5

    .line 137
    const/4 v0, 0x0

    sput-boolean v0, LOushaDemo;->sOn:Z

    .line 138
    const/4 v1, 0x0

    sput-object v1, LOushaDemo;->sPath:Ljava/util/ArrayList;

    .line 139
    sput-object v1, LOushaDemo;->sCum:[D

    .line 140
    const-wide/16 v1, 0x0

    sput-wide v1, LOushaDemo;->sProgress:D

    .line 141
    :try_start_c
    invoke-static {p0}, LOushaPort;->onDemoStopped(Landroid/content/Context;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_10

    goto :goto_11

    :catchall_10
    move-exception v1

    .line 143
    :goto_11
    if-eqz p1, :cond_16

    :try_start_13
    const-string p1, "\u0648\u0635\u0644\u062a \u2014 \u0627\u0646\u062a\u0647\u062a \u0627\u0644\u062a\u062c\u0631\u0628\u0629"

    goto :goto_18

    :cond_16
    const-string p1, "\u0648\u0642\u0641\u062a \u0627\u0644\u0642\u064a\u0627\u062f\u0629 \u0627\u0644\u062a\u062c\u0631\u064a\u0628\u064a\u0629"

    :goto_18
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1f
    .catchall {:try_start_13 .. :try_end_1f} :catchall_20

    goto :goto_21

    .line 144
    :catchall_20
    move-exception p0

    :goto_21
    nop

    .line 145
    return-void
.end method

.method public static targetName(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 60
    :try_start_0
    invoke-static {p0}, LOushaStore;->hasLastDestination(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 61
    invoke-static {p0}, LOushaStore;->lastDestName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 62
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_14

    :cond_12
    const-string p0, "\u0622\u062e\u0631 \u0648\u062c\u0647\u0629"

    :cond_14
    return-object p0

    .line 64
    :cond_15
    invoke-static {p0}, LOushaStore;->hasHome(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const-string p0, "\u0627\u0644\u0628\u064a\u062a"
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    return-object p0

    .line 65
    :catchall_1e
    move-exception p0

    :cond_1f
    nop

    .line 66
    const/4 p0, 0x0

    return-object p0
.end method

.method public static tick(Landroid/content/Context;)V
    .registers 26

    .line 149
    move-object/from16 v1, p0

    sget-boolean v0, LOushaDemo;->sOn:Z

    if-eqz v0, :cond_11c

    sget-object v0, LOushaDemo;->sPath:Ljava/util/ArrayList;

    if-eqz v0, :cond_11c

    sget-object v0, LOushaDemo;->sCum:[D

    if-nez v0, :cond_10

    goto/16 :goto_11c

    .line 151
    :cond_10
    :try_start_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 152
    sget-wide v4, LOushaDemo;->sLastStep:J

    sub-long v4, v2, v4

    long-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    .line 153
    sput-wide v2, LOushaDemo;->sLastStep:J

    .line 154
    sget-wide v6, LOushaDemo;->sProgress:D

    sget-wide v8, LOushaDemo;->sSpeed:D

    mul-double/2addr v8, v4

    add-double/2addr v6, v8

    sput-wide v6, LOushaDemo;->sProgress:D

    .line 158
    sget-wide v4, LOushaDemo;->sProgress:D

    sget-wide v6, LOushaDemo;->sTotalLen:D

    const-wide/high16 v8, 0x402e000000000000L    # 15.0

    sub-double/2addr v6, v8

    cmpl-double v0, v4, v6

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ltz v0, :cond_3e

    move v6, v5

    goto :goto_3f

    :cond_3e
    move v6, v4

    .line 159
    :goto_3f
    const/4 v0, 0x2

    if-eqz v6, :cond_6f

    .line 160
    sget-object v7, LOushaDemo;->sPath:Ljava/util/ArrayList;

    sget-object v8, LOushaDemo;->sPath:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v0

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    sget-object v7, LOushaDemo;->sPath:Ljava/util/ArrayList;

    sget-object v8, LOushaDemo;->sPath:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [D

    .line 161
    nop

    .line 162
    aget-wide v8, v0, v4

    aget-wide v10, v0, v5

    aget-wide v12, v7, v4

    aget-wide v14, v7, v5

    invoke-static/range {v8 .. v15}, LOushaPack;->bearing(DDDD)D

    move-result-wide v8

    .line 163
    goto/16 :goto_e4

    .line 165
    :cond_6f
    move v7, v5

    .line 166
    :goto_70
    sget-object v8, LOushaDemo;->sCum:[D

    array-length v8, v8

    sub-int/2addr v8, v5

    if-ge v7, v8, :cond_83

    sget-object v8, LOushaDemo;->sCum:[D

    aget-wide v8, v8, v7

    sget-wide v10, LOushaDemo;->sProgress:D

    cmpg-double v8, v8, v10

    if-gez v8, :cond_83

    add-int/lit8 v7, v7, 0x1

    goto :goto_70

    .line 167
    :cond_83
    sget-object v8, LOushaDemo;->sPath:Ljava/util/ArrayList;

    add-int/lit8 v9, v7, -0x1

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [D

    sget-object v10, LOushaDemo;->sPath:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [D

    .line 168
    sget-object v11, LOushaDemo;->sCum:[D

    aget-wide v11, v11, v7

    sget-object v7, LOushaDemo;->sCum:[D

    aget-wide v13, v7, v9

    sub-double/2addr v11, v13

    .line 169
    const-wide/16 v13, 0x0

    cmpl-double v7, v11, v13

    if-lez v7, :cond_ae

    sget-wide v15, LOushaDemo;->sProgress:D

    sget-object v7, LOushaDemo;->sCum:[D

    aget-wide v17, v7, v9

    sub-double v15, v15, v17

    div-double/2addr v15, v11

    goto :goto_af

    :cond_ae
    move-wide v15, v13

    .line 170
    :goto_af
    cmpg-double v7, v15, v13

    if-gez v7, :cond_b4

    :goto_b3
    goto :goto_bc

    :cond_b4
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    cmpl-double v7, v15, v13

    if-lez v7, :cond_bb

    goto :goto_b3

    :cond_bb
    move-wide v13, v15

    .line 171
    :goto_bc
    aget-wide v11, v8, v4

    aget-wide v15, v10, v4

    aget-wide v17, v8, v4

    sub-double v15, v15, v17

    mul-double/2addr v15, v13

    add-double/2addr v11, v15

    aget-wide v15, v8, v5

    aget-wide v17, v10, v5

    aget-wide v19, v8, v5

    sub-double v17, v17, v19

    mul-double v17, v17, v13

    add-double v15, v15, v17

    new-array v7, v0, [D

    aput-wide v11, v7, v4

    aput-wide v15, v7, v5

    .line 172
    aget-wide v17, v8, v4

    aget-wide v19, v8, v5

    aget-wide v21, v10, v4

    aget-wide v23, v10, v5

    invoke-static/range {v17 .. v24}, LOushaPack;->bearing(DDDD)D

    move-result-wide v8

    .line 175
    :goto_e4
    new-instance v10, Landroid/location/Location;

    const-string v0, "ousha-demo"

    invoke-direct {v10, v0}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 176
    aget-wide v11, v7, v4

    invoke-virtual {v10, v11, v12}, Landroid/location/Location;->setLatitude(D)V

    .line 177
    aget-wide v11, v7, v5

    invoke-virtual {v10, v11, v12}, Landroid/location/Location;->setLongitude(D)V

    .line 178
    sget-wide v11, LOushaDemo;->sSpeed:D

    double-to-float v0, v11

    invoke-virtual {v10, v0}, Landroid/location/Location;->setSpeed(F)V

    .line 179
    double-to-float v0, v8

    invoke-virtual {v10, v0}, Landroid/location/Location;->setBearing(F)V

    .line 180
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-virtual {v10, v0}, Landroid/location/Location;->setAccuracy(F)V

    .line 181
    invoke-virtual {v10, v2, v3}, Landroid/location/Location;->setTime(J)V
    :try_end_107
    .catchall {:try_start_10 .. :try_end_107} :catchall_119

    .line 182
    nop

    .line 183
    :try_start_108
    invoke-virtual {v10, v0}, Landroid/location/Location;->setBearingAccuracyDegrees(F)V
    :try_end_10b
    .catchall {:try_start_108 .. :try_end_10b} :catchall_10c

    goto :goto_10d

    :catchall_10c
    move-exception v0

    .line 185
    :goto_10d
    :try_start_10d
    invoke-static {v1, v10}, LOushaPort;->injectDemoFix(Landroid/content/Context;Landroid/location/Location;)V

    invoke-static {v1, v10}, LOushaPort;->dispatchFix(Landroid/content/Context;Landroid/location/Location;)V

    .line 186
    if-eqz v6, :cond_11a

    invoke-static {v1, v5}, LOushaDemo;->stop(Landroid/content/Context;Z)V
    :try_end_118
    .catchall {:try_start_10d .. :try_end_118} :catchall_119

    goto :goto_11a

    .line 187
    :catchall_119
    move-exception v0

    :cond_11a
    :goto_11a
    nop

    .line 188
    return-void

    .line 149
    :cond_11c
    :goto_11c
    return-void
.end method
