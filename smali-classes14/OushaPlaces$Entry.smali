.class public LOushaPlaces$Entry;
.super Ljava/lang/Object;
.source "OushaPlaces.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LOushaPlaces;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entry"
.end annotation


# instance fields
.field public category:Ljava/lang/String;

.field public lat:D

.field public lng:D

.field public name:Ljava/lang/String;

.field public nameLower:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
