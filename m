Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318198;
	b=SgSWMUUDL4/EmgcqY2rjZ3MXgUduwyhTjAMN1oeAiCU/VnCrA6H5+uqo58/uJtxe5aqa
	 G0bSGp3Xr1OncPY/vmMLozjPGJUqZlOsxD8mJTs27ALTPCMg05uoWiyTUiJ1WD8m8mKxi
	 d97f+Y3Avh3/DGYWDcG5vWZzszeIQ4lPg0jqwoZtqLaB7nRX0hfriNVc+7Y0Hj2qWZN5Y
	 T/MrFzjPq5QCPJeTmJYAkAewx4Lihy5cE/eAPYHIVLDCeDF9gaDDVdjcYwBUf4riV4Jj2
	 v43sOBlhgqo3os6muB5hgkT1dQoD/1RoVn8/bGsBZAqO0d8jyh4yn9SLmbpbqjCbUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
	b=ryurVgUO3uLdbea2XlDi0qLQhTJ6gi9moZtrdpIn65Tne3JjHxovzj3CFYBAKZz5DsXJ
	 hQYEvs9sWfeyGRGjeD0Nli2uF8Ucvn57gQI1xI5NzAl8yOTT34aPyqm4XHP0r8yNskG3w
	 PkaeujxjIjqF+aZOiPRrq2ul5WoXUWykRUdNo1LnTco+cDgWfQ0y8SLJrMN8xdnwv5Dij
	 sbW98YqsufQvb7E4VCNf30LLlZPPmJ09KezbnRU+GaVeyVSzhhCd+BEC8GnNmCndESsG7
	 m8ZNW6+oY7r3FLkONXI6g7wdlAReo5TkUfzxFE3OYx7sledXzv4rTazYRQBtQsXNdWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eTKb4vk8;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C90606A680
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C90606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eTKb4vk8
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so18852253eec.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318197; x=1796922997; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
        b=eTKb4vk8iHeFYRI9KgIdrfxDBUG0Jwp2PhmIZIifzDT2k+NhTxKtqyfdYjFEwuk6n9
         4nUAiXpTuSWosdM8i2/MnY3Vj7ZuGYemTK7lNcIKcwJF07Xs7Qi5ylhsYgofQepnOG01
         6LAyhGboJAnISZiNhksFSnt46nwcGKnPDLnntdqF+PbEMZb/X1db0fARRtxZxJmlSkLJ
         jcUcYYAjkC1z4xqxHc+AdhmCCAhdi17U+VyeYo9NWVXAzs4siuvUlpTSD1srOPTss8E3
         2VIzHK3AA47NfXLR4pPM/6nFMwLsGStu5rdFLlf7cfhC6inM25/pyWGxUPTXTbdguzTO
         ux9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318197; x=1796922997;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
        b=JhEv7UHLn634wa7AZN3FbuoxOpBeRculXuPf7Xb1mNFlOf8FfKdUjHHApos42Oupqo
         zApTtmkGogj2Jyl9mhZfCJx2hFmEgOFvCjf57gQ0W3DYUzfQveOd2XulVf+v9SALjOth
         C2tdrTJRcZ/Em+5KONCTpsTUWMN/4uyZcMBEAzr3dZY6/uut2Z6PZcC+k2vGD+JA94tX
         6Esoaiug/2+X0EAaW5C1El67ycSmaZXboH2o0re0w03eupK1s0OEbJTeULjVGLk12jBQ
         U8UkZ/1c26iOlnpEV2JlddyOqbbuV1jFFqWGAbUAXkE1j6WMczordzjbdlTnLUoUPJmi
         xnCQ==
X-Forwarded-Encrypted: i=1; AL+hErGcFIsvChPSBLdko4iwfJs1YnfJhFpLw9qRLmJMWIJ1Uu7E4KyFJzB35YmV9Xayi+1/s6Tq@lists.linux.dev
X-Gm-Message-State: APuU4Z9nAYvYNkc+tK41enzCdpAzQPla6p7VRUDyD9N4z5k73tdtHFNe
	LEd1aGuUJvA6xN4dopWr2u9StxLYuvJV4XK9EBMS0QOalMAicqj5yvYLb5bViZD2QAfEUoYSfoG
	zBpnvzJonYg==
X-Received: from dycib13.prod.google.com ([2002:a05:7301:d60d:b0:387:c8d:1ab6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7c08:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-3856ff5b880mr66669854eec.27.1796318196627; Thu, 03
 Dec 2026 09:16:36 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:45 -0800
In-Reply-To: <20261203171549.438355-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-4-irogers@google.com>
Subject: [PATCH 3/5] media: rkisp1: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	Jacob Chen <jacob2.chen@rock-chips.com>, Eddie Cai <eddie.cai.linux@gmail.com>, 
	Allon Huang <allon.huang@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>, 
	Yichong Zhong <zyc@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in rkisp1_fops, rkisp1_params_fops, and
rkisp1_stats_fops, found with Clang's require_explicit_initialization
attribute.

Fixes: 56e3b29f9f6b ("media: staging: rkisp1: add streaming paths")
Fixes: bae1155cf579 ("media: staging: rkisp1: add output device for parameters")
Fixes: 9a28dbd65a88 ("media: staging: rkisp1: add capture device for statistics")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c  | 3 ++-
 drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c   | 3 ++-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index 20d88865081c..29a1f99046f0 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1503,6 +1503,7 @@ static const struct v4l2_file_operations rkisp1_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static void rkisp1_unregister_capture(struct rkisp1_capture *cap)
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index 042b759eba62..034470afadfd 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2806,7 +2806,8 @@ static const struct v4l2_file_operations rkisp1_params_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.open = v4l2_fh_open,
-	.release = vb2_fop_release
+	.release = vb2_fop_release,
+	.owner = THIS_MODULE,
 };
 
 static int rkisp1_params_init_vb2_queue(struct vb2_queue *q,
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
index d5fdb8f82dc7..02dc144152e5 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
@@ -85,7 +85,8 @@ static const struct v4l2_file_operations rkisp1_stats_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.open = v4l2_fh_open,
-	.release = vb2_fop_release
+	.release = vb2_fop_release,
+	.owner = THIS_MODULE,
 };
 
 static int rkisp1_stats_vb2_queue_setup(struct vb2_queue *vq,
-- 
2.56.1.839.g22a8290db9-goog

