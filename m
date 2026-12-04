Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374835;
	b=Iqa8FDor1Oa92KmNBUQfkgZIjgC2wBAfek9D363RiLa48olE5+Uku1sfXTDXX6cSVvwT
	 UXAamAz3Jev8H/WF8leeV1m9BPtXbVn2VF8Fm6EQtvBlZKT/1TxLu0Ex2Wp70zEFZWpJ8
	 Vxzylv+Ii7ULWvGP+Ftj6LkwFkgxn177JkqnEMzoOyCHLt5/pACwCjwSrjzJqbQdXQjxO
	 hlpTYiJdwhwb0lX9eVEpFEjdNCacwzcJQSFUzendrH9eMz+3OQwYrrGOlFe9aLQ+nJn3r
	 14T6OMws247hGdSV+s3qKbEWYv28Qt82r5A4ntgf3h8CKPtgYjLLhDeUnQ7mtkDla/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
	b=TyMU7IlTIyHGc3myzZwsGB0hrhMwdORIsLphAOE0q8wgQFyFdU/uMsANJQk0bIPWR4FU
	 P9SceQCX2kQ4CVQjTKwbaYqBrSC8dHnc9Foo2+9GgKs88Lqq87V8Oo/X1lBxSNbtQGvRA
	 JeiCUHcgY4VBFnx9mVkJ04uGBDSthsbx5o2PZWafk2bDrDt6FrAuYmMfht/IrAPO1ICwG
	 nYXzfeaq8epqIKW/zsFMHHXF/7rWw3sFSZd1KYbJM7U7V0/xOZ15B1m8XFHvgYudHCmra
	 zt9S483L++JRwh8/gqwnkSiGdrkjz+vfBFx9EX+2+xLQVxRW2Z3k2ZnwlG9V/M3Mrmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Dpb3wj0T;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE5B606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Dpb3wj0T
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so403350a91.3
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 01:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374834; x=1796979634; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=Dpb3wj0T9HlTOo7OJ1Lp801N9bqSoNg4rn/8LQAl2UxBTEx3ujLuzgXEUqNpv8eMfD
         ilLUcXcspEKVqYyKSiYYfxtQOu8kMpSz09+Ab5d9W89+jYdHDzL7HSONzilpbwVZ6JkF
         pILxMQUhYvSUERJTyoipy4dcVql29ZRe/tPMJfdKP2m6+A9iQzYe+V82zUQ0ZkFbJoa8
         37V3ScNRR+8+c0zmqOA5xWrLQYTa6rVCFUXnjpz4w4LywDTF2pPOx5zdUf6RF8DUU2YI
         n+bQCQI22Rxdbz73Udy2BNLPEmxSF2Yx+y/QUs7vWjZY+fF0LyT+jdU9E4SfZzsli0KC
         hNcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374834; x=1796979634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ggTJGW3/TUj92IyeJjqfq7PkEtiN2u/kYyfMnqY6+oQ=;
        b=RLqMwwz0n3EoRK3+A0b//Q0gaqaUNbdMFlmbsbu6QjuKJgT09dD0y4EMt5hUtbZuZo
         3Rjswswkee3/80Ivkec4VqlnfQCNlpN86e/J7vqYn8wsZoZ2LYSO1Zw+orOHP876b9tT
         ZGx8UYUh9Crxeoym67/5My3NT7U/xP8DjLEXoFMAHln2evFo+Xo/RuOwA/eA9sX6Jp+Z
         dXGAXq3iehFcM4y2roBGLx+RnsxWGlikTesMIi81GZlRwD+rpJ6523loNvE0Ot1n1bPv
         Hc/kJOpGpNnr76Zz/ErIsWN9s4qAS8xoIZ68p3nTs57uaVjqOs05X4NfMUS+6uE4ShTk
         HGrw==
X-Forwarded-Encrypted: i=1; AL+hErEAyzGl2II7dLNriZZiLsJJ59HGP+LjldmO8HjJ8ePjVEp0jOPRdZQYZJBJ2/RtpLsEtjZM@lists.linux.dev
X-Gm-Message-State: APuU4Z9SMMAOVcSd6ldu5PL7z4kAIuUOhs+L3oKBx06f752nIKoYcVfH
	Yq2ELwaHMYmP0s7tOq6glf1LAH9JJaLiHFN8GAhiceMGkDgH+Ec08OIa/BC/TLXHikE=
X-Gm-Gg: AZFdTZeTkIIDf2wFGhWE0KtaOLxu/utmEsaF4G++NHT285GI/xXBb4EBhdd4gy55QJp
	I0r/8hOAxjLc4YKiQTMraik99MI/ylTLGWuNZhZBgL6wOcw7kSR3Tm8Ss6frHnKlS4C1p4Sbj6F
	AVxMMTuvuxizE59eU9xOoZtluv5FdkYcaK6fKvqMlSjv/Dewn5trXYUAsuBIJyd6z9ke7zLZ1Sm
	aj/JVl1dUTuSicbrh5198NuaapOC5f4ysegxhwN8N7IrZAM4OBX4Lej5L+jaLHE1pixt6YKx9qr
	YbdTtTvwGM4x2HiYEhgYI5ciaSXfPoriquidl/2R1viDFyY2HQa1rwiqllTJ9ENgBhurOZa8qmv
	ew5iM/Le1ZzvL3fRVSZUme0qZDZ5vdjAYzcYUT5fvQt377tzs1lGMQ/NNijnD6elVTEDaH5xUwU
	+5RxBs34eN6lWHP2w8N/OF1S5kftf3qIskHwbKy9yFmQDNJxAYYMlN6LJVAQWmVBMUGiwFNMZV/
	Du/fTYFisRdHaY04AnpMcuyqzbYZaF3aJwDH9gMNJX/6oJM77L2SraLw4qNkwN+KfoXtogC8G/C
	KkeoDwBBpXZEHMci+1BDFAU89Dpx9lH+uacW+bdrCB9hNcEs89vHXDlwYMpCsXAJuCg=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr1240358a91.15.1796374834168;
        Fri, 04 Dec 2026 01:00:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:33 -0800 (PST)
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
Subject: [PATCH v12 03/10] riscv: add common helpers for preemptible this_cpu operations
Date: Fri,  4 Dec 2026 16:58:51 +0800
Message-Id: <20261204085859.42277-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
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
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 4d88c6830a7e5..6fc4cfd6b679e 100644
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
@@ -57,6 +60,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, %[" __stringify(gprs) "]\n"
 
+#define __PCPU_OP_CONTEXT()						\
+	struct thread_info *__ti = (struct thread_info *)current;	\
+	unsigned long __off, __addr
+
+#define PERCPU_8_16_GET_SHIFT(pcp)					\
+	(((__force unsigned long)(pcp) & 0x3) * BITS_PER_BYTE)
+#define PERCPU_8_16_GET_MASK(sz)	GENMASK((sz) - 1, 0)
+#define PERCPU_8_16_GET_PCP32(pcp)					\
+	((void __percpu *)((__force unsigned long)(pcp) & ~0x3UL))
+
+#ifdef CONFIG_AS_HAS_OPTION_ARCH
+#define __PCPU_AMO_OPTION(isa)					\
+	".option push\n"					\
+	".option arch, +" isa "\n"
+#define __PCPU_AMO_OPTION_END					\
+	".option pop\n"
+#else
+#define __PCPU_AMO_OPTION(isa)
+#define __PCPU_AMO_OPTION_END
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
+		__PCPU_AMO_OPTION(isa)					\
+		insn " %[ret], %[val], 0(%[addr])\n"			\
+		__PCPU_AMO_OPTION_END				\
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
+/* Generate RMW helpers returning the new value; void interfaces discard it. */
+#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
+static __always_inline unsigned long					\
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+__percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[field], %[old], %[mask]\n"			\
+		"srl %[field], %[field], %[shift]\n"			\
+		#name " %[field], %[field], %[val]\n"			\
+		"and %[field], %[field], %[field_mask]\n"		\
+		"sll %[field], %[field], %[shift]\n"			\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[field]\n"				\
+		"sc.w %[new], %[new], 0(%[addr])\n"			\
+		"bnez %[new], 0b\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new),			\
+		  [field] "=&r" (field)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [mask] "r" (mask),			\
+		  [shift] "r" (shift), [val] "r" (val_trunc),		\
+		  [field_mask] "r" (field_mask),			\
+		  [inv_mask] "r" (~mask)				\
+		: "memory");						\
+									\
+	return (u##sz)(field >> shift);					\
+}
+
+#define _pcp_wrap(op, pcp, ...)						\
+({									\
+	(void)op(&(pcp), __VA_ARGS__);					\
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
+#undef __PCPU_AMO_OPTION_END
+#undef __PERCPU_8_16_OP_CASE
+#undef PERCPU_8_16_GET_SHIFT
+#undef PERCPU_8_16_GET_MASK
+#undef PERCPU_8_16_GET_PCP32
+#undef __PCPU_OP_CONTEXT
+
 #endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
-- 
2.39.5

