Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291585;
	b=Nw7hvJqFdZGcZfFGSKOxk0EQEx1mTufg2/e8prMEMTTeDuUDLJpGg0Jmnx69lFrMv2X9
	 T2B2PPpG+gw6ibNqCkO3m9RM0TNO9Ka+v/3jj/NGL57EV1MNSPxPo+y7mJbaRrn9fxg4q
	 PzSreMCKRDBnZ4XIY8LhcMKOtAcfqO2bRqJuj36tqyVUcvzdi2PsdGa8HUwrZWMbP7J8R
	 C0q7BU6mptAufHzRPuwdjEsSjVMmTcnJnJM4WfWf9TLI7hjUekSu07SjYde5sfZhZjHY6
	 yP7XwazV9ALjrjdjahwcIMSQ5JRMb9mPE2073BOh9HebpTDBt1ABFy3wD/YEtCwQoSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
	b=L36juYkkTw645gkVMKfbXXLBy3e7aRk+ABvrca1Z2/cfkvohMpIxI9QNaIhpDs58mHVB
	 W/ClNJ4ib/peSdNmt9luVkVlIDpuQSQMUsG8jay2QPnAmUN5ElncATMXbO6SMkpi1IELm
	 7VvPWvfuVnI5/P151lHfq45zEGS4NwPRI55OEX+4xfUMsNUzWr8BMCzYiHh9lFNbdB9Fl
	 qshGkZOeBVR7vJBbiL8KUzEyRmx6tuTp60TTeGO863jxht1daH8idIUzDWer5hn0dfvB1
	 lYMzFz8fUxLMt1wGIbQFazugWuZ2uWtI7mTCex+jobC397ihVODCo6CcKdYU6MXQlYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3bWGLvP;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0800E606A680
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 23:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0800E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3bWGLvP
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso117173eec.1
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 15:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291584; x=1797896384; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=G3bWGLvPV47BfjC7p1dOI3RLlHOTNpaEg0JFgVg3AloFLVh8BLUTsK4UrhOC60z6to
         +t9t0BfjLzAEjT7ioiCKLg3AMjaFyf1cqWWc8JgNm13HjwZpSMM2ZHP9tDBEBTRa/wVt
         n16biJrLodBzL8ha2uIwLqrGoUOEvpVQoYNcI8KNfc3s8m+O0qtRBeMApZ3f0LtfKPNq
         A2UkBYSoEwnIb6wTHyeSN6PzMbRDtb/qFionDNKtbCckbYdSHGDglHjIr0l31tBtotAW
         PDVYVuicU6g92xJ1kHf/A7rmA/eSdKo2qA5Xma1YMCd5DIwsIdIHtsV4LehAKBIuHp87
         pIzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291584; x=1797896384;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=gd5k56L/IvPqiVCcXQdvH/heNYPS/N0XoKsr7+erCgV6gMPcRswVD8ibJsQuaxXi1Y
         SrEhwOYjxvMcsnU70V/25FvdszbQoBLVQ8iv9wTY+sUsLXnULY5jWcqROmvTs/CrqPcN
         ia7d1//Bqm1L7wabjNNKkqxYOp6jnjTBKyL5/IG2iyLXw1eUA3+a1dFr5ZnrmFMN3HiX
         0YvY6sIZMmn1d16gjT6p90L1ytG1wjwfXMJlTlLq4/XuehujB7tBlTht5GKsrhi9DnXe
         4JgY9TTmGs8pqQyRB2CC/5NrpvSogE3MVQzgl2Cphu5xRJuQpXrlTi1MxYJrSCJzAffa
         62qA==
X-Forwarded-Encrypted: i=1; AL+hErHKgE6Z0pG4bLa4LI0hvK5jd+UgDj/F2lYWu/YBSNGAYdJAIMqR6ENL7qvlrLDVgoTDksgP@lists.linux.dev
X-Gm-Message-State: APuU4Z+1tHG+VOgM5pK6cBT01rLvv/YSSNDjhUZkAVSnmnO/eehBQKLB
	ZrYx8ySIv2hxeWulHEp4j5jDcT+q+a/cpfsKjf1bdBvFBMlOuGkBtVo/5TNo9YWtbZjcN+/nsws
	Ep+gAbUimeA==
X-Received: from dybfx29.prod.google.com ([2002:a05:7300:c39d:b0:387:1741:8d69])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1803:b0:386:b494:864e
 with SMTP id 5a478bee46e88-38a40b346demr416202eec.15.1797291583840; Mon, 14
 Dec 2026 15:39:43 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:22 -0800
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
Message-ID: <20261214233929.2816999-5-irogers@google.com>
Subject: [RFC PATCH v2 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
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

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

