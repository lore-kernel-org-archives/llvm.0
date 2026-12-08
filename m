Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701838;
	b=4o9rNZmklGWzwCSBVsQqk25ZaxgQ0ayn2laTxw4MUTaIBg+8vuX3KHakrxdSVtSqrjlK
	 iHSjABBU66CP27O40Mfa2ElbjCH/iDzUugi8GDmTMI8kt0RveZGRKD2halA5nND4I/P8L
	 rWGImSgnGrt5ktQ5eaONM9NshrB1TbOxcw7y2iGJeDmptwDodQPN8eMDNUgKZQXZql0O5
	 ndnw55D3fZ2Xtp7V3D6te7EQcgCuOMDVOz8A3DViMuu32Mat35T11/XcRf19Rp9KT5gHO
	 kwbEVTtL4Ao6OqVY7GsgAw/9gDfkXIsNVQJB3oachdf5a7QI44f9pz8iBqfVaVAdX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
	b=nLrS0L0UDxWNeQYue6b/6myYB4IPIYKa+1HCPGfxZieTX6qpGDRImxUqRh4ZplSg/3ne
	 8Yu4s6Gy2zpKCVWIHj7gjuzBXGbJgcXGpZmw3N6K7JUv9Ep2IN3nnA8CKQQduC/rf2N67
	 nC5b8tg29nuPDaRJqMc7MPB5esu7Ion3YKbYmEjoRAIQd/3RFA3FNQgnD469UKusuQYkR
	 uzxwx2GosJzzNJVOIRhw2GUVlj+GPE0XZL8N0el9ixBnSUxnh5hDXsnplzEi73oVOEujg
	 KAEKQgXtq/IdufGG2jpHl9O/92IptURYHS7lTqLHcXeYZUVRHpAutOBQvSLL2PSqUog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dCmPhhxM;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE3D606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 03:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dCmPhhxM
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1578133b3a.0
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 19:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701838; x=1797306638; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=dCmPhhxMts7BOmVY3brGxuW9ug6pcmBTdF+2yLg/D6+o54BPVmSFeFV/0Xko0JH1WU
         Ev1TQMAAcPv/Pitq5wQi3UxGIXff7dfarvoaOkIRRFsbdTTLdpG6k9A1ZeEUuImvwyS/
         wr/xRDSk9Tjb71hhuYt6uXbEWcUDPo4oa2lUZoDlWd6vYc+vV99CkT/h3Wmo8GH0OUAk
         kvZ2JbyxVgj3vWjpw1N1E+bZ7kjm/5y67IfxC78nmUw1ueE9ehXjmTuMqL4YVs4Qx9cr
         QDe57GF01O6ALSKYsuol/CZA2XGl7d9Pw1nLPTeBJJo012KR0xvq4crIFJ7ViEMnpAt9
         +yYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701838; x=1797306638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YXxrfdsKWWlHQLiXccyRlH21PEk6yMnLSp7D/mVdSc4=;
        b=LTTke6fMkhIBHhvlJW5ik/Rftl3uldd7BToEERXqviDcacCpwT6Jkchuga7hhilWMj
         gdrfTKsW9FH1ZzvbZwVXv2B9th3cIoTnnF8IGrfDyg8c4eruJlgNPFgMxLdDaFEGL2MC
         0o1UFVoi0Viu/tvImZP9J2qtaWrcAn48w1yrtX2KtqPfnsqZnyMAb0ZYu4tEJeb1QW1M
         AxigGlcXcBCv8ktboaUBDmajIW+7/epx+2EdI83OfKd+emCDIjqD0mTcl7zSKifAbVNY
         9A6kG/zY1Hfk+VBauMmYjBgyWasOGPezonFfTXc1GOCRhE8B2b9yKdbP+GFXtAGc750c
         UOqA==
X-Forwarded-Encrypted: i=1; AL+hErGgJw9Ksya/TIiAOMMTtawYOYwJjOyowz0KDeEJX31glu0CF1wQTiELx46aY/4ZxKQ+wYyI@lists.linux.dev
X-Gm-Message-State: APuU4Z8vyJ9ZlwR3wDq8QARvWESEDipBu7HSTz55+wp9UrJIdHVY+RjX
	BKAtARIu2IJJobO0VONOi21egzNzUOj2pRsCLcJDZ5aBzOHwadTjawVv8aoPEOZZgwY=
X-Gm-Gg: AZFdTZd6245d31flEz/umjJRsrEsMuAHsobcc469edqYozkI11MOAGrnSslgKKJkCU/
	x7sr5YvmRKxNAgjiW1kjpqeTCo8WXcq3vs45vpCGyEevOpRS/AeGqed5rAqkc68kpMVUNUghf9q
	/2oFh4GDRZvp9MwwaGfwhnbvthKyiSOUhryuZevc9iebA9cGjczQ0Be7Xp+fPt0LlDWXLlZWQnJ
	fZ5jjqRZQMxlWvAMSFCraYWDQlQbumcVgNxTv2AACeeoNLDEd43t7kEArMm3wbprfjtNv3pZNbH
	2nuW6sTkwMmFp8L5ePNaDiIk6MKAD01L6UWQudeJcz36+ZCbOwP6bybTS8ZTC/gNq6/YibqeE2e
	VHnfsOwH5Yl4E4SFywSFKhyHUiEvTXiq8Un3qkWjRul6u7/YR/edtEpzkM51Hl7Rm4XMF5bZrC+
	a/kSkIXJe/7YB9L3mO0gKWEuF2YfAlbcCl4wG/wd0myRYtNh0avcU7krR7Brm2xiElwdNJBsiEl
	F5pVurrw8lFfJsN4ZiCBtsh9+AyXvgnCXX2Yn6/CT0Ydc+ivII3JalpoDzeb5H2T47mzmUHdEXq
	EFaHH/u+QFsaOJKfDqbDWmkY1mxcyz7cZapECEZx6/iRQR7uk5B59QrHwyS5eZB0zm0=
X-Received: by 2002:a05:6a00:2e97:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8de2e5cdf66mr11771881b3a.51.1796701837583;
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm7043838b3a.18.2026.12.07.19.50.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 19:50:37 -0800 (PST)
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
Subject: [PATCH] riscv: clean up AMOCAS handling in this_cpu cmpxchg
Date: Tue,  8 Dec 2026 11:49:23 +0800
Message-Id: <20261208034923.62248-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-9-cuiyunhui@bytedance.com>
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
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

The native-width and subword AMOCAS paths duplicate the per-CPU address
handling and operand constraints. This is a cleanup suggested in review,
with no functional change.

Factor out the shared assembly while preserving the expected-value
input/output constraint and helper interfaces.

Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40bytedance.com?part=8
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
preemptible this_cpu cmpxchg operations".

 arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 275abdd1c5a76..1bb2d7e5d992d 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
 __PERCPU_8_16_XCHG_CASE(8, .b)
 __PERCPU_8_16_XCHG_CASE(16, .h)
 
+#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)		\
+do {									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,		\
+					pcpu_offset)			\
+		".option push\n"					\
+		".option arch, +" isa "\n"				\
+		"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"		\
+		".option pop\n"						\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [ret] "+&r" (ret_arg)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp_arg), [new] "r" (new_arg)		\
+		: "memory");						\
+} while (0)
+
 #define __PERCPU_CMPXCHG_CASE(sz, sfx)					\
 static __always_inline unsigned long					\
 __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 			   unsigned long new)				\
 {									\
-	__PCPU_OP_CONTEXT();						\
 	u##sz ret = (u##sz)old;						\
 									\
 	if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&			\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas\n"			\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);	\
 	} else {							\
+		__PCPU_OP_CONTEXT();					\
 		const long cmp = (long)(s##sz)(u##sz)old;		\
 		unsigned long rc;					\
 									\
@@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 	    IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&			\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&	\
 	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {	\
-		__PCPU_OP_CONTEXT();					\
-									\
-		asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)\
-			".option push\n"				\
-			".option arch, +zacas, +zabha\n"		\
-			"amocas" #sfx " %[ret], %[new], 0(%[addr])\n"	\
-			".option pop\n"					\
-			__PCPU_GPRS_END(gprs)				\
-			: [gprs] "=m" (__ti->pcpu_gprs),		\
-			  [off] "=&r" (__off), [addr] "=&r" (__addr),	\
-			  [ret] "+&r" (ret)				\
-			: [pcpu_offset] "m" (__ti->pcpu_offset),	\
-			  [pcp] "r" (pcp), [new] "r" ((u##sz)new)	\
-			: "memory");					\
+		__PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,		\
+				(u##sz)new);				\
 	} else {							\
 		__PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);	\
 		const unsigned long old_field =				\
@@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
 #undef __PERCPU_8_16_OP_CASE
 #undef __PERCPU_XCHG_AMO_CASE
 #undef __PERCPU_8_16_XCHG_CASE
+#undef __PERCPU_AMOCAS
 #undef __PERCPU_CMPXCHG_CASE
 #undef __PERCPU_8_16_CMPXCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT

base-commit: 3e9715c757358569d1fadd1231c04667139d0055
-- 
2.39.5

