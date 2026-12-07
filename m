Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611208;
	b=dgLwYfQO/WRmMN1yXsHvXjgUtIRgamZ6afQ/E27bOxVyvKpeIT9W4ov+ZbEg3kDFSf84
	 /BItzzGOjmbO6mYRlK5e460nbwy2DYvH4r4gbLBS41t0BfpVFSA/eXWIR7A+04jMt541W
	 jOQjWXOyGOBK2Iy455jjiATL2eb+wZLsK7uEpyjvbF9luaa2HCIjONwWvU3oJo9xMXFy2
	 TZVEEZEKcWnHZgUUGRChQU1zaQ7/z9hC36tMRW90olyphLQRVm4dnpeghUH/tRPah277g
	 RGXmgkNuM/NcciBnqLh+ivEPhVM7sPumvziVkbVYHNHPYG+//RmKjHs2GG6IfOJ4PYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
	b=4rTAiiol4u9AbwBoXjDxRn844w3AS1n2qriZDaviw7FZQ3DPKKNS9nmG02jpK2awAcZC
	 EoKSWc1ECG5CpzccVTWSxvBWAFceOMcfx0902ZFKT2u3HY+K9bPaWz9wehaH5LCGAe71z
	 3imsqPe2Pk4t04N9cAf5GAvR3P1ZIk4d+k1ASKNozRd+IZEfoALt3IFgHBZ4e5UrYnrKs
	 6OFbaPWtcYlbJKcZlAuTotBd6K24ha1nHcPSThmZj2ZX2VqvVLx+dEsOI8tFK610yVQpD
	 bfiORluMoXPWIBj6C2EUwXe7LGlIg4iFdO5+EZNzHjjPEhHLz/IryP4wLCnjiJ6PqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UjYKzOvT;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E83C606A6A6
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E83C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UjYKzOvT
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38747f42472so4630516eec.0
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611207; x=1797216007; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=UjYKzOvT2LwJKWNrZ1J9/9Q4VFeXPTpTpbiYyvnJXxzhMtwVz1FxvHOlj11HMFpgfB
         FcjNMRc8VaELW0lgk+inJDzR/9IY43sAhOX/G1kHVAd7ngmNxZBZ+Ig1hWsSK2zajY76
         qsqPtg9Jmmv8I4duFBXDapv8iHVsPJ9rOZw/XDisbPcjk163mHIDkIg1vthzez2tjOq3
         y0mVdKahIuy+p86NZkdacrhLZeuOpMrPSUjCiILY4cvBzfW1RUDu7I22mhCNWYVNz7Kq
         SbLi4AARhKhGWhhN5mo22CK400jiXg8+xkDGAjR+t4AfKEIouyvv6DDXW2pJjmDqBlJK
         Z4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611207; x=1797216007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tYKLvDe2ra4KSkJd/FvRetPzHpTLbtLVmIFebOGCXcQ=;
        b=MjpMTB7uNaGZcRjBx8obE+b8tXoKaaJVwtTvmZ6MEedzEi98V3QAAwAgoWfTctMhOq
         LvWbXyVPLR1p8GRGkh2vEc5jhtrUYsi5MkB5HPTL/HwG+MbHHVNCl+QSaruBnhw6VGk3
         7nay4sf7Svl1C2sMSTyjkIfFy18Nj9Ftkcg8sfZPAxhXv0GFM+VHR/PMfivVY4jzjLfo
         P/qDJaPBqkIenL8OsrRIdqA6Q4jEyd2KXzYP+YMLDuWt9q4d3fdwKUAX8HuTyQktnleG
         XYTp4okzPFM0SezA/kz5mcuQDbLSXLRJnBxXHmOadvtjwebca+J3HnbiiOidpMZLkySn
         2/UQ==
X-Forwarded-Encrypted: i=1; AL+hErExksjizXW6Jvkz3Om1vZVv+0dRzzs9yM0XzoMWiyFF2YEsIbC3U8m7b1E0SpCNLnaGq25M@lists.linux.dev
X-Gm-Message-State: AB4q+uE18bFiiGQOyvPWRDIuLSOUNE9GKbzHxYxmSEO4R9o/t2n6LWvW
	glKZE8q+Vc+i5tmrP3AU3ajAQNL9DWqXTlQDr7+Jq/b61Rgu19ZPyHRETBrXgM6r8cs=
X-Gm-Gg: AZFdTZd9KW7YTC3SXjuKAA6Dx424g7DK26RGFKzUpMGFMG2gOfl4BSycCiJfV3sFo5K
	RQD9oTKTJc17++3VWv7QBPPndJ5pYlDyMocUtOMVexq8a0RQPV3+azR79ZsGYwTDRIFh5HXR9+t
	6H5WpvVG93c0Qf6GxpmJVocxnXTYhGPNMT4ERfs5olSTVpz4X3+4f5BYcSAvo7f5M0+ZXkL4sjh
	QzrIgHsAVQG3dJmfBFGegMvh16mipVMfSDgL7OiSeeSgWy2Wj8CMzoSdjoKjYZHvLFSrtQPlVFU
	VqRnZPbVpSbzXWK99OtFGHP4LutviBNAWPw6YtwjHY+/DhNNhx+WmPVq8qqXbj+5LFdVn/B26i6
	Qmta5WW69ZNdxp+PfXVa4NvaOLVuSIi618+XOlfsIfaNWKFwEFNJ4UbpTk/ahYCRP8cFJLAQ5oo
	2nyeu7OZ7Ld4ha1/yWn6J0Ll4YUHFt4AFktqMGA80Esh/y9W8P2j/Z2ASMGlbmg/l0urUl33Ynx
	PAeGHiWf0vjcJdOVxCS7zLQweymc5AjGzuvwAtFpMV39SgyaMQ47bgYFScNwo+zzyc3MLc5JcGH
	1/P+8CJNQkHR+tGms84xOJAKx6vo5imGj3OR9RlBpdYa8o/z8rStYVewq/wIi+Y92nNw
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr10308143eec.37.1796611206390;
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v13 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Mon,  7 Dec 2026 10:35:52 +0800
Message-Id: <20261207023553.4591-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index fc8b0c69e13f4..275abdd1c5a76 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -397,6 +397,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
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
@@ -476,6 +508,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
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

