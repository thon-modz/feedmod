# classes6.dex

.class Lcom/thon/ui/LocalExport$1$1;
.super Ljava/lang/Object;
.source "LocalExport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thon/ui/LocalExport$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/thon/ui/LocalExport$1;

.field final synthetic val$m:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/thon/ui/LocalExport$1;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 49
    iput-object p1, p0, Lcom/thon/ui/LocalExport$1$1;->this$1:Lcom/thon/ui/LocalExport$1;

    iput-object p2, p0, Lcom/thon/ui/LocalExport$1$1;->val$m:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 49
    iget-object v0, p0, Lcom/thon/ui/LocalExport$1$1;->this$1:Lcom/thon/ui/LocalExport$1;

    iget-object v0, v0, Lcom/thon/ui/LocalExport$1;->this$0:Lcom/thon/ui/LocalExport;

    iget-object v1, p0, Lcom/thon/ui/LocalExport$1$1;->val$m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/thon/ui/LocalExport;->done(Ljava/lang/String;)V

    return-void
.end method
