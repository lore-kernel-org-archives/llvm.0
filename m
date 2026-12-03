Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318105;
	b=ceTDPP4eGJG2yrISm7HQbNjEXh0kjcS8D8y3izHDNf595eApw70VEP5rYMWI/RXIzXtU
	 szWRc/9IEYsUzhTO/VHPvG0IEJd+bGyOabKn7EssStAZm4FoKdUhKy8RGlQ/jUaLjGwk3
	 DULvuNVzDAutDrO1hQi3PdpptToA0Gm1DQXUX7XvAJ9Mn/tKsizroevbX4uuiUDT81dV2
	 R2L1mgwgkzEyDuESeDtgI1l3nyWPQbvHW48LzIhiMO6DCbOSZuCxrOiVUlXglzuljnGMH
	 Rgth8zzukBz44BWYNN3BS+0S8DBjO2wlY4O32qggf7I+AXAtVh9uoqCEgDsvYIA9EtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
	b=yXtCXFknJ8E3QeyfeJC/kk1kI86D3trnqCeA38vKCZT3Ab4350o26xqe3jGC2aJ1TRHM
	 XdceO63vIMPgPPX3+/rgPgzofEoFmGzboS1aLZpf/JXHOYnMsxuItx4PUIX3KpaL6CgU/
	 yfKvsLZkeRtPWQaDWLeyntFAlaKd2SnH0TPXgNKlb03hLynMy/YimJEsW4jK0Vbg0WLXd
	 6oziDoVqNUkvbViVack8baiC+pTSpojdAD59vWPSg46uLwB3vRivfq6DxW/UcTjL4bzVF
	 Al6dPCS64yEpEuKWXbqlTi+AylDGp/mNK581oRfgb3JflB63+v8qqP9VddECWZb/6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eo3CgFBg;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96823606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96823606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eo3CgFBg
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so21785430eec.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318104; x=1796922904; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
        b=eo3CgFBgiIfbsSAlI0Hw72DMwCxq9zm2YN7d/IQK6ncWye+H1x9mAsB+uFz8rBMzNK
         rWP9qaCut+zHUFlDmNT5K0W3hMSgZMPj043wwmsxtP8rWduY9ub1bcNlzJQ+U0OQn53H
         pq9K+IoFZIGBk9f27HsR71mRu+zYUN4EKpxBtfPyO72n3CzKIqGTJrd3qkyzx8SMM5rM
         eRs1PEZD1Qt7iMjL1yhcE+gngBnmylx2rvVJn9v6q9Yt2f0Eh7uTulMBLuPg2A6I8vkZ
         AHNa7j9KL8ItkcoA7XqP6Y9/XINXczq8pO7BqJ5xc1jWAuGGDdRkHRmFT84IJsb6riKE
         JNiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318104; x=1796922904;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXUECOg8N0F2thlVcenamPFVmIj/ry9x4PWPD2KOl0A=;
        b=YmGg9Vd6xtk2OAm5WZXmn1hqb2uLGbKfXAI4tY+BkAVIM0wQ4eqmJS3DXImu6JXuHA
         cmmc7tb4If3juXxTk0lgr7DADl8Gs4UNyErakt1W8ri3s3ukui/rVX1h6SV3+lFQ6dR3
         ZhFZ/HOuJNoK402Mu/G6VFEXSvv6TCeP57rtsEFTdwVDpn6M9tnu+p15vo4wv2flb/n+
         lXJhYnAgdVhMbIfQbj3671GVzMy/aRC2PMe2fxaTOH8ZbvnKWc90o/8BNCwairpgHB4/
         kbi6BLC/KIq7xEfyGmFLZWLCqtHacG1feuyqZD95/5PqQ4BoJHv05oNpngfY1ujyMWKx
         PJog==
X-Forwarded-Encrypted: i=1; AL+hErFNg2wZQWM1Cgl2hRHLjGUaIQ1lx+VDmvETP8OoNImYRQj580a5boldt3yC4a6kMRGGiEAX@lists.linux.dev
X-Gm-Message-State: APuU4Z+UcBbXfEFujkMtT07vxIVrtVwl82QL77wS2x+pp4Zn8bUudp2O
	0CTaMw6/L46B5/IOwMCtq5k7LqoGc6uaBUTdjIUQxBwg3hTLP7/yO0dwjSnpXYzrCMDc6lZp4qU
	6CrvN9FdbqA==
X-Received: from dlgw19-n1.prod.google.com ([2002:a05:701a:cc93:10b0:1b5:7477:ff02])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2214:b0:1b5:cae0:473c
 with SMTP id a92af1059eb24-1b5cae047bfmr3375472c88.33.1796318103441; Thu, 03
 Dec 2026 09:15:03 -0800 (PST)
Date: Thu,  3 Dec 2026 09:14:04 -0800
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
Message-ID: <20261203171404.435213-1-irogers@google.com>
Subject: [PATCH] swim3: Set .owner = THIS_MODULE in floppy_fops
From: Ian Rogers <irogers@google.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Finn Thain <fthain@linux-m68k.org>, Nathan Chancellor <nathan@kernel.org>, linux-block@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

bdev_open() calls try_module_get(disk->fops->owner) and bdev_release()
calls module_put(disk->fops->owner). swim3 can be built as a module
(CONFIG_MAC_FLOPPY), though it currently lacks a module_exit() handler.

Set .owner = THIS_MODULE in floppy_fops for consistency with other
block_device_operations definitions and to prepare for annotating
struct block_device_operations::owner with Clang's
require_explicit_initialization attribute.

Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/block/swim3.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/swim3.c b/drivers/block/swim3.c
index a03de4c4d35f..898a5e642c80 100644
--- a/drivers/block/swim3.c
+++ b/drivers/block/swim3.c
@@ -1068,6 +1068,7 @@ static int floppy_revalidate(struct gendisk *disk)
 }
 
 static const struct block_device_operations floppy_fops = {
+	.owner		= THIS_MODULE,
 	.open		= floppy_unlocked_open,
 	.release	= floppy_release,
 	.ioctl		= floppy_ioctl,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

