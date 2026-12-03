Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306170;
	b=Eh6wHC5flKv5ETMO8UIhiQCoLWb1dyEWWRQfAoDsTQ+VSKM1uvHQdcm6R3slJXP+DNZZ
	 SSTGKZx4DhyAd6QOn9UnowFCW9L00ZxbcE2cf4KPi6Zl9AxJ/0TXCXGPEX3lXgI+/EVea
	 eFLKRD3vSpI9o+q9zVnTwWDhDsPSF8cZfTC0eH2/Z6Sr5UqOdPc310GRXbYSTaz426Iuc
	 jpB/muoqZSQ5hLEgaYYT8AIztYV57us8uM9pa2nw8iy96O6DrONpTF3rB06x+z/LDv9xr
	 phl7rqYqEOVr+aLRp53zmQnkopTV3fRJYkthXkaV4dshSqk8RQshdybjSBWfmfQ2gNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
	b=b7/g/AzwJ+d6kA7sP1D/CKh8R2rfcxY/e74Wpj4wb7DmA+IXrBUkiIno8gabyLhVMOlz
	 cnCEqL36d76YopIPeRGcqbci4q0hw/tETWNez+OEUF2IEkhdl8TVSbQazj2/1wGrP22C9
	 0o/TRPZWXRGrl0KVTYjB7t7uBs0q4BhJXYJDiMdPVrOMHQ64ZZMbEi+rxMCmJFLjvZRjj
	 4uCtwE+MUSFNGZip2/Rn09wptMTo2UJFO6HZFAmJGWQ2UaZes3JJLYL2HeuXA0LLB1OnV
	 wu6DZy+YvMjkDcQjgpgioGYsVflXnJtactBgXU8zjPKL6dLnKbZdFb6CoD2XFHhUrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IDQkZxJd;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EBC606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EBC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IDQkZxJd
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a07078200fso7613225b3a.2
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306170; x=1796910970; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=IDQkZxJd/237TgiECWthwQlY4KyXPa1JtEy1yQbtlXMPrczfkvU5pQTEkibZo0w4We
         UFJ7c7vmzaX+QR1l34keBuAnz1wV2r04Tx3gMsUVoq/V5p5RpNxi3YPq3XmpQ4AxD85a
         hT0GjMUCJSYFEky74QUaLN/S2/zArSee+OVxKqOlb2JBjGY5jcRy3O91zEtsFzujOe+r
         J/WEDBPYQcWW44jAXbXZiIAAVUhqhcezKNoQNGdLmUOCoW4C1EgNzM9mRbmZqMyLzVYv
         os670SNsZ9MESFJ3vwJBLrmrb3/isB8YKug2kPJlF44yHowjBO3cfurQib8O6qJgG4lr
         gYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306170; x=1796910970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P8gjs213wPm9AsAsan+ImixfWsy99jSbMi2Kexkg7uU=;
        b=KeqO3HSz8JTrjgx8nUxMFoiMKLAeKfYvNT/IVgINUFSl9VxoCLecUZjwYQkT6e/1p0
         +1fHONDPDHNOjeV2GKSQPxRuAZfoPDTVnhbJBl4zsie6yJtzvKq5vCUSyY7LVsk89KiT
         xn7u6PJReycZzqozLA14JMPL2wWW0eGZT+d7l5zEystr5iCMgztudyzcdGoVbDL1JnmV
         5ck2cXo0yTlwMrmfp4bEs+dEQzf7+3CbHpezDenCpUTvhYWZIWiKHlhO0qBQJOAJwARY
         RL8PKhwc2UIfkDn6l4NAvYE2HCJgnNCJ21+bi6t5hitCuvTWNfWsSgN0xzFICnR6tA44
         MQ4g==
X-Forwarded-Encrypted: i=1; AL+hErFvreXQ/sFyoF9/j3Y9QhmabWrqxcVYtWpBgga55BQkpiOmvya7Tl8D3Krvm0gDI2mMMYhC@lists.linux.dev
X-Gm-Message-State: APuU4Z+H67g6mgZnISrSbep0ySO8ZYNvYrg9rjiCGEz7AxnLSzUncUa1
	+cR59xR0F9X+EAgpUP+HL8QHSITm8D3wAaakPsmm5SdrlAHl8LCwxl/Lp08XJU9PJx0=
X-Gm-Gg: AZFdTZcDQm9m0j+qop4Q976bNl/bkzEp/zsKK9FKaP7/ihJApCjSEtv669Bm0PQuhFI
	hOMZLoUg49G5Sscz6hEv6eUKOeC3jZpzW+++PiFBb920iH8WaUTnWE0Xna522xdtq2a/GHH9F3Q
	D3Doc2Qlf+Df7omuk/hybcQZgmTpwZ1XpXTkGHQK4EI681tHK2k3cy1ZWK1AFe78Buo25iR+kho
	Ow+3b3AM9dXFvxQmKEKN5+8m/TLBhfccvcE9oEjv/SrOOpwphwcOnx3o+Fohmki70JxsYJZIUiG
	6gCnYB2wipmZuGjq1hhs2roRN7vG389YNXa6wQelgvbhj1ef7DOgfDA9i1c4+gw4GnxLRL4tFVw
	R/vagRA6LHGeUfYhtOll+eDUf+Q+NgXVrTiMmNDxlbLT3PN+6wEiuy0cdVtPZvXcepgolrLw+3s
	aoqGrhRPdH+HRNkF5YyXAByngV7vo6+nR0mb+xF4E09L91J/izjBPN1Kpc+htSfTWuhAcc92y+1
	LiXV3I2p3V/GoWF2TObpDecj9VuxDJPyAAuSZCak+M2fqQvk7fvlfRRa9g6226zgb0AgugckGh6
	PgD6P7KLZ5swQdPxk5De1XvPT5kLtwu46ZK4KuTdVdavg4axU2oTWmRT1YTLSHQQ+KdNaGsuSfu
	g9SSHlIWS1Uu2MA==
X-Received: by 2002:a05:6a21:9191:b0:3fb:1bfb:ff29 with SMTP id adf61e73a8af0-4014e74d624mr52106577637.69.1796306169610;
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:09 -0800 (PST)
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
Subject: [PATCH v11 03/10] riscv: add common primitives for preemptible this_cpu operations
Date: Thu,  3 Dec 2026 21:53:21 +0800
Message-Id: <20261203135328.32990-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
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
primitives for these paths to avoid separate implementations of the
same address handling and atomic instructions.

Link: https://lore.kernel.org/r/20261112120928.24145d44@pumpkin
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 131 ++++++++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 3cd60ef18815e..a5ceedc934b54 100644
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
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -55,6 +58,134 @@
 #define __PCPU_GPRS_END(gprs)						\
 	"sh zero, " gprs "\n"
 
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
+		__PCPU_GPRS_END("%[gprs]")				\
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
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 val_trunc = val & field_mask;				\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, field;						\
+									\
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
+		__PCPU_GPRS_END("%[gprs]")				\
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
+	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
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
 #include <asm-generic/percpu.h>
 
 #endif /* __ASM_PERCPU_H */
