Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486764;
	b=qdWZ15x2bkrRF6AHdKFCHO2KGW8j4e75zOFC6MOjy9QiAvoZQoxlPuRITCqVIs7vw4T3
	 ca8Gx5g5V/aDsgzrdP+DFGxULFjeqKKu7iG0IIoRm9n5aVmMFlfc5nz6+ZiqKMIFYacTQ
	 z2dmBHSDfe+ylWRW+PF0c1J3UnJLYhiBvGMRZESqnuej5IaMNhjXlVKgrObokUZdQLaS0
	 RhJqFKV3J9Fyxev9mlGccb7NPyZwyiyvOOO/G4EwCmhEjaPc4hppk47heFIYQIBDGi/oT
	 h+ZPI/ffCnzlC98HWR9YtowKOhjjgen/w6jyokO4MQWGMBdpROB5Maixcg1cuWkMPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=R02/y77H3oVMrEjgwVjthzcmdijfpfQiowiqBC25gfk=;
	b=Jy6T8ozWiSDl59Mozh09Mp48TyFeOiXTgk59pJwHI4/MS6ezxUe1oX7j2+lUMHUNr7Da
	 TbX5qURG3oBj3tYq/u/0R+aOrIq6DR7nuaM6lbVqb6LzysdV/gMUbeoLQ5xfbaae5dZkm
	 V3vKHGhO/je2BkSUCkJ2E+frk/BnL5h5DMmL8rzXPmNWTaiGCSuB5OsdvXAMia9+zSfzC
	 QbVojM42MIYi+ZqLakQQXAQ/t6pq+ssaqPK4u0QyBS35hD2h7wYqdheSarFhB8skKbRzT
	 bHf1gHK7O63dALgXh+MRlFX7VBtok4BXyr/xJg5CywQTk3hyC4XMtxYUySJZdIyuzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RaKlrepz;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF736606A329
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 05:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF736606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RaKlrepz
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a489564e1so404528eec.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 21:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486763; x=1798091563; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R02/y77H3oVMrEjgwVjthzcmdijfpfQiowiqBC25gfk=;
        b=RaKlrepzBtJQFeb6sXqc/gUwnMOFmhBRJnvmYsx70BGdDyTJaJU9ZErfWFU3deneJR
         F/qA0vQx9FToRR0ydjvZGGxOHnvc3eNa/Ffd+P4rYvdxeH5LSs/ADxT12Fr7BLxNb2wh
         yNThiF+0l202rp74nFEzAW5ch4oT91dSWL3Vm29I0FB3N66B7WZJcDNVDetVQwxywEvx
         VB9RPT2+ft/keVkqKUPcGNvfEFI/hMe7BiWZ4NTjJukROtRBI0Z6Cz+fUKWFZ1HCteiW
         0gTBlntoHC8+EbY4Q/PiSByLdPKGhqDesGL7lZYLFTpDtJbu0zXGAG+m9/dy25YCWSTT
         u5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486763; x=1798091563;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R02/y77H3oVMrEjgwVjthzcmdijfpfQiowiqBC25gfk=;
        b=lVFDd6SUexyRv1acyN76xtz3woba5W/9yJqdHVfVJNTpWOKU7hUeyfWJpSmIikuTcr
         xJxfXbF1d7VWQ35d3+/hlj7+MrIW2ZoGMybAAqBEFcmjr+9jPDBpqhiYHu5vresM7pkh
         5CifiYj3hvKQZHQfoGdWCdyHSilZ8/9W3rl/CjnT5irG0/eJ4x6kUZzQ48Fqwsk662cq
         zl4QhYc8m4Eh665FnPImT/JD8ETPN8NEqcAddtWOpKmLe4XUhLzNQHyGKF0vctYW6dv2
         RA5ayD7e6E3nn6VR/Hb8gfa1C+IY9pmTNSOv7uElZnfoL3r525C58GAfctqQJTyp4BUo
         TiLQ==
X-Forwarded-Encrypted: i=1; AL+hErHh21oEigqZLHuQPWhYs8ed7XQN6nVyzENtUxPr4H2gyW3XcnA0MRBwV1yHkfFRiX2pBuEM@lists.linux.dev
X-Gm-Message-State: AB4q+uHmrFqC3c0cbd/FSJhEPytJcKk7tVj9sHNvz0sjy82Asdg+BmqX
	lOaNn9zg9Br6+GPUa7ge5uR7YS4suszpTWFBDgUQAnAHDeBbPgA393zoRdoG9EVfnz3Eg+gjDnQ
	NoLxYEkKjqw==
X-Received: from dycrt16.prod.google.com ([2002:a05:693c:2d90:b0:386:b4f1:dab3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:60e:b0:389:a368:7ef6
 with SMTP id 5a478bee46e88-38a725859bcmr879107eec.8.1797486762694; Wed, 16
 Dec 2026 21:52:42 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:17 -0800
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
Message-ID: <20261217055226.1748829-3-irogers@google.com>
Subject: [RFC PATCH v3 02/11] tools headers: Add linux/nospec.h copy from the
 kernel sources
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

Copy include/linux/nospec.h to tools/include/linux/nospec.h (using the
standard /* ... */ header SPDX comment style), include
<asm-generic/bitsperlong.h> in tools/include/linux/kernel.h for
BITS_PER_LONG, and register linux/nospec.h in
tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kernel.h |   1 +
 tools/include/linux/nospec.h | 149 +++++++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh  |   1 +
 3 files changed, 151 insertions(+)
 create mode 100644 tools/include/linux/nospec.h

diff --git a/tools/include/linux/kernel.h b/tools/include/linux/kernel.h
index c8c18d3908a9..e0108edc2251 100644
--- a/tools/include/linux/kernel.h
+++ b/tools/include/linux/kernel.h
@@ -11,6 +11,7 @@
 #include <linux/panic.h>
 #include <endian.h>
 #include <byteswap.h>
+#include <asm-generic/bitsperlong.h>
 #include <linux/container_of.h>
 
 #ifndef UINT_MAX
diff --git a/tools/include/linux/nospec.h b/tools/include/linux/nospec.h
new file mode 100644
index 000000000000..a9a0bbf0538c
--- /dev/null
+++ b/tools/include/linux/nospec.h
@@ -0,0 +1,149 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+// Copyright(c) 2018 Linus Torvalds. All rights reserved.
+// Copyright(c) 2018 Alexei Starovoitov. All rights reserved.
+// Copyright(c) 2018 Intel Corporation. All rights reserved.
+
+#ifndef _LINUX_NOSPEC_H
+#define _LINUX_NOSPEC_H
+
+#include <linux/compiler.h>
+#include <asm/barrier.h>
+
+struct task_struct;
+
+#ifndef barrier_nospec
+# define barrier_nospec() do { } while (0)
+#endif
+
+/**
+ * array_index_mask_nospec() - generate a ~0 mask when index < size, 0 otherwise
+ * @index: array element index
+ * @size: number of elements in array
+ *
+ * When @index is out of bounds (@index >= @size), the sign bit will be
+ * set.  Extend the sign bit to all bits and invert, giving a result of
+ * zero for an out of bounds index, or ~0 if within bounds [0, @size).
+ */
+#ifndef array_index_mask_nospec
+static inline unsigned long array_index_mask_nospec(unsigned long index,
+						    unsigned long size)
+{
+	/*
+	 * Always calculate and emit the mask even if the compiler
+	 * thinks the mask is not needed. The compiler does not take
+	 * into account the value of @index under speculation.
+	 */
+	OPTIMIZER_HIDE_VAR(index);
+	return ~(long)(index | (size - 1UL - index)) >> (BITS_PER_LONG - 1);
+}
+#endif
+
+/*
+ * array_index_nospec - sanitize an array index after a bounds check
+ *
+ * For a code sequence like:
+ *
+ *     if (index < size) {
+ *         index = array_index_nospec(index, size);
+ *         val = array[index];
+ *     }
+ *
+ * ...if the CPU speculates past the bounds check then
+ * array_index_nospec() will clamp the index within the range of [0,
+ * size).
+ */
+#define array_index_nospec(index, size)					\
+({									\
+	typeof(index) _i = (index);					\
+	typeof(size) _s = (size);					\
+	unsigned long _mask = array_index_mask_nospec(_i, _s);		\
+									\
+	BUILD_BUG_ON(sizeof(_i) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(_s) > sizeof(long));			\
+									\
+	(typeof(_i)) (_i & _mask);					\
+})
+
+#define __nospec_ulong(x)	((__force unsigned long)(x))
+
+/*
+ * ternary_nospec - 'cond ? a : b' as a data dependency
+ *
+ * Unlike '?:', both @a and @b are always evaluated, and which one is
+ * returned does not depend on a branch the CPU could mispredict.
+ *
+ * @cond is tested for non-zero. It has to be a value, not a test the
+ * compiler can turn back into a branch: if it has seen the same test
+ * before (e.g. an earlier 'if'), it may fold @cond to a constant. Use
+ * ternary_nospec_eq() for equality tests.
+ *
+ * Architectures can provide __ternary_nospec() as a test and conditional
+ * move.
+ */
+#ifndef __ternary_nospec
+static __always_inline unsigned long __ternary_nospec(unsigned long cond,
+		unsigned long a, unsigned long b)
+{
+	/* ~0 if cond == 0, 0 otherwise */
+	unsigned long mask = array_index_mask_nospec(cond, 1);
+
+	return (a & ~mask) | (b & mask);
+}
+#endif
+
+#define ternary_nospec(cond, a, b) ({					\
+	BUILD_BUG_ON(sizeof(cond) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(a) > sizeof(long));				\
+	BUILD_BUG_ON(sizeof(b) > sizeof(long));				\
+	(__force typeof((cond) ? (a) : (b)))				\
+		__ternary_nospec(__nospec_ulong(cond),			\
+				 __nospec_ulong(a), __nospec_ulong(b)); })
+
+/*
+ * ternary_nospec_eq - '(x == y) ? eq : ne' as a data dependency
+ *
+ * @x and @y are anything '==' accepts, and are compared the same way. The
+ * main use is checking an object's type before treating it as such, e.g.:
+ *
+ *	return ternary_nospec_eq(file->f_op, &socket_file_ops,
+ *				 file->private_data, NULL);
+ *
+ * The caller then tests the returned value, never 'x == y' itself. If that
+ * test is mispredicted, the code that runs speculatively sees NULL rather
+ * than an object of some other type. An earlier 'x == y' test would also
+ * let the compiler use one for the other, losing the dependency.
+ *
+ * The generic version subtracts and uses __ternary_nospec(). Architectures
+ * can provide __ternary_nospec_eq() as a compare and conditional move,
+ * which needs no register for the difference.
+ */
+#ifndef __ternary_nospec_eq
+static __always_inline unsigned long __ternary_nospec_eq(unsigned long x,
+		unsigned long y, unsigned long eq, unsigned long ne)
+{
+	return __ternary_nospec(x - y, ne, eq);
+}
+#endif
+
+/* @v converted to the type 'x == y' compares in, then to unsigned long */
+#define __nospec_eq_arg(x, y, v) \
+	__nospec_ulong((__force typeof(1 ? (x) : (y)))(v))
+
+#define ternary_nospec_eq(x, y, eq, ne) ({				\
+	(void)sizeof((x) == (y));					\
+	BUILD_BUG_ON(sizeof(1 ? (x) : (y)) > sizeof(long));		\
+	BUILD_BUG_ON(sizeof(eq) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(ne) > sizeof(long));			\
+	(__force typeof(1 ? (eq) : (ne)))				\
+		__ternary_nospec_eq(__nospec_eq_arg(x, y, x),		\
+				    __nospec_eq_arg(x, y, y),		\
+				    __nospec_ulong(eq), __nospec_ulong(ne)); })
+
+/* Speculation control prctl */
+int arch_prctl_spec_ctrl_get(struct task_struct *task, unsigned long which);
+int arch_prctl_spec_ctrl_set(struct task_struct *task, unsigned long which,
+			     unsigned long ctrl);
+/* Speculation control for seccomp enforced mitigation */
+void arch_seccomp_spec_mitigate(struct task_struct *task);
+
+#endif /* _LINUX_NOSPEC_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 76fc6e20096c..3e684c851a86 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -193,6 +193,7 @@ check include/uapi/asm-generic/mman.h '-I "^#include <\(uapi/\)*asm-generic/mman
 check include/uapi/linux/mman.h       '-I "^#include <\(uapi/\)*asm/mman.h>"'
 check include/linux/build_bug.h       '-I "^#\(ifndef\|endif\)\( \/\/\)* static_assert$"'
 check include/linux/ctype.h	      '-I "isdigit("'
+check include/linux/nospec.h	      '-I "^.*[S]PDX-License-Identifier:"'
 check lib/ctype.c		      '-I "^EXPORT_SYMBOL" -I "^#include <linux/export.h>" -B'
 
 # diff non-symmetric files
-- 
2.98.0.rc1.299.g237ac43ce3-goog

