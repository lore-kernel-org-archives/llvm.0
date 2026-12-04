Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374952;
	b=syvniKPJlq+cgBnPmpGD9uHxLEG0IwBRR6yo30GJcbct3SfpjcR+w7qyd0Sfk7gpgGnS
	 qFn3bn/vbw5HSH8fBVm7MLPk3e5brXohDXT2JY93dgUfFr1OyoXDespSsXadzCKPF1Sw3
	 UGXc8BjeCAL12gRF4wk49IvJ5R2qZNv/QXmWqNnoXVJC8Sp3WWSpZzUo1Qd06oxXoa1M2
	 Qu+qs/VA1LodNICx0SG3dIWlgjqJwA32ZO6L3awazHbBEYtt/ogHTzGp3/JNpuWGKEL2U
	 gQQbr2t6QxEJG97RDfZn6nrHVfa8+XxjiUckdjemKwX6O3ZVzSyqtA1rZUFS2ZqZasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=QrXQR17WgnW/EZ+piMl0zA8yHJ8iIaWsOgP3/n2s9J6w1mrc5a3c55jFaP37qfWVuBr9
	 htnge7pD2HX1SRzmCI5MaxnUnePw+fvgZ4SHgW/p0/PremGr8BnfiqYJ9rKwS7Kxs/0a9
	 4oRSmVjdEXnrCIhWX9cRHkl7WOfbwD7Dat0eEp/z2R+uJGTlXKKO3e5M72f9Pg1ncUMA5
	 3WsSZn7F78SECVsMTin8P+m5to0VLYC3nI0WIwhd6z7lhv28fcl9nCnXsZvYvsaqTMvLb
	 YH/JIOZLCr5FjvbslksGa3VYRY1v80VQirhIPtQVxgCVrzFy456wB2rWglUzZWd0H9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ISAOHj1M;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B055C606A336
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 09:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B055C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ISAOHj1M
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so520388a91.1
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 01:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374951; x=1796979751; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=ISAOHj1MJzhD3XoxjoNyvtNAadg2tBgVsGaKw+if/Nuv5PYxSWXp1gvaV5nKoRbaJr
         kmCUnRg/0gQVe6au1ZeX+UKjxJguPJIOdRoK4AqW4LhH18TMLunbmLp7IsOKtsc9jkRd
         KHrSJOe50p/WELUDuNTGq+cqeXkp+LI+2xwK20Kry5p0HC3gEx4obU9WRnHxsqlXUBFS
         TPFShxeWAb8vdvOb2aoatykPIp6hcni7WFGXF5rSCbVLMCe2Me+E6ouSmfzK3uk/ttSy
         G+/m91j1UMj1XBcev4w0s4QOKiuF6m+BYfA6evDej4317GISP8MVK8c09QUSyHtjNqYq
         LQMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374951; x=1796979751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=PVJReoYwunj9qbAtJEU8c3xXoLF70fIj5eZXiVrwNKmORuZ0kKgjt89ZNAaCM+y/Cl
         1zdodmpBpQBdjtQkIkwYW+9nfwQSjgFAz+dmqwbfSwB59VerxW8JlRVPZNeq2YifjDuj
         Koa8iW3EchQQrODch3MVkBf9S5uyp4tMxsAzCB7ziC2+lzvLlMizRU2CBLGn0ABG9mZW
         GG5cXUz3DbyhBlqD8tdlWteX4mDEGWKe35Jf+LeEQEQHCNXgvN+U1ONcu6NeNxUSc7x/
         7weMxmVTr7n7wuyTqrKd7cE00Ov2dMQwxOjD8U6/3IjywYThUxD6Tp8kHwh2m6eStoxK
         hkQg==
X-Forwarded-Encrypted: i=1; AL+hErHwCvKVfXO8jEM/rd+lTnAjQkEiyAxLcyz6MYG/GHIGziwCpLAKSY4C0zbpSCz3DM2l9FXn@lists.linux.dev
X-Gm-Message-State: APuU4Z+lpuOpivEIVIf1xfyidEm772pC7ssoCXlrEQG/zM1kXadpsYcM
	pWirqbWjqo/wSl8cgF7mB9SxeOgPS62f74GE3grO64EbR78NuXcEqsIuPLUveL6JYMw=
X-Gm-Gg: AZFdTZeMM/DG94izOjhvXtm+1/mQGw9FbmxE3oGFqCNt+2EZZEJN7M2CcyCQwQh/+UQ
	nV21syMks0PhscXChgvyjB+3de2cNob+77apV4DNV34gDbpWvSAnFUzUXW+n/2T+K3uYgoEC1wK
	v+73Fm+Ft2enZWwYTDU4Z3qzJrY0GYHPfU0BP0ax96CuOVPKjfth1d+r6IqccxmyQgOUgu5OWHT
	HzAVxRMuMavTfNn+fvTIF++wkivBBOgQ6vxyM/3CUjedI4dfvUcPJPWSghlbS/E/uHZk/tcto5M
	lOlSqFhr2E/4OU5HCzwccCglrGJLdS1Ryd7pOBtVSZ4/1j1RiMX6zUHybG4c1+eP5VOnZMCTaVA
	2ReUeIUU89sw8/+mdv12BoYjgUFqb28nzJMs29h4y854ZUYS1IMYy1XywSbVqP2jUukblCvy/3I
	z1n8CDl7PnzlBY/MumaoLCUT58v+8eow4aWsPqqz+Tw+rXD9fbmcXVJq2THdaUTS0+S3mRut1mh
	acyhGswpw6iN6xFKa3dEDz7bJinuW2TaQkQpR8V2QYVXT5KfKdYW+q0k/LkAk0h4d9PTs6pinAl
	pSbmMkeXxPPEjyIs4DgxP51bbgewhWHGeNOBGALHinMSvdEy+m0izkfsuK2Jj2EMMzo=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr740139a91.13.1796374950639;
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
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
Subject: [PATCH v12 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Fri,  4 Dec 2026 16:58:58 +0800
Message-Id: <20261204085859.42277-11-cuiyunhui@bytedance.com>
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

