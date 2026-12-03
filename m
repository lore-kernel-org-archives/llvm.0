Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317291;
	b=Jlq8Cxl+K2LxMdBKlkrfDfpBAfmosqrP9jPzH5DfpRHSXGoUtTkXIOzw5/4yi+GjOUDC
	 YiAEDdqmu50zUnNKXr9A9RnnR/sKTexmzYHBN7QaDtuJElBJTj2faH8s/2X1Urc1CXC2B
	 7zKdPIISqJ7jO102o0M5gkCb9GKHgz1oBQa2/yXgEFjzjq1EANSzGwatEl5McW+XnQJBB
	 5/I8Y+AWDPTTMLx3j+P8ILcsLx7xPzaEgeGNmMs+uEMFpbZWWw+bHpzbGLkWBgpq03vVV
	 3hTkLSAPmmy4Z7EfOy8ww5RX9fdDZ0yodpXyBnsLZyIjFNbsSVZLwLUXCBv6mXdM9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8O7YznjW1BPBa7nUf7xNb7NeDXGXD45/3bNtFT7c/RY=;
	b=rMzQB8Y0nNU5xQhMYFZIsEiea1ckx1kCrZ5kqKgXknfU93WJFBWKZo8I7DpL3vJXBPiW
	 3tvVWbW5DUDpLh8KM40NWkof+NEOflfJ8bqOW53qIKqTX5amVmdsmoca9mfx6cvqGLIGB
	 3dPd++1Dn8wSXpeg/RNNlNfGxleKVvk8t/SBPsLbwVp2ik7STHut4fXPcFfftXFkiXc/B
	 jP5x5ADBpO/Gu04U1iGNUQZRXrndFtUu5oS2+rJSRc9nOOOaRwt6PiDHLrk/2wKkixTYd
	 bmInepKr/lmFTYsYS9oRS5hEs9dokRr1eQH/Svwez1uRE9ixi+H86eA0oJ7DnFPe3ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PqHmKJL4;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEA9606A322
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PqHmKJL4
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so13757066eec.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796317290; x=1796922090; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8O7YznjW1BPBa7nUf7xNb7NeDXGXD45/3bNtFT7c/RY=;
        b=PqHmKJL4cvd8/bTZ2XVtWH7mx4otcBHLzzxDMP+BO0O1IruqgymBpNmmMQUB6pIMK1
         xVKHHZMSrcmwuuxCubHb6J383DPc/iS8KJeh82HyGLEI/W1ATfp10luLK0Tb6Q9kTo5U
         l+uYyqiFe8ct/+mHsWoFo8+J3nj0l3DobMy1IatKSUUB2kXeV71XERHBaSYXUDg0qbX/
         ijeHktdU+7rWQDjWxNTqDRH1QzC9TA4YvmYhMmj17gOIQM/6uFPxxnbaRFdu3e96eDfX
         MgoqOQHL4gfZoNYF4i8Cw14PKOwfPFnR2Gh1wWlJGafZJCKhLf5SXSBaCoohjXdLKzqU
         QBvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317290; x=1796922090;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8O7YznjW1BPBa7nUf7xNb7NeDXGXD45/3bNtFT7c/RY=;
        b=vt9gu7qVoI4lyJ1L1Y50KzRkBPsNUZ0VgLiIn+Y6+59eZ3urvnAldN6fWGnPU8wgEq
         4b0/73Dlrxd4Csonm07dKF7TJie40q/HdZCs+cEEIrIKCvdj2ig/YgqdcAXKa4ePIExO
         n+gfq5N2yziII44zHWqkqVacRA4sk7H8HDIwrFMxhQDTlDHOU/JtWhHusDr2v2d50jEG
         m4DvqWhea1rQNB/lrRkEi+dTqfbAKjewz+YxMfhfbCPi+svSCckJzXBRknM9c1FpRESV
         GWFqFoxs9rQ0vmy09lvHaXKu7egNcbPzZA6cvjOWYfBmF/JFV1edH6NXD8Ks/1L1y3YG
         1zxw==
X-Forwarded-Encrypted: i=1; AL+hErEQjJR24EelWnorzP+eXFe/MNkJ0Phiw7ogJEP9k59hdq0P8hKZlBTmAUzUzecJG3u4mYE1@lists.linux.dev
X-Gm-Message-State: APuU4Z9q+33FlEeAHFf5M6vwR5AlfJ1aY5tAkmAejl4GHz5IbPaVU6n9
	qmBICWc7n4XwVvQRikV7rn+vo71TUl3sWw/iEwrD7jWkCZdkG9hw1VEQx/5YFYP9Er1VVitTlYk
	CPdWgNvvtgg==
X-Received: from dybpj8.prod.google.com ([2002:a05:7301:4248:b0:36c:a092:ca28])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:83cf:10b0:386:b526:24d1
 with SMTP id 5a478bee46e88-386b52638e1mr36191274eec.9.1796317289241; Thu, 03
 Dec 2026 09:01:29 -0800 (PST)
Date: Thu,  3 Dec 2026 09:01:26 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203170126.408134-1-irogers@google.com>
Subject: [PATCH net v2] eth: funeth: Include FEC stats in fun_free_stats_area()
 DMA free size
From: Ian Rogers <irogers@google.com>
To: Dimitris Michailidis <dmichail@fungible.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Daniel Machon <daniel.machon@microchip.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

fun_init_stats_area() allocates coherent DMA memory for
(PORT_MAC_RX_STATS_MAX + PORT_MAC_TX_STATS_MAX + PORT_MAC_FEC_STATS_MAX)
64-bit counters (632 bytes), whereas fun_free_stats_area() omits
PORT_MAC_FEC_STATS_MAX and passes 616 bytes to dma_free_coherent(),
triggering a CONFIG_DMA_API_DEBUG size-mismatch warning on teardown.

Define a shared FUN_PORT_NSTATS macro (casting the first enum constant
to unsigned int to avoid cross-enum arithmetic) and use it in both
fun_init_stats_area() and fun_free_stats_area().

Found with Clang's -Wenum-enum-conversion on an x86_64 allyesconfig
build and confirmed by reading both functions; Gemini helped triage the
warning and draft the patch and commit message. The issue was not
triggered at runtime and the fix is compile-tested only (LLVM=1 W=1
-Werror and -Wenum-enum-conversion) because Fungible Ethernet hardware
is not available.

Fixes: ee6373ddf3a9 ("net/funeth: probing and netdev ops")
Suggested-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Replace the fun_stats_area_size() helper with a compile-time
        FUN_PORT_NSTATS macro (Daniel Machon, Paolo Abeni).
    
    v1: https://lore.kernel.org/r/20261119170613.1519353-1-irogers@google.com

 .../net/ethernet/fungible/funeth/funeth_main.c  | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/fungible/funeth/funeth_main.c b/drivers/net/ethernet/fungible/funeth/funeth_main.c
index bad8276d26b0..39cfe4f694d2 100644
--- a/drivers/net/ethernet/fungible/funeth/funeth_main.c
+++ b/drivers/net/ethernet/fungible/funeth/funeth_main.c
@@ -1457,17 +1457,16 @@ void fun_set_ring_count(struct net_device *netdev, unsigned int ntx,
 	}
 }
 
+#define FUN_PORT_NSTATS ((unsigned int)PORT_MAC_RX_STATS_MAX + \
+			 PORT_MAC_TX_STATS_MAX + PORT_MAC_FEC_STATS_MAX)
+
 static int fun_init_stats_area(struct funeth_priv *fp)
 {
-	unsigned int nstats;
-
 	if (!(fp->port_caps & FUN_PORT_CAP_STATS))
 		return 0;
 
-	nstats = PORT_MAC_RX_STATS_MAX + PORT_MAC_TX_STATS_MAX +
-		 PORT_MAC_FEC_STATS_MAX;
-
-	fp->stats = dma_alloc_coherent(&fp->pdev->dev, nstats * sizeof(u64),
+	fp->stats = dma_alloc_coherent(&fp->pdev->dev,
+				       FUN_PORT_NSTATS * sizeof(u64),
 				       &fp->stats_dma_addr, GFP_KERNEL);
 	if (!fp->stats)
 		return -ENOMEM;
@@ -1476,11 +1475,9 @@ static int fun_init_stats_area(struct funeth_priv *fp)
 
 static void fun_free_stats_area(struct funeth_priv *fp)
 {
-	unsigned int nstats;
-
 	if (fp->stats) {
-		nstats = PORT_MAC_RX_STATS_MAX + PORT_MAC_TX_STATS_MAX;
-		dma_free_coherent(&fp->pdev->dev, nstats * sizeof(u64),
+		dma_free_coherent(&fp->pdev->dev,
+				  FUN_PORT_NSTATS * sizeof(u64),
 				  fp->stats, fp->stats_dma_addr);
 		fp->stats = NULL;
 	}
-- 
2.56.1.911.g883d8bcb20-goog

