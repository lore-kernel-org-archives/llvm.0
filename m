Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318881;
	b=YejrsDyYMcdFPC0g2HrEFfXDEEL6HwQWWy+DGoDgmxrje2OF0/IVKgf75BLCfgJoVsQN
	 iCilM7SxVah7Db3rtQFq0Ujxl+QqsRS5idoj8PnyzqGxyzvxCqlGBm1UbLdA6GQ8eSTzl
	 jlL0nRNlmzWr0y3bf4OaxhkocPLJGQtNmDGXzOorRudsdRdfM0gN1FHP56mkPycNHlILC
	 o0HQSkBbLHOv/NHx0c29x4CbSJY4xTiO5lrimX+gCQltS4Bm4mdszFZMQtzsQnjpV5EDA
	 +QA1oZP3tM9z3q/mqf6eD3rSV2tJDjGgSzdfzFJFsBxI6KIcaX6eibLcQsZPRB/3tqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
	b=eCynbwt76Tljhqc81Buk4XmAcNh/zFlf5dMHQmgB4HFs2S0C4bRLRGHh4NonihIEWkj1
	 BFOyyJJjlIhef6Eu5uljwY4dMe+vlpImXHyQHfnSekm/vu4WNPtbaHJo2HRYheIz7NH7z
	 SBhHRHDZzKngGWLYPuRylNY92aECpvBGxlK/3avTVxEP5tZVBjGvUG6WM83f30dtzspqx
	 xAfIZ/F2BtW/SKQ4/C2PUbDReCBEweluGjdPF2R6rFtH09wEursdO7rOm3UV8NvU9+izh
	 V3ZkH1TFnm6iODNIQL2kEkKJ3SjxEB+VuIQN4cdieRyszL4WDTYS7DllPsnTrI1ThIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Exnq1lPG;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B54A606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B54A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Exnq1lPG
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71ade13044aso15184448eaf.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318880; x=1796923680; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
        b=Exnq1lPGjzko2Vby4578JjpWRpvi68P8kXX9rf4yK+3gaqqiW5vRFBUBti0zC78ndG
         89LBsDhM9FJgDDYzPdpUBNZj4yO0thgrWtfATuKKl8PtLH+L2NbVh8yZVZJidHH5RQP5
         pEYrT61AcXOBbgZgIS/1Kna9hEhkZRxeEM+yKhNMOHLFIUGqeFnMnvsrZ8pYRB+KXIzn
         SYEPTdSmPQ7Ojt/tJQLjlLwZwxHoSc3mbTyaspXUcYxtHu/Z4bE42fXgwOz2JddCjFBs
         QQuSjulFmMOX7neJkOtp+kbh2B+SAjwuD2zKcI2xFuMAWr2kOe0aSosMEq++XdQx7BnW
         5nsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318880; x=1796923680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wDp5SxykF4UpOJsyXuIG7LSPBqX5HHuvN3tmX1cEcw=;
        b=v44SM39VtObBonkxvj+lgaFzM4T73EJRiseLKA8qqrzwh7rFZeRY/x6S3b4BndynX4
         P0P6r/TfWfWIrqqJSHgKvAUNIuOKHB6yZK0tSKH8aaSadTAhN/xESkC0Am3lt8g2a4SZ
         qM9MyLwANdC7VvGOnieMztfnduCn5lR6GUp0Pxtp1+/nOJZUcxMdRKfoCzEEde9zhWaA
         g41/vVD3oeVouqO6+25uUSsQkyZ3bm4cLn11w26FyVozRZq+f1FC/rJEgQh04d5AHUQV
         uNUGnSUf2edJVcJRaRnHYS/sEihg2OEHn6zStwzshFXYjZD2sZ7y8pjqIMjw6rN+ccPE
         JEDA==
X-Forwarded-Encrypted: i=1; AL+hErE+KTihjnr/WcI58PKuHAuSEzV57daNC+3rJl5fJ0L2I6MI0EowgKcgHIMooXa5kQ2UN2ZY@lists.linux.dev
X-Gm-Message-State: APuU4Z/VfoA5fY7nwrO0j3IRhXl8tlB5oKmR0L9JDZKHDOcX31Gugcap
	c26AyHDgUNkhQG2GaqsNv5bEFggFBvWcVxY48DSgcQWd0sNgxuuAKUDLtFPv9aGfnJ2OPS1EfEd
	Jo/ECtCOW/w==
X-Received: from oabms27.prod.google.com ([2002:a05:6870:6b9b:b0:49d:e3f5:f8fa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c2cf:10b0:71a:f0cc:94e1
 with SMTP id 006d021491bc7-71b3960c59emr26502429eaf.83.1796318879885; Thu, 03
 Dec 2026 09:27:59 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:42 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-4-irogers@google.com>
Subject: [PATCH v2 3/3] drm/nouveau/kms: Initialize primary_crc for RG CRC
 capture on GB20x
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In crcca7d_set_src(), selecting the "rg" CRC source passes
NV50_CRC_SOURCE_TYPE_RG, hitting the default case without initializing
primary_crc before packing it into HEAD_SET_CRC_CONTROL's PRIMARY_CRC
field.

Initialize primary_crc to NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE
in the default branch, matching crcc37d_set_src() where RG CRC capture
leaves PRIMARY_CRC set to NONE.

Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
build; Gemini helped verify the crcc37d_set_src() counterpart and draft
the patch and commit message. Verified by building
drivers/gpu/drm/nouveau/dispnv50/crcca7d.o with LLVM=1 W=1 (-Werror) and
-Wconditional-uninitialized; not runtime-tested on NVIDIA Blackwell
(GB20x) hardware.

Fixes: 6cc6e08d4542 ("drm/nouveau/kms: add support for GB20x")
Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Unchanged from v1 patch 2/2; carried Reviewed-by from Lyude Paul.
    
    v1: https://lore.kernel.org/r/8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
index 912f59aebe87..02db81e5c8a3 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
@@ -65,6 +65,7 @@ crcca7d_set_src(struct nv50_head *head, int or, enum nv50_crc_source_type source
 		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_SF;
 		break;
 	default:
+		primary_crc = NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE;
 		break;
 	}
 
-- 
2.56.1.911.g883d8bcb20-goog

