Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611143;
	b=oznA8Qm6vfFY4dGXTYKtEgxqwQh62mQTBm/uhMr4d/amojk6cj0jDeL8liSEYYw+zkHD
	 WO+11H2liTMnVF2qwbDGsDusZJeV8dRrEx4gYt/y1VFCjPPGvnNUhCeTcvl5Ny7CEX8gI
	 FaUxuDv7Jg5W0lDmQIKZ/DoH8aqxqToiWVuLuXidKWuvbQ9jNnIhgm3EJ5Rv+Yr1tCTat
	 nIJ6uSt98auBcrs6f5wVh2iQYeFKewj2KtY8fIkREzX3kGA2iUiaVrEULwVcWJxq1JYMq
	 uv+1TZvAB304r2ng16e32J1BB52uFS1ykx2qBNaMx78RZv2TpgqPaaAIjlpafdJu8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
	b=2a0HKwIeASBKOmeQmCQzxZ9bDTueECBcth1DglpM+e7KYrj5o4i3RcFUUcuVqnm0WuUY
	 8ZrCGkvpUDBeyoY3lrUHmo340XbnNFQKG92UEwumPMMcD06IF8gfWE3Zg7ETg2eBhWyjd
	 8MhR/1zt2H9CxiONkZdiHTnXNG14X/0FopOR0cWcFcCXRclXA5njUxnM+UYFbEjDbD0r5
	 YzKX89KZ3/S9ZqrnKPoteuETG/tk3b3N+87qUowoxFfNtSYGTGM1cqpR7yaLewkTAr/ae
	 1kXgEzc11wEpnANbZhVBEXRCbBlUHPYuhEw1ORPp5/v3Rc/Y3sjPKWMOOpBDZGwNxGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QnNtfDvH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7F6606A322
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QnNtfDvH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf36e63so4335041eec.0
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611142; x=1797215942; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=QnNtfDvHV6/qQ2rsrEe+NPB6HB8DJnPEx+1ewHRl3p5Q3YQRKNvBRlvx7a7ICrdFgt
         Q5/Br/IIFFsc8zoTttXMcy8Eq5azAPga0MmSvZCFNT7/DS3R6nbEZmCgcVJogAkHWvIZ
         Lvd+XRqKWQHfHvDxg3oviPd9nppdyARsZ3O9KS0OhhCdXLZs978gIeXvb4GHRonJMREP
         Sytjk7ZEstjELzZCT6XbdO+/OPNlrwHetNYQpchUygfjamvXjRrJYK6BgyQ0vhggXhzI
         w57IULJHZxIeEG5xeB6FjIyuB3WOQN79B7WKcHkgiFXEPjGPJouglYFbHooIZjjFEBxT
         cVtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611142; x=1797215942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=aLwFjRd8yRa9cMtoPhQsdSvgeBFFEUl9AKLzKMbQCoIodwpeLsTuXf9Rcz5EFILVdv
         +WYoXr9Wm0ZmP/GYdbVXZGQC+sqB3FPj0jsD49RsTTBV5Fe4X6lbT1YwxvSGnm8KnyH/
         M+batFcWU/CTtfc0X6WfMfp9qr6my/nVfzR+pTyXz6fdJozN6nQg4eTK2D/9Hklu1qhp
         ilfDlMB7tl76TEopW57aQQwSwJX/47pjc2SS2FfUI4nE0jGdUnpC+oMGXDLr8j0yM28b
         Bw4Y14H7roQEmDXjXOO4lGKXeHRDF9tYnh50we988HnKLsUvjH4IAZSpRvrDOOXiUzgL
         Tkzw==
X-Forwarded-Encrypted: i=1; AL+hErHDyPXp1L3XhJYXueI8KYdvzL7vsYADf1eJaHo1f6jEiEI4Kzt8gCeYFfOlmGUjNTuLswh6@lists.linux.dev
X-Gm-Message-State: AB4q+uEuUV8/FpPRllPkp0dKCKGlTCWFpyuapxTs9X17eOp0j/ExNA4Y
	qiXCRYRIE5bNAVvTEHndPWBjgted94Xdl/qbEk0efThMoRe6Yxg9CnrqTK9sh5jv49g=
X-Gm-Gg: AZFdTZdhUsuvaV56y4695MxjGxWTDNwu+dTGkYZ29LfnbXOeXQlsPcFVmLLKB2nXGtm
	hFuAy8d844A9PEk+GD8U4VJhg1whhlKgfhLqH+9uA/TKM9A3QdA8A9hjt+u3a2wRz2DYEax01du
	kResq5eqPPgf7kK91Cn0aOH+OhMuMLpdQbxW9/AV5AXvyP2+FJdxjuIUvye+UE14SHddbaOSJoN
	pt4G8F9pnNsx8jCd/JyyYdjnJuXPpCASkUUbhSoAVG5P5GdkJSYJx+DLJsGOXMj+9VMXJJEqNh6
	0j2Ot7hYBr79MBn6B1vwv/PujSIay1CjzQrcYZ4Mt36sJokPrS8NkYqi3jgsCLTGqUJEYB+p7+y
	2yZzO85eSLCpCve9kmhLf0fX3+lin61OSmU1sKSBhcVoVeqVNPE1eRUM+nhXWLCKR3lsZ9wnsJ7
	2t9ouWVu/aa8GzI7zz5y3rxCihxl8gMU0zqrxz0mJLXwVLQVkGFo29DnshuvQTZEWFnWMMSR2f6
	kBkAKXLQ12EEkApylIcwOb4ZbAx5lTqNsK9pvpWBDyYQMEEofATzBBox/vjGtVvFyev1maQfJjy
	4DC0BFNnIt98CA4wth0LVrMFy2W/weGXVYl2aXv04XIVITOyf1h4cOU3dU5KwsKojyZw
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr7840395eec.37.1796611141853;
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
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
Subject: [PATCH v13 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Mon,  7 Dec 2026 10:35:48 +0800
Message-Id: <20261207023553.4591-6-cuiyunhui@bytedance.com>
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
index b1ae9dd7f8b27..b31bcedbf55dd 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -228,6 +228,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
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
@@ -248,6 +265,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, val)
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

