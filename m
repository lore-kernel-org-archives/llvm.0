Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318200;
	b=NOwz0WoM0e9zZRCLPUNqydPpuHOWiSZw2p55QOBFVPD8vjKPv/iv5OQqn082eWGrIgW6
	 KwZJmpymUKszlKOgMu2kUHPEZQMTQX8xJYCTY0r+aVt8lNagBUQPFzmsipxdnR9swu84y
	 gTxI5czxarqTgT4URtVOuCLa1lXXbfIsgbpAb3m6QsQRnNIP1u2BI1P2/0QiNDywrku5Y
	 hYV1GhmaUPyO+f5nY0tEe4jNmAuQiL8CVhOu/ya5juAcHSE7C2cXXDjkP33EGQ91eoibl
	 a9UL762q7nv+fcgLwcFCMpZps7WPsfGAN86gfJIyYJiPRTdxAv8zLwNGF175uEjhE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
	b=ihOr1pnhSmdgTqgBe0MtF/LjCUJYC21W58w69Nnr2ccAfyjPXHCB0sCuv0eAtxZ2/JpS
	 EQpHMR3MT9qz36eXTtw6k6I26ynKJveqwPdEPYW+PLt0k/7whGkcZXMX4SPtKHdNgaxdT
	 oo9aNfz4/Ij0CIwxEx9u4iCeHxKk1dK0gf0bjf2cYxhXzjcty0d1+owJEarXXUSSPAmiU
	 d6IA/XSoOO7buKBPyGGatvZ6i2KB9Z19DoUdk7GT0cp35iWznBTiKVneO/f3fbQOlVRsU
	 lqdQAVe3HeAO4oWpvTBJedxpqxSEsm/9vq0SKIE/u6Ejq2mdqgkLThDiRHjAYSXbUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pq4k6Aen;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AA5606A698
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AA5606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pq4k6Aen
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so5284c88.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318199; x=1796922999; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
        b=pq4k6AenTMqz7JRls8TvG3jalevvJzb+M2E0mPqa07KKPIv+OZ4GXppoThCTFB1GQd
         XHGF/83JGjIDAh0GWTLLspVSUaOPdGx9ICNEZRDG7HlpaB5NGxmEl9o5Ky+AQzz2j0Tj
         TacXjaNzz/JH/v3VqV5sKl4+f8zHjuhdRGE8mcGKfxCU+hRyn1pk9JaDmmjluLR62FFw
         D5oTRMLLnoKM8CA8exJy2os5YywoSzkIFD0J+V5Fu/633r7B0aC0UqbyESy2yVfBC6El
         Flw9SNmWbK98gyDaSTO5ECDO7JDiwEGzSRwROe4eFg4fAqHoc2xZFUryPLblrGCJdgAu
         4Zhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318199; x=1796922999;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
        b=fMWSR5mk5GTFDOIyAUiZg4ckv1bekbkYeBenhfcaZj8PTtYqXO+cki5SAgp3fJO6bB
         /lAUEU03pgFa1EX/Yo29/2CH+JWc1SZw0gwEz/0ppTpGwbIHRDbt/oVD5dBUhywaZZMb
         Qc7w9vIqsBtiuCFF+hi6RvsPaVK8NWdj9ziXo/ta89YOt2uGd4JL2x5Rjr0A+zk/KgbP
         a2nqE84tr957x51ViDuJqpVVtG/kdO+FrVdpirP0MeVlIbw2VVh/rHLj7+ZjTpvkk/ix
         t3iD5UMNgHt7SxBwUo6/PBGlHZh1lwRCVOR85kMxm02I0w5rHue346LliJ8y7Z4acHYn
         oLUA==
X-Forwarded-Encrypted: i=1; AL+hErGO2e6YIC0QvCRPx8+wlOwJK8azYr4CrTCTuB+A9vU2nkr9qarfU9nUbTm9FUrcnInzK9ot@lists.linux.dev
X-Gm-Message-State: APuU4Z80dJoEWAOzzvdlfnFocVaofVB+EiFW/lMVPK490Pvg+aNNm1ue
	hbNWQ1ndf7+yD6q5/xJoVUevvZ5jZBK7OPdVy05N1YosERJcSaDC3FpO1flOvXoYUpJp/SldVf+
	UmPX605nrUA==
X-Received: from dlbqd2.prod.google.com ([2002:a05:7023:b02:b0:1b5:25e:958b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:c84:b0:15d:fb47:4268
 with SMTP id a92af1059eb24-1b5568c9b56mr40983056c88.21.1796318198534; Thu, 03
 Dec 2026 09:16:38 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:46 -0800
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
Message-ID: <20261203171549.438355-5-irogers@google.com>
Subject: [PATCH 4/5] staging: media: ipu3: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Yong Zhi <yong.zhi@intel.com>, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in imgu_v4l2_fops, found with Clang's
require_explicit_initialization attribute.

Fixes: a0ca1627b450 ("media: staging/intel-ipu3: Add v4l2 driver based on media framework")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/staging/media/ipu3/ipu3-v4l2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/staging/media/ipu3/ipu3-v4l2.c b/drivers/staging/media/ipu3/ipu3-v4l2.c
index 61fdefe78c3d..12b808c2bf7e 100644
--- a/drivers/staging/media/ipu3/ipu3-v4l2.c
+++ b/drivers/staging/media/ipu3/ipu3-v4l2.c
@@ -951,6 +951,7 @@ static const struct v4l2_file_operations imgu_v4l2_fops = {
 	.release = vb2_fop_release,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 /******************** v4l2_ioctl_ops ********************/
-- 
2.56.1.839.g22a8290db9-goog

