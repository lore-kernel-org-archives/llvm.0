Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291601;
	b=FkdekJcmk4LDi6SSqdhfIOcNNx2jGkhZv2vhV72Ngx4hGns2rUHwsOE3Hxcj/OQM1Tez
	 DR57ZxcfmLX2qlqg0vt+7ktxFiLHPpjVZP6F9fQuH2Jm0rspJg3HHn/z2sbB4rtomgLZO
	 VGqQZRbZvqoz386Bac8fFzNYaYxZv8kg2Az9tECg8UHAt19ojOFqrKHgfuJcDSDbFBfLR
	 k9dtarEcNVzSAOARpCWTr5aD6DJqObFgXdnTTg2OkVVsaBYSX/dCf0zRRc1QR1Prj62Ua
	 WL7raza813JKKaNhqKZ0MjfuUaf4ypfXaAS2y5jTFpHEIhVC7R3Bm0PHD1/HVyVHd5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
	b=2dGrovvWlj+mXQHtF41hNfaO88OpyAwJI9Dl3wr2qDlb/n6Wsb7sS1tCiDfxPBF/DlEu
	 6R4xPR4nA8r+9XALivnDL4DyN8RYIJqE4DYaRvm8R6tEJQ07e1dYWzdIHLj+SozIWXTNu
	 a4k5a9ckN8wYWAUizKfLgCr7vzXnEZ+mAV7ZKi+Ww0xE5QNJv91pQjMLPi8CfFvkCoMOT
	 wfOPIptUzkQnjXU+NbE0nOmxqOA0wr6eDtYsdMH0APXVOTPeOMDcO3dPSvJh9TUdrYVD/
	 ZwdNVuCOxwtTjf+++DMvzPZWagWdNQf8X4MIs1X+7ePvFQ/k2e7IFPxYNCBVuebjwvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZTnKgz3;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D223606A6B9
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 23:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D223606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GZTnKgz3
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso116989eec.0
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 15:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291599; x=1797896399; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=GZTnKgz3gcn8dojoZri2goju3y6SzQrnGFE9mRPKZOjTd4/sqMIOot0SeY6vSGU8K1
         L1V3/pAdF4bt17wp37qydOGZE+X409AInBvY3DE8Z5BF2YwOZtCHbB4Ry03mLKWPmDQl
         zoEQnr63H6DSCAGtVZerDnc9Pgy9rromBZfc/NwSYsdSng2htNmMNdwHn4tWEmoH5abV
         l3AdzsEwpgH6f4HcSVXt+7eUTSu/36O9JiM8hsY/99QmjG2u0TipBX8FOD0jqM9tmeif
         EZGRQVmYlF+Z8fycejOiO6L+kGnKcPkLQWGdtqdzFqhM0MV371ZcpftBXTqXklwsbolC
         y7Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291599; x=1797896399;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=ykzQ9wqimljLY4Uc7rmTcAH0jr9UJWs/lFDElGhk7gspvnuXJpQ3AZKFqN9TL/+SCi
         rofr5nCu71jfaGLJERFMfL09nNesxxVqUOmfpJh+Z2tAt/KegvKbQWqItNCVFWyAIRR7
         OBwSic5NrPtnpKN4jKmUPPdVRydlMky++48Hr7YjVSyZzMluVs5uwSLsAiMoPfpmHaqX
         Aq4nn2Qv4yNiRt08k9TFH9Xp0gGJWUAS/4Ce8i/60+7jPlhQrwKNYPvQW6XNT8qItTU4
         eXwi2nXyO9l5lAy24f5d4nlzUYEqjdpNmYJQSghp9doCP4O8KfICpvj8YXzajuMoyZm0
         mmKw==
X-Forwarded-Encrypted: i=1; AL+hErHp0B/BSTh2M4vajk06s3+s37de3Z69fi9LoWd5c0+lGcAfNuOaXkrxMLJ39GaFomrHLoyW@lists.linux.dev
X-Gm-Message-State: APuU4Z9Ssn5VeSXMFEp1nwWZqBeyuKBxjE8TzLbjArlpjvTG0kX4ImXf
	+vNjcAsUcLHMXz2D6M9WlGT9bFfBL3dL4Gyc7mN2WLS+zY5CNMvWu4pRfHSI+Rt27KdUodh7knT
	in+Gp9p2+0w==
X-Received: from dloo7-n2.prod.google.com ([2002:a05:7023:a47:20b0:1b6:2cad:1916])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbd1:20b0:19a:20d3:a3d6
 with SMTP id a92af1059eb24-1b6250e5d46mr5296742c88.1.1797291598915; Mon, 14
 Dec 2026 15:39:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:28 -0800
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
Message-ID: <20261214233929.2816999-11-irogers@google.com>
Subject: [RFC PATCH v2 10/11] tools/unwind: Decode DWARF CFI in target
 endianness in verify_unwind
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

From: Jens Remus <jremus@linux.ibm.com>

kernel/unwind/dwarf_cfi.c defines native-endian cfi_get_u16/u32/u64
using __builtin_memcpy (guarded with #ifndef).  When tools/unwind
compiles dwarf_cfi.c verbatim into verify_unwind, running on a host
whose byte order differs from the target ELF under inspection (such as
an s390 host verifying an x86_64, aarch64, or riscv64 ELF, or an x86_64
host verifying an s390x ELF) causes dwarf_cfi.c to decode multi-byte
fields in host byte order instead of target byte order.

In tools/unwind, introduce host_set_target_endianness() and provide
overriding cfi_get_u16/u32/u64 helpers that load the value with memcpy()
and convert it from little- or big-endian, selected at run time.  Set
the byte order per file from the ELF in verify_unwind.cpp.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: moved the kernel/unwind/dwarf_cfi.c #ifndef guards into the
 core interpreter series]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/dwarf_cfi_host.c  | 38 ++++++++++++++++++++++++++++++++++
 tools/unwind/dwarf_cfi_host.h  |  8 +++++++
 tools/unwind/verify_unwind.cpp |  1 +
 3 files changed, 47 insertions(+)

diff --git a/tools/unwind/dwarf_cfi_host.c b/tools/unwind/dwarf_cfi_host.c
index abcda641a14d..25e87e8e6310 100644
--- a/tools/unwind/dwarf_cfi_host.c
+++ b/tools/unwind/dwarf_cfi_host.c
@@ -6,6 +6,7 @@
  * direct kmem noinstr path.
  */
 
+#include <endian.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
@@ -16,6 +17,43 @@
 
 static const struct host_vma_seg *g_segs;
 static size_t g_nsegs;
+static bool g_target_le = true;
+
+void host_set_target_endianness(bool le)
+{
+	g_target_le = le;
+}
+
+/*
+ * The inspected ELF's byte order may differ from the host's, so override the
+ * native accessors of kernel/unwind/dwarf_cfi.c.
+ */
+static inline u16 cfi_get_u16(const u8 *p)
+{
+	u16 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le16toh(val) : be16toh(val);
+}
+#define cfi_get_u16 cfi_get_u16
+
+static inline u32 cfi_get_u32(const u8 *p)
+{
+	u32 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le32toh(val) : be32toh(val);
+}
+#define cfi_get_u32 cfi_get_u32
+
+static inline u64 cfi_get_u64(const u8 *p)
+{
+	u64 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le64toh(val) : be64toh(val);
+}
+#define cfi_get_u64 cfi_get_u64
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs)
 {
diff --git a/tools/unwind/dwarf_cfi_host.h b/tools/unwind/dwarf_cfi_host.h
index 55676bc880b1..718be7093ab7 100644
--- a/tools/unwind/dwarf_cfi_host.h
+++ b/tools/unwind/dwarf_cfi_host.h
@@ -34,6 +34,14 @@ struct host_vma_seg {
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs);
 
+/**
+ * host_set_target_endianness() - Select the byte order used to decode CFI data
+ * @le: True when the inspected ELF is little-endian, false for big-endian.
+ *
+ * The ELF under inspection may differ in byte order from the host.
+ */
+void host_set_target_endianness(bool le);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 5bdfe0e04b14..0cc8d364e5b7 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -600,6 +600,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		errs() << "Unsupported architecture in " << path << "\n";
 		return 1;
 	}
+	host_set_target_endianness(Obj.isLittleEndian());
 
 	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

