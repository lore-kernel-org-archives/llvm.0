Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374465;
	b=yR5VECHCAmPL/452Ym5ALBnzQ/WQia9PekPnC02Fokq1mvbkD8xjCtzvcs1lHV+PC35R
	 JM5/7xc9C63gBBVnwBk2XvFiyM3c6c38F0u696XXHyQ34BKWQyUFIZAF6NTsC5akIWQCR
	 eWgOBMdTCF2vCK5ZddUf3PCdUf93kmdKsy42iiOJ+QChuKegnCvoOrg9MTMdeYsMNqplg
	 ouPkTOX9RSM3TcFgMCWYVpoWyo6vj2xrjYiQPxrmL4YCFSg6PiEvCkPyRDvKRfquYOCzH
	 Mh5QGczfKB/cBZimlu85xbttoSOwkgDjMLq/zqsEwIN6LPC6APSAYx2BUdMUG8Z00zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
	b=L9WV0JmKif6D0wo4CWeRnOnZxS3nNZWsavkkMW24tG604nCG2sHZfHDNrfhEvJ75KtRw
	 MdhZ/9bSgklsylLrXAiu6x5lHSCuNGARZK+eLEFn5wfQV+5SnsbKpUWfrpqcZ6JZVg8LE
	 mfPfnRYTVri79IBBlso+pNmQN+59Hy5ODtpQlkH/pu26LqyHoy23i8lkSu5J+u8e1WoNs
	 07blOHf5EvTd/lcl3QlNH2i1CDI0D8l14UOmEdR2d8Xsl3t3sLA3CR9cGdCjJfYnAk/u3
	 dnjRQbWX11D3HpEVr6RKgWb9jfClykzfmlqSBkthgx7DOJ3GKwp9j3/NRMg2tH5I5OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PNqZxt2F;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF16E606A68D
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 22:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF16E606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PNqZxt2F
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-46617932071so758069fac.0
        for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 14:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374464; x=1797979264; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
        b=PNqZxt2Fwln8ZuwpB/fNnRtduCh7+6mmyDFM2LNnkg7XBSjiLHAjTbHi8pdg0bedG7
         m4ZuKfy4nSQ6fC+A+vC3PjZDVw4sgo+QTUzdQwQEJQJXBktEZ6Ienb2vo3dERRmgr46Q
         XO2E9pX8xVGzSu6z+1vYXMSgxWgoAAMzvWnaUhecuIelsP1eB0wldhEVDO7Db9Mpmugx
         dT+/pekNrFlGjIvE+8wvxH5O+zOASR1jl10lHZM914mZyCRomQ8lrhgv9fX70VdSfBSy
         lxydTW+t3xToNuyL3cG94KlxZiOm6v9mlRDMBA8sNDzOaBlmn8Bx0Gz9qOueHNyvqt+1
         S07w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374464; x=1797979264;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnhgh3yBqAshZa/ou/eKGjzZopXiqsyXib9q28hXoXc=;
        b=jP9lvs4sM/qL/EP11UJx1qkU7n5zKkzUE9Cmx/FgF0Qt1p6ic/krkiuDKSHvQk0i5e
         aVga5D2ai3RtFxrQnQYwuuYaEhtvVh0p15gpba2ARgGQtDfnWpW0ogcGkkepw12fmjCb
         vRzA4hHft8XG/mZl5GV139fyETcJHqqvTf1WLMeavGN9GXY+XZH9LiGWMB9WzKilx5qE
         ueAcw0XsBaBRHPKxDsUJozuAP+/tK963CVfjZaeD3lQzrH2ACUD3HKyh0JAIvEQoXlKT
         k0gFKZtPDDi+2NfBqU4+0iZnaAIKLmNKbAzzvCsMOUKJFPd14toSNbshzJdJrlSGnB5+
         81uQ==
X-Forwarded-Encrypted: i=1; AL+hErEuhoLaQ3peKmRpFS7/Dx41DPE3fKUPZHBBx29+EokYVGpMsb/uI4NJ+IMMf6MEcsmko0cr@lists.linux.dev
X-Gm-Message-State: AB4q+uGJ+DJ1ZDl7lWR9LR27+hBE1CwqsaMy3pMT/pa8/gUdccg8TPSl
	285GPok/Ngl/6+BNu+IOnGGMv/cEQ61cXaKEv3fH0Nc3u1yFnYgilTkH9aybifJDC8y//Aq/Ook
	DjGBU5IX6jw==
X-Received: from oous23.prod.google.com ([2002:a4a:db97:0:b0:6fe:4373:3c39])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d7:b0:716:cf08:d22c
 with SMTP id 006d021491bc7-71f6b754925mr313970eaf.69.1797374463514; Tue, 15
 Dec 2026 14:41:03 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:54 -0800
In-Reply-To: <20261215224055.2181602-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215224055.2181602-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-2-irogers@google.com>
Subject: [PATCH 1/2] tools/compiler.h: Add __must_init
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-perf-users@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Define __must_init in tools/include/linux/compiler.h (matching the
__must_init attribute macro queued for include/linux/compiler_attributes.h
using Clang's require_explicit_initialization attribute) so userspace
kernel tools such as perf can enforce explicit initialization of
mandatory struct fields at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/compiler.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/include/linux/compiler.h b/tools/include/linux/compiler.h
index 505fbb0080d0..cf404e2211be 100644
--- a/tools/include/linux/compiler.h
+++ b/tools/include/linux/compiler.h
@@ -112,6 +112,14 @@
 # define __weak			__attribute__((weak))
 #endif
 
+#ifndef __must_init
+# if __has_attribute(__require_explicit_initialization__)
+#  define __must_init __attribute__((__require_explicit_initialization__))
+# else
+#  define __must_init
+# endif
+#endif
+
 #ifndef likely
 # define likely(x)		__builtin_expect(!!(x), 1)
 #endif
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

