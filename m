Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611226;
	b=n3eqAOjuVYt7UrOnU2tlrvOe9UtqC3JR+CiQeuhWfcH0kXQb+eKXoTQFUFAvvnC5q3u9
	 XSnWhPxgFucQtsaMtXozDkQoKn7pEmsZ2FnnA6M4OYW+xeKtcwc5eadckjc1jvUvc5AhX
	 0mJHUa0NvTxiALTLbZp4zCdRv5QjSlRDnPXK6c8OFi+tblalAWHr5gmN022sXpbQnKHJz
	 ljutpOoPSp1U1OSCc7km6Ho2Oi0A5JFohhYsNhJtjgcmdr1vAHsDDDWFR9iDCIRu3mpxx
	 zDWmfWUGK7IgFIEBQcBIlMfkhaU+pTNoOCEsz63ziY6OGxTmBZTp4I7hJeXpBIsInzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=SMcMov1joscxp86BxIkVxP8/kgMwh0UiRjqR11AZZHDaiufqdKKiHlFl5kNe126GY3Xk
	 GZXvqxm9d72Ul2O1AwiZbOgfJcCxH2O+rLzoq2WpbTX9xCLTCnBrrk9EbfPkXqk04QxHH
	 uoQD+5rzyx15835IHHowsj/8eqt1fAnqwA3GscLZ+U9QKX5zOHxMBI/LvIIbQqUyHBm6D
	 GoeC16xLuH1kzKb//NG0jjGF/p6fEz12JE2ocLwo4pRczH8JfPP2O/B1qZ+2NCooIXg7N
	 A6cTuXfBqhefUGa4uj3vZVpeLP+t2ENrkdmLjg7il4OTRn+eAGACuXcJI7Q54hm9PQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=X2BBIHW2;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB2F606A337
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB2F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=X2BBIHW2
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso3567508eec.0
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611224; x=1797216024; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=X2BBIHW2ooJeS4gf3BykUpvjDHh6a1HgdJYgClYzZrI9ZHn7pCKccKXR+a2wOqp3R/
         LX6YxGyRBaUFp6x7Q8IxM19nSHMf0qlUX/1xHdhkzFTKb53btfMOc2maJNnW2XNqW31f
         qN1x8aO4seGnIu6q5tiXtuRPMnvdWOmmntTLt09SB8Lkvs4weV2pOuvanGwQfN3+D+XQ
         LutpnUy8HmF2BL902RIfieTKETsoQsaJ5oJDYP6Hg/nEAVhx0yY2p0uOOrI8cX+zu4nq
         wN0GT7qRb0gzdkI0k4KfL/bOZDeCPlmVfuExnWcY6qwmfKjrsKrm16d9TFMJUUt3yMdc
         AMPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611224; x=1797216024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=L6sDiN0l5KNpV9E2SrQPCpsCI3CHMkrQUvrgxAUIOSQ5cNC5DeMFeNGHT8UfHmi3XJ
         zLEGqGnY3qHAK9dwKPm9ym1voG74x18e5hU850UFyTasKasOvvUxvD7uli6PUuVXhgDY
         maQ0dFDtd7lG+D2Z8hWmAYM00CbJmu4rnQBXeUD6AsqIxL8iCMJ4Lz2VHEOEsijrZtKV
         SVCU1/OOaDpqlfsuWLHwd+8E5D4/koTLC3cxkTlmfL8APFDGsEJrZv74UjqmYuj14TLE
         icrF+Tbbq4uqPKbnFApm4xcXrCNzkQW2CQY/4lv9rMJgB2tPf7C1StDlJK4hpWGW2DEV
         cing==
X-Forwarded-Encrypted: i=1; AL+hErFmQrnlpy0jjgNCDn4WRPG+CEqn4fIRkWIl3cVgN2lI3VmqNae2XzWnWmISV4c3sHQa1tSC@lists.linux.dev
X-Gm-Message-State: AB4q+uH/yXzS7IgXyNFuzcu3OTSCLmbS0inGKlnGEHhUEBqyA0IUQrKK
	Lg6FZpTvJFo2dWT5dgiiXf/WEHlqffNNVBIPnaGR2fYELc5mHMAVsN4O5no/kS6ikq4=
X-Gm-Gg: AZFdTZeBY3Lz9L56HViItets1UvJxtsf9JBYkm13Bw0dDOeZYUhOAS5Nqzr1r9Pc1zX
	i4K0LN8gZChCcH0YFdDsSmt48ipHDsenpyF2NCTOtZjTlsM5pFS/DitX7yo1nBnXpY9ER8ppIyK
	GSjMwc6ZIExveqWdbnIUhxSrOi5R1wfqIMB/Vm50KUzSRx/4zOSravXXDfHoFupO36jliqWgTSA
	JHmYy1GueW/OLsl8dAQXMTe8S6QyycEzUh2TK8VkihGInLtT8aa54p1Ia4a9zCMzNEQLYLhb0oo
	z0MKfCWziE9IEnqaycPYRR7i9uGFniXuuB7IKKhwXIOrcFWD/aY47QgLU6vZVUF2AD2wOwGMpmN
	HwJHif8XUUZ3VUn4BFmAjgkZXCEs2R3WWrf9yczjaPnjP21vYaphgz5I9x8fgqjZimejGxq0zE2
	4pH2jnNtIq5qgV5/SvLw5vY+76KlRZfOU0LBmY0j5sl25TFauFCvc1/TDy1zrT3AkYEZsclsHmo
	RnT2DkQ1y8DtuT0r87KWD8A9d6LvJtQ8Wdo4aBfEFsyTCiiZJ5dMvQICbbs7t8p7dla7BWizUb6
	j5g7njuh48xR8OpHkkBP2bhYc9Vv8RwNfRENfPLyxx8JL9fNRGxVPwprvvxteR0XyXeLzw==
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9697732eec.3.1796611223640;
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.40.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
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
Subject: [PATCH v13 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Mon,  7 Dec 2026 10:35:53 +0800
Message-Id: <20261207023553.4591-11-cuiyunhui@bytedance.com>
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

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5

