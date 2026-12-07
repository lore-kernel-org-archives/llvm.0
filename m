Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611127;
	b=aZbQkl7xkdATBZZcWocxA6w2KLcxOAwS8Jd7iZguu3ZScMErZBIXWDNKWkoxtVjw9HVa
	 D3/euIgWz/3Dnt1vJiAcQuBDxr0bXUGTIgI8Te+DevoXf1cXuOmv8WpHERIeIRAGx5VLc
	 9+Ygp+CuccOJisN0x0tkCrQ15A8CsPMM5xXAqoSYYdITOGgwrJ796rHWnAnEzn6TkF3w6
	 FAfsUokQ0EPTojuDHtgDk/Dkm/mpWRktMJdU/Y/yn4gmod1cxSwxBmOJ4mo++si9JJDL2
	 7MCWubaj45srfVwfnvf/eiZj/xLYKjbDi4tGmIbFXDbnkBQLFuPspssx5qiRRTPGmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
	b=nRWtdB7PwgYjcpHfLCJRZIH+AhagB5NlVrbQr8ZmYkzhws9oUz75yRtVMt7umAQ2ES+9
	 q9IX8JXCXtAXKTbVjQ7ChsP3T3NcCMsJo8G63ETrklt7p6syR1wYepdkY6eqk13ZBuxRM
	 uQlpuoZnbC8hOisxxaj2gSaZhQMQY7VcWvTxVK2reHWZ2IPQWLKblxIlODKvsiFfioD0U
	 Z0aeh7bzk/VSuPjLMgDSVBQrkVz6oWY1f1puSqL9TJBBxWinudo0ByWg/IBNbsBOhHQkI
	 HlfGpl5y5dfUNBumshu27UIZX0L2/116QlBh9Yz+q8eSTGTOgQ/pFAnPDvZ7gRzHOhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KPxHPY5X;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10468606A324
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10468606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KPxHPY5X
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so3601977eec.1
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611126; x=1797215926; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=KPxHPY5X0P9pW+Tet/koLzHvy2a0km9vIYyuC4g4Bv/APGHALKIA5XQQ1JPIuR4gNx
         JoGK0JDfLDHeehp6mxEzt5tRGIm0K2a0tyKiVhNA3smmIWLV6CDb2P8ug54EiF/o+XtK
         /RTvSHtWY3R3Vb8VrhDu4fcT2L6E4t1AAHRyFs6QfBvGaIuRy7DaGkSdqb/bADJv1dl9
         bc1BNyWnQSfTbFTvrJzAZpwLnFhHDFqDnPR4L1ph9obk64dgSYmTzC0oZoa5X4aXvSWh
         VoemMqyyhqE/2+2XIyiflwn6Lm6RSWVFcfjsyaTqiN35pWRN0KaK0tfYWHntuOMNYVTk
         QHZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611126; x=1797215926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=QONm21zbboVvrAMR2Ji/s/4BP9cEguCKz5jIyPuoYYsjAH8me8CiZsLo94kdla9FWD
         deXYEUOCgH+lwKvp/6nj6+HhM+OHRjRqVUOPntYdpF8e0l9DaQeiZI+a4KRSc1ZQgiE/
         x0EWaocr9ffHegSGe+1ORPghNwup9Me75nf5ZaRoCYVKuriufbWt1ZfOIZ7bib3BdphN
         Rdb7lK2bo5rF2L7AgWP2k3X9T7rWtti9Z9/FfAx+mPeGearG19nu77wWhnOeEBRGPy2W
         RIFUIq8zcDQb6IZTTUpZzmzkQ42w7UuSLDjuV/kL/da6JnWitW3/oVFLND3tOy9lgW7o
         cGhw==
X-Forwarded-Encrypted: i=1; AL+hErEZcczYUts8Cm9KEPyhesvhgvHbn18yLi2LI1owpndrJs0xriP1P3qeEh0pYAsfD4Oz7v5C@lists.linux.dev
X-Gm-Message-State: AB4q+uHBNDnsgJ37o6uFf1tLv0CkBNn3a6898ou6uNJ9xkyilgjpusa6
	gXPfV1+moIJ3zyWggJq50fI2mVpX4Z3s/kN1lPPaE922E3cNZX9sqe3WWzySr6q+fic=
X-Gm-Gg: AZFdTZdTmJlv8XDyfFV2gzX4V4IotvlGKU2hClLMGJncWE3e7IHLzGLkR7UMt0IYUn8
	wy8Y4J8oH1ZPj8KfZLU81ZKPH274r8jL2jwm9UWjV/I3YfzZ986YGlpJGfgX8eVvVTSLC9Kh7F5
	NoVewdODuiERqLxLY+puKAUqfqojINgujQ9r99nrMbfgHEYjoXaJ9ZWYGzX1EIutP/tciUDR7g8
	6g1Iq/L2SsZNzachISC31OtUjktDxu8ws2z5Utj0TziIYI4OmHeY/iWjW1XpAoBuPDzkrUPkSx/
	tQEsHfu2QHRQ6m2A/e5a2O/Ay3X6LubEzuAzNpSSTtx6XyvYBe9hfkYNgDFsuAuZuFRmySOdyR4
	OEDjZnjUSiMmHUcMr+JWBpQvW1m8JnoGSL1S8YWSGJ0g7JnS6a65SwnkrzX88UWz+CiG8R1QX3h
	b8quWcMFA8OIiLhfqVYLs6dRXOCd9iH2vq0GeNOafBcSMBa3RCr70Qs0Fy0Rq9tIAMxDtCM1cM3
	aKT+nVPhmQHnSGQ2V9ixnBt4YblOsym0kDOJPJqulhymUW4KC0FPod72sYJvN94J0PAo13mUbPG
	Sr78nxWpkXO2NzdECNiuXkpXPBOZxbN5S3Xlbx1kmIFILrzYCpN/mu6UsLJ87I+VQJSh
X-Received: by 2002:a05:7301:424c:b0:386:b801:cd06 with SMTP id 5a478bee46e88-3875223ac41mr8125813eec.40.1796611125967;
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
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
Subject: [PATCH v13 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Mon,  7 Dec 2026 10:35:47 +0800
Message-Id: <20261207023553.4591-5-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5f5ea62566350..b1ae9dd7f8b27 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -183,7 +183,73 @@ __percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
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
+	_pcp_wrap(__percpu_write_8, pcp, val)
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, val)
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, val)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PERCPU_8_16_OP_CASE
-- 
2.39.5

