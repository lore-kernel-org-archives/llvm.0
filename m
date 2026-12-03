Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306223;
	b=nk1qdsUEtd6r4tUvTVuADpAMNRtF0O4GWiLs4KvuzlGB1VLad+DAEPWoZL86SppIP697
	 UODkisviqLr7hRceMuEECy8r/rrUb266SGT4eghZxAQBHzZpwI95PyPs9k/J2N1lJV+T4
	 zDmBpRy6iLEwofQf2o4lQ6P5ELLchEUfhHmG2ELooupdtcUwB50XbpHFeIeiXej3MgsS3
	 67L7GKuA+AjjZzf1gMx4XE9GqlLqhq69DzXaCAWi4ElnAWhaPpG+XS7yhVDIglgykUr+Q
	 2QiLuxKX30fNUuVinfPKW7IGrkS5SUeR8tlJgQTOjdFrGfuptpeZxI9KssbH2Lk83Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
	b=AFWYplf8xnfoT8uYoMTMfDS/QLbVgcC5/6XqQhjyNTINgLYaOsuTmPpFtxVROfHJt7qi
	 pnlia8xGDDdlQoZA7tZYQxRTAhpBV50nDL1hxvJ5GMI4fXOV7sAeipqCHfknXdRMjWbVc
	 MN1RB0aDGEdf/WrEfQtVeB7W7Oq3AN2x0tbi5gTZ+KG6tlO5vGTanz6v0FPna0WohAjO2
	 6v3gpSMM7707GF8dtLW4GISTs5J1x7PSXcORnRgCoLsvPaCxo1jfUA/SmALgvtMy09/iW
	 SwGNJA2eknsEkHojyUdVqmlKrAfUXDNDvIA9fqUTFaJiNYGQFRDoR7QoY4xpd1BbjCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UdVUPICO;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81356606A333
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81356606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UdVUPICO
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so7697605b3a.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306222; x=1796911022; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=UdVUPICO9JCaHoyXQXMIIzqRMTmEt2YizCfxCoEHoNIX+rByBixldU0dQWyv1vEzdB
         5zwPFaCIR2WrqMuXMFvkERzQStYCh9NIjalX9TmcLcekh0nR1jiz9J0/PUYgEqBmq7Se
         rliPxpfmImmpmFTpESrLLvx6B5LeI2VAFY1CjKGGGGfCzd0+VSqAuXZ0p8+ZLdRgKe9U
         9wc8GlxOfqi7Qgw5X8oevHVxiuVmEH1O2KHoPIcAIyPw2WGGyxHcdg6uVyDL6TO/CoI7
         Q8gjwDKvXMSYOSFkCWTnSeL0XLPy+T4JGqggUOsHL/8I8vRcff+e5cGi/UAa8a25Flk4
         /gdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306222; x=1796911022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=TQOaTRzE3pLiKZnNCRhQvFFzAVioFxrAKn1V0vZIG4cy9RkHUbrzgam29NNSynKMHG
         QrnJs8/6ddxbTeQU3GhcWnuqFUs0qSd+X8REI/x1TIAdSXVONf5tfeZ1Q4ur1T/w7ec9
         S04Oyabg9QVRHpGryB6/INuiUFi6k4sopxU4ZUBTjJc707jI1xtkdtniPZIEmHItWgfS
         6dXZO2BHEOdQqdDNhdjzSVDSQgHXdjzO6gjmxVYqAkJrxQ/6jsWxVmjv7j2w12O9svc8
         NZGv85IWfXgululu4w9LRF2BSn6we8tXxrS+pdpcqieeaJjsFKoDJiAkPnk9jpDN80ED
         dsmg==
X-Forwarded-Encrypted: i=1; AL+hErEOw1axhlBZCiqCFfn1scC6Q6FKuFOqhY/kqKYDbglia/YGmZFxOWhTGaeO8T+1B/usg3W+@lists.linux.dev
X-Gm-Message-State: APuU4Z9DJwbZLYDERdlsxWJ3OWVo/KOm9itnMq/vPtTZa1N9nPOIwInj
	AwrWWjJzT+BhV08m5mfxNk3vPBYUXpkfoCa6jOL6+ANLDIb11Mpb6rhcziuFI2bsr5g=
X-Gm-Gg: AZFdTZcvtgsxXuaq32TAsQYkT71Ye7XI03rVaxf0dIPDZv/HqSQLuOIx5o8SDSOrQ9L
	POu18BOitljPBJnUKWPGy6njLayqzdvUht/pCRz9nqPaW4jqOSYIlVKsxBzh9kOlosi5AqtrPPv
	yrBzJYYv7Yj8ocRju4YeHmNVm+FKHy9tUmi9afQ6d2XqK6DNruW7c2ZpqCJtzQAflIhB8XydhAM
	gBTAtvzGaYWdKxi59p6RU3329zT5Wx2hUsncAloG8N5xgk6uihm3mCORV3kNAl8FAqZ3ccu35m/
	h9BroB6xVDCONr5TuhMrKYv6MYhK6mNZVUKdVTEzZGRjAl/PWcqBlxi4F76sU3xzuL9GUmSXH80
	pI2lKIJJB9npqxPKb3+aUxfHTTcGAWscFlibiorrO9E0mTwtwQul1/EmgYJy4SEyrAZG5VyRprR
	ZvfmE5UdgVU1JpBG2v/I1jw2QJnX0xiGUitvqVAgWiPXVBEHgUeC8O+QscGQT+cLlPuWcClanLt
	mFZAOkjoQ2+IyRPaLtqNiABz50nlBngoaF9kv0xAg+lM82HjVgVQ5UOr+xbuJqkFAC23DC+1qgI
	PIaIT7sI25/yipnDqBpVDWUMzie64pztHulDby6/CoHVgXGfI9T1MFs8ZlgUHKHW1Qdz
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id d2e1a72fcca58-8c87bfa766cmr43327675b3a.22.1796306221622;
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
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
Subject: [PATCH v11 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Thu,  3 Dec 2026 21:53:24 +0800
Message-Id: <20261203135328.32990-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index e39210ddd5026..939a0fef7246c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -279,6 +279,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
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
