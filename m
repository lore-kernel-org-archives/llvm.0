Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291598;
	b=m9PM2+2ny7Oh7dlHCvoTkeYCYIQ+NCx8FiP5dRnLk/lmpdVnD7nf2wgZ55EqKOKydMjD
	 5puNZKfqdKqygKGOc3gSnpuIobXOivWWWyR/PYIqF6ygC+EAgDw+NaSKXCCIX8XJUVsv2
	 efsoOD4aJ0y3BqbTpdE/JSO4zEfi8MZogRzQ+m6E58BZgMw/XsWmrmTrDBOoEhLWqaVCi
	 zC14bq9t8SDSaHrGTaSFBpPRltTiWurSR+QLK11WfleBspAHSkInOdkuECcFGCCIjZyS9
	 61+wMhliDCa7ihh0XHTm39sZZV1Nz7aT3GjuNcjkNjVh6sGXXxQnoCK1dGTBWOnEd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
	b=d60kBm6OENTrlD5O75BdKbJ0EkY6WKNDWl70LSOR4r7r9y0zDH2qSsYTX2fFDMp4IOGo
	 CI1BEdiMEn2UFNGTWshR9YV0g6ieVQMFNPyRJsMSlXCUSrKqJUQ+YCDOhN7jOHVep2h68
	 SX2eNxl+acn8Y28HVkHDavp2Nl56YkPfAgT1IpkTiDIZEOdjDjU+rPHW0IQs1XGQsfFgo
	 /vcdsBS1VymJt2ouKgGSqlDTccYvpmntkPl9dv6y7nSe5oo+jg1tgy2JoKrbo6APwT/1E
	 8F9p4XlTrFKXlpL9mCu0nMupCZiKYQUMMuE3/sXmns5VZp0zNTC07pRMdhVPz7uy0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=COMRUIiT;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90289606A697
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 23:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90289606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=COMRUIiT
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so420757c88.1
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 15:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291597; x=1797896397; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=COMRUIiTwkMXM7pgHAQOxtorTnimxNX8mf/gFFeeL5Ik/qBG8j71MxXzg7qHswKYge
         sHUUtXvk5O2WbTrfdzo8LswyLHUG5KD1nTI0NCyVeG3nKKWXPo4NmEDQNRZr9ygR0inS
         9lNQDI68tSp+eU+4BlMFywu+/917zV77VX8gowqTKMkScp29GFanNxfzdTDuBSAIhdH4
         J492vNMcLqtXwE/j+du7fX75IEsMWqiBPb8OW92i3kMjZxz/DRRaRWJ7DGCnbTjfgYEH
         lFMZMyBjLGff2Tjoo61jzZiwDzzdC+bI1acbMDsVanCTeoO/yeZ5XH+gTIPGHRZXX/Zt
         ecOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291597; x=1797896397;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=1dPaPNeRCYblGFSgaY00PsWD3MgbxK3/agjCZRyrdJSXDBmD2QPRyWU+KkVvsRRLEk
         fLDSVP4v4BCP1bMzqm5uBozLaNuB/187JHXRQn8kfPiFBoO+aJknvQOsTS7NrpNPeu7K
         UAbYepC6l1svT4DLcohgdfBbq0Zhkca25+Prjh6HMU5ciCjkJOsdOSm9rUoKNvqmrsLd
         RWLqZd7Jad75+qJne2tZVkbmpAFckuEWj0UTpfTRCkRrEiOYTeGT07GtWBa9JB/cp+Hm
         6cw0SP3pvq14Fetka8NDpB/igrMU+40UE4s3X1xMlcbjWPiZHIxvqVizuunptruTEpWt
         azCw==
X-Forwarded-Encrypted: i=1; AL+hErFP4XgKZAZzzWFKOCpeSMRf5Zkn6aRvtrcRGoSaMHnek9K+UCH5ngOnHpyYEi/XQigvjGk+@lists.linux.dev
X-Gm-Message-State: APuU4Z+A/PpuCgJx8ewC4lfAaibZJtrsCELt/4XlwzgAEAlHFxiPnOlw
	ZXKuJLipgU6oJnkr8snsJH96vkNbUsB/5S0SxkT3+zE5cu0jkb+yh/QDiThac1DdbsTZNMHn+uo
	wPIXwNJv1UA==
X-Received: from dlaf21.prod.google.com ([2002:a05:701b:2415:b0:1a7:5148:9561])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b142:20b0:196:e2d0:129
 with SMTP id a92af1059eb24-1b783b2bfb5mr160027c88.2.1797291596451; Mon, 14
 Dec 2026 15:39:56 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:27 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-10-irogers@google.com>
Subject: [RFC PATCH v2 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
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
2.56.1.987.g2ec0ab4260-goog

