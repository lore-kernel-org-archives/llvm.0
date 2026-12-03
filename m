Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306240;
	b=kjc4L6poOGOS5AAAI04+6WrkLVjZKHOgRUbguiTQAyfBNtaWVKwCia0hCkVTVCjJir0h
	 cQaQENOCPKUPDhmPj0zuKZnecxLhjM44MWz6YZAys/pZdSdnngx9tuWr4lG6N+F4DARxB
	 EJ837IYgDKC1O2Sb6InyiESkQYhmzeJCDeTV7GMqHwq1Yt4M1HHjdpbSF4nU4TaYuxM44
	 rh8S/MkPamDIbgYntBNbD6R3bsfgMfhlW/goMBSMIb3H7A0xljpNGtmjXRoYY4aUZw3sU
	 +4RCPkUxnkLJPpiRBxJi8BcoLQ2tbfCg3XLjVzZtvKogHw3lGqGkdx/FRSwMEh+U/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
	b=yneG+wloJe+B8OLQPIPJB8pRS5o69l+EiRR7SHXWZT86/jfnJ1KL4/aIjHx+f6dPvoLd
	 rPLl0EoOksczJ7AXAMH4MDXbPG+jXfVIrqzDgukH3Nisez3MepRv7pN63l1ml+1ghkw1V
	 bVo5DgUh7Jw7YBFxy4H9u+6f/Jze1d8ovHrb6B8b6Hof1kkx7cIzLwsYyCr63DYQzaDiz
	 I6aWln4QsNPf2ldg4RwJ8kriKa/KiuEQ/v+UPp8hrE0NSj+tmx2EZdmTr3NQuNJaHb2kj
	 4Z3e7IvqPNx9MtS422+gvBvP4a1/LDgOCqSKN+eTkcmG2PkNPNZzzLXRgAwjWNUg/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QAjgUAoB;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D80E606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D80E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QAjgUAoB
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso9948162b3a.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306239; x=1796911039; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
        b=QAjgUAoBXDI8uDIQkO+i+3553xxG3iulp9G7O5Bt0fgMNYg/CCKfgfmIUPmwB0Nh3S
         E1hcE9rqnjZpTU2j66SgbEYXDYln8Cn+14u4aADJJZvigsX2JsMOkVIk/nh9x+2geReW
         IVujlYS0FW/M77R1qgniF7mkXUfUfoIayaVzeZ5pchCUvpIiPt+b72wFXWdligijlidZ
         Glm7Eip5+0gvnOfaNUoH6NNa7jVctQBOQo2TWbPWAa/8zDwYohPvwEDSctWpKdd+8d+4
         HdxXB33CsvrBGgbwGoI66W+d0lr7/3iYnaZbbC9ldfPW3r6h7pPSSwpW8Rdk9gqoRcS6
         eTrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306239; x=1796911039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y1d3gm6Zuv1bbspuT4kRbqCRVZRPu1Fr2O7ho44l8SE=;
        b=2IUyBh3cd8/mi8YYxNbNYVOnNlxsaYERiBAE9EcsQuWeRkZXRHWx98aXKYsRlBdcZK
         TC2VjZXYiJGE5XOu3kC5hIohFQ2Wu9m94nO+MnfafTxwr+7xs53of0JrYXwUc2gwDryd
         oF9OVlNem0ploXqGAwooJbF90qDSzYFaVAGxLU0YH3+M2WyMIUnvsATQGCijIidG2VBW
         ky3z1vv6wyZRrS68Mo5NmSgfaB1TU7B/2YgSYFBmjT2K5TJW5mmotSrwDBRD/iP/xc8p
         sX/9m1wYWvKbEI4VJhSXnhImmu+lho4D5bR4hEH8/IC4xQuyUFAkFzmLdLmpimGn/u7L
         ptGw==
X-Forwarded-Encrypted: i=1; AL+hErGkXYMyB65+1J2JqMLUcK0M722I9yQxU6XZYOZiIr4CYOC+T4LVhsSpus2uexDF6EGudqGu@lists.linux.dev
X-Gm-Message-State: APuU4Z+QDpofo2x5btNILip8ei3d8TNKPzmI7qEVLtmhHU1doH13rGbU
	KXCOnO+q2w6P22/HjyguzgvK7OdYmgx01GWUW/rk8a7TAbazlIurbiaM/xK+00GJMAE=
X-Gm-Gg: AZFdTZfEwlQC0VdkL/Pd586YR+ZYWFrib7k7ha5GKcRr6IvVqK4/TDfp4JlvGnPi2i1
	aeW2EdIEvGLomzGYx0ffpCX4+wQhQNQM9MFk7Iov/MiAePK9sEzj2rDYbEpXCBUpNNYd8b4yp9m
	7CYM/Vw2JkISi5SEtQpG9qxcqe1UezTWpFL9ZP0TKgSB+126Agw841bYAdrNLxYTnXQC29TZvbx
	sc2eLghJUnPR0tlGhPprxnChb2gYc9IuynR/Cu7G0txnN8qyyC8FeQTtaEIdVRCxLjewxkJlQhm
	PwFVgUfjrVxo5V2zyZt+4OIU+bPLgTNKlS+jN/ZBe04C/brn+s8uqwNiv7mBIcEegFMWi8hsHNy
	xusCn6tK6EmdqFL9ozr2qFXdGL4sEPZH2XGYAI/Vprtgfh4P8bmNjEULnsr2EaycTLKf+JadpK4
	9XWBcxpcgdlkpfXTF+RLFltlhJkztn9reUwm/aSy2UNhsIsFcc6D6qZUjfc6j7hZC/TtC0Cdn7i
	lSGdh5/DcwF9RN5vJwtmq6aPDAslqKx7FBp7Wy0QeOy52M5WTiDgzBTvIg1v1/VsXvoyFbKXg4k
	K7+8cqo59qKCs797RpLySLoPeRKxc0PN6LFcbzFzDdHy0R022JeLnXUBXGWGxcV5x7Vl
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr46707836b3a.51.1796306239144;
        Thu, 03 Dec 2026 05:57:19 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:18 -0800 (PST)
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
Subject: [PATCH v11 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Thu,  3 Dec 2026 21:53:25 +0800
Message-Id: <20261203135328.32990-8-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 69 +++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 939a0fef7246c..ca0b78b3e3397 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -238,6 +238,62 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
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
+	__PCPU_OP_CONTEXT();						\
+	const u32 field_mask = PERCPU_8_16_GET_MASK(sz);		\
+	const unsigned long shift = PERCPU_8_16_GET_SHIFT(pcp);		\
+	const u32 mask = field_mask << shift;				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	void __percpu *pcp32 = PERCPU_8_16_GET_PCP32(pcp);		\
+	u32 old, new, rc;						\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		"0: lr.w %[old], 0(%[addr])\n"				\
+		"and %[new], %[old], %[inv_mask]\n"			\
+		"or %[new], %[new], %[new_field]\n"			\
+		"sc.w %[rc], %[new], 0(%[addr])\n"			\
+		"bnez %[rc], 0b\n"					\
+		__PCPU_GPRS_END("%[gprs]")				\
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
@@ -290,12 +346,25 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (unsigned long)(val))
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
