Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374935;
	b=ITDfhMYz//MbiBrXTLydLwbdqD9ZBoke6VWskFnC1DXNGKPb7stHL8OYustcsVl9mJq8
	 SJ/Y8RJt9hXwpye7yxVMdfkUzoyuzmGeBuu/klgGLsZqroz8b4Klv1tTLZR/mv0cQpTxR
	 0y0kcUb7MglqsM5lHfscvwSmN3apf7GReCl4udMELNqmCucW9UtP7/wxeYE4RfPyuc9VC
	 zL0LvvS8WdfnV9CmBnnE7AXtPx0laiMKeGZJXGZfUYx3hvOMWjzZkOxcg5/SPAoqKSlgV
	 O6lPWUOW3I1Z3nK4LP+pvhD/3t218z3wWsA3h4+JlYAoRIc7pmR0A91h/RHq/4wE6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
	b=dSSIQL2LO2PZteDV2gBNaoplWibNnPWVZz9/6Bzg4Z1kyBqIogsoLmplHH/S3YuqcGzn
	 9pLpQC2JjxY6TlATPLFbgXZ4gxAmFmXR9Dmbm+d8EL704OR1cCRjHEy/stNtA9mzGTrCu
	 Avp6c4JOwpvDlHh1ikB3fYUp3iTcYrZWwhU+0WWbw2d900iA8/OXsF5Yi8oJosepVXpG6
	 5eSY1+5lmnCAeovD0xgT4LRmGVZwFLTUVRWHnymE3UbAWRYzyXXpCZPBkGRO1d4XqgBMm
	 j+FpcCPYJiJdQULA9odk+cH6Ewm+erR2YUQfIL3Zi+WWUEZwvVgDfWCjaqgCqBX7cOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YAY4W0Q2;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496FD606A330
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496FD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YAY4W0Q2
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so424472a12.0
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 01:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374934; x=1796979734; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=YAY4W0Q2AmJIWSPnySPqAmm2idIcMs/gcLkdV/Hog3AwlP01ou9tDrg3r/Qp9aZsZq
         4f+m4TNd7lHsvU55lEGs2TsmjboySkw6C2b4equoarcTOg11ejfACOk4ykP28906R7Ao
         eynk3voxBLGtnDSkWVcHkpRXNswKbagzsSyzgMXHooPtmskvgSXUfoQ/zbWEpXQnHcTe
         x3n3h6/0dQOkgObPAbqfmKlyYf8BucanqEA6vwYp499H5cTiijN4P6yeq2Ldf1gqcM9B
         QEwWpNVnI2zUwGO8KLD9JgC47DYdY6UbWzkAOWijNynsNsDzk90XNAYKl+2NczrU9BbU
         LpOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374934; x=1796979734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=dN0SbzuqXL479Gf3u5ZsejzwTVk6Y4ezwq7SdRsIuoN5dEKTm8jka843WheD58Lydh
         HUrSNQEqrpvWKr1oac8CawlgGBC/NaDKjr1ijM9Cme3RfSA7EDF2rEAwL/miRsC4RlZg
         IySTfvyh48MqNPP4V3QQFEN3MQXMCtFnO08mVI0qqxAWdSmi7kQsSNw9cIdkYguPx5ik
         sTNII46yZPUMgTOJMY9XXTbv3uRerXjv5gsTONQed9QKN1AUKOgovpbN1zKYKg9B7dWO
         dcm0Hp26oZrArh//yjIZhD9axsCgu7UZfl3O/ZgEgdCWEHmDF7wrp3zlvY9/FPiuxTXW
         JySg==
X-Forwarded-Encrypted: i=1; AL+hErE+uFlEgPZ7Y8/t+XhyQL4JtLUyeESUm/EqsxfMmjkgNgEa1DFi9hiXaoD2TLKdez2GmNu+@lists.linux.dev
X-Gm-Message-State: APuU4Z/nix4hafW2CR5IVtPC8Z/XedZq/WvQ+DjLQaegQCGbdN/2LwVX
	svHMomeRvYDPLXMQqXg2KhzNn2Z+wXko0skLo1LWxs+yUd9M/7qGgLF+R1uiloQxcWc=
X-Gm-Gg: AZFdTZdiOF5nYAH2mNaJKqWC+wVbeX4JCJncqLgLJElNWxARWvohU9cqGuBH/UF/92h
	ZgNB85E+diLJr7lBVQQoX3xddfzcYIKuLF1acspol2v97IjdEy8gQs8xiuaEoGID28QM0gL6TRo
	b70mjYMQksqTWCOHx7x6mkfgqF8LQrhAKI0q3cGIZRf93+8loZV9lB494CEEPC6m3P2vmyR4gqY
	ORLIm2VBd59ZWXQRLfCJ2n5ZfsgqTpaP/cS6c8fTokOFhfBQ+9WoKc652lNC9WQzVp3Gn6s6l6b
	NqcsLtyLf4Kaf/CTlGjbWfqYSVN3N3Akx6kuVMAJ6CbOKuTwCDwMjxD0GKj/+PrgHTgjYpkF+/5
	tVzgXFiQZ3Jnt9WM4PqRZY4D4KZs4IqA93ld1xxrDoALd7xHfrReOhjf9WTtdHGuvFegZ3eIOV0
	5scyvpWGHy9pC32TBb0ahdbOdlk3uKePRwn3vVbiWzZjzU/eo7J1+5vuzaSv7DB/LYBB2wxYfgC
	X9ZXSAcXmpXzj1v6SWhOu2l3xd2Umeerv73Gfno805wmLCUu4peDWpefanIBH6jtougTdmYapfz
	weSkWqnEiZYUkMNc0L4wkvUFf7LXgNmcjCerkepjLMghHDwoScSwqG2z2uZz0+R9GcyC
X-Received: by 2002:a17:90b:3c06:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b5e066b1femr964006a91.59.1796374934174;
        Fri, 04 Dec 2026 01:02:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:13 -0800 (PST)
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
Subject: [PATCH v12 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Fri,  4 Dec 2026 16:58:57 +0800
Message-Id: <20261204085859.42277-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d669adf3530d2..f8d174a5cafe1 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -415,6 +415,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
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
+		__PCPU_GPRS_END(gprs)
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
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -494,6 +526,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+({									\
+	__auto_type __pcpu_cmpxchg128_ptr = &(pcp);			\
+	u128 __pcpu_cmpxchg128_old = (u128)(o);				\
+	u128 __pcpu_cmpxchg128_new = (u128)(n);				\
+									\
+	system_has_cmpxchg128() ?					\
+		__percpu_cmpxchg128_case(__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new) :		\
+		this_cpu_generic_cmpxchg(*__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new);		\
+})
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

