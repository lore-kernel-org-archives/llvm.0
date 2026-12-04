Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374885;
	b=Vz/8X9GjbHoyl+Qztng7vvCBnoIEjAizy0uqf9CukfImlM1GlOdt8i5W/mi2MgxZIyRP
	 5q/EG0Wtosx9oi31Y/BSltQlHJfTgBQ+dmN4RrYideQCxrmNifZUcZvlxgMwREtPIgc4c
	 Y//08eU+l0vBDxpd/QRxBms1ABEnZ6BH0RRC5tBTqDBf7F6TO1mpo0GbYexuS7rSkt4Zc
	 R70kQK/WaUFNx1+9zdOSGeQFSIyeToY+5l8qvS+bZ4ijGlRH+GRXTzo2s6vNuPNumnlz9
	 Oh8sVnhzQfpR1r3B7DP86pBNEWspIn5QSNO8sxQwV0If87xt+Y67fV1HLAbEyGfA1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
	b=VvRChC+xEGqczBDRD38kJ9oBKxMlanoSP9PuVFzUfL1y2XnZZmI81Yy17PUpuc/NB18V
	 pHeE59LnBtPin2Aycn7OcjHx1++c8DvftomFx6FILlsBRMlWStw3dYrR6y+GsyF7gaVRs
	 oRaS97P/FsAjFKOobfEvyvFWDzCmvf9xGGGauVM8rt7XEchGhC3eo/82q8/VYmSSqo+/x
	 JkrSujjgMyeaVOjGsZmrzItdqyhQiYoDIvRBPxIyWrieR3eNZpPvg1mt3Xshxekc3rA4g
	 c/1AHuBKUaP30I+wa4w1EnnEX+fJr5alFA/g7gzB77WT0tmUdQEoesVI0ONAvlsz4qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WGYKUeyt;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63747606A683
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63747606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WGYKUeyt
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03f3631b2so4977585ad.2
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 01:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374885; x=1796979685; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=WGYKUeytz1bnMpZTs/FISBhATbWVpkP93ybcbvbgNpfaakoeEDLqk5ozpqdjDOA2ve
         OrNdk/u7/sCWvOkFBYQkVTPv9SYzykblsFWzbgn2RTFdC+lcLIPa/C1pk/046d8/Ck0o
         wSYn7jfnCLFBE6ATlIDh4A3ZqeDJ5CJlyl6Rhs4YkriCCCL/S6VbRJmaWDJSyD7swYoR
         1Sdny3q3cs1mXhpog+NzwrhIOPrUBpuVOw4qLBc4bQJMd8TUflN6jMabCBk3pa/ReMlO
         PNWTLMw19A1IFn+V2Uy7Nq65SN6SUw9USf86/By+HZf8H1jyLf6rPVL4rmOBmZ68a9NS
         IjuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374885; x=1796979685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=FCbk2wP4vUyx5PgBjI/XHLKuW+X6RrUu1zVUwdDPYT0XjV3CIlCNsJ6qTxDJgnYxj9
         AfmQsdogvHayAtZzd4vFRwZhQx/F5IP7nJb2xCFU76AWkbiukEVrlx1b1ZeAPP8DZ5QA
         eVd6HBlYXqho4Stj6p1f1GN1lnUw6B36zDnGXaX0BRnzikgu0jAqlpoA6zDX8p6pk6+k
         O4oiiKWcw3fqKGyHqJMz/YA0YDvSEvOJYtpQ2paRNxH4wLnb6V3u3aaaC/9KxGMMXQZo
         2GX4BhG2MFNG89+nqUbUJ5P3/Ev7xqAIhV+8QlU7CMgn1z6qgb8g3ytfE505yBv1Xwov
         mZkg==
X-Forwarded-Encrypted: i=1; AL+hErHoyfmzX4Q9llmmmibVnsL7DRWT9IA5+W94hzef/VRCF/nEJzqthSsqnT7WFDF3aqkjn2oT@lists.linux.dev
X-Gm-Message-State: APuU4Z+NoGQjf997FibicezIpPzvEVcMbWsWjUywq1EbjkVoxgWEo/Wi
	dsiYKs23yiT9/TOzmkRHNL9Z/0zR6CgwRD2mwA5Bih8FPC2t1X0I2ofekMC3ObS6slY=
X-Gm-Gg: AZFdTZdaudvN02YwLEdmmaGIQ9G5U1B8ceKRSQikAqKh2b+FjOHRRfbu25rf2QEryg8
	zLjNiMvSG2OK5eMMXfKNeJ7WKMPyLRmqhAAUWhpm6QGFgOmjd1kdWa1EF9CD7/6PncXDgc1ytru
	P7ZuGlhXzZhq9HjR/ykI6eD0g/j4vKwX/7jraMkX9y4SbGFsZludBnBZb7pBkp2RziCmCkRz6ei
	Go7ve04P7LOlu3oX1co5thqRoMlz5zvGGAgUJrlB6asBqx1IYRbSEA/jjeMhlDeW2MWpXS/Bd16
	bsjE8G6xCfdTvBQpGyvs/fQGENAI4kYI+h5ea4aZgep9rb5ioGUJ7McJGHTxxoRa5eLcPb00fbh
	F3bS886asfL+MNC43JSCUF/C57YrrQQuP+qDzOsv286H4GkeRFVkC7QsL2j/9VK4ijhJN8waTve
	mL3mltu9HLr5Kbi/H8uMMPrB1NLJ8Q3gWIZHW8iQOk9Zjns8VSf+hnoFaQAOd6b45tL+8jD9HUc
	59ixe3nuIQK4Ls7ufChNSGKzHkZ7xIV2Z5rdKfWZYPQmevPSUgjOKK4HNcaJ2CC0MJsu5bDTtR2
	ocyGmBJYseOQNUuvDDANKqbkeUdr9xONSgTY2znGvsbQNh5h8iCk7SFxM0lxEdZdTNg=
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr985866a91.33.1796374884308;
        Fri, 04 Dec 2026 01:01:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:23 -0800 (PST)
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
Subject: [PATCH v12 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Fri,  4 Dec 2026 16:58:54 +0800
Message-Id: <20261204085859.42277-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6d0a11b49563f..f67dc601287eb 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -281,6 +281,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

