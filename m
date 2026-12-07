Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678907;
	b=mHTK/epmVEEORFSiK0Fq+GTofT57FpkpqPQLIdF3EJ6Trx8DIFMN36uJUlw7eYzuDfQj
	 MbQuQIuIOeFJWY3QLh2EMROcN9+Nv2eAC94IA0SKcg+oWkEwfGA+YLTQmKiLAJsYW/Y4D
	 BeeyHwnWJZqG0jW/IMbbggHpLHHJFBXpJ7u2OIAOVljrbBEB7/nZLP6Jl0fFYiYuCH5WX
	 dfdplKbzdEgmdQ7v5QG2Z5LaGUcBulG8swg/kz+QXfirNNK07XBCJyFGm+J6Bwigrx60D
	 XwevSArHS0shaRH1N1coV5pqVRwVuPSmh70dWhM7pzYdwa/500WG197fDhr9GUaZ6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
	b=4iUwMnsC8LaBDnafS8y3ZFZX+yCd770iwEK+86eJpUUvTMxWpX6IVhjPg8P4ZsnB0Eul
	 MdVhdWVBRt2ubxlp9F2QqLHtFYe2Dm5PrgdRyrNi2AQwcRq16Yi96No8TnGat/PY3jfM7
	 65rPyVlDnvdhwnDg8Ll25lq+JjhUK2QuH4LP9j7mk6ignub3MhcNSXUpmSe7C/rUeNEDN
	 o13wTyLg8FgrIdof7yhIKqH5EepW8YC0pBRi8LqfIAuT4fKvSivayeCznmoPiwdGA4Q4N
	 /EnzWlc9LNDd/XpkyEeazVNyJVAoWk+3qaAi4NnXwffDy6Rg32zpan44JfZBCSoiwYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Z/fbz6G3";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8FE606A699
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 21:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8FE606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z/fbz6G3
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so6261653eec.0
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 13:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678905; x=1797283705; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=Z/fbz6G39CY0DbEmgzMO4ZFxcJjuJQKZ/6KMmc0ZWMUoMWvdMNW7BsrfwpzT5xqd6p
         rsH7TQ2LmDBPsI7ZpCSH8rUvrpC3JHaWlfu4tX4tK0kx6L0FOu3pgdmE0jQ1f1YscVZj
         KM8oEXNsRvEdBmih4/tgPX6QR11i0b4GtSpBZn1pu8DOIGKa3Oyvp2mcYB/1pDYVgIo7
         qpMt7jXjkbB+U9j1IKXnjpJqLYlvfRyHdEeLpj9dxPYWBoD9GJ/PbxZuwhf+6MV1HrkO
         D9pnbcVUrepT+u2ENscvtgczlr2XN0QdtLT9PruXyULfOiPKtyJ9rAzoN7v8GBdyDAsl
         8R4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678905; x=1797283705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=qNdMKA5RpPwqnAriB5vTqI6qHkl3+PEmpnjMpZBjAps/K0qj5/7TB4ZXsRh+mcZpvw
         0AYPTQCkfUc0NXj/u5r4porHQPBeKgZnYf+eE5XGZXFxycxxBSCKIjbIwBLuL4C9vqXy
         o1vrOlSCRNiaexpXa1V+LQvQ7cD7h+rohL4wMWtyrkFZOUWsYj8NdrcqCHjKXCtxDMMv
         GffE8SN88RTjBvw3w/0H4Ju4vuIaflQEgX/A+8YKS+QrixOebsdtXe9AELU6RubwCRFT
         hj6b4Gs5b6L6+NNuPr9JlJIkZwuBei/AqfxBYWvgmZimw1u2fAQ6E9QiXltBcn/aVEGk
         dO+w==
X-Forwarded-Encrypted: i=1; AL+hErGUKCt+n3S9DZA3b7TsZcGS7Tqekuu5VbEVILh7lA2AmG5o6Krly0MXgDr96FOrcFjMg/U+@lists.linux.dev
X-Gm-Message-State: AB4q+uEY0kh6hLXFwfdqUC/n88uRLP9rmgEVbTGtV9losKGYvkZ9cY/6
	aJjcD5QVUKsWRfKM9xfH1Pxk91e8JRLNHh1RJN5jMRyPLec9eJ2dQyJ1eudor9V4Dqr7nCX24md
	GY7bea26zCA==
X-Received: from dyeq6.prod.google.com ([2002:a05:7300:42c6:b0:387:c8d:1ab6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:63ce:b0:386:1920:ea0c
 with SMTP id 5a478bee46e88-387521b3e38mr9923482eec.37.1796678904921; Mon, 07
 Dec 2026 13:28:24 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:08 -0800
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
Message-ID: <20261207212817.1541814-2-irogers@google.com>
Subject: [RFC PATCH 1/9] tools headers: Add linux/kmsan-checks.h copy from the
 kernel sources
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

Copy include/linux/kmsan-checks.h to tools/include/linux/kmsan-checks.h
so host tools in tools/ can compile kernel sources using
kmsan_unpoison_memory() without referencing ../../include/linux
directly, and register it in tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kmsan-checks.h | 98 ++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh        |  1 +
 2 files changed, 99 insertions(+)
 create mode 100644 tools/include/linux/kmsan-checks.h

diff --git a/tools/include/linux/kmsan-checks.h b/tools/include/linux/kmsan-checks.h
new file mode 100644
index 000000000000..e1082dc40abc
--- /dev/null
+++ b/tools/include/linux/kmsan-checks.h
@@ -0,0 +1,98 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * KMSAN checks to be used for one-off annotations in subsystems.
+ *
+ * Copyright (C) 2017-2022 Google LLC
+ * Author: Alexander Potapenko <glider@google.com>
+ *
+ */
+
+#ifndef _LINUX_KMSAN_CHECKS_H
+#define _LINUX_KMSAN_CHECKS_H
+
+#include <linux/types.h>
+
+#ifdef CONFIG_KMSAN
+
+/**
+ * kmsan_poison_memory() - Mark the memory range as uninitialized.
+ * @address: address to start with.
+ * @size:    size of buffer to poison.
+ * @flags:   GFP flags for allocations done by this function.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * uninitialized. Error reports for this memory will reference the call site of
+ * kmsan_poison_memory() as origin.
+ */
+void kmsan_poison_memory(const void *address, size_t size, gfp_t flags);
+
+/**
+ * kmsan_unpoison_memory() -  Mark the memory range as initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to unpoison.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * initialized.
+ */
+void kmsan_unpoison_memory(const void *address, size_t size);
+
+/**
+ * kmsan_check_memory() - Check the memory range for being initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to check.
+ *
+ * If any piece of the given range is marked as uninitialized, KMSAN will report
+ * an error.
+ */
+void kmsan_check_memory(const void *address, size_t size);
+
+/**
+ * kmsan_copy_to_user() - Notify KMSAN about a data transfer to userspace.
+ * @to:      destination address in the userspace.
+ * @from:    source address in the kernel.
+ * @to_copy: number of bytes to copy.
+ * @left:    number of bytes not copied.
+ *
+ * If this is a real userspace data transfer, KMSAN checks the bytes that were
+ * actually copied to ensure there was no information leak. If @to belongs to
+ * the kernel space (which is possible for compat syscalls), KMSAN just copies
+ * the metadata.
+ */
+void kmsan_copy_to_user(void __user *to, const void *from, size_t to_copy,
+			size_t left);
+
+/**
+ * kmsan_memmove() - Notify KMSAN about a data copy within kernel.
+ * @to:   destination address in the kernel.
+ * @from: source address in the kernel.
+ * @size: number of bytes to copy.
+ *
+ * Invoked after non-instrumented version (e.g. implemented using assembly
+ * code) of memmove()/memcpy() is called, in order to copy KMSAN's metadata.
+ */
+void kmsan_memmove(void *to, const void *from, size_t to_copy);
+
+#else
+
+static inline void kmsan_poison_memory(const void *address, size_t size,
+				       gfp_t flags)
+{
+}
+static inline void kmsan_unpoison_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_check_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_copy_to_user(void __user *to, const void *from,
+				      size_t to_copy, size_t left)
+{
+}
+
+static inline void kmsan_memmove(void *to, const void *from, size_t to_copy)
+{
+}
+
+#endif
+
+#endif /* _LINUX_KMSAN_CHECKS_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 531c0e0e84df..76fc6e20096c 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -28,6 +28,7 @@ declare -a FILES=(
   "include/vdso/unaligned.h"
   "include/linux/gfp_types.h"
   "include/linux/hash.h"
+  "include/linux/kmsan-checks.h"
   "include/linux/list-sort.h"
   "include/uapi/linux/hw_breakpoint.h"
   "arch/x86/include/asm/cpufeatures.h"
-- 
2.56.1.987.g2ec0ab4260-goog

