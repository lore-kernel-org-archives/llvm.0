Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442709;
	b=Hy6UYboD1DVdCeCFvtNmEe52tU4dFYlreAeUWzC8yUmsXd8IEjwPv5qYAIwJaPrSK2xI
	 YHh9SzbMqN+NnIWU6TFBOtSJQ4ao0RAVZkGZCGjjN35joAQPddnxK2Lv5+noAnWDbX2L7
	 zi8bdPNnR4o7Xgj1GGLSXeoE7+8m7gfmuwUQnZTXTgzVj9pZvoGhh60QTrt1QUMbCujyM
	 mXbpumUSg4V8PTs3lSFM63FwA0zhyqznKfzg1MNUWSwaLC2wIxgj7abvtqo3M2AQ+NbIW
	 +nxQMbS6Wu5EsNwqZPFo+vmUXxmmSGdKOkBIKX0PLAo0+doOKu8VQGQj+U4FSfow4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UxrTMV2xo/0JiQ5JW35tzOE1cKtfbnTXW1Qs5jfX+Tg=;
	b=EGoOeu3GepG6sCw7jBm6PIRscmCBWXAO1cLnfy/P05st9ifG9fpjsfWXKqJotlJ+e/Pm
	 2hYCdTMlLYzN4JJBcZSXeULc/Um2U3HTJ2IP0q5mDAYKKd5DCRegN0hGn7NCNZzpMpHcs
	 csqeEMbgY7R/9L2snYImyhdqYVQmcGe8ipoN+FNEap8yGuhuCrEajN2+K1iEzJIOJh0f5
	 1UaMm2wkpA+DzanJsukkevaVJKWLIc6TqPMRPkwO1aKV9jcexF6WkLhmcbFSASbgCmqGB
	 vIjzk6q/R3hMMgqjgSDtRBhKQol0aCZZAsy1rrAn3DcATjQsyqvyiQED0d0+LAIuD+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVcsT2Hz;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607AD606A693
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607AD606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVcsT2Hz
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2830944a91.2
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442709; x=1798047509; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UxrTMV2xo/0JiQ5JW35tzOE1cKtfbnTXW1Qs5jfX+Tg=;
        b=FVcsT2HzMkeHSOGJpavD7EE403bIiJruGcUzDfti+gKNcsrCuGlDBfNKwTnZT4zoIm
         kKIUHAUNVvhtPaPyR1vDHwIGOvADSrTDeOOoZhfRb7j5QRbIrS65AFo4knqFtrOeQ5H/
         4EiJuY4xi64guqqyqkQe0efQB4BYP4WCMBMEtM49An/Til3sjt7wiCFtjnJh+iyXBxFt
         mjikKdi1DwItqAtZiV+zbBMO+hqjDyfo2/JEC0DxAJVK6z29KHqOmXILiNbByS/MPtwY
         uwrdl7J/9BG0qNbm0OlMNWDKt7S9Hqr/tJxdh+dmo5dfpqM6kslbWPKEQBX27yXAnNyu
         n3og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442709; x=1798047509;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxrTMV2xo/0JiQ5JW35tzOE1cKtfbnTXW1Qs5jfX+Tg=;
        b=r53X9TJLItGoHugyJNUHr2ByHbVevEGuCqNdfEfsyIsMedyfUO8/1/BjgpreBxf453
         C7Bmjc+B9KpSEdMylEJdwklln2yKDGuQLgARKHDEWxsY/UqkEVB2NPJKgPRX7Y6wva3I
         T70oJffrH2m7jT08jD76Lr/0DR/1z5enjJn2OhSnE4FgW5a+9ljkD8QHdlY+DpxXoF7R
         ++pM9YAG1WlDY1K0uv5B/qgQ03kUslGOCP7AQ+mjrjPYZlYgQBzRnI9ktI1KMc7Kg1Qz
         IZPhJeLa27+QwHisHPbcOZcHDBk0fpdIgtFKMHxfGbJM5Euk6VV6UQyzo79TXkRLhbEU
         o7IA==
X-Forwarded-Encrypted: i=1; AL+hErEiigZAKYY4j70hL/+FzZ0MNIp2ViG3cPYUrENPRbtswu8wJmVGSzFFX8eqwIgH3zHFDN75@lists.linux.dev
X-Gm-Message-State: AB4q+uHP06X1JDKmjGCkd9OCBME3Cu45ErTSXwea7kOJh8Y5mFSi9dnS
	x3Bkyw242FsQWlfJtK2eOadfEr8UnYUIEss0K9vdf4zML3OGeJUOnmvEuAYWgRuKzibtXYsaPxt
	FEA==
X-Received: from pjbge15.prod.google.com ([2002:a17:90b:e0f:b0:3b4:8ba2:8801])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:d351:b0:3b9:564c:e041
 with SMTP id 98e67ed59e1d1-3b9564cef3emr1291481a91.31.1797442708563; Wed, 16
 Dec 2026 09:38:28 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:20 +0000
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
Message-ID: <20261216173820.59433-4-elkin@google.com>
Subject: [PATCH v2 3/3] media: amlogic: c3-isp-core: clear src_pad and disable
 on error
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

In c3_isp_core_enable_streams(), c3_isp_core_enable(core->isp) is called
before media_pad_remote_pad_unique(). If media_pad_remote_pad_unique()
fails, core->src_pad is left holding an ERR_PTR() value and the ISP core
remains enabled.

Because c3-isp-core drives multiple video source pads gated by
pipe.start_count, starting a first capture node can succeed early while
starting the last enabled node fails in media_pad_remote_pad_unique().
When the first node later stops streaming, c3_isp_core_disable_streams()
sees `if (core->src_pad)` evaluate true and dereferences the ERR_PTR().

Reset core->src_pad to NULL and call c3_isp_core_disable(core->isp)
before returning -EPIPE.

Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/isp/c3-isp-core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
index 553c808f8f3b..e38525958b29 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-core.c
@@ -320,6 +320,8 @@ static int c3_isp_core_enable_streams(struct v4l2_subdev *sd,
 	if (IS_ERR(core->src_pad)) {
 		dev_dbg(core->isp->dev,
 			"Failed to get source pad for ISP core\n");
+		core->src_pad = NULL;
+		c3_isp_core_disable(core->isp);
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

