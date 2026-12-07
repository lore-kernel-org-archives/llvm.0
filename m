Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611158;
	b=Li7pdtgWFJmNl3GwkVols1rLLTmzD1+8DAWg/WMY/19nzbWkzEGiVc9hk9nOQHmx7O7g
	 svDJpWyw7OAz+r/42Ssq/LfIWyW2/kR6+YoVtRxwDST5H8AdWa/8WMzjVWz2O5gQDMvo2
	 XCDTHVcLUsHQY5Wy9F8c2AzWBMaxceCmBC4I0O2qY3YsWpXj1qKLKBCZcd8pblzwGZkFi
	 bHG3thxu2d1yMGLNrgw5f6StZo5itXchqjlAQZNdGLTHixwbv8cz5Ti5JSatN473J46uN
	 jX3qfWE15KQPmHovLcvQ94uYWUbr831ViaibE/iMjK97Z3blr3ihcmI/rdO7z0sjETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
	b=u+oh3IzqZrAnmD2qZ3jkZ6su4vo+ku0Qf1C5GfV7wN4hzd8/LUL/1Y+YddWPaQyICaRi
	 2DLWBeu62UpByDeMctEhFbJz118ASA43DjkdH/87GG6FyzBHwAuIf+awc1x2Y+ewQXnKj
	 tI1C5Ob+Tkz1O07QLfKzRoEJsZH2g9LyQSbdKlkVL8DED2Sjp8kZZlKGIM3ZnURfiB4Md
	 MqSDteL1CGpQ7F7+t4o3uELhTczvBkUl6tCOMnfpq76WOub9fdPUxsUXBplkLP00msOlr
	 cb+8FQtqxZ/DO4tT8H+DcgU6Cb2xu+NdgNCd5BlYfTN3gp7kdwAJQ9AxhLGMc47HAxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dk0BbWuA;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0FE606A322
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dk0BbWuA
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso108445c88.0
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611158; x=1797215958; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=dk0BbWuAE2N6wSx9TE0mvN1Fbstvfe7olyBu5loACjHj03l4LJg278FuHhAseourml
         Zj1vT3fOxyVOKvcBEJYfMr5cDsy2yi5IcMI6PybugxSdwfGMdhB9MhfRm2PoegmCLgbN
         lfIxrGi+80py+5CULsg1M1FPSsRimrVzSCWdkHb9WtwVE3JnJmGFaKPC3DbZYEypuZqk
         liR1aZnGTObgkrAIeDOFVn5XjM/0Ax5/yDgVtMFXgQc7/mNZNsbSkkorF5uitmLvgVWb
         4+fnK2JM1+QlqWai1ogX5iwS7aP7uDKn3Mz3TT2hOcoqvi75O6DZLebhv9ZfeN9eIzGm
         GXww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611158; x=1797215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=ZIqaK3RzsreYOyCojxkgi9EX87vAfiXnXLZ7VF+lhAE/UGYcpmeREcmbYxcIu+oW9W
         EIOMv4XuK4V/CErp53sji/WlZHxVOYucwAs8yffN5aReb3sk9vaWQHsuwA+nl1casGbt
         tq0dDodT+Gp3ZodKm0zq7boNN4usmVn9rOVBTMONaA3HAgGQE+JdbAFqPyBDsf0UIRYe
         WPiLiaVSS/YeJqS+6CKG+IrliTvZ1apZlpJn7B1U8kVRbj1iQ0GNEnCjxgnGfq3sPnTq
         zBRPFBI+cetwAKB/9hJJ4HswSr3H2aZNlmw7txS02qUXuL1+D3JZui+LemMwJt2Xg0v1
         M/5A==
X-Forwarded-Encrypted: i=1; AL+hErF6GEZTKsFih9ABu0ZDXDrUW2auQshEshRsgPAFEL0Zn4tCn5s2ZBUdIVUdl9ur2FYoekJR@lists.linux.dev
X-Gm-Message-State: APuU4Z91edXTiPC32V+NtK+ST2aYuyV82CdrXdyclacpii9D7sPKb4Hb
	tTM74vQYSWTCYkGf/rB9Zb3lB68sBvUP4gUiQ/raKK4JG8OnndpDm+tdCl6v4LQG9eY=
X-Gm-Gg: AZFdTZesWYhGkpiehoGU8j6wKri8rnZl3LucAYfJN6nndLdZ32WFGAruo5Ap4sm1osa
	BgFofQX27OgT/LRgb1kGuqPLHaNiPYhBXFbfo0pM8IY2h6NgMAtDp5dwX5bhG8lVNQJV8UiiDz7
	gvL9dVnG6EavfsrgyvyP2YDZAZnPZTUaN1tV9FBuT50TmMt+dtvxnBehoEErHaNcyeeBBTld507
	ArAxn9zmJwhGL+D+OEClL7etzHlYgtS7bFkBnqauTcs9vIrq586APE4JOw8u/bBMG2cQGDsJRK2
	lTdcoq5m3mSjoPjXMhyP5abXb8qHeJ9W6Xjgy8F9WDe3tr97gYCoeo9cSV0mbvJAw0I8Io1DzYy
	ulPLCyqlNxJwNPr3afoXMBVJTD1t9NGMpfhmcIqq8n2H5qh9Esp8xdlisivgebiUd3ZuDB6cQ+d
	AS5JWN7Edu8Ih85qjd8PtgsEYft1wDOTUldFA0SL45TSwqK+5X/sLyKhQWmeVjb3C47yDGH68KG
	X1MDDIl0cDiVn5Sr/Q+wQxrp8kYHe0nWAx02w92Poqxl976QtPO8Mp5eziLygT+77pLop6ll35d
	X5hc1LUciNtAqR1EPzO13rxmLTYm7n3qqkjADJNIVPkI4jJwKNr23Odq4JvIHbAIrZNq
X-Received: by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b5d70f8d2cmr8782114c88.27.1796611157603;
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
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
Subject: [PATCH v13 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Mon,  7 Dec 2026 10:35:49 +0800
Message-Id: <20261207023553.4591-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b31bcedbf55dd..cda5c143a7cdc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -286,6 +286,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

