Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611191;
	b=M4wemDjCur0NRJwPAb1nuN8q2Y5rGq/OH//5daxAn71hnJ8rwRujtTUwPx33zts6X5kn
	 KiV5Y0mVVtzpv7/ZUILddvQpQeC+Qm27rr3G+wOdgK/gcjCc15ARuVGKG0dLeHu3jyvej
	 hMNGrBpHuCDgnXie4X94VkJoDWgLof9k2UEavxNzMxnus4Zrqr+PWnDhuvmdmYOCMWkEU
	 wbne3v7PhwMG9RCIWsNdGsU+aKdLrRfqNwlQoU9cjwcTzbBRf5G41HImELvCtWdtJ8WG3
	 5viC5Sl9ra6Cxxv7Dc1LoBLVlrBEJRo7Rqko3abEjepC7VitazpZwIItTQTPPGpfEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
	b=nHNCMIx/+HW+shCTFq1VYhKEXZPmtVtH2qydX34XBUgloa4sYLPvScnnQK5ahfqX6001
	 bUjvTIZeSMig/wmynB5gxEgE7c05+KYtZvzPMTVdEjLNuJE9W2SLUd0bzvmyBnpiKH/ZK
	 6YsFhl563mcYw08DLG7lkg/ozXnpgfsyXHGWuFZRb5E5cr470Ih2JrPjEV5rcUGgxCX53
	 kSDYoe0z/BgRPDxmsvCDF9g4wVugC+vA2zMSa5ZL7AYPsNNbDxtsspCLT9+vBGI7LBvtk
	 fOusDcYqQH5gHjud+wdyYvK/Mq+/2ko0MUaadgIoKOQLAi+Qfg+U1Iau/U525imyQSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jIU8ZQA2;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05650606A321
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05650606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jIU8ZQA2
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso3567001eec.0
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611190; x=1797215990; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=jIU8ZQA2paPvxd1/rOvsBFP9EMQTObq92U9P8nSJc3d2duBoZcc/wv5NIXcc6jpPXy
         8o6BrYGBwzsKJ4R0I0pmlOz1KPowKLpI9Rojwx2fZ/dpAx4l1XW7dmhVelhvELZ2jFN1
         XYoouQWzX2O3xgdoOMXisqPm6eXfygnNa2vvduNT+cV83Ngh40bZmv/NzT9yb/xy3B62
         fLlXG3UZguBhc6mibOoo49Wk1fsNpL+QyCxQBiWXd4UZNVr640ZDGHS+HU7e31W54rEj
         bKClm8pLWyCZo6sbSg9/BoBy46CBslHMxrHvYC/ILcM881BVxlMURZCmiCRFvaAj4Q8Q
         U3og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611190; x=1797215990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5EPcrZvD/RztE5SSz/DfZgwZ/LTtxqZ5NrXLgvdPmXs=;
        b=S9aYZC9w61zTtIBdMgo9ujoYk86fE0gWmm55Msqne7wPhg9NL9gKh2/hCPSXWb4yVE
         M5pehTNCMuoo6Y+veB6tXvoQbXY/bs5t3IEPL8pUiF/jDOUQwpVVm+SoGWG0hY4s/I3z
         xa3pKHbQlMZpKiLFio2hay2cVmAZ7YZ+XD89KWRobXFHbPJgXbXdqShu3u2DMqQm3vIT
         rqHafiSQjFMVa70wKnUW8Qtk4G7MX99EZrQyeoEtU5dbNTcTCnGOMe0gG2/7QhfRQ7fv
         ZWwLgKufnu0v+p9Si8P2g0fBoPb2E65x/qbHE3uxqsGrRWaWdIS5KEqV0jtG29B6vpWr
         3TsQ==
X-Forwarded-Encrypted: i=1; AL+hErF9jiVso31t9K1PyNfl0waGbkm4IZ8lOot2CEQvgU1kOzN+bfbbBr+Co+qhsHPX4VeWxPBY@lists.linux.dev
X-Gm-Message-State: AB4q+uGHfkiMcrrRor1I2tWJZtHuaftWLeSMiFiPydIHpL4JDzTs97p7
	VVWhwHREjYiOHQG+L7YvIb7wRXjhHqwvK6Qr1VjKc2oJUxMD8ykkzxw0m+HG68yyWYM=
X-Gm-Gg: AZFdTZdHSvl8wv+JngPSfCdUzV9DtF5dQh+PKQofONAMtdiSRKvFVvFqlKdEEpr1TOJ
	F/hY3rF1zZpCLIfRmQRtQwrwBdWqQa3mTuUWSvLS/Fzw/SJakibexz/eTQzJd5p7/OriK2IqrdV
	6iHjLbfNUZ8hNi4k2jgzsugt8g0epKBoyFynm4jsKAZ7qEID0d/GKDOeuC5T3JLo9ebwjbow1Uc
	NkuAaJ2RgL432Aady75s+LHoo66SsY4fwoeh+RbCmBymq1z6cdP727B1MIVi9pFup5KExq/Eycs
	naRRuwkNENBebteL1CvKEOhUk1gcHJxD9WIjAsapT2UYYs8xfZ9Cs6vJHfRg0A3SMOYuGmlvFqA
	qDQxw0GpBVp4UyI8JFWHZcvfY4Uzjz75hPTfqNle3C9fJB/W6Atxog0KQfImhksa+Apk1GI7GPQ
	Kz17+bQANtwnQzVWEDSRhGH8xaaOTa8dkOV55Xdi9MtsgtrHGwaQF5y36DAIcDAT1lIUwmHuHYK
	kHrUX34JxpV4dEdGXUhj1ZPaF0W44G0uIW707e2km/SvrM8dB7HaHM5ZjJZcG8Wv7T94aFjCNz9
	FzU373clmf/UGXeBq//NiBHbuM1cCmawv2bLMg9kkr3sLqVq9tKBHwUlaHz4s3cBwQK/Aw==
X-Received: by 2002:a05:693c:88c4:10b0:389:9f1e:2354 with SMTP id 5a478bee46e88-3899f1e4bdfmr1352254eec.34.1796611190011;
        Sun, 06 Dec 2026 18:39:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:49 -0800 (PST)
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
Subject: [PATCH v13 08/10] riscv: implement preemptible this_cpu cmpxchg operations
Date: Mon,  7 Dec 2026 10:35:51 +0800
Message-Id: <20261207023553.4591-9-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to compare-and-exchange
operations so they do not require local interrupt masking. Use AMOCAS
where available and LR/SC otherwise, keeping the API usable without
optional Zacas support.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 126 ++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 18dcf921814cf..fc8b0c69e13f4 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -9,6 +9,7 @@
 #include <linux/thread_info.h>
 
 #include <asm/asm.h>
+#include <asm/cmpxchg.h>
 #include <asm/cpufeature-macros.h>
 #include <asm/current.h>
 #include <asm/gpr-num.h>
@@ -289,6 +290,113 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas\n"			\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		const long cmp = (long)(s##sz)(u##sz)old;		\
+		unsigned long rc;					\
+									\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			"0: lr" #sfx " %[ret], 0(%[addr])\n"		\
+			"bne %[ret], %[old], 1f\n"			\
+			"sc" #sfx " %[rc], %[new], 0(%[addr])\n"	\
+			"bnez %[rc], 0b\n"				\
+			"1:\n"						\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "=&r" (ret), [rc] "=&r" (rc)		\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [old] "r" (cmp),		\
+			  [new] "r" ((u##sz)new)			\
+			: "memory");					\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_CMPXCHG_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_CMPXCHG_CASE(64, .d)
+#endif
+
+/*
+ * Use XLEN-wide masks to clear the upper bits of an RV64 sign-extended
+ * LR.W result before comparing a high byte or halfword.
+ */
+#define __PERCPU_8_16_CMPXCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
+			   unsigned long new)				\
+{									\
+	u##sz ret = (u##sz)old;						\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
+	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
+		__PCPU_OP_CONTEXT();					\
+									\
+		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
+			".option push\n"				\
+			".option arch, +zacas, +zabha\n"		\
+			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
+			".option pop\n"					\
+			__PCPU_GPRS_END(gprs)				\
+			: [gprs] "=m" (__ti->pcpu_gprs),		\
+			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
+			  [ret] "+&r" (ret)				\
+			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
+			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
+			: "memory");					\
+	} else {							\
+		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
+		const unsigned long old_field =				\
+			(old & field_mask) << shift;			\
+		const unsigned long new_field =				\
+			(new & field_mask) << shift;			\
+		unsigned long ret32, tmp;				\
+									\
+		__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"		\
+			"and %[tmp], %[ret], %[mask]\n"			\
+			"bne %[tmp], %[old], 1f\n"			\
+			"and %[tmp], %[ret], %[inv_mask]\n"		\
+			"or %[tmp], %[tmp], %[new]\n",			\
+			ret32, tmp, pcp32,				\
+			[mask] "r" (mask), [old] "r" (old_field),	\
+			[new] "r" (new_field), [inv_mask] "r" (~mask));	\
+									\
+		ret = (ret32 & mask) >> shift;				\
+	}								\
+									\
+	return ret;							\
+}
+
+__PERCPU_8_16_CMPXCHG_CASE(8, .b)
+__PERCPU_8_16_CMPXCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -352,6 +460,22 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_cmpxchg_1(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_8, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_2(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_16, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg_4(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_32, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#ifdef CONFIG_64BIT
+#define this_cpu_cmpxchg_8(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg_case_64, pcp,			\
+			 (__force unsigned long)(o), (__force unsigned long)(n))
+#define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
@@ -359,6 +483,8 @@ __PERCPU_8_16_XCHG_CASE(16, .h)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_CMPXCHG_CASE
+#undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5

