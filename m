Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144685;
	b=a2sK0ODrwpJRNbAaqCYg0guiWbU2caBi3JjINd9wDkyPgTVmh51mvqpuaK2MkPdMShE+
	 GofJHLOURMcMUz/+lHeX7mHfZuvAeaJjXtka33ZdYbnTmFflSPQu5RhyQx31x/vz/YVJg
	 JC6pW/0zzA+GYqdfzMRrDkL638ucK1kQdahX4MgpFN8Abm04P9FovGNyCb9m/65/kwSYD
	 AzAgtRJY5qwT0GXG41Vb7SyLYnNxFvClRAjMpfsL9Q5lQXc8zXxcgT2gQOY0wSXRovyco
	 EqbIev/fQg1K32Tr4ReJLjDUuOzW2zqEe8bVYnZFlj33M6j804toxRPd/3doIkMFWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KB0PqWm1O0wrQGR5NpqN4xFKZ6xVszem7b3z7jE5k84=;
	b=AtjLHT2LuvE9dsxMuYHHP4ZXyUMmqcJoeJxGHvEsuz9HsnG1Wt/RndxpkiAlzT5csSus
	 Ohe7hlgxBmWc51gIBC1KcCAjtAFFat9Mp/NwffMGJIsEZ0r2K0BGxMTp9Asx6Kpp6qGo6
	 SPgMI/QkphcpPx+m+j8gtRW718xK917gMHL1Rt4D8S3KI63GSszP9312ey0mYr7ZtDF9s
	 PzqnQvwiEieX87XpzwtOhH1u2+Sr5Eq5rGPeqQiDdHtJRWsdaoj++2pQbur2w2AWNV4Wy
	 KKlrvYnZvZkFnNquJ/xARx799MZ9lbCzW3Dwo0wO8rqHoPSUvlXXUfq6fdUtsLhNZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXASShpr;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D39606A327
	for <llvm@lists.linux.dev>; Sun, 13 Dec 2026 06:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D39606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXASShpr
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so11929865e9.3
        for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 22:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797144683; x=1797749483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KB0PqWm1O0wrQGR5NpqN4xFKZ6xVszem7b3z7jE5k84=;
        b=WXASShprr+octmn5SSlpBpNrgA7xYqtSqCNTlndBU1xTf2BDN1PEcSwXlc6CJWOaAK
         w4fKIjnPpKO6iqVRNGX990WYqT/umEOCKfcRzKinGgn/UMd48rs9xEFf5UrfcvsCSZoF
         w1Kpr6JlVzR/RH0xp6h2dBOEHIhl7FZdLRPYPDyctPoL72J5k4cSsjaPNagvgyCeDovh
         3oUN6J/ItFcxZpDKeCKUDNejpG1oO7IQbHhdm3h9SPr6HnCNZ6Fd3qME5kbGB+slAyVp
         61JHWAf82yfWrAhTyfjE8XBa2sleCZt3a+1Pp+e1Ojm0pZK+CTg25kHl6mKRKvjTFCFW
         B1iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797144683; x=1797749483;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KB0PqWm1O0wrQGR5NpqN4xFKZ6xVszem7b3z7jE5k84=;
        b=q+q6rLW4bedUQm91NdJ0VCgBgUait3R734jiiOYVudoxAeakzQLhodGTyb5qJGl2KE
         TXTTXz7r1Tmx4nVp7cmY4Rc6eebvn00cBcQGOaBsPDRi9crPCZ5+ptEfTik9wPpHx5hf
         yGOteCX5PF+wTXK4sYcn91UlZcE3G28MVEA3kA4b5aoshrPFTrVWxfIvA5e4EZWiUoSp
         VJB1z40i1TgMC4MSvvHkPh+htRwF8/qMK/GaRrMg+B4fWvM7SRMjIN8btMUyH7Z42fKr
         DO3Uror+dqU6BtGgWQYYmfl0peQXXKHkDxSRfINx9t6xUY4zFXrCcu9nSMrTCEA1O1mR
         GqEA==
X-Forwarded-Encrypted: i=1; AL+hErF94KC7LkM+eYhMsUDuyfsr6lf6gZE9LUx+XTAeqQMA6iDCyY9wOeNZsEaNrbKZ6R/MqR6R@lists.linux.dev
X-Gm-Message-State: APuU4Z/9H3FmA4o9ITvj8vGnxT7z93gAItha4k7JRvP6tiA6awOXQs1i
	EqdpMM4BBhyqhOatduvwqkJHxqxALRGbGFfOGzISSH2RRdqoDAb879W7
X-Gm-Gg: AZFdTZctgjPGEvX/CCAvCHnOvAIylC686iVgF1KDJxMqYA+JdJ8/tH6zAQ9zzmqWjm+
	tivopatvsfaIwK5oRZmxpPlZ/u9aVeK6Zt3GrPAAt7P8kacaKZ9PLXlz75oiSbeIzOi6vyLG4Qu
	64QDDOm/USUr5uvSxA2v9Evs08bSMzuU2/TqFw78SkU3eCqMJWsN2tyBtnW16EZev5LM+9+K2v6
	oFYPC83s39gtDZ+h0ijSlN1eBjA0KfyiK1VXDjw59t5dvUEhsCj0nAYSCZan8MfueNnK/0hg6Sx
	qAqVPgYNufHQUZiGcs25jghRvWVtfn8tYu8YovFwPFor1sjCH0NYReDZpbp0r+zZZM95nnyBdfr
	LVr2PW4IwiwMzSVG6KElvxV9N/gG9sjKnmqcXO0YYIeY+0F5X3w51NBLCnpqvqlAtb5IXxIp6Ib
	C2G4KXVonMLQsrQ1JQn6016leHCzyFlzk9OXgzHcfxEqWC0usV8Kk/jKxt6gAC0ZCGdeYOitRA6
	dAG2DaBibXv4uMGwDI8dZPj/MsV2azipcnTGTTYkHiPWF+9LRgntnZ+KoE3pquI/sW4UmcUtyXD
	2HhDyqqRRg+FuKJ0vyWVPm3VfsYh+yF8P+Y77z7JkogDMkadMAj7wAleqiB7bibYRhXvvLDDJLk
	8FLeSw47LUGw=
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr19656565e9.17.1797144682830;
        Sat, 12 Dec 2026 22:51:22 -0800 (PST)
Received: from box (078132001202.public.t-mobile.at. [78.132.1.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm184146745e9.4.2026.12.12.22.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:51:22 -0800 (PST)
From: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
To: x86@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com
Cc: hpa@zytor.com,
	peterz@infradead.org,
	ak@linux.intel.com,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	joe@dama.to,
	youling.tang@linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Martin Leitner-Ankerl <martin.ankerl@gmail.com>,
	Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Date: Sun, 13 Dec 2026 07:50:42 +0100
Message-ID: <20261213065042.1586041-1-martin.ankerl@gmail.com>
X-Mailer: git-send-email 2.56.1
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

x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
<linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
-mno-sse, and clang before 24 then drops __builtin_prefetch() without a
warning, while gcc emits prefetcht0. An x86-64 defconfig vmlinux has 8
prefetcht0 with clang 23.1.6, all from inline assembly, and 62 with gcc
16.2.1. LLVM 24 fixes this with "[X86] Use prefetcht0/1/2/nta in 64-bit
mode without SSE" [1]. Also prefetch_range() is empty on x86-64 with any
compiler, it needs ARCH_HAS_PREFETCH.

For clang before 24, give x86-64 its own prefetch(), a prefetcht0 in
inline assembly, which every x86-64 CPU has. gcc and newer clang keep
__builtin_prefetch(). Define ARCH_HAS_PREFETCH for 64-bit too. Not the
32-bit alternative: it becomes prefetchnta on CPUs with SSE, a
non-temporal prefetch, which would change what gcc builds emit today.

Afterwards clang's vmlinux has 55 prefetcht0, the new ones in 32
functions, e.g. __blk_mq_alloc_requests(), prepend_path(), __alloc_skb(),
tcp_ack() and the receive paths of e1000, tg3, sky2, r8169 and forcedeth.
gcc's code is the same as before, object by object. With gcc,
prefetch_range() adds 16 prefetcht0 to hfi1's receive functions and 8 to
scsi_debug, which a defconfig does not build. Youling Tang proposed to
define ARCH_HAS_PREFETCH in <linux/prefetch.h> instead [2].

Joe Damato measured an mlx5 receive path with this patch on 6.16 and
clang 21.1.7 [3]: Xeon Gold 6548N, ConnectX-7 at 200G, 24 queues, XDP_TX
at 18 Mpps of 678 B packets. The two prefetcht0 per packet are the
existing net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear():

                           before  after
  cycles/packet              2423   2046  -16%
  L3 misses/packet           2.12   0.57
  softirq, % of 24 cores     47.3   38.4

In a KVM guest with one CPU on a Ryzen 9 7950X at a fixed 4.5 GHz,
clang 22.1.8, 6 boots per kernel, io_uring IOPOLL reads from null_blk
take 2.3% less time per call and getcwd() 40 directories deep 1.3%
less.

Fixes: ab483570a13b ("x86 & generic: change to __builtin_prefetch()")
Link: https://github.com/llvm/llvm-project/commit/9682f1ea33e3f15c40b0405d03c7571465505ac1 # [1]
Link: https://lore.kernel.org/20240529032059.899347-2-youling.tang@linux.dev/ # [2]
Link: https://lore.kernel.org/axnRUyNyQNMUXgh2@devvm20253.cco0.facebook.com/ # [3]
Cc: Youling Tang <tangyouling@kylinos.cn>
Cc: Nikolay Borisov <nik.borisov@suse.com>
Signed-off-by: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Tested-by: Joe Damato <joe@dama.to>
---

Notes:
    v2:
    - Inline assembly only for clang before 24, as Nathan suggested. gcc
      keeps __builtin_prefetch(), and its code is the same as without the
      patch, object by object, which answers Andi's question.
    - Joe's mlx5 numbers in the changelog, with his Tested-by.
    - Kept Nick's Acked-by: the inline assembly is the same, only the #if
      around it is new.
    - Rebased on tip/master f7cdaaac0596.
    v1: https://lore.kernel.org/20261103060658.696994-1-martin.ankerl@gmail.com/
    
    Code generation, testing, compiling, analysis, measurements, etc. were
    all driven by an AI agent (Claude Code). I have reviewed the results and
    supervised the process.

 arch/x86/include/asm/processor.h | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processor.h
index ba2e8b71a39a..8e915133a69b 100644
--- a/arch/x86/include/asm/processor.h
+++ b/arch/x86/include/asm/processor.h
@@ -620,15 +620,29 @@ extern int			bootloader_version;
 extern char			ignore_fpu_irq;
 
 #define HAVE_ARCH_PICK_MMAP_LAYOUT 1
+#define ARCH_HAS_PREFETCH
 #define ARCH_HAS_PREFETCHW
 
 #ifdef CONFIG_X86_32
 # define BASE_PREFETCH		""
-# define ARCH_HAS_PREFETCH
 #else
 # define BASE_PREFETCH		"prefetcht0 %1"
 #endif
 
+#ifdef CONFIG_X86_64
+#if defined(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION < 240000
+/*
+ * The kernel builds with -mno-sse, and clang before 24 then drops
+ * __builtin_prefetch() without a warning. Every x86-64 CPU has prefetcht0.
+ */
+static inline void prefetch(const void *x)
+{
+	asm("prefetcht0 %0" : : "m" (*(const char *)x));
+}
+#else
+#define prefetch(x) __builtin_prefetch(x)
+#endif
+#else
 /*
  * Prefetch instructions for Pentium III (+) and AMD Athlon (+)
  *
@@ -641,6 +655,7 @@ static inline void prefetch(const void *x)
 			  X86_FEATURE_XMM,
 			  "m" (*(const char *)x));
 }
+#endif /* CONFIG_X86_64 */
 
 /*
  * 3dnow prefetch to get an exclusive cache line.

base-commit: f7cdaaac05969a8ac81f83d6c54fb01b0ac69c62
-- 
2.56.1

