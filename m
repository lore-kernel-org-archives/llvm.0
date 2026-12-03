Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318320;
	b=JgiJPgSzUBoZLXUsaU+gDR62Y7xyaYksYWR4g7mCbeW24wkat3CmFkqYo1sTWV6QIYuJ
	 0oaFfIuOXONY0uk/2H+O4JEoGa/KGGmSqt/3JsDQtWQS9pWnuRKx2jfO5fBlcrjyusyCP
	 GUBgC9pMbvO/gaPpoWoLS3ub/HPjTJaBqYYyfKXQxWaQdS/L65ryLtgCyHKSXpPLvYYNV
	 kIzgfiaQuxLo18Yo3wN0aw2vmrfx0vmrw9Gwjen85EItz++t3mQLLjwycD0XXpV1rs0/p
	 4bKTXDurVydss64USOgC5adRAn0qxlfVFvQ2prvyMPTPGZtKhBHm4jFTD7CaR/+e8lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
	b=sc+tQoMBOR/gW2pseeC2dkGEXJIG8yW6OiphzH8kIoOruHTO2mic3e4O7zfraV2UUYYJ
	 0ed7gwfodQ8cdszHxFArXIun7oluhj4F85nrCPAmKPPaNXmy4gSqyAiJYNT1nqsYDDV+2
	 saum6EsfIkz6c4BChcCIriDeR2DojcSXbKnYiWTG+V7+I44ZUa20pUJ41cpxd+r3Hyr3i
	 vPgBggPMNbT/OVSTJKVlGI2qUwSZWggQqTbp6vMiS1uBCZM7ju8fn/pNpRbBg4eOTjJHq
	 3B6dmviIqGAhyiyYjoxeyAXcC3YnFbID87JUIplbSorVQu1tqnrwdqcp9XnjR0gGI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Eaei75vk;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB92C606A32D
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB92C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Eaei75vk
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso21374405eec.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318319; x=1796923119; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
        b=Eaei75vk7/LzKTEDqnprkM6ZoDrcOahhCiw2nPTl/l6gF6o/nN4/5yr1EKrYrXh0XM
         qVcsqtv+ODDc56dIigpiGukuIXcEItSKnfJgdOFKxhYXJNAU03WrlbkD8ANECBNY5Exb
         +DbN+vxrEbo1H1Rw25fuSCdG+0FFcWQgFuIUAfZMh/cegYr8gWUmWLCWij5XKfBTphc2
         GovG5K3GJ5tm6iSUoSidy7cdQO9KuQGvZ14Xz0zcBBD+Sn4APPlVD0cui8YSMq0kbFZc
         AdxyfERFORz5a4/TnQ5kYLE5trJRUPmxK7qseVDHQxPgApw14alNNo+/s60wzWkkGyc4
         uxug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318319; x=1796923119;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
        b=KGwJKATIgS7KSW96+zHrHoLBRbZPoAnJIDpTUNfXlHf/pXHQMGv6Hb9uVPvWfB0PcG
         rJXnZh5GBh/SHwiH+4Tie4DP6OlvZuQOh9GI2Vi83saPaxsAIym76ez97nOQRoZ/faIk
         kcEVyFFp6HXqpHjXsZtACAPkva1L0GJ1G9LV1fT7Si4FWvI8czbFCi/8L403qpzv/3Az
         38s1tVXGtnR0Dm3yyr5pjI8VPXaT+1e3FlBTen+2KO+dW5245idRIDNXOy2tJ735bbva
         H7g5xGqKeYAMjIMvqae7w/nrl0E+CK6Er1t81hr7S82UICRdOX+8n3+944iZKk4++TMd
         OrZg==
X-Forwarded-Encrypted: i=1; AL+hErGv7bX5gZlCCDD5ImgPJksoo7mF8nQbMsoQyWxviNEu+8D7Zl54GqoENM+kKQGrJz7a+ctT@lists.linux.dev
X-Gm-Message-State: APuU4Z9I+twQ6dzcWhZPRMdCNJz6EFufunTAdKDJxRuecIo5A8UoIQIm
	tCjVxdxObLJNsSSYTuHsmeBlp1c0e2BnIZTN5PruEiWgEcZvtFLqB7zSgcyjyTyWL8tXie0MYZD
	E1/jSfbCcOQ==
X-Received: from dlar8.prod.google.com ([2002:a05:701b:21c8:b0:1b5:345d:ed30])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:ed0b:b0:1ab:faad:cba
 with SMTP id a92af1059eb24-1b5568d53ebmr35067020c88.34.1796318318559; Thu, 03
 Dec 2026 09:18:38 -0800 (PST)
Date: Thu,  3 Dec 2026 09:18:16 -0800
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
Message-ID: <20261203171816.444053-1-irogers@google.com>
Subject: [PATCH] sparc64: Fix missing SYSRQ_ENABLE_DUMP mask on 'y' and 'x'
 sysrq keys
From: Ian Rogers <irogers@google.com>
To: "David S . Miller" <davem@davemloft.net>, Andreas Larsson <andreas@gaisler.com>
Cc: Nathan Chancellor <nathan@kernel.org>, sparclinux@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Both sparc_globalreg_op ('y', global-regs) and sparc_globalpmu_op ('x',
global-pmu) dump diagnostic CPU/PMU register state, similar to MIPS and
LoongArch sysrq_tlbdump_op ('x', SYSRQ_ENABLE_DUMP).

Because .enable_mask was omitted in both struct sysrq_key_op
definitions, it defaulted to 0, preventing 'y' and 'x' from being
enabled via the SYSRQ_ENABLE_DUMP (0x8) bitmask in
/proc/sys/kernel/sysrq.

Found with Clang's require_explicit_initialization attribute on
struct sysrq_key_op.

Fixes: 93dae5b70e7c ("sparc64: Add global register dumping facility.")
Fixes: 916ca14aaf12 ("sparc64: Add global PMU register dumping via sysrq.")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 arch/sparc/kernel/process_64.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/sparc/kernel/process_64.c b/arch/sparc/kernel/process_64.c
index e889da8e4835..295f3d067b94 100644
--- a/arch/sparc/kernel/process_64.c
+++ b/arch/sparc/kernel/process_64.c
@@ -304,6 +304,7 @@ static const struct sysrq_key_op sparc_globalreg_op = {
 	.handler	= sysrq_handle_globreg,
 	.help_msg	= "global-regs(y)",
 	.action_msg	= "Show Global CPU Regs",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static void __global_pmu_self(int this_cpu)
@@ -379,6 +380,7 @@ static const struct sysrq_key_op sparc_globalpmu_op = {
 	.handler	= sysrq_handle_globpmu,
 	.help_msg	= "global-pmu(x)",
 	.action_msg	= "Show Global PMU Regs",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static int __init sparc_sysrq_init(void)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

