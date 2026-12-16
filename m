Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442706;
	b=WLoP/RGarNMAbVmJhoxpbm/9JqT47T5nKhsX6ppPDa3uJ8RonbkzRcVyWsE3UBougjfz
	 Bhmn4HDv2KDXubIGl37xPAIM0x+rStRKpbt6Nd6o+PgUftyiGl4xeHDl8rpjEPOr/AcIC
	 j1ijQwXjeEcdcYvTfLDvSmxMBZnsLSWXaEDWcNmWFwObBJMeCrXvDAUlscYSbbQxovgZf
	 +rHtwue0ufZPAyOaxSr1FWKQ7WhxdPpybgDULUFdKSSahkHgq+KSMcf4qrHaccP3wqQ7o
	 dQVw0oWXzRYaBagqZKRJ6HuzssHQUNaCCuffQkVI9HLU5boJ5vbN3wqgj9KjueW+xWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
	b=w+Luxxm3Xv6N7g25AU2S+Jz++bb9y7YpaDab7KoDWt6mjZIQGWx0gZOk7rltgKItxRlm
	 twlZSp3G8jc1w58ByGFMDp2djuyfNChgStDLVSuYOOeSZ04+YRve2qSXPadbQ7jo5TBxb
	 jxFlEI7A1F3ua2DIVhKxjKf29YKB5vC6boewfWN5bndE8uhQeYMavrGko/cEwyBgR4kmP
	 cbXBztZqtQO0988qUclyAO+4QUITbkOn70msTiSeTabjUEIpdijUnLW1b4RA0F5PggB7q
	 WaIpqnElhmnwJhK2ioo8FCANgQF88ATqW2kc/sCiB6hmyAwU1T87iVfwzP0gUDus+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n2AxP8Ai;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE5E606A33F
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE5E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n2AxP8Ai
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8651b60905fso2727102a34.3
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442705; x=1798047505; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
        b=n2AxP8AivPyv+6Hspnv7Y3U4nLTxnYskBe+Y2CIwh/1K89HgYvqtQ/wATgEcvqXSC4
         U3xn2oFeIpyYNx6GRBIMekwC8YPjzo6WQnmEHTJfAP+96lkZIcVTCryoN7td9yY3+Zhw
         FZihDsp4CwPqCtB7xkPSyaCZuCCGRLrnAIcilP30RjbzsdsLY7+GY8HLIoauMtCyuXM1
         r/rgjFLqffUbSoBh6NwLFeIe2OFLhZ1jGYRatcI4qspIHdxDhvmoHQsjiyWECk/fy98u
         ZmG5hPoqY887LkMVFKQLtfjQ18zKvrhps+uy4mNXZdd/FoXP91ejT1gBNvAuR1+srvNq
         17FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442705; x=1798047505;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yy2mEZb4baRLhS7RY9Bl7h1iCjCYoAmsj0t1ld4UYMA=;
        b=KiHu5CRMhhWkFXIqZZPTixBqo+n5Zf9XYwmN+TpnIxy2d04s925fD0mR/O6bkqFp5q
         XeYMkHgl76nNHI0GPlTZMeOIGALEZ8VqT8JUjcuA+ryDouLOB/2aFxP6iAOq9aWDFL4I
         70nAJCbmBT28+LqWtuNjdPd895Y3ZyNOeqUA0KUkPYVRkX/sudsqour2qwtV/YXjhb2X
         QEdLY8e0YJtziQeuGVz2A6ubxR81t+gnG3xqokHUZFVUn0XEvhH/z3+wDe4Iv14Zn38n
         tgWtqM9omtBwzDuFF90AH8GR05/ErHnQYF8cL3dO/dKFeFOC4w3S19USxSReB65dw5kW
         JcRQ==
X-Forwarded-Encrypted: i=1; AL+hErEU1yt7H7JuJ3nI371nQbedKbQWgGNdTkiQcuGas3FrtxTv+G0A7Q0t/mDvzCzWP22L8Ooc@lists.linux.dev
X-Gm-Message-State: AB4q+uGT9tFh1GX5bKkzjWVN12c+LoDH7P2Wy6dPm0PUtNnrWNSKP/qZ
	r8KtD/sFOSV/61fbtmxldV6d4+VHG4jwQhDmoDGs+pEmhWcoelE2+BIAUB/4YQOb9Vgb4WozKmf
	yKg==
X-Received: from jacp6-n2.prod.google.com ([2002:a05:6638:e186:20b0:622:24d6:7d27])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c8c:b0:703:10f3:89e4
 with SMTP id 006d021491bc7-71f6815154fmr2699889eaf.42.1797442705051; Wed, 16
 Dec 2026 09:38:25 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:18 +0000
In-Reply-To: <20261216173820.59433-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261216173820.59433-1-elkin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173820.59433-2-elkin@google.com>
Subject: [PATCH v2 1/3] media: amlogic: c3-mipi-csi2: clear src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

When media_pad_remote_pad_unique() fails in c3_mipi_csi_enable_streams(),
csi->src_pad is left holding an ERR_PTR() value. Although the V4L2
subdev core currently prevents c3_mipi_csi_disable_streams() from
running when enable_streams() fails on a single-pad subdev, storing an
ERR_PTR() in csi->src_pad leaves a poisoned pointer in device state
where disable_streams() checks `if (csi->src_pad)`.

Reset csi->src_pad to NULL before returning -EPIPE as defensive cleanup.

Reviewed-by: Keke Li <keke.li@amlogic.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
index b5e59e810e13..c261daef15b3 100644
--- a/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
+++ b/drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c
@@ -426,6 +426,7 @@ static int c3_mipi_csi_enable_streams(struct v4l2_subdev *sd,
 	csi->src_pad = media_pad_remote_pad_unique(sink_pad);
 	if (IS_ERR(csi->src_pad)) {
 		dev_dbg(csi->dev, "Failed to get source pad for MIPI CSI-2\n");
+		csi->src_pad = NULL;
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

