Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611176;
	b=38oG7oeZ745HzIyPNAxtktq54PzkIhwY02XNhROhbRiIrdXaqxA/ctKbgH5VXRWmWG9f
	 64Rh+/PBcNxHZH3iBoC5vHSp+3vSmDI6bEEnBs0z7SORGyq3jllPvIzuPQQinXWmpfUq7
	 gB5YLbtNTIIg39aBtng1xBXLhdGMw9f/j/olwzmXSWjucGoo9ZxxV/40VuxiF2fdJYbAB
	 vYMXl/bdgMygEUF1cIlf12diw6F08h6VE3yd9+Y4LpXH+QDNFqpzpbgjCqhJ2jVRm6dq6
	 YgFp7Hr3/tAUE2U76hc5BiC7nwG+cOawGIhA2+g/I0+xkLncYeHijofIRWgpiDh4okg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
	b=PdTN6iXbv9lTj1Xmlrb+XpBeEaXGu7oKXfSMQa36uaS4G9J5WINs2OdmYYjlDOBe1F8P
	 kYAYrIjsX4cosLTmvbg++4/z4ryfxOTfItHeMKsTDJrC4NiRLz7q8HMoXgQbeT5AskeNc
	 5Tu6bnKh1SByQdO6pb/I2unJBOpYEzhSe5BqI98/LZxzMYAwUcqDJizZO0fwKNDJJSH2+
	 KXvmcixA4qrrROaiqyBIzGO1aVjUURslcie710npLmQ//21BobC5QDpBM0vaGsReh6zAr
	 zNANmjFWZf37B5j2URCd1N3KEnvFawfAiCbaAFHuzj3UuJchXKMWPvldj8zEajnJu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiYVe+ST;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7A9606A31F
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AiYVe+ST
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38747f42472so4630001eec.0
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611174; x=1797215974; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=AiYVe+STuXY0mguhLSrWX1Ir9n51WlsTyedgEAwuS4HySCkwb0rHY/Tvjl/p6+nxgW
         9BrvItFRGDkinKehFYbPvc7YdwghXQj4oLofmjh+qqgoiwjKqStj9LT95tNY+OJ8gU4A
         OWqwomR408y5sQb2lKdl1DF862u2Osx+l45jAPawokKi6UYbPog7nmcERmmDudbK/qT2
         JlljycC2EjLNKtGJMarDM0IZtITY/UV1wtB+vyRyPw0rQJC64CtSlD0JsoSLVbADopON
         N+CvUgMW/IArBB5NMQ0YByzAQrCQNoPPzKIuoo8dqEH+q4vrb1zgatTXK8DZwClyWjZv
         t4dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611174; x=1797215974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=sNdohX2Uk5eGOHNXqR5vPKMBIOlDMtixQXRmGC09yjQ9U4XyAOn80HmGVBJheuHAmp
         I24XUOmgJ6B+aSjcEpeRi7I//ylYO/oJOyg9rZHxp78TWFr6mv4bgMajcLM5aaxfhfwr
         fun3C/FolnKLRt1ySYy6QZ+IJwD9O/LZ+WQlQXqgWfW2foUJI1d9j3LqEpwQIGywyy4g
         MIr5BQ9a4MBIRV0YGrcii5s7+oM4rpOv0BDplyc/dTV0uq11xVBm2xM5oewXycZtBe/S
         fvB3RkOGD64VAmGdoHypMJdmaEuQq9ZiqkI3txk7+ees01RHeJmvDT689ZuTAbDjECYT
         32uw==
X-Forwarded-Encrypted: i=1; AL+hErE0aBaewdq0e42/butQPRGnsHn6WfIMINu0hWxUezQcy1HwYof+RsL1+8F7cZLXgc/jKcNC@lists.linux.dev
X-Gm-Message-State: AB4q+uEttkLRna5Z49Pm8/AwMCLTuMZKS4bHlRBlxHUHsx1oyfOhzt1P
	IeZRvV7t3qS81Q933KsknvpuTAP+Il2ZWuJ4MuO3hgJ7TRq4Mdq9oIoS5pfvpplTvGQ=
X-Gm-Gg: AZFdTZeP2TgdiHNDbjLZT8K6B9GyPkFLQ32usOiE+c9D0JU3U78Z7BDLTV/8VSnQH1x
	cmldM57Azdi6KEUT4ES4q252GcnufMzRCMQob56Ld/SWX+DqbgJm2+7TUbZ6LJHvBFnwsEUdjs7
	2pmpF5CU3ICIfG0rm/iy81CUvJWMG3Jg9t8QWcvVuGNRA7u/y5wlHPdF8MhORhIX0DnL83C66gF
	iK4KWmOnMu7dv/iJajlJCjar7gCnweZ+2LfCD+CbYgzDux2mk3ZB9A/0Hgs5XOXvDw+AMiO9Jmc
	Pxr9TgRgLgup6GMZzCO78p3tZoS30qedzU4498qZap9VCDq/9MGYb9+auK8s4PMrvBmgtMp0x3/
	TG/UlqcvepQDUf1w827dvqysoySJns5VEaMixs+aZSi4U5twaPhcnb2UsQTOeU01P5Nq5epCora
	iZnOvV9+dj1NLqGeDe0Priz2sGyepxVVqf12e/f5onFNc4pufB2QRQ1FJfzFx2hzGzcaxQMfZpP
	HesDmtNjdg8TBLFRwrS8f0q4CN6uLszQhT/98BAxFOOsVI93rwJkyIhqSble5NqgtJpTqDovyvL
	953a0r/tTR5IxfT7+gmDK0URYp+Jtvi11j6e/x2FJb+CuQ+VBbiUYZ17Swt1rL7iEro=
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38752139e71mr8082101eec.6.1796611173751;
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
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
Subject: [PATCH v13 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Mon,  7 Dec 2026 10:35:50 +0800
Message-Id: <20261207023553.4591-8-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cda5c143a7cdc..18dcf921814cf 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -245,6 +245,50 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(64, .d)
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
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	u32 old, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"			\
+		"and %[tmp], %[ret], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[new_field]\n",			\
+		old, tmp, pcp32,					\
+		[inv_mask] "r" (~mask), [new_field] "r" (new_field));	\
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
@@ -297,11 +341,24 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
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
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5

