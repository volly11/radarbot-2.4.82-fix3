.class public LOushaPlacesCb;
.super Ljava/lang/Object;
.source "OushaPlacesCb.java"

# interfaces
.implements LOushaOsm$OsmCallback;


# instance fields
.field private final main:Landroid/os/Handler;

.field private final maybeFinish:Ljava/lang/Runnable;

.field private final merged:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 4

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, LOushaPlacesCb;->merged:Ljava/util/List;

    .line 23
    iput-object p2, p0, LOushaPlacesCb;->main:Landroid/os/Handler;

    .line 24
    iput-object p3, p0, LOushaPlacesCb;->maybeFinish:Ljava/lang/Runnable;

    .line 25
    return-void
.end method


# virtual methods
.method public onResult(Ljava/util/List;)V
    .registers 15

    .line 29
    if-eqz p1, :cond_37

    .line 30
    :try_start_2
    iget-object v1, p0, LOushaPlacesCb;->merged:Ljava/util/List;

    monitor-enter v1
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_36

    .line 31
    :try_start_5
    iget-object v0, p0, LOushaPlacesCb;->merged:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 32
    const/4 v0, 0x0

    :goto_e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_30

    .line 33
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LOushaOsm$OsmPlace;

    .line 34
    iget-object v3, p0, LOushaPlacesCb;->merged:Ljava/util/List;

    new-instance v4, LOushaNav$Candidate;

    iget-object v5, v2, LOushaOsm$OsmPlace;->name:Ljava/lang/String;

    iget-wide v6, v2, LOushaOsm$OsmPlace;->lat:D

    iget-wide v8, v2, LOushaOsm$OsmPlace;->lng:D

    iget-wide v10, v2, LOushaOsm$OsmPlace;->distMeters:D

    const/4 v12, 0x0

    invoke-direct/range {v4 .. v12}, LOushaNav$Candidate;-><init>(Ljava/lang/String;DDDLcom/here/sdk/search/Place;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 32
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 37
    :cond_30
    monitor-exit v1

    goto :goto_37

    :catchall_32
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_32

    :try_start_35
    throw p1
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_36

    .line 39
    :catchall_36
    move-exception v0

    :cond_37
    :goto_37
    nop

    .line 40
    :try_start_38
    iget-object p1, p0, LOushaPlacesCb;->main:Landroid/os/Handler;

    iget-object v0, p0, LOushaPlacesCb;->maybeFinish:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3f
    .catchall {:try_start_38 .. :try_end_3f} :catchall_40

    goto :goto_41

    :catchall_40
    move-exception v0

    .line 41
    :goto_41
    return-void
.end method
