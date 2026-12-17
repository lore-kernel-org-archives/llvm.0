Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486775;
	b=l/dDlHr6XJHick5JGHUcQp7VxIJyW/QEg6PEXa6XLz9h8jzF1/oklBwe5zJSbg3wUVyr
	 6UADG5h4UdJINf/+aCIJiR8YlqoLlwVWdKKZd0oXB04q4d4zLdETZfhUH1Dwqv/TG5+HH
	 E+YEWysUPZYX2FtHeERGkM14lTZk/rrRvsAftg18TjGNtk9VeSIe9+gCh100K9k8T6Rdo
	 H25kiRfpSP4KLudEit8GResNI7UiKj9Z6oNBr7NluwPJdYw7JWhJNNgyY7cy5hnFJpI0G
	 g5UgTpk6VIkYKm8idINKSMRpyP5JXCYLFgc9pBkRn4Mxgamwpp654voErGKzKwqFBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
	b=UIKvbDPQz+eZXOGQD/4m2T/JmqZSW06vCXRd+ChH9JTF/NwXa3VtGdkb3g5tq4rSrP2z
	 23djzZzeDJm1I3i+ZllaweX3f/8rrP7hS4TGuVZwb265dOAzBpTi+izrdiTn4fQM5FL7W
	 J9JpHgdDfiRqlAPqpEsKHCMD2xc5qCSds87uWfIVEXzHVA9mPkSVzXEqaFmtOoZTB0GuP
	 zAGomSWdmAZ8lsAeK+VMv6jj78h39LrEbPcEBcV75CXAb7DI/2l+7917cBZ3hzA30UUDF
	 XH+xXEGJTqJKKLhCN0y0k27f4v/+u6XngNSmB8W/xv/r8g34Ygfyas2/0x7xYI61CqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="SfQr/GUT";
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882CE606A327
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 05:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882CE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SfQr/GUT
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4ab90cdf747so744997fac.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 21:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486774; x=1798091574; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=SfQr/GUTBECM97782dKwHbudWQNEamOX/Qa1PitS/m8EGtaV86TxaDtyCeIwza/VmP
         vAwB3p7htJYCr0aOgiCr3clk06owC9fVtG/oGQoAWbevfeE9Ryq/AcXsQoanJlKS5H2c
         y6lxq4aXrUs3lp+YExbxIWFOSoiXfW9Z1rEKdU3rJjz4U1Xdngr+GK6vSGHaCNeuTZVc
         msOJP3CH2ZNGTsDJ7lUIyt9Dz/bWza7/VoEuMJboeWzc6e8iVwohquse2FCXKRXvPpf+
         ToG29xwVsB7lTO+jOJlb3KnroRPb+FS2eKBzMsYoehdFPhNmAJnO2BN1qB76G7vjk+Im
         Bdiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486774; x=1798091574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=ceMca6Ob3ERpywY7BNSmWg+s6iEvtQ2J2IgUtMpeyKqO+BeujDqhDdwkHx8IdZYgRt
         0Z3Y6hIdtkj14PtMNxinxK4dk4K06IUQoeZZGNGJuwJwJ3m/9HPVnZS+dMFlIrKXduHf
         3ua1ifQY30n4TP9BRxdS3Jxidmd1Kz5rF5GM28uJjAw9JGpPHd01BiyKqS03KGC+oCmG
         zp/5crAsfCqIWOwJq19jXOGW9I0/8j9grsoNtWlCwC9rgcXPohomS22kr1LrDdtilJYR
         rOpAt6vNqvS7Tdb5t5JveJqN/e1+2Pb8Pn6PfCHFfexZKY6wIMTvJfnn++tCZa4f7ajK
         4Z7Q==
X-Forwarded-Encrypted: i=1; AL+hErHCe8QJgm50NdiBMM/jXzETlstwkPaYr6y/sZmcGABnMpFBPPNOJ2rtaVqSwByj1yzKVCLj@lists.linux.dev
X-Gm-Message-State: AB4q+uEm/XndI4JCeYDj78AtectUgVmsM8Cgxlybkq6fbEejPrw9eBoN
	0OnbDNaeaiTBjkoTPgveADEolX67/MUM6HalKBbtQyA4cmjYRIoH4iws9hEtLgC4xW6Qkzd2+Li
	Dc3wMhfCaQg==
X-Received: from jabf4-n1.prod.google.com ([2002:a05:6638:e104:10b0:624:3efa:b1f9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f07:b0:550:6056:aa66
 with SMTP id 5614622812f47-58253699fa4mr1411497b6e.16.1797486774230; Wed, 16
 Dec 2026 21:52:54 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:19 -0800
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
Message-ID: <20261217055226.1748829-5-irogers@google.com>
Subject: [RFC PATCH v3 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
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
2.98.0.rc1.299.g237ac43ce3-goog

