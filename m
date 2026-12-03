Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318191;
	b=YrkEl3dDaR/AaJnWpSMHX1BlOePDNgrVoCm9QcAHwvCmy4jiGZaQiRrB0XLf7Dm1S83T
	 NSu0en7Wt+8eUHjEygEw5otJCWx2xFJLD80UyddfGmRxdiOjkyplpVU622kvMkS+Y4N+c
	 1yfgfzUCMD4fULUjQ7LIgVNPegmGzfB3W94jV05o97rnG7PMYcQmyudi6AqOxi5Anyh2p
	 mtmVrHmCyC+54ue46oFfsqlQqtEugJYj1HQ51QZ4HOxdqVF+CxNjRTes3zahx/sIPt0g7
	 EEIvVrJo4DxPPBIjNIZuO+dHNwgqEjCeQik4sPs9oNYocLYygi+owfFM1b8fJNnXluQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
	b=qOtrQSl3GhFuoCVg5vWS6f9Vp49lghftbn3XSl0PNTYDqjhp6KR7ESWpd/5Tt3F51hOw
	 ygVgAUmuH1sR+tZHcs7h5IuwDR0WkT3UDEbcqPgbYA5RLGBadSb8cNFtZXyMDQGDF2DQJ
	 vkfO94TKZu9s9ECdcJXF2rw2MqgREuOamh2k1QKN0zKyMeolRmUqHaCUps7Vtmv4nJ4Gl
	 tAxEaS2BwnMxoJdGT08H5p/SjlzlNwMxfe4/vRtELI8ousPtwIyR0sNiZyssBxd3C9+DX
	 V3mlJPz5uaEz8N13l1/ovzqO5Jf6ArEC4uGYPoDYPLwBJXG02PGqevCyRz3wBOEk6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nnN5oYG1;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A00C606A685
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A00C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nnN5oYG1
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so14564262eec.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318190; x=1796922990; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
        b=nnN5oYG1rt07mE7GUqGreQE+SfbX/popXlt4fTZrXnS5ZhW3GfkkNsAcdKpzyeOSA8
         SYrSNazfoy3QIUcs285v//N31/KI5D+Ol/vktB7GwuvYWufWtzK9TQlsGYkHgsn8PzBT
         wOZsolQE9Fw1tlmUBDXfIBKKT1fa90i1gfKtzPO7H0Qbn/QvZ+V52Xje+3yOkD/SWqkp
         YMVkWz7Kglqi/8hYirAkRh5f5XjNjXBZHzzFPEiMZ2ISxqR/tLltIEkSUUTfE61cl/Xw
         sD1SQV6m+RXEsy1Wb/eOJuzKiNcwgdWD0++FPyYHORQkTpky03yIr1Y11k1tipgcD6NK
         rvqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318190; x=1796922990;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
        b=HBt52yiVDzL9L8/DBq2EqO7FrdW9udA9RY4RKLpVNXTldUbTpR5c1iTyXxvXvuul6C
         O0Vqqkb6W/6J4j/BxorrM/2Mrtta4xmEOeerdUmE1YMOdviAb0wPda6VS0GsIUL1BWxr
         3LBGOvrs4f/ibkl0W+3pCYIwAsFlqTgP7+5+9hNBuwSBzL/sSTGdSns72lTKbsWYdl4Z
         6Wl+VcrNsZJ9/6yKvb+6NOlZC1S3xdzpZqVcj0t5AEcrvizQQMIju4tIOhBTV2OLn09/
         T6RulmlhlyA1pHO1U/tEk4e/rHDc7AnTLJifphzrZiPlYYjpa9cGcTNg86jjYFn5vCEq
         fLaQ==
X-Forwarded-Encrypted: i=1; AL+hErFn2T6bfXOcV+rdm4ujefdnJGUSdBCMfTit6LetjdWZpiExm076zFLInsN8T7m2ojQNfbxu@lists.linux.dev
X-Gm-Message-State: APuU4Z+RQ/OYW0MtM9hm14qyqyWSXCNdO4bhEfgTq7EJv2SGeGdE7w3n
	lSlSILPWXkj7ftTv0RESuHXdvdsTdbpQiylxYPPkhvtq4MeC4DCkbvjl2g1z2m8XWyv+97x8UKv
	L6wiqGfv2WQ==
X-Received: from dyba22.prod.google.com ([2002:a05:693c:63d6:b0:385:6092:b1e0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ce11:b0:384:fe97:8ccc
 with SMTP id 5a478bee46e88-3856fb58443mr47689428eec.29.1796318190213; Thu, 03
 Dec 2026 09:16:30 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:42 -0800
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
Message-ID: <20261203171549.438355-1-irogers@google.com>
Subject: [PATCH 0/5] media: Set missing .owner = THIS_MODULE in V4L2 and D-PHY ops
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Five modular media drivers omit .owner = THIS_MODULE in their const
struct v4l2_file_operations or struct phy_ops definitions, leaving the
module owner NULL for chrdev_open() or phy_get() reference counting.

Split per driver to simplify review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All affected files were build-tested
as modules (-DMODULE) with LLVM=1.

Ian Rogers (5):
  media: amlogic: c3-isp: Set .owner = THIS_MODULE in
    v4l2_file_operations
  media: rockchip: rkcif: Set .owner = THIS_MODULE in
    v4l2_file_operations
  media: rkisp1: Set .owner = THIS_MODULE in v4l2_file_operations
  staging: media: ipu3: Set .owner = THIS_MODULE in v4l2_file_operations
  media: sunxi: a83t-mipi-csi2: Set .owner = THIS_MODULE in phy_ops

 drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c         | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-params.c          | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c           | 1 +
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c           | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c        | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c         | 3 ++-
 drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c          | 3 ++-
 .../platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c      | 1 +
 drivers/staging/media/ipu3/ipu3-v4l2.c                         | 1 +
 9 files changed, 11 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

