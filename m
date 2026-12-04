Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374902;
	b=0409GIdUYAnp2srVD1kYFhMec9yGnXeiear0khgGQdk68Z0ELomX1ikjR3V90MQrULom
	 fbAv17AbKOb5sga1EvyauOKK1FRBIm4XIk+MbLDO+z5X/W/HURKma456YsMytX4QU6qIe
	 7SBtKGPjyEh9n5DaKa/GMQJN3ExPr8g9mShPh6Mx4xKn4EuxOP9COIRYhdSYee3ICpc9Q
	 8CB0d44/9u521qRiiexjrjA2X6DbvdE5Uv86pCEOmL7zCSJppcYrAQbSPPA32zeIDe/ML
	 revf243Htf4QnqtGtbZmITg+EPeWsgnL86+wY+IsNCbPUFNTH+vvPOz4T+MOpqNe5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
	b=dAxXARJOWflzkFiB/LKLQrmtH66RQzjHZXQ6ogyR0stM/DUUkq38472A8zvdbQw4bs2T
	 HAY4OI/YWC5idx0MQbQcmbdp/BopUhM8p074c9x51LjdJ05b2iLcgGCVjRWJKxH5k0ePu
	 8yaMRp6qB6VD1x9IcNtRJOiOfRo4ttDbpmkIeisdRSUMe0uMelcClaYnIJDUJW9xuf1aD
	 AAuNqA/bnfFEAhRqVq6Hou+cM/ago1Xob1Fw6Ugycs8JBROunaLDzJURQHjNwRTeJJ+VI
	 l271B1xmGNIq8HXlgkUufo1jKv07K1eiIkRRAMpOsk1vTbx1P091TuHMtYFACdaLFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NUte+4xI;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8C8606A32D
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NUte+4xI
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so491082a91.1
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 01:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374901; x=1796979701; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=NUte+4xIuNy3uOPZ9W6axNr46mVzoQ+T5LWNNO71YupZlSH0175NlXOp2B8wjH8sN3
         LqOV1EaI0dr+XEJp1Qk8Z6kXiTwUCGYb8hyt9j4ix2n9ovI90jY8e8NK8g2MlYle5mPA
         EGhAFZWeQ0+r0Wuc07BTTjPlgTx53nMtSGzKGsbqvClrX6ukENqQ221rpTiNIvi1e7sC
         dbfSgv2jUKidhdCZlOs8GOW7Nql9iO7tHphlE0VZq2wOjJk9dS1mvnTAICTvDNg4ErGi
         cyylls87IZKejlR2p608IME9ULfzirLpOreGaKiRrabcYMRf85uigqPkFMtP+lgeBCJ0
         7ZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374901; x=1796979701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bB2yNYc3jNAvu/+j3C3eO6i4GKmXt7bVp+ROcxAV+Lo=;
        b=aUNzT2GyOXWBdkUQP1xU3elfxrINRvcA7ZHFzABpy5gRibYtw4XaadV4eQBfonSJtu
         5aXukn/ETRgXB8Bd1fgeWPmtNrP7FlRE5z1XqK9ZvbvO0E4br7XRzCvIYfmSxi4nwtOB
         RpPnOkqVa5PIlYDM0M7IpkxAV/t8+qfDDJYTDdePzyMbiVf5KEkaAMNzXRIrDEK06CTD
         b3GkApqH6nww2CSB2c0AT34W1L8pOlOemVIqri3KZfemZSVmaLIxlNP8Wji6C7eIvMzV
         /5pmSp9dBBTGWscugx51nwSndWtkKOBpgcruvUrtBGj5WyvClIXQHMTWcYixBFLTdtiP
         YE9g==
X-Forwarded-Encrypted: i=1; AL+hErGWElMTjma7/jyZClD40+0uxuTT0/Dox3eaOF6PDr6fXwvunBn7oQk+7tSStf7ndRRtyllB@lists.linux.dev
X-Gm-Message-State: APuU4Z/Bee2X9PZ3PZlobnB644eizv2ZtAC3pZmWopnvG2WH99ldRGBq
	BvcF4pJlcCZbOaQvQk5OhW0DwDXzXbnG8gEPTEood7XOccWWozmprOHXT692u7CJS5w=
X-Gm-Gg: AZFdTZelFG7LP3Bf/f+qU6kBR0qczwAmLFkUcT+AKss2BiunOsAAtwtlmQz0Ev6Ecwq
	zs05h8cobCqVAXImArAMquR4wLRTezFOT6YiqiDPr9DfOA8yUZtzn1Zgojn5CUKZCg80TK27U/9
	bA1kc3rSTgcr5oDyjVPVAB6upioD9fGQ+ctUyaKXw7bsF/nnl3itaVPydYckI7LO6FuxiGC2E3n
	q6n29/0EcMd9UHHVgP57v+tEzFAP15HhDjwLXvFAN+fBDI7MUrmSYqlqeSApa2SO7ediOXaCj5V
	IpvdAkuNVvjCMOINs/zfuGvefIltcYzoRhdRjlZx/vsKQ74xboZ1DbPIB4wzOZDg9L2ZfCHHwHP
	/ZH29figkShT4zUB5nvLIZFXqLiSzFQH7BdryLCGQtpUESBLt5M4y2pFR2ELsnnEtP0w1Ulft/x
	0zW+o1LnT3URl6foVtMeHdR/h08T0+q3ec5QYqBKHAwt6u9/jr+uBRsJqT/vua89uPC4L5G8KJ9
	bh7LJQW+j1XpX3Okha8buIeIbFiZux+p/VyetxmttS9iNYd8c1zw5GlcfItkwV+CaLvj/8N8vha
	dydlQglpXGDTrw0r84uzWw2qwvMUSHjm8RVhG85xEiA9EwB5cQvV2hwKiGZMPNTl/AqW
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr1250230a91.63.1796374901041;
        Fri, 04 Dec 2026 01:01:41 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:40 -0800 (PST)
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
Subject: [PATCH v12 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Fri,  4 Dec 2026 16:58:55 +0800
Message-Id: <20261204085859.42277-8-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index f67dc601287eb..a6eb16cf2849c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -240,6 +240,63 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sfx, sz)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(.w, 32)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(.d, 64)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, rc;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[new_field]\n"			\
+		"sc.w %[rc], %[new], 0(%[addr])\n"			\
+		"bnez %[rc], 0b\n"					\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [old] "=&r" (old), [new] "=&r" (new), [rc] "=&r" (rc)	\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp32), [inv_mask] "r" (~mask),		\
+		  [new_field] "r" (new_field)				\
+		: "memory");						\
+									\
+	return (old & mask) >> shift;					\
+}
+
+__PERCPU_8_16_XCHG_CASE(8, .b)
+__PERCPU_8_16_XCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -292,12 +349,25 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef PERCPU_8_16_GET_SHIFT
 #undef PERCPU_8_16_GET_MASK
 #undef PERCPU_8_16_GET_PCP32
-- 
2.39.5

