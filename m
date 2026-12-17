Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486803;
	b=VsiwofOqH4rLKViH3ygVpR0iE2bdrp4Oml1KFE1uMvqtEWGx3s2HKDp4Nzfn0MgWe/3P
	 mF6wooxsGz3V8BO30Ko8EIUehb2BhSx7wRv7mWDVhaXed28BqnLRvjXHOMgkU8nlt9AlH
	 bDUHhFm/noTxK//k3BrrEwHee5wunLBXAd8drqOYaWgyiR94vRD4tlY39Dwma0Hso/cEB
	 5PFENE32tIYElPXhnJvPUl6+e3yX6Ec3loLXEdC+N/DOaXUHFiskxfseh9SCF/v0Bw3tf
	 hFKpzgM85aaWdOkbmclZDUgcXmejecUnmlFQOQpzhOKa7Idl1ta4hvM1VblybpwBNqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
	b=En7ExClzfubt9+A27hKILsfFuazc0zjgJl+ulkz30jCO53bb9PEkqJIc3IFro0Fu8jcG
	 ldtFRNZnf46DwHK+Yfih5vcc+akrI9PUp5R+K63fJ0cw+ux1PAZM879yY8HQTIP9Kx07+
	 T1Y+tALdg3FCJgHwrym7c1DHxNTuYyZh5/aAMYurcWxj09UolxPqDudmzMO7ylEc90RDz
	 c0tkAi7S0v33kaiL9/GJO0GReWXNCV63KWkwKpkb2wKQE3wtww7jfugBEHctiyB8iWk9B
	 cQ4S50/ThbiIxj0KHBduleATJa/6Ul6WItSSR+mNGaAwZJBR9cYhYwT29eX4ElOm8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PRu+vyfR;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2A7606A33E
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 05:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2A7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PRu+vyfR
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b587df8d13so146804c88.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 21:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486802; x=1798091602; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=PRu+vyfR64C5FAqnX9cObkdd/UQY3ZV+WfKpvolSE6QxlmKyUykHpFR6hJ/WVByRuf
         zwal9Cj59W8RGvdt64B0M46xh9mb7h47s8Cp9ZM2gUz5+X8smlArymxByJFTLFckfnAd
         cTbbRNogPdrFddCKpNfr8/4OpkiC28+Nd0hXHkA+e77RyXB3b+cjgzZT2ZldbW7KiTjr
         +L67WhygKsAiuLftQOGdO8I94ufjsoS6LwGbHvfnwXdWg0frcjAIrtmZioiKKv6RYCSS
         TARyekkir0Ta9sK5ubgjZlxNVJ2NSRKxoH9wW48vCXzLis/tzFGqItpPRVJOYCjS945W
         VkBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486802; x=1798091602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=lj4qWNta7iyDUhBp4nvRuEb/tXHdiVi0f8SXm64R1/3fqHaRnC283i9vyHU6QSEjy/
         3WAYyPt6/BTEHV/79CtEWHCjwjBD4+c+JfLuVaQUwTA6riw5frZ3YAtNuseFAVWxaX3Z
         ZN0JVuuZPDtH+R3fJU+2fGx1b19PyMmR3H6kKClrEiCL5Fh8mTdH1w6+F5z/QS9GsCRL
         kTQc+ogFl2JOqhY98Qor4jBTCdZ3aliXoZz2lrinaekxOzIEPcy10VxRaWkHUC88KLcZ
         o4t5Gdb479QyAjC2q/sdSIdvxVtTvfuvpTVuWSI1jBmwbVij8E+9pdl/z32ctu+rSRsW
         N7MA==
X-Forwarded-Encrypted: i=1; AL+hErF3Q/EuuhkRphTLfuYPf5O0xkYlXcP+kaxnCWoy4/ibW0IRe6bBj1SKRbKJMV2/6Ebs29AM@lists.linux.dev
X-Gm-Message-State: AB4q+uGyZ00PUQaAU8Bjbg3Ovn1+heaFoq0O6p2oUvk1ZBMWwA192XbQ
	UD3nuZvxPDzO4WJrjvJto+qKpa5ssKeR4u+crR9FtKjfSgRlD/qNe4aVJWenk2U23HHmPx63p3l
	9rd6VbKk/Fw==
X-Received: from dloo7-n1.prod.google.com ([2002:a05:7023:a47:10b0:1b7:716d:d47e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b195:20b0:1b5:aa3f:5eda
 with SMTP id a92af1059eb24-1bc0a9dcc3bmr687314c88.13.1797486801494; Wed, 16
 Dec 2026 21:53:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:24 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-10-irogers@google.com>
Subject: [RFC PATCH v3 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index efab106fe510..f3375a6beb4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9495,7 +9495,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.98.0.rc1.299.g237ac43ce3-goog

