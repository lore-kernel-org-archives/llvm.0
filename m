Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374470;
	b=a/MDcZqGKu9lWMQlvZgFIGcQKwPqD64ANqCCDb2Y5xzFbsXzk5MBPq3Pm8ZA++RVoKlV
	 TPMhFEkf7LLFlM/FbEGgkBv9+G5xT10kPTnF0biWe7mZrlm+HccVr7p7/I3kYx+0urDaT
	 9dBNS0bKkAyLZFh+KYk7vXZNQyiyNyJLPMdJqrat9Y79dWrUFKjgjjOMe6Tl3QOIqTpRU
	 IS4OwvTpqBQbqcv2Rs5Qnmd3ii+LD84Dcfju5kG84ennEq3gQD8kzOgZqRPkdzlrMGuZ+
	 eF+L8lTDdgTO7ZSCBnLQl9SFQrSDvGR2Q+QTux39de/pMVmZ9/so3PmPIMtpVFtZ9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
	b=U3lhKvoA3QgWQ3aDQ+jDc1mppSVqITa8pjTbSbNo8YfiVraWZL4jytywkChUIHURzQCx
	 vLIepWkmAtxPO2xuGs3uaYb2FKh9dGjyznnq/E2XQAM0gV8wcqgsWVO/ENw6hB2M16WbE
	 CSGpP2cZzks36zpQ2pWQGubNS5BdVEpq1Yxz2W9KL1tTWoohIBCVOLljYL14WcRgmAEZQ
	 X8NRl4UdV9oRadHigdq0XgNwvedmIbiZW2vBDgITOnxFbz8GsPN5O/hkvpN4KQvAvDp6e
	 uYCFQHURmQg9E+IIDE+t+iI7hULfuitK7MEOGe3maE59hJR3q9QlnOyK1gZDFRm69pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E6ilOXg9;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EF7606A6A2
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 22:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EF7606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E6ilOXg9
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71e0362f735so910589eaf.0
        for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 14:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374469; x=1797979269; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
        b=E6ilOXg9wp1ln28MwxFxoyDmkJ4F1R+woOb+UeAQ2OCgX+3FrZbQSwrQJPfG+a8CE9
         WDoYcF9AOOYrgKJqFZuMLWO2mQigVhxAmLbcCbXQ8ouM9EwZgXgClnSqx+EAM9xiEQVC
         2Kot1CLKCJ61TRWZVpsQB72l+tNS9EDML/yiEBm1Lzi0Pu1XOJoJPZGRRjODqjU0N5Vx
         YHiNjEXBZtjYGF8UPnP5G+wJGMW+64RB+Wn2atH4BjsW942EYzbt8/cbVIOFUV6wayZl
         2hb+xuzA8Pi9a3t/NyCSbcaKZjg/3/zAGV2ezwO50sNK5zR6Cplut/hm0tSxU0kzscCd
         JWmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374469; x=1797979269;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gt0yc9uFNCisTECz2HuW51RfkryrjhlnkLR9Gck/urM=;
        b=RZXHjlYG4i2oo+DtxU5Ju8iQ3fpXFuHCk3LH8Ao2SzLVLyVo5b2j7/Xq5L+Gb1BIL3
         dvU6oY+rX9Vp0nY7s9GdfmnEZMljHpLFOv/KQCB1H52zRyu5EqNmtr4FpywD5nn1jnpv
         C9SMt6HO47gpT+tt/QZwN4elAyIsQctU4XAbY6kVTGuW45EjjTWpAmini/X6+JWxW296
         FvB2UZOJB7LLz6GjtGlT7eB7kmcDbBGTGtbz0q+9jQJHQqU9g2LqtF4gvGhuptVHGjVu
         YOlQsUl78zzKNhu2jiF26OgKj3GX4osHjihVEGdtmnDd8AqrCm+lJY2S/f71yEz9MGsj
         3hUw==
X-Forwarded-Encrypted: i=1; AL+hErF6A9OojxSrGQqhZ1JbhCPlKdswvipDEljCsedo4vrAeKPW50elUPyNpAHPw+3s80AMDuQA@lists.linux.dev
X-Gm-Message-State: AB4q+uHVFBK32dgK2yfdALfkZ4+WKP3SFFXtwpG/gZMU06JsNoXwLwGS
	J0cDyGoFXq7CUeWP78O0LWvlbq5t9IF2qTTRUrRa949eEbhiilH7f6jS7yWTKm6uDu4coHQpmZ2
	31XEDX6NBNA==
X-Received: from oovx17.prod.google.com ([2002:a4a:e791:0:b0:71a:ef5f:73d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3ca:b0:71b:87ac:6ec8
 with SMTP id 006d021491bc7-71fe5292f6emr162035eaf.6.1797374468453; Tue, 15
 Dec 2026 14:41:08 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:55 -0800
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
Message-ID: <20261215224055.2181602-3-irogers@google.com>
Subject: [PATCH 2/2] perf: Annotate command and test structs with __must_init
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

Annotate mandatory fields in struct cmd_struct (cmd, fn), struct
test_suite (desc, test_cases), and struct test_workload (name, func)
with __must_init to catch incomplete command or
test registrations at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/perf.c        | 4 ++--
 tools/perf/tests/tests.h | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/tools/perf/perf.c b/tools/perf/perf.c
index d60bc929c257..9adc25bc6812 100644
--- a/tools/perf/perf.c
+++ b/tools/perf/perf.c
@@ -90,8 +90,8 @@ DECLARE_LIBELF_SUPPORT_STUB(probe)
 #endif
 
 struct cmd_struct {
-	const char *cmd;
-	int (*fn)(int, const char **);
+	const char *cmd __must_init;
+	int (*fn)(int, const char **) __must_init;
 	int option;
 };
 
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 1cef7de18183..5c5eabeeec4f 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -3,6 +3,7 @@
 #define TESTS_H
 
 #include <stdbool.h>
+#include <linux/compiler.h>
 #include "util/debug.h"
 
 enum {
@@ -44,8 +45,8 @@ struct test_case {
 };
 
 struct test_suite {
-	const char *desc;
-	struct test_case *test_cases;
+	const char *desc __must_init;
+	struct test_case *test_cases __must_init;
 	void *priv;
 	int (*setup)(struct test_suite *suite);
 	/*
@@ -247,8 +248,8 @@ DECLARE_SUITE(vectors_page);
 typedef int (*workload_fnptr)(int argc, const char **argv);
 
 struct test_workload {
-	const char	*name;
-	workload_fnptr	func;
+	const char	*name __must_init;
+	workload_fnptr	func __must_init;
 };
 
 #define DECLARE_WORKLOAD(work) \
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

