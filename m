Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374852;
	b=It4G2vIAoak6rCS4svHFAvxt5DA21C+vXARWJ8esJGd6S6Kal51NMwqySfsLJ2njj0X3
	 EKePDLYqTFwTrtGsShBYSJo805xezGk9PeSN5gIdfI+CfWq+BGcevGIgQH/UKukvWHBBa
	 +cgH9kopXp5arq88EI/vhobMMba6DyuZWV2KA7c6E66g0ZXA3PS4q//13eyA4mN79rUcx
	 sc4vxfmI1CHiMS6WMEyeVGfWn5zF24YKmYQSS2u9c2eM/XOZVA1G7EYUUB1XuQNdj/u9J
	 cRWZSQzbpYR1az8AQqJx+8a84YRnaJojmS42y/Bex5GfVMrEGErc9gglS8E0RqSsfFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
	b=Ru23PosQdqbDO5we3as/LtFVTjlKsMuGYvTBdsP7/U/CmOrNrY8q1AmLIkF+2Sve9u4e
	 R31W53lhikbMmXKQ+qZGga8SAnhidB5t/P8u/aN8oRMOSqc3QKLVPjHJLZJyde7DgltQe
	 Oj74jXk8UIpR+nFMm21N1bsurdhTSxkqjN/ToSRjkTag13nUQtFIf2yCUCvfwEK6ppnP1
	 Xezz6u0yM+d6ZOZce7VKV2LYZjNd8Y2ZbTlRCth9FQAp6h8aqccY/qar4QmCGDU/DDtam
	 l08ocPlvkCfjGYA95yGDZNmcVapMMveb42chjW1aheYFqJYgn3eUTHufzGoHXXqcNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="c1I1/j4Z";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFCC606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFCC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=c1I1/j4Z
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso330239b3a.3
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 01:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374851; x=1796979651; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=c1I1/j4Zs16Y45AHAPVCd7sC1rHrH8vI3bDcdLvOtONs+rN6xQUb45vsGIVo11lQ7C
         sHTK0sqyWOwyfFUVJxyRWR8OTfT/5Bis2Y/Dcg+ZKjZtKY58UpyudbCl4OoEfxeD8N/C
         sY10vXQqarbe+NHIggPnuNklX/kdZyfqt2ujLuFXlnnjuQjYlcJ+EGa1X1/Hjj06n4jA
         I9e1IODySbep5ExcQkM7rhYtD/MDasP6U+maXbReAzXHtZ46TP9OhjYuno3kUr/4Qu6N
         7qaX8/HVCVCUdYrM7c601sFYjZSo7nO4aHZruaCOI9E3678WKms51OujcKPPhha9FpfV
         NW5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374851; x=1796979651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=YCmwIufs8bB8fX6OGC3iCcyOFKeUcxeKD8GWH7MKpUAr2Um2Ugo3EHcPJq13+uvO88
         Y5UiEkNK7079uvUDH+KZvAxS+UaaI7nEk3ef5AEANP6mIy0ndhxIDFRx7mbHvlTXLzha
         oaWt0Ht/J6vG1YLtVQrJ+RCazBznqMJ7f3PTRusltYOq7ccoG+gyo+zBu+ye49bvj4Cm
         MMVhUj1sWyqW5521RJTveh6GiOCBY3LZGJpJDGWhJV7wOR90a9CuJovZfTyB5ofgehH7
         1fcP2Qaw+mPrxbYKQv0m+GA9TvuR1F6GpbzLRuh0yr/uXIBPdL1rHutudYVae+YLLeNa
         gwxw==
X-Forwarded-Encrypted: i=1; AL+hErF/imWQM1cX7Pd4WcBTBTClUuTb8HEZv3fBp8hkW2JytiwDDv0l6GUeyimWlRWzkcr0TOc6@lists.linux.dev
X-Gm-Message-State: APuU4Z9tX0wEWwlK9l9iq7GWswfAhKHuEAXnGuFWfLGVWuolymmj6vOI
	WvriimDuWtuPxIfS5DTWQXm6Lqib3S+bOhvAAT2323J0/lFbgssp42h94HDOeTy6iew=
X-Gm-Gg: AZFdTZesp+yllFAzDKdPHtYyEfqExc7naM/J9XAy4UCf8lN6/bObzIFJ5/9e6aeq1IZ
	4RC0rhhmQjS1hAaXPSzLH6EwQk12r2Q7gNWDbaSbH1etaVdmeViyo43NB/jah4La7ZEjfbpaVqJ
	MxiKpLy/xbHhE2mrnxbYOIMobpTfHXfmua+XJzVC97lfixMTNZlKZS4IL6O0nIM2CFKX1qbpomC
	P63ZakzGp08kD/HAwNENH6gc77dNeiLF9knin5EfxcANSGr2JOWGa0kZpF8f0xPIGuSj5K5QFua
	6kDBn1sGQAS9KKQ3NpIU5aag4hLVGwE0AnYCiTA1mTu4cENBWD7GhZUfNgFMY84vezZGONumaHJ
	aXzEec/YAeIX8sGjehQ7qeclF352NMS6vr3T0g7WkDpWdbgXjpreLJauIxsoAq7dxrRnnhKh4Is
	5F4RT3I96j1hQUiDo6fV6AtrBtBHAiaC2eqZ6JDYcJuFegQ90Q8/nS8U10V0C6cREC0I1gJDDIk
	l/j3apqPznqFurIpkgU0dIwUf5wlGfxrDatgrojYGWRhnlTDFo/xW3TgMhM7s09Ak2tYSvoUub3
	VPJoDFiSenxkd7p1jfmM2SfO/rdLSuxcmrNF9wWTq1Utwr8g//sZq/ZvUucNgxaVHmu7NZ+En1S
	/zqC108o+pdmq
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr1076050a91.14.1796374850731;
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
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
Subject: [PATCH v12 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Fri,  4 Dec 2026 16:58:52 +0800
Message-Id: <20261204085859.42277-5-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6fc4cfd6b679e..d46a32c78c5dc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -178,7 +178,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
 })
 
+#define PERCPU_RW_OPS(load, store, sz)					\
+static __always_inline unsigned long					\
+__percpu_read_##sz(const void __percpu *pcp)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	unsigned long val;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		load " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [val] "=&r" (val)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp)					\
+		: "memory");						\
+									\
+	return (u##sz)val;						\
+}									\
+									\
+static __always_inline void __percpu_write_##sz(void __percpu *pcp,	\
+				       unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		store " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp), [val] "r" ((u##sz)val)		\
+		: "memory");						\
+}
+
+PERCPU_RW_OPS("lbu", "sb", 8)
+PERCPU_RW_OPS("lhu", "sh", 16)
+
+#ifdef CONFIG_64BIT
+PERCPU_RW_OPS("lwu", "sw", 32)
+PERCPU_RW_OPS("ld", "sd", 64)
+#else
+PERCPU_RW_OPS("lw", "sw", 32)
+#endif
+
+#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
+#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
+#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
+#endif
+
+#define this_cpu_write_1(pcp, val)					\
+	_pcp_wrap(__percpu_write_8, pcp, (__force unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (__force unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (__force unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
-- 
2.39.5

