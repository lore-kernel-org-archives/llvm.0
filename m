Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408489;
	b=VDoYpzCpwaj+vXJQMOhFBcGYPxDx7KPzvcPGPji5jytLNZCrw+DKfjnrmRZIyYmPnMN/
	 b8xg4VUkayVGIPUpgkYiBCDpy9jvsSXtgSGlQlPkPI61VLTFvR6bMQ5LG9pp/qeviV49b
	 oR51VZxCs9jUjOqkhdOt5TDR5ExdTbiIEHAknIp4GI0475NUbOkZLKQxPC/y8Ycr+F7Jh
	 ANNQGunFXS3QbIXr/ReLGMIM1S1iL67G6cIXHFGGgI7PdOL1lg7d/Q30IEChPa3c6hhx3
	 YvzOmXKBd8UFtA/V0EwkGuwhC22dfYCRZwN+ydOJ0/th0KLYwuAVfY7Q4oNoUWwk3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
	b=Z/sV7KzsbXaiIA1tK3Cztvm+8aDXAgId0vrYkPhk28dNAGXJ5aJhEpIMxiTQF5iScxp4
	 nCFxsM7Bm5dLnZsSt1ogxKiI8ScKd6eH6mn65Viv4GLnJzrP+RFDJlh0HkBAt9CffQrtb
	 F9zyxjlyYL4EsnUU5ziZjtN/489Q/yulnUCaZSfclRn6zlmH8x5nMl0EgxATyvBHH7U0A
	 j2LoEp3ae/vGQWCcCc2Xcz4xjcNV4muG1G0djW+1aA21BkhoZ4gGPjP2AJBfPdhIc4fjA
	 SmIn6aI07rI8bBqnaOr86gZW8O6e6wPqBmNwH3Bn41J9M+IC8vwY3A7fd+J1NKbLtIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ntuXwwPg;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DE2606A682
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 18:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DE2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ntuXwwPg
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2208519eec.0
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 10:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796408487; x=1797013287; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
        b=ntuXwwPgWxw/beyxz64tOb0hHkJe8y+79c1aEQoHSEvfJ/9nc58oaCtXdMLkgb8/sN
         4f+8DJzxQwrj3n9+7l18aA4JX5c9ohZ639dRwyqeAz6uTMITdY0V3QdcGOPdAye41ALo
         zcxJm7qh0xvMATBibj0ECsXPzSL2a7Qj1vSZMzdxipedQaRXJvh/Khg8LvRatpPcLWP4
         5JDbBcQIg7GS+FUx5QE/6nCVtozvGdck99lGnSvDjxnWZO6kdMjc7vzWHj+4hD7+dgPV
         ns3ZRcr5huTVqWMRdgl41+t9NSHXOts+4szqUsvJ4m0eR6WPxx9NQbdMy6OgnkEBWv8f
         a8jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408487; x=1797013287;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
        b=vlPue/0STnTE6lOrqJZpQ8ApycOwjA+52M8m2OAUSjII7SzazAlFu1FQU+wllVXvS0
         8DnirJdvFtl50z9XiKcKbDI45NVG2ugq7HwcnSB4JBZ/7qa63MdJMlZQlLC/t4K8Zmmv
         YdLKBmw1WdMYT73EOi2XWI4vuRWJGhhWPr9JR1UQd1vD/3PZMpuk7LBR86voeWW07d2R
         hTdXKFBwB0m4KvzY6yCgBjZmdOLpktfiVcCRVmqOp3iThBShcf0fQ9Y3lVjdmvtPqtLo
         B4ombV8I7fXBj0IFWVFPGLLi1awl/LNjicDh7yOTViJ745ZS6J7jg434aDa5q65Lx2Bm
         nPbA==
X-Forwarded-Encrypted: i=1; AL+hErH5rc5l56TXYQXoU+xHm4uvLs6D5TuZylV8Cy0vIE0/KupM0poYzw6FGEMVMldrAq4XaAhV@lists.linux.dev
X-Gm-Message-State: AB4q+uGOEpgiSKNYwiD9Oj8qmha9P83n9XosgoC8SQweTAN+g5TtRT6p
	B44VWPc4xhYJHPvZMHAbtTkhyD2d65vIKJl7sl7kS6U1sX1wAyGfHxPXKM8YCZHFZW/dpXLIkct
	IrQ==
X-Received: from dycrt20.prod.google.com ([2002:a05:693c:2d94:b0:387:4e93:f418])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:106:b0:384:d59d:199c
 with SMTP id 5a478bee46e88-38751fc30d4mr2559300eec.1.1796408486922; Fri, 04
 Dec 2026 10:21:26 -0800 (PST)
Date: Fri,  4 Dec 2026 18:20:35 +0000
In-Reply-To: <20261204182035.364657-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261204182035.364657-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204182035.364657-3-elkin@google.com>
Subject: [PATCH net v2 2/2] nfp: fix use-after-free in nfp_ccm_mbox_skb_return()
From: Elkin Cruz <elkin@google.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>
Cc: Simon Horman <horms@kernel.org>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	irogers@google.com, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

nfp_ccm_mbox_skb_return() casts skb->cb to struct nfp_ccm_mbox_cmsg_cb,
frees skb via dev_kfree_skb_any() when cb->err is non-zero, and then
reads cb->err from the freed skb to return it.

Read cb->err into a local variable before freeing skb.

This issue was found while trying out new Clang static analysis checks for
kernel bug classes. The finding was triaged and fixed, and this commit
description was drafted with the help of AI, then verified by code
inspection and compile-tested against linux-next (not reproduced and not
runtime-tested on hardware).

Fixes: d3e4dfe060cc ("nfp: add support for sending control messages via mailbox")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/net/ethernet/netronome/nfp/ccm_mbox.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/ccm_mbox.c b/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
index 86d2569ff176..a6e20606b1b1 100644
--- a/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
+++ b/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
@@ -420,10 +420,11 @@ static void nfp_ccm_mbox_run_queue_unlock(struct nfp_net *nn)
 static int nfp_ccm_mbox_skb_return(struct sk_buff *skb)
 {
 	struct nfp_ccm_mbox_cmsg_cb *cb = (void *)skb->cb;
+	int err = cb->err;
 
-	if (cb->err)
+	if (err)
 		dev_kfree_skb_any(skb);
-	return cb->err;
+	return err;
 }
 
 /* If wait timed out but the command is already in progress we have
-- 
2.56.1.987.g2ec0ab4260-goog

