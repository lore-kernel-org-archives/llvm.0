Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306275;
	b=p7nEqubwKq7VSbtwiKIDUwiSRPK9qzIKnc+8WhgaCD4vUS/G2o4Mj281F4OA7AtZRtXK
	 ScABVkuuWq3NrSf6VGgxiOqE2mLzluwEjPHdzLkV8GBDQEPuun2OqyWSTb/YrIfyPXP7I
	 Z2O7DkeflmtobNA8Ezf8mZq6U0ir/rdczGGKidvjd/z+fiOKywtyTIICcNF5EiQBQ6ufg
	 n1sEuMqMNilnjJGLPk8dAfIZy/0h8J7ityGLq86aH2QutadSKPIrDiZPXJaDGERXMvCfy
	 F2LIbN+D+pyattK/ekTxRnSXzSK3F7C3KppZodpzJxDN9wfU4Clqx00HJw/ZdUuURdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
	b=TmKKBvfhU/PBrL+iXNxfSSwOxp2g9OcjK0zXbPCzKbzre77HyOC+OaUXJfrWGOJPc4RS
	 gRA5rIMGLE03WtDUkCcO+gLBKaIaMbtcBKsfaEVmGcr1AQR6GOdY4vMbniIQaxMwExiZD
	 A2ep4tkZfpX4cMdrU2Ct5FRq3Fb79SIxzbT7I7vYe1Han8EoLPZs0MmNRUxzr/THv5qMU
	 xfO61Q3M1uD+zTrHDQIvSnSpFsUN0rQCcX1f0FxUgn5kTHe9xyk0hpfLTff2dWk3V43k/
	 v3La7UMxKyQGyaDr84PZqQ9W8oIQHx//0cC3UaDm97I2qsrP4841SQENVLW1EtL/QIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ASZs1g9s;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FC9606A32D
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FC9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ASZs1g9s
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so9772227b3a.3
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306274; x=1796911074; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=ASZs1g9suVPnbhREUwqkSnLaklTiD1+QDeCao/M/EuUNm4UbERaEFELdhzpe/w3fs3
         igE9aE3lgENaoEnY01cEA8HHLPkH1tf082655uiPNnvKDWjVjox5IscPTxvzOHRrq86C
         zKIe5c8OjYJAFlX1qs0W2CAMtTYu378vUXT7GSM75FhHwbqeLibun1yyiHYddc002sWB
         UVKJhqrEZcyenWXQKsf7VZNJijtf9xrMewrTy0MyqXMlRpyqHxfTH1tOmqjX5BtdIjZx
         /s07C7b/KSyHBddLvsOdDrPi6GTZ0R25lP+XiwVdWDblOBVxwn1k7BkpoLVxNuRPCHca
         dc5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306274; x=1796911074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsXkUCrBoiaXGbuN3IV3JkmMCks4pNUqJKe03f+d9lA=;
        b=k/aZy7my5yYr7CRViVarIfVc6IkmmXXXrsvIj9XDvg7TDaNZTdBF3kcU34lP4YDnw5
         SLYXp8+evQZbn6P4vuR3KiYefD5tAVhIdHMuCBISKVuwiTrWaGqIMabRhLGTVgOl7B7O
         dHWgBxC2l352lYpV8KoZEq6u9zENsc+Mv99EdogTIlPhIlg0HnKCXE9KSE21MFIVCS7g
         8yrIrxP3IfZV0dh5LbuhVavFrJd9A31QGqte7aCg4X+bu8yJ4h9u7Rda/4Ku783oc+sz
         arEi9X6cpNvD1+gL1smensFCO3uipJtE69CqmC/y4Vi95dNbha3ryfi4my3/My7S/Y9V
         YOKw==
X-Forwarded-Encrypted: i=1; AL+hErHTnbya+O8OG8vPUwf4bUi0V97/m8CAeGd1Vut7dmZ3sDMkqmUL9AEHwsqquQJlKlrmtrrV@lists.linux.dev
X-Gm-Message-State: APuU4Z/DIZ1jD2lusW9IyschOGXec9l810EmVUPWPpUoE+KTKi1I0P3f
	zOCUOxdLc7I6aUMHGqoJBBR+jHFjwl/X/0WlQ5SGQOklIKY0FDjCgPdy4UNBLU74+9k=
X-Gm-Gg: AZFdTZcvn4tcpf+DinQzcxUOf4uthDBwkLD89mR9Q6Pcy+ILJPTT8X4f7Zn0atg4QwX
	gUZBo6OJsfoP94PwBsvYD+Ti2jegMQIUshPw3aGIKlAPAKRmV8Iw0cVDlfYsvWbRFY7+bHlTYZ3
	pfjPDPwfTco0jY1sWKtKJOkrofwYvz8PJmfgXSUUbbOjllAWaDPX58/2gLTMbTrF/581UIhFFuD
	pPT7teiW3tXZIH4m3b+LbpgV8AqKViIEEdFdVctfE7We+TEAmtZW9//nL3GaV9NsjxnkRor8B9o
	7ZqNFFqp8Cmto10DwO04wh7lYc7l4wE13ysBzRV4XRl3iKTMfhqiS4LZMLcAGhn/ndN6AAstQOi
	fcBEyfyT+1uPf+G+PZKhIEh1w2bK7PrknzjXNhcyXDb40Ogn83xwAfx0ZlWFlNI6vl/IWiOaoYp
	bkbQdTVb6dR4oKSmCW1kLTkdB+0JrlQXUUkhomOEinbd3I/dMn8cPJeuMsQLwV0O5buSw4fZmzy
	zA47lgfr/ED8eWBjaNENFDg3L+vbYJ9+D8Lh/Lrnw+y8kFWuZgJ8D47CM9wpiD7TCdyop7hB9Fu
	vjGBN4Evw+oKJa5M498jqW1LmUOy842GwzlSBa/6tBTPXVtlTYk3ezKaEABdUMMdYYL+
X-Received: by 2002:a05:6a00:4fcc:b0:89a:8a44:5db5 with SMTP id d2e1a72fcca58-8c87cb4bbc5mr41685200b3a.44.1796306273774;
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:53 -0800 (PST)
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
Subject: [PATCH v11 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Thu,  3 Dec 2026 21:53:27 +0800
Message-Id: <20261203135328.32990-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 64 +++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5e7365044eae5..a9d8620417e1b 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -14,6 +14,7 @@
 #include <asm/current.h>
 #include <asm/gpr-num.h>
 #include <asm/hwcap.h>
+#include <asm/irqflags.h>
 
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
 
@@ -412,6 +413,64 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END("%[gprs]")
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+static __always_inline u128
+__percpu_generic_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	unsigned long flags;
+	u128 *ptr;
+	u128 ret;
+
+	flags = arch_local_irq_save();
+	ptr = (u128 *)((__force unsigned long)pcp +
+			 __my_cpu_offset);
+	ret = *ptr;
+	if (ret == old)
+		*ptr = new;
+	arch_local_irq_restore(flags);
+
+	return ret;
+}
+
+static __always_inline u128
+__percpu_cmpxchg128(void __percpu *pcp, u128 old, u128 new)
+{
+	if (system_has_cmpxchg128())
+		return __percpu_cmpxchg128_case(pcp, old, new);
+
+	return __percpu_generic_cmpxchg128(pcp, old, new);
+}
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -491,6 +550,11 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+	_pcp_wrap_return(__percpu_cmpxchg128, pcp, (u128)(o), (u128)(n))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
