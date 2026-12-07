Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678934;
	b=RaE64cE/xvdm6/hfso8aF2HBc/SdIO44NW8/h+U5eth0ySVbou6OhHYC5DPMkJjrHSzO
	 dP7TvCN46R68M0oehU+PB5QCNsDwsrRDTh5DE63hdlzxa2pqPS9ik54PXJtfNPk8YZUFv
	 S4x0rPhsv62EpCfU5xk5AHRRfUWqFGoVkCdh0qttqaALMUy8isX3PkKzqvnQJ/od4rsDI
	 03vlx/W9W9TqhJjjVKSJYX8/MLG8hwTUn7FhkyE9Q4N4ikD1Anj+jQIiGAXDlPnygbPwe
	 gmMCf4MF/RjK9usG4bDR/JmZHb6AJIGIprbVJNts0F2MBNtlA6ABDF4T0sh+5f8h4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
	b=qJKue1yTnxEOiAubr02ZAl60ooe2XVFM/GKz8dbutbUPUJCvYB5GBlQ/QeKo+3tVFvrY
	 jNM0Kb/ztN9NVlofh82DKc24OoRXNpOIv3M9iNiMw//r4xHaiBivwCA/n1vgZMJlaDjpN
	 IzyIKp7rZfGp7M8TsJ4RhWpQcEyG0GxKtUWhNw3xhwnjxyuCj/D3G8Iy3eYozntpe4Duf
	 8p/fLnH9EMSKjB5ZB0UqlOE6Wa7yXl47YsfjoFA2LZvvrx6UD1T2cmIUBO3IHrcciL80B
	 26F64laPFkaGjgnjUPo2jOKFRkUncsUWHp3xYv0ke0bWINxAKjfDAG2BMvXnpGOBjpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HS+bLwSt;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7B4606A6AB
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 21:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7B4606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HS+bLwSt
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad76c01c1so4106321eaf.3
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 13:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678933; x=1797283733; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=HS+bLwStW2uA1zIuRNA5W7nG4pAZhWAn3Io/bZoTzc96X7o3/m5d+oF4ub6u222Igc
         q9nDRrUg8TbRzM5M+DlX9cAD5NHuJKPQwa4DVuqkzlBNLdQuaRzQEh6FxAZ2TuJOfkvq
         h5elWsLZnwp7IYSSaD/rLxHkEQWCS96SzSzHr+i6AqjEXsg3PmvbsP/sRfZrBa2HiGkw
         wfSG0ITP+X+EhG4Dp7XtDvbbHnY2THwaqwxeT+PDAq+kOf8VS/HmfIRkpqvPdo0UVdxD
         zZZJdX4LBUd6J0zI+Q5NlPuTIhUK0UJXDYM9F+PzJd9zyRgkyAIugIZaFxuhTWOZO8C8
         FhUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678933; x=1797283733;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=Unq89Jy/QXR8uSeRAOjeBeH8Xo+jD8E9aWLbkP0qfx1G74z8xMYSF0aMKwznhekHHB
         7Ry9Z92a4zk7Vm0v8r+xSs/L7O4BHoq21W014Qliqd9Qgyq2KxNkO1ovUG6HbMrHWI2Y
         zR9J3aKAWhc6lZEMh9iHNDFjVjQzRZNCy5eznjeZYvhXTl6TZ9ceBj+XpUsQIZdAorhM
         b5uKloFbaUyeMZl+NjoY7Kcjm5oWGJhXneAeIypqR73ogWlNhKOPXMT0STrN5Rt7GwyZ
         AOyYeF52uP8Lqbm8Yqch7WCIayyneETOLp90RScsmnWZYItLTpEyM/p9C+thn3RDfkbz
         OmfQ==
X-Forwarded-Encrypted: i=1; AL+hErG1of/vepyLyjO67yv08C80ZLuxl6BaI0/zsa0feayEDsnGP3+wo1QBq1nGzeUExcVTCa/p@lists.linux.dev
X-Gm-Message-State: APuU4Z8SsGYzpf42bKo4oDiF2oUJq/c9yeilcinv5PEpT/SwYt35d5FJ
	ZDdJlsSfGDoJ2xgLxRpxYI+HUUI7/Q2crXlsZxnymAixxAwkzj3vJp9M9f4qLoTWILwqgc5vO2R
	9uK3NrvMbgQ==
X-Received: from oatm18-n2.prod.google.com ([2002:a05:687c:4492:20b0:4ad:867b:6ccf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c745:b0:71b:d05d:6a43
 with SMTP id 006d021491bc7-71bf1ad7142mr6570342eaf.7.1796678932470; Mon, 07
 Dec 2026 13:28:52 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:16 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-10-irogers@google.com>
Subject: [RFC PATCH 9/9] MAINTAINERS: Add tools/unwind/verify_unwind entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d127c53343fc..dac13a324543 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9505,7 +9505,9 @@ S:	Maintained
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

