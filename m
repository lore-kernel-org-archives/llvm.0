Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611111;
	b=JPOSY3JaxcOLKpkHpfGZG6ZfM9Y1vIkTHHhGltFiNg4pYOFD5ud2aK3hMfYm7oHnCt3R
	 Z0a5WRMu0e60RhiHXp8GMvNgWs5w9FoWKIEklNip7qwHwJzfVibsJMn2F7DO7H/GIsLXV
	 7uDtHxT50Ktr2OfLo4prgEyPGBvOXVQb4VxR9gGzxwUa+E3Nj6MayrF/yT6g1m16QXWmL
	 o4vjM13viYCv4YWXZfzXpcBiSMQ6E9nvnepNwyBczLwQUHuDe4UGSLltKsQiuLKx4jnqk
	 SzQhWecRWYi8nXEhQ7qBpZeKfS1IQ5yMMya8A+FlZ/ArvL1zfIM8bAB+xUrr/fX29Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
	b=qghzcW7PD9jvhydVo/DCM4+9wDkW5Hyb2JvFECHSsOuJ2jTZAUVuIvM30XpHxRVtMIHh
	 P5RuJEGnzFncKtQXFCpGMZVz59u6k26gM9Fqg25gAN7A9rLQp5CqkePzL7xAyyNKbI3DA
	 tAGwlDQ9/eszkcBRjlmF3fdm4ZmFKdwdmZ4biSVd5PpEU7oiACz1yl9CiwHv+mUV9sb1J
	 5jovzJzidPWpFYoAk6nHjjA05t38yb8WZdYwphW9hnBOEACRlXTlltdm/Mtq1GO1pAYDL
	 3ai8Qw+CMYE+LDaq5e78fOnO7KGBjx2QnAHmUVTTQQbHcbXv8MLNbn93mTpjQa7y4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=SUDHBVFS;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6F1606A332
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6F1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=SUDHBVFS
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so3998688eec.1
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611110; x=1797215910; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=SUDHBVFSc0CcV1Frbt1LY+U5i23sUZSQ82Lh+YBzLJQr0xuuUCSJ5UMVOHmYacxtWZ
         u9l2BwC/pzrVMJ+6yLC20VN8ra99t3bq3r+1dIsY7DKXxgbvfuHl5lhkOBPmdPGYLO2M
         VR51G2l56LYV0LtSet0OpPVQ3/R676ULbPtH2c6/3ERYicEqdCW7Q6QuF9vI8EgcCmy/
         9vw/s4QSymlam4KbN1lIUCNtm4TEUEZI5LRVGbCBvvszqA6CYnIVl+BTKzG+h3nhpsuo
         Jc8oKQRcOvFfbmJexMnu0wS1mdhczWfr0oT+6lDpYuSP4ru2boJ8Z25nKSalCzW1WC8C
         z4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611110; x=1797215910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y+F84IGlLam0LTDBzidwp2YkebC6vlGllXq+SjLHolM=;
        b=1e9WZgGlABaxDSBL4dfOsfkjQ63F/NWt4evMqAZuFS8lvVi6NmDIFILn3xAMZ4Da7/
         wQIOHru40uFppEJC3kdRY+IxNFoLS6i0pwBODEuTftOBRFJ7xgEtucGMdMG7quwhqSOW
         9v78GCGdie7i+rB6pQEKLCWP03eSTE5fd6bprqBA3iWa2w2DGKl9QvEXv7/UR6r46SMl
         NG3olWqVJ0pP7AqDi1P+0llTyvqWRSXVGVL8dzzMhMXf0i40+CSas9tB6XRmx9xKJYqR
         oIjzDTNcqxOQucAZuA8oeZef2QMOlKP8Plj5f9iHX3TXGoFrdupPTlDgGGiDq+V/l5QL
         QhsA==
X-Forwarded-Encrypted: i=1; AL+hErHYziRlyLXxVr/l6wTkj7vG4MiRG5HjjMOGm354q+HW6YaEpyAkayNO44Qk7Yxm849glwDe@lists.linux.dev
X-Gm-Message-State: AB4q+uEdf5KaqWBKGv9l0RXDh7JIzC4QPA7joccvlYiFXYg9nmyLvZmN
	b2qtpTYTRgDqV0jrNb9nCOQq1lXTgdH+LstXdBGOnYMichvdf3nDxUdne6U0Vnubprc=
X-Gm-Gg: AZFdTZeu11uu8OqXDdZL+RXl5z1zF7u4ijawNFf4BA/ov8Gdj2ULjZNR570O7lnD5JE
	taHsGhS6KXZOEEZXRZk8OIeHBpmDY7ULL6ZBcN0Nz6AdjaL5WdIuWoGQfa6t13IYSyc7YPKLRka
	f/cLOiECd+4Z1oMdPogNIw6Al5O8cCXXVMIm8FiS4ctwlnP4aINrghSjbQjeKxqzJkr9sYqIwNT
	XeLH8396MXjm6dRxtXDw4xPjT17f9hBEhPw8YZYgzZAL0Qxq6xw9EqwACTMv9OUFnU9YZoqFrCd
	bRuw4mFlxb8zLz3LaUjHwHkxZ4CosE+L0RqCRV6KAibKOlr19ghDLR5+NdBhR8FdtoIA3F7gbAL
	Fe/1ry8ViPYU8uxnEYDughcaxNHvRLM4oyddj/gaOk+NigLdE99LGF5tQG/ZEmBnrTzP2HS+W0l
	3LrJYbXQMVtxIc69l1pA2Vl2bEWSgU2gaYUdkRRPgipYQHJKeeF4e8cVLyBdysulPRccsWt7v5n
	wD1PF3hVYUvH6RYKvfBVQmCRJfHFYPm/AY2cxoGTdSltv62vDF1T/U9y18brqfz5wVgWJ1/jo5l
	okhKrYXrMTw9MWXR2eGmLxI9zubdX+VbRbO2VZTXMiJWtGxL1azzP4Kjg0qrMy76CSGu
X-Received: by 2002:a05:693c:41d3:20b0:386:aa60:d560 with SMTP id 5a478bee46e88-38752139c2bmr9999566eec.8.1796611109899;
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:29 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Mon,  7 Dec 2026 10:35:46 +0800
Message-Id: <20261207023553.4591-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Void RMW and add-return operations need the same atomic updates, while
exchange operations can share the AMO execution. Provide common
helpers for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 134 ++++++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 008533fba57ff..5f5ea62566350 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -4,12 +4,15 @@
 #define __ASM_PERCPU_H
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/stringify.h>
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
+#include <asm/hwcap.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
@@ -57,6 +60,137 @@
 #define __PCPU_GPRS_END(gprs)						\
 	REG_S " zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define __PCPU_8_16_LRSC_CONTEXT(sz, pcp, mask_type)			\
+	const unsigned long __pcpu_addr = (__force unsigned long)(pcp);	\
+	const unsigned long shift = (__pcpu_addr & 0x3) * BITS_PER_BYTE;\
+	const mask_type field_mask = GENMASK((sz) - 1, 0),		\
+			mask = field_mask << shift;			\
+	void __percpu *pcp32 = (void __percpu *)(__pcpu_addr & ~0x3UL)
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option arch, +" isa "\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#endif
+
+/*
+ * Keep address generation and the AMO in one recoverable region. A real
+ * output register is required even when the caller discards the old value,
+ * to favor execution near the CPU for CPU-local data.
+ */
+#define __PERCPU_AMO(insn, isa, ret_arg, pcp_arg, val_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		".option push\n"					\
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		".option pop\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [val] "r" (val_arg)		\
+		: "memory");						\
+									\
+} while (0)
+
+/* The body begins with LR and may branch to 1 to skip SC. */
+#define __PERCPU_8_16_LRSC(body, ret_arg, tmp_arg, pcp_arg, ...)	\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		"0:\n"							\
+		body							\
+		"sc.w %[tmp], %[tmp], 0(%[addr])\n"			\
+		"bnez %[tmp], 0b\n"					\
+		"1:\n"							\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "=&r" (ret_arg), [tmp] "=&r" (tmp_arg)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), __VA_ARGS__			\
+		: "memory");						\
+} while (0)
+
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	u##sz tmp;							\
+									\
+	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\
+									\
+	tmp = tmp op val;						\
+	return tmp;							\
+}
+
+#define __PERCPU_8_16_OP_CASE(name, sz, sfx, op)			\
+static __always_inline unsigned long					\
+__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
+{									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		u##sz tmp;						\
+									\
+		__PERCPU_AMO("amo" #name #sfx, "zabha",			\
+			     tmp, pcp, (u##sz)val);			\
+									\
+		tmp = tmp op val;					\
+		return tmp;						\
+	}								\
+									\
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 val_trunc = val & field_mask;				\
+	u32 field, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[tmp], 0(%[addr])\n"			\
+		"and %[ret], %[tmp], %[mask]\n"				\
+		"srl %[ret], %[ret], %[shift]\n"			\
+		#name " %[ret], %[ret], %[val]\n"			\
+		"and %[ret], %[ret], %[field_mask]\n"			\
+		"sll %[ret], %[ret], %[shift]\n"			\
+		"and %[tmp], %[tmp], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[ret]\n",				\
+		field, tmp, pcp32,					\
+		[mask] "r" (mask), [shift] "r" (shift),			\
+		[val] "r" (val_trunc), [field_mask] "r" (field_mask),	\
+		[inv_mask] "r" (~mask));				\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, val)						\
+({									\
+	(void)op(&(pcp), (__force unsigned long)(val));			\
+})
+
+#define _pcp_wrap_return(op, pcp, args...)				\
+({									\
+	__auto_type __pcp_ptr = &(pcp);					\
+									\
+	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
+})
+
+#undef __PERCPU_AMO
+#undef __PERCPU_AMO_OP_CASE
+#undef __PCPU_AMO_OPTION
+#undef __PERCPU_8_16_OP_CASE
+#undef __PCPU_8_16_LRSC_CONTEXT
+#undef __PCPU_OP_CONTEXT
+#undef __PERCPU_8_16_LRSC
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5

