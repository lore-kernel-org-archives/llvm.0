Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486762;
	b=VEeP+1oY+M1Q4gpTFjWvNFJ7rmYB35qp3jUeJj+Xs7SlkATwdXOwpok+J4uAz1GlX8L7
	 EUqT8K3JXMAKtJR01MCECtXhXxWJUQ68RHZ39P392PcNx4ZLWzusfhI31heflLjOIoLG2
	 IhXA/bTvtqeAgO16FzLf8SCpPS4Wh8dOazuvRyG4kOp/AELRKGJDdriXbczKjAhfsTYsm
	 5z/ksvVZr6ZJnefadlEkPRy7ZD2A49TZcI+nq7N/D4vfItd33b5xyWEPg9OMM6f4VlRzJ
	 XI7g98g26ookLvathPSPuSu9R+uvqy6xvMu9t25CXK7W/Ak2JVnD8q7DjNS8/N14esg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pRKDGpQXNltQ/xJTOqGnR06maNPw/8CUD3iqAxWkizA=;
	b=1SNNC6y72Mw6rgRMcS17h3T0PdGmmBAcAr0jQCGxLz7Um++hUhnI9B/SFsrxK+S3W6h+
	 Q9Ta7ZZaXsKZM+SdgEy1TN1bZEN6BwndX0L9bKd6OlsMWRIA8LKqiDfmsSmxaWrRDPFlj
	 YeZzYj5OocmC6f58CvjxwpMbS9AvNoj1zDxynySRmwncucbHKIT0tYbzygyPzkEtLM6cv
	 oBADlkyncexbO2WdUJPtUr9LAmYbnZR2uI7X5VZ7KsUDhIDojiixlN+LncROripnfgn5o
	 XxPGr26ftUTGnnn375Keyr5lmQ4ZUg7BRbXwD6SPQ1j0sCkE9zo4Nu0tLFHOoa0UGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G6Npc8m1;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FAC606A32C
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 05:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FAC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G6Npc8m1
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so409451eec.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 21:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486761; x=1798091561; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRKDGpQXNltQ/xJTOqGnR06maNPw/8CUD3iqAxWkizA=;
        b=G6Npc8m1txAVC00S4KMAqBidpRYDaAqPuOakcW27dzsU5VJRVRyRebu9vNHl9yFecz
         1Qk7X6MYOmtC1C8CxyuCYo1TApNjlPEVJVl/9DCMYf8ibn24RcEB+ZZVpfyT65c5SoJy
         eTQOsVRcA2EGZYEvlI3ROzxwQn//C9NRqb8mUzIYiHiRhd8BwZQ+HeFCGDGIZvfvhTna
         4dAf4NqhYFicdzKVJ7fo+kxamGzMJcrBHnJj5aaRnM0Zi7D/95NszAJneHtV1LijRGXD
         1nMrsttDlYnV0zyuzEPSMHLZrmT03NUZxmtXQPdx0AIoKPXSta5VFLMDpe5eAdEx7kgD
         CRJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486761; x=1798091561;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRKDGpQXNltQ/xJTOqGnR06maNPw/8CUD3iqAxWkizA=;
        b=cmeLA7Uokla1f9IcW/ojM6LvfOpQHfiBCTIfRDdJHl4M92X/tOidIwOdKetdyLCImR
         BEbw7LEJTmz2aD4jkBCLw4TDiNZ+J0MmPfhvSdinndZG9vzMeWqL/HH8CEeeCRFUXGX0
         Sqh4+Vi7jkFsnaYoh2VVb7WnkJfEFEO9hHUaB5EcshZP65fje4cwnltkKpyPl0Os9uEo
         dBpaLrPNWjAIcBMbz/OWTnNe+mpCQ24zsZTksjIq+K7RB8DKNU32GgYglKMZmXEUycbI
         iDIpyt05jmwhkT85UY94jqRgYQZmgkAU+ux6TO+z+vQ1h08pOPY2pBXS3IIu+HruSnAX
         +pLg==
X-Forwarded-Encrypted: i=1; AL+hErG7mON0ucJjS1q1QaHoBLsGysD924YJDU4VEpLuUdo00VwWZIyICErYuqTB+TUUdsWbYEBV@lists.linux.dev
X-Gm-Message-State: AB4q+uHsxQTF3x1+l9ExykLwhriM4p3s/ZoL+2luhYF3omMo/qbY8SXM
	6equ8OE1iH7bPI1kSeRdhKK73EaV/RaKMjP+jVTPLn9HiTBUyzlpqZvNfb3cs6UIjYb145I9bYr
	qFK7Y1tsLDw==
X-Received: from dyev9.prod.google.com ([2002:a05:7300:4309:b0:387:3061:2f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2306:b0:38a:654:a30d
 with SMTP id 5a478bee46e88-38a725a51bamr783001eec.6.1797486760006; Wed, 16
 Dec 2026 21:52:40 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:16 -0800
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
Message-ID: <20261217055226.1748829-2-irogers@google.com>
Subject: [RFC PATCH v3 01/11] tools headers: Add linux/kmsan-checks.h copy
 from the kernel sources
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
2.98.0.rc1.299.g237ac43ce3-goog

