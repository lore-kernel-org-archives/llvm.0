Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306188;
	b=kgmShZ/TIlECjsKl3yUBhnx6cSr+f6zSbxciL1sB7US+X/rS76CwlxSQT+VjocUxJkVE
	 w6JugCc6Zg4UMLI/Y0kaMAwr/yd+PVR1zCxuyoxV3yVvwQRkhWysD0nXXXI6N02dx1KN9
	 DCHZg4IF4Y+Om6ZR0GtmSucd38Fj7qV9UQ56iGFzatC8eMVPmScMu4jcw5hRwGPCgCTwN
	 BGZB8fNK9gBzNUrymx4XbrbBSgqHX9tgj8t9LEBlBRZo8ybrlsjRNBKANoNtIdMFME+XA
	 ykdl8rzIpQkTJSo5TfKpC7htreUv+oeTTsnBXP7QoGWthPYo7KbV9zg5CmZTVkXEqOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
	b=5bYbRPJnfYI32LVBrRbUn4vhXlJ2Hg21fYWbC8kOC2yEZVKMzkEq9OP7PzMDRtL057Jp
	 zfR3PKlv6VuBlAXH+RKWfuzpi3Op8+WcrwJK51L2WdCjDhHfXah+ZyHh7pDK3MlB2o5ee
	 YSZjjhnFvmkFNgvXkisZ2z/j6OSuuzZg5NesoYR2lEGPFvrrfYAAIGlgdPc46s7hxAOUs
	 Zze6DMM3RcU98koOIZJ6xH5s2Gsa9+11YlFRu4ic/JIIuc9D/ub2z+ZS08AvXpjSwYI+o
	 p3B4xXn5xp0RTkX6x6/cn7DRvGMZrIrVxyO5bE7lJPQTmX8tavMrACsvpXBqAkE0b2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JDRGOfcq;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C833606A32D
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C833606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JDRGOfcq
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a9f9473029so10673114b3a.2
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306187; x=1796910987; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=JDRGOfcqLup3nNwytejRM3Ms65cmqappPIdfqBA7wRntcvr9ybUFGmNKiFYhigSFOv
         363BhDCp9juD/9N63SMnwL06BtC7xz67sOU4ZzQr95UZO32ET323VDVpeNWzXm36lbUd
         HYT8S9L31zIhmEPqGP2N8f6KkfiCCuBg1GXkbThtgoBQaofrMMqxIfNWwnNatxOzszd2
         DFd3tv6lkapaUrUWNrqWZDucJ6tloqfdsG1hvpcBmcPLytIpdccbWvRdpYg94eVFYLmO
         q8UIqfid4qm57524B0/wZHAwBp3Ui36oLYEM3JRHVcwmnBmLIaHflYTLBVHx/eNqwVnR
         il5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306187; x=1796910987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wY+cVPhkd+8ku1/q5wSOwLSdgTc9jxisiih1/dyJ50U=;
        b=PKTG08D2oCxb61NWeVFaTzxZjh27vC9tz3tM2QLyJrOkEXT63jS5Vt8TgXmiusO6bj
         QEEpJ1/tG+UFWfm6HWt0BKOzRf65GWdydKvM24TdebtUqQ/X7MrYNnS2NUGD2Rwltzl8
         itkcwdKkOPZ9zhYynLnlV5GW5hEdhYVgFjXrQzdAlRxIywc1ue3/TK+Fg27jWViVNeKw
         nLogvhhOusxuiRad3IdXgnW7757dnGlbLuK57vH+WdQ6fSXpa+PZcFu5yLo0tENOTkQy
         riHXi5bJyJSkCl1RosyYELNWQjHHk3C9ptWr9NHr1R2x+nTZbt6YL16mqLiP1OzONVj2
         quzA==
X-Forwarded-Encrypted: i=1; AL+hErHH3dFXn+KZyNY7VycACbEWJqBkM989ZAXBv1JrAN0clDngNQWfRJsLyV964GPx3rRl1SoO@lists.linux.dev
X-Gm-Message-State: APuU4Z+o0XedZuBr3h7XI44WN41pFxLxymB8Ng1XSDcHVei3W1xCo3MC
	v4mitR97xGWsSaPm8o+dvUeExUd0K5dLwgzkmfCU64lxj+5tPi7ZuMldfiX8MV3hGcQ=
X-Gm-Gg: AZFdTZcDgH8aTcRIsj3gFAb5+TrECvhk9K04j7MtbhwyfmqAWviTlRZqUubga9qLJ5p
	Xd9krfHcBnVo/lrFu9n3Rm0fCztXvpCujU+WlfafGKMdzM8U1xODrlc1Uh6kQQVvZHLSgNx9A6S
	+2qaa36qkCh6Bnn3/4LSkoX1Pr6tiv33T++6kVNytWz08kZzNpMo7KeiItCyWDtyxHkDG8ldXLk
	7w5AjEVzyh40xv5XP3TBBnhtTlkBov0xlH3ra+hjsia039LzOgzi4rndt6vbFOoQwpNoaU8lZKe
	Ir1Hf78Shw8qU9b5HRzJ6Z4hXEAA8UWQ4o3cwygGnQm8+4tDhqntaRiB63gFwY+eUhS8afJXFCt
	gXupXUkvIS2ITeH6CR18+mzHtTQf1PmIK76EIrviU99DHlTNkoaLRJEQ8ETsegFo8esCxknaQPG
	YM5BWVv7G75absSfelso5YSn8K5lKcTDohkaltPOfW0tVQB1pDB0ntZHtpI2yi1DkrP4HYX3k/2
	gFvpJEEI99unf9691CF7KzwdSXHTP5Dtw8vgWTIfUikisA9TE63K45R6FhpiAWB0M8kVs93kHu4
	Ugz7pRnNSrPIVRiGLPrDKqapZOiqlfHMA7PrDO68Md/cUkGcEqttZKPBGp1GTDBrjRh4
X-Received: by 2002:a05:6a21:328b:b0:40d:5157:feda with SMTP id adf61e73a8af0-40d515808e1mr19546426637.3.1796306187148;
        Thu, 03 Dec 2026 05:56:27 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:26 -0800 (PST)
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
Subject: [PATCH v11 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Thu,  3 Dec 2026 21:53:22 +0800
Message-Id: <20261203135328.32990-5-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index a5ceedc934b54..cd88618889494 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -176,7 +176,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);		\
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
+		__PCPU_GPRS_END("%[gprs]")				\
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
+		__PCPU_GPRS_END("%[gprs]")				\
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
+	_pcp_wrap(__percpu_write_8, pcp, (unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
