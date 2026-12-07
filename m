Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678908;
	b=xPxq+vVRE+UaVshkJNC53aKSmEueuHFaWVP1E+KZIhDizPCHNSpBpJufMsoD3zxzikHQ
	 826hc5D4abmwBthLoFMogPYA1LzXvSE8ENeVmUe7WL2r6LYCVaktPk3mi+n80Ca4a7lgW
	 LJPdkW+2Cp0J1ctl5igM2AQ07NR/uiEcToTeik+4D6wil7kY1ZzlU5UHvFknz5v3gsTLa
	 A0FEfSErZbfoyQkw4QymNpJMnxQ0JlYxn4IDJ8DXrKEesnUx6lRCp01rHJ1z1wIZM/Zxw
	 jOrzx8AGI6lsOVYCbHm+Ncn900xC94IkcAcaFPAujijiKEWzaLTs47ponnDwfj+OWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8G6Dib3rLBgp2mOTR50iPDTUy7P0kJ8ZJGgcE+7MUFM=;
	b=q7j+vFRqA88TCI6zQs47U5lqjPJUWKbRaTPKq4oxVrwjGZJ5uvRFq9uX3tnmmEdNRckA
	 3Fmrl4IqFC7fEyDZTIwhvnCFkDbFllsjWfAXUt14RvQqPHArsLAXl3UV7eFmzel2ZpZGy
	 xw4Oig4CiB9NEM37Vw7UGgEGR2wtgpGmz4hAtsOO9h4VUj6VJ6Odd/lDPaRyaca2YRcQ4
	 1CSEfJglWvQm2ljNAJSQ8cWYZNwIRvvdClvkWAoJmpJx3GoHMbhhuzdZKIVBxtCSs/HIU
	 rropxhbDCRVFazJY4KDoq/fzrtVJk9e2/lLHElMk0/xVFKVTKXte/CvwWFFzR+O1Gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Z9/L71m3";
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D33606A68D
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D33606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z9/L71m3
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so3233802c88.1
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 13:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678907; x=1797283707; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8G6Dib3rLBgp2mOTR50iPDTUy7P0kJ8ZJGgcE+7MUFM=;
        b=Z9/L71m3pxdL1eI6eE1rn3j0h+WggytQAdDs0A/OYchG+b/M6CadcejqwtQ1Rsr9Xs
         jQU3LOtbdhseC15AhnuIKCxhdPaciTniUp+j9nf5Nxld/dvRtKCFI54neIVTuCtFLZCa
         8hQkv8PD5F8Rtyp1femupgfMAxjgC6/R99KWUtQKKRWfybXksGWwG/AHWF7vXzgBEi5z
         K7jSMUk3hmqmyYEKy4P4ulMJZVTaszAgXL9jG37pD0xcjp3UKygjoN5NLd25dezp1nKu
         4RzjSXqaHpq3n7YYT/Q7vb/GJLh2pSCJgNQ6PtqbpwX5rSFADGugx0C6+bBTIjlxizwO
         91uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678907; x=1797283707;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8G6Dib3rLBgp2mOTR50iPDTUy7P0kJ8ZJGgcE+7MUFM=;
        b=rkbMv3WcO1GSbDRVoIyAnkWEmg8x+9+H1vIHzb/ZZ8RrL0ophISnDBg10kiRU9aCwb
         Aqc83UE4XD8drCBprVSCTH6yRydJYfpHb9Vr78T8gCb1m2pTxU6VtAp99LV05Qd4JGdO
         akYthWXeMreytp9onUoPqhTnMgYyyQDIDGunvlRn6Wlr1tPgKvyYCAlbWmwuCQi1jUJ/
         RsEBR+GgekZuf6pPX7gjm/lZbvacRTFZI0jD7tFyR89TAQNy+pAbR6Qa+yxmyB3aRzFx
         aAdkDnTizHgincVmlBC87TfvMN0ejbgqPGgBFb6GVre83R3ENnmz+Jp4NkV7AVyJN6Eb
         sg/w==
X-Forwarded-Encrypted: i=1; AL+hErGMZPleFQQvf5vkGIT3ODrA4vnYZX6IFfvBkhKME/hxFlbX4ZzT2hd5Esejwb3+VBu8P5Jp@lists.linux.dev
X-Gm-Message-State: APuU4Z9KXvYXTK8RtG4KYjrjgQGoXhf04Jj6+p8XoDu4de5RO4cfmxUc
	QE9ll9J6npRBtPhNmF7/wQHDU1FV0cRZ4wAFYeq5/GLi/9fdN2mlDu4wH88dZ2ZWQ42iKDqffr1
	UkCeg+ZUkIQ==
X-Received: from dlbur8-n1.prod.google.com ([2002:a05:7022:ea48:10b0:1b2:3bdb:f218])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7
 with SMTP id a92af1059eb24-1b5d7114b22mr10561805c88.36.1796678906646; Mon, 07
 Dec 2026 13:28:26 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:09 -0800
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
Message-ID: <20261207212817.1541814-3-irogers@google.com>
Subject: [RFC PATCH 2/9] tools headers: Add linux/nospec.h copy from the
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

Copy include/linux/nospec.h to tools/include/linux/nospec.h (using the
standard /* ... */ header SPDX comment style), include
<asm-generic/bitsperlong.h> in tools/include/linux/kernel.h for
BITS_PER_LONG, and register linux/nospec.h in
tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kernel.h |  1 +
 tools/include/linux/nospec.h | 74 ++++++++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh  |  1 +
 3 files changed, 76 insertions(+)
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
index 000000000000..464a9a9e16ba
--- /dev/null
+++ b/tools/include/linux/nospec.h
@@ -0,0 +1,74 @@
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
2.56.1.987.g2ec0ab4260-goog

