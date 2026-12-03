Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306205;
	b=Dv7qw03SwPXqvice9KWbc9QkJDdBS3U18KdLMM+5jO0y0R8W/hU/fCtlEa8819hourKP
	 WUL+nndJAhZtzi0UcOTJxNvRMPrRH4s2q9CCJzTOHeMy0S1xFCtbVzOw5Mx+hGQakHFX7
	 AgU/lIVh7Ydln6AEk0Yj0sd8NdVSS7vViTB9DE6Pp+qJm2rypvhcX8gbvRGQPd+RXXL5I
	 CJFT8EYets1qR6vRAcFmuf4SXxX129wMnHwLq/+VStpHTgQtom4cUIQI75HFvH/YrhhSN
	 WqALzLvFFS4JxBu9TViPKyGsKprhbAYePE5fmMJ2Z4O9wuPrrgIrt4HFFpjROaIeNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
	b=HgBXpV/wp8wmPf8tqXfk14RgL3vSh5h9F1A2LTy2CjmIvDHnPZUecllAsw3nXqXjR1Mh
	 CItewfSYR9VWqwsMfViS8FMKWiKJBHKPLp2fNN6kHmui+95+p08teUyksRhM/jTx3vlVo
	 hNEe4IzPk8/SQzjRUdGmUj4FQZYjKK/3tmRXVCl9c/EyEo5YSFW3Mn/RvmX0ulYNu76Ms
	 7cmY8rVqDpOcb3MI/DfvpFUvuu6zKzIxfJatQ1mD1QyV1S7BgRUpOIi+TzdJeLPQvyo+i
	 narc/qcYeXcXnVzsuyUWI83GgHdjZ4C7pwH6wIgxmV+PvGcPSTXLixvy4SLd1HwgvFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k9nFfN96;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB5F606A330
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB5F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k9nFfN96
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so3891701a12.2
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306205; x=1796911005; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=k9nFfN96B4q1Kzd5Ait19nmoSnx4q40mPq7Ne1jnHCb6CQmkJ0fzddcDje/cB4hXtX
         3MvPpuyOIm+RGvfJqzbAKtQUrP+41hRjdsfSqCH+5KN9eZiyKK74ieMRRqFr9OgBLq3B
         qUaXPszzGFE2cW/ZSSVAB8My8NhOc5SGbKjcRSe6R7sADNVbo5vhpcpSln2QHewT07bf
         wF3nJxWZHrz3xQQ27WX83fb9NjD4bzLjK4U411M1fhW5hPhieNyrHP7JA21/xdzGaJuj
         oDMGl34kI+mf6HTEs1Sjf+zkYxBVSKCuLzbl4rcVLAfgrkUkWh94ijVzIs4v73TMBDPQ
         wcTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306205; x=1796911005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=tzafsvHWDQ3HlWUiwkVnM3bZPPL8OnFfecIyMm13rLatURAjFxjcgwy4rDWUJ+hZS8
         b0xdTpLUSEgQp2xhkXMLthAgJ/hJF95zctgcx2MLHqmnohlrkd1aytjNGHls2fVJHEa5
         xyOmqInPE7udRsdHoZCNW3Yg+79tYQ+1aiW6q5JHKSnc8du4Nxno7TAZz0qiVvhZyE/w
         sqoYiwhjZFcOabjCP3QQQnN2WsIpEUz5aFpsQes4a5IK1A6d/cMCiOK4BjNCg2iAwxah
         t89lwN59E0pBYGjAsBFNSQoLWzPQTSAlyginsFuYGBSVV6y6Orlc44nS/Z2E4wccfJPS
         X1gQ==
X-Forwarded-Encrypted: i=1; AL+hErFU0ffPrPyOr/59tXORtiUvoNGSC9acUPPl3y8D20l1nHAJm71Xh6Tbkxzv0qWyyPo4rEOX@lists.linux.dev
X-Gm-Message-State: APuU4Z+QJ8giEomxGhoZFOhnFsB9rtOynOl442OnRNqVWVq1kENUmhX5
	vLz73nQK67xS/k6A1vRz/Hgixma/NHlSRVloJbnQ+H1HCU4kLXX2tVcurJd4vP5EJhY=
X-Gm-Gg: AZFdTZdv7TUeLovm/SD6MLah9ZRGQ0qmReDMiPMOHg7poRLR/03Ll8yFdaq1QvK4rko
	Qgq3n9sR162EWGwgOmT5rWQ6wZMy0eE//Wq8Mr8XC85K0HgaZApL+RnmIX6spzSbVIdQJj4tZoj
	lxU9085oB6qcKRKPXnC48yTpAQPktwU1tYYYpiLrLpSUVZXJawXLa9jQsg5adi1yjdbcF3ICl5g
	kQbY5XphGBNJr0cwCXQlyEQb6e6TVITQSCNO1M4jhH9thJHkrZZuZk1reaKCQeAgQrBOv40kr3f
	KS79qB+fqSl0MuPYoZJLxoq55b+4jkjQu8bMyuB33LIVxHdE1nioSd2Q0ST03HZaZUfCtTEhH6o
	hkMX7oXWsrNOiR79rB0tpoGDLtIImfYkY73QYHEXiANkfXZBzII85gIZn4WW/K0hlsfyfteUj18
	xze8kzB0LjssiAQNNT0xJEilTF+RINP3vqI82ejFctEZ8R+ZiThSESuhBjn5vKNiqBM/b2FUrM2
	z1/uDfvP3UFFTFNOr1CQIMvQuMTErCIGCwOAEwnnFTx1cNnWiazTnqc/w+JbYS9DTegO7aD4qup
	EeVn+ThGG8af/1INvnSmaIa5mTjQpp5NA6h+fcMEWLHkmOnMfU8jX2ynkUU+jBkC78OVh8LWPDo
	J5vtazlraIwx82A==
X-Received: by 2002:a05:6a20:a10e:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-4014c94a78bmr45960052637.22.1796306204649;
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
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
Subject: [PATCH v11 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Thu,  3 Dec 2026 21:53:23 +0800
Message-Id: <20261203135328.32990-6-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cd88618889494..e39210ddd5026 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -221,6 +221,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -241,6 +258,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
