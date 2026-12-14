Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287258;
	b=SuaDVoTVoQe1GvBX0ojmrcACg0RqyqLokxM+a7u2G/285jZyydJlsRMeluOENNjKC+TL
	 EmkDBZco41hCQStmpXdlCElTAZzMWxjYDwSYxY4FcvPDJdIl1E+yRtSH3MDcN+9EQzT/F
	 Au/G0KdRog0PTWkETePiKFRjjXE72AeSX2TtmGSTm97GwbveUARtQ1TEqJD4xFTMW5JVs
	 pRacyGGNGMo6zMH+0Fzkmt1Ma3eG94cjGZT2lGLcJbM76qXhKAplEnNt2+FSLbrGPJD2a
	 EfrwP1DPYuQQGojEtIDWjBf6FRu47XEGGVJwD7zTrSw8C6rrkQcVM0Z6TXNktC6O5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
	b=fGCWAiEOQVsWfhLnRASnAuRk9WpgTlQJM4b1tGCCBobpxwmnifX5ZTMDpNKs9wULjfan
	 cfV9nb5iNATucid6LfXbg6EV7YhXERc7j1epXkZp1o2GXCGMQVI69p0rRgsqePHcu9fVS
	 bbKf5IIiR9EbUrxGYhh/ipKa1KFKMRXtkTV4SAoNF4148RSzFmU0AWQryqsiG+I7fqhMH
	 PJBoV3PJeB7ZQt9iM8fKkBRCXaClOclQe0J0IMQVV/iJGYVw2D/azPaoEGux+YbzYFJm8
	 oR7d2Q6SRJl8JZ98xhHlcdJ0xJP0wZI5Kc3F/ofRLl01iiHFcE2NGraIAkilH0Wr8uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBkj5v6O;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B5B606A31F
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cBkj5v6O
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a41f46d629so122940b6e.3
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287257; x=1797892057; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
        b=cBkj5v6OZzRPHV7LLSnKEgsfm48ff3JFtjADr35RN+mtE5Pjxclo2zj83lZyfqVNL1
         saH+oZsQ27LqHMNX9z6+LIMCb5QGkD+NbO3OG0/HhEvSito5bsUi7uYinaeEitlKpOL3
         PHqGkjKAcAgqQ0YVi8NZVRuZRW/+meDCfX+tW5O/4WWyocAUe7EtjgV4JE/oIeAORIXu
         k+jFYvjqfGYAl9LDgeHD5x3xrcXAQbQ6FG5FIFALkH6vHuGLqUK8Ci9Sf7jCOW6ox1Cp
         2D8fI0rwgbU6IVJVfUCnsd6EOFnyt1VcwSCFYuvJy+bzIvIcr2mkolG+Okx/FOXU/rCY
         77ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287257; x=1797892057;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKHhCVeTSWj23+jLd5Y2yY5lHdvqLGESOz8eWyBoDEI=;
        b=TN+SkdZ8j3cFF9DuodPZYFgB+timaVaFcfsjyJtrDWQxqSMDIIXMEB84sW0ryXxu2X
         WolerGmupu/PT8NrN6frzFTKAKWq155wygaTjy1VE5mb+YSE/vBt5hXwNkuW/DdG9pIW
         w5TBBf9PpaHtJFs7ZBbDbC2SRP2Ae/CnROTBStiRjzJmJDaDqDXRxD29mQ5tHWZ2folH
         S9QngWRgZnC163wKpGcgEJbIYLverCVcALfEL1Rz5XUah+yLUhPDnssj3qsg43B2pu/A
         CoXHeTelZHRfgArLZB4K+VaqibA9u2jsXVEEoXuOsiR0ct3jqWLyyeB0OpE7j3kJfzYa
         UGtw==
X-Forwarded-Encrypted: i=1; AL+hErHFDaB5/S6aCLxyfUX5zX5zIuhJAhVXle5wgh1rtddEmFE8gqjYz99Zflc1JSYyEt7+76ms@lists.linux.dev
X-Gm-Message-State: APuU4Z+nou+hSSJp5drGClhdMCPnXJrk7Ij/Au2n0WfIAMQBeX6VSkpC
	RmvS2nHylIeE/K3h2p55hUoFB6EyE+KG2jtwidfcBMzw1Zbc2136fP5eGrATkzGCK6qjgvuGURl
	1gg==
X-Received: from oacdb25-n1.prod.google.com ([2002:a05:6871:cc19:10b0:4a2:ac48:4d59])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1985:b0:56a:bf02:e4aa
 with SMTP id 5614622812f47-57fedb97babmr8842564b6e.23.1797287256662; Mon, 14
 Dec 2026 14:27:36 -0800 (PST)
Date: Mon, 14 Dec 2026 22:27:34 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222734.2474195-1-elkin@google.com>
Subject: [PATCH v2] drm/xe: clear backup ERR_PTR before retrying in xe_bo_evict_pinned()
From: Elkin Cruz <elkin@google.com>
To: Matthew Brost <matthew.brost@intel.com>, 
	"=?UTF-8?q?Thomas=20Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

In xe_bo_evict_pinned(), backup is initialized to bo->backup_obj (NULL)
outside xe_validation_guard(). When xe_bo_init_locked() returns an
ERR_PTR on lock contention (-EDEADLK) or OOM (-ENOMEM),
drm_exec_retry_on_contention(&exec) or
xe_validation_retry_on_oom(&ctx, &ret) restarts the loop while backup
still holds the ERR_PTR. On the retried iteration, "if (!backup)" is
false, passing the ERR_PTR directly to xe_bo_evict_pinned_copy().

Extract ret = PTR_ERR(backup) and reset backup to NULL before
retrying.

Fixes: 844150c255c9 ("drm/xe: Convert pinned suspend eviction for exhaustive eviction")
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Rebased onto drm-xe-next (7f95ee3475af) to resolve Intel CI ParentTagMismatch; no code changes.

v1: https://lore.kernel.org/r/20261120192050.2868566-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/gpu/drm/xe/xe_bo.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..35d9df978522 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1768,8 +1768,9 @@ int xe_bo_evict_pinned(struct xe_bo *bo)
 						   XE_BO_FLAG_SYSTEM | XE_BO_FLAG_NEEDS_CPU_ACCESS |
 						   XE_BO_FLAG_PINNED, NULL, &exec);
 			if (IS_ERR(backup)) {
-				drm_exec_retry_on_contention(&exec);
 				ret = PTR_ERR(backup);
+				backup = NULL;
+				drm_exec_retry_on_contention(&exec);
 				xe_validation_retry_on_oom(&ctx, &ret);
 				break;
 			}
-- 
2.56.1.987.g2ec0ab4260-goog

