Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306292;
	b=oLnN71UaaQhDN5c1lNdHuYP9nBaFIiWxcqd9aSdbc8ZwQXoc+NoH6vwuBqtGoOx6+Abd
	 HvQA4fM+YCwNhVpqmC0k6gFzEt/g3jHuERbFTwZNd7U0Fn/gC9mWG9HnFxsyP1dBepylb
	 0a5X82se4wFI4wW2D+PLFawM88DhLHwjCklL11fjX/HI0BDRhgrPcnwG/oQpUvE7lUrOu
	 t6NELfEiMJrpKz8UqaBLhOG4D5bXXcd/pgAYuZTWk2RxHqYZPQdGWaonXd6cylwVVJ7qt
	 65EmS7MkV12H4YW2pbvulOYtu7P5eFHWteqZZTgiwQ93z8X/SZrZGySnuXBY9pvNPmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
	b=Gm2wUwf4jLcIqbVKMHSHoA2H/Zvevoi0sS4lOJxI/VkOUXUW+6ztPYLR6u4xCrUXsJIn
	 CE0aXuHXQBtW7u0znQI+I2Nfxh0YvqY0AOmxy/ZRwa4FBoFEoSPcQzR2DWEQduWbWrJ71
	 39rpiwl51wS1OQU8Fuf5nb8K8/T1LO7lDj5LscM3V/jv7S7v16kvAzXwRAjKWNCFm6o+i
	 zRiJZYBYCnNPcNSeZ2kWQun6THIQja9X82No9dykdOV+IrDUmHeKazg5hJAq4rf8Xpr8H
	 U8Ml4SMdzQUi9sUpJLpGnG6YJjd2UajcjR754h7Xd6aW/tMjnkT/SqUwxLNnBqaRovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QfRuTSn8;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0489606A333
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0489606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QfRuTSn8
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso6269475b3a.2
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306291; x=1796911091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=QfRuTSn86sXEd5CNAtkIJIJmfmnN8LtWnAf3ZArHYKBugI7pPxH6IhBCZV/2BO2ZRr
         msADCBwh0xuln+DiPG4SljYeNeRJDgKdw3x/7Nppp2xgbkfdEsHZgaViau+lG4DCfrlb
         NePPJQrEFfcyftsSAOGz/gHBUyhMZv8uPWEK8QmK36oJunFeYKPCVxlzmSgHYKR7gEfo
         Cy1mD1mizaKrHMmWZ9ZjQ+jGrFRmhOKTpRHRcvVlgpJ7BilSf5q+xvCSry2cU3RZdxgA
         k7isIJz7Npoo+JjTg2kShp8N1IicbgGsmgzqQ6kqu0RN2dWsafn+r0oeWATte/zPVo7g
         9uHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306291; x=1796911091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=C8wAvoCvSdIfAfArnKx0BDcu24BvD/F5pKOZE+sVMVYv7nx1tNUMbrmpJQBHlc+99i
         me+J10vNLwgwwK5V6g4PGxJcu+yEEL2A0+K95PiDTyJWz1xDDRJkpWY26Fqb5hie/oJp
         zadvinh9VK588cusAOScLvjIbVoICH8TNg244rAoAQJQu1en8HG0GavtGK/uquuejNqc
         STe12j33aZU1Q/nu6w5L62Xtj6tnDiQoV7z8BDtKy0npmYBiokY4i4gWoS0ylCE7smnS
         D9X8C7MJ+y6FqzBGNIVP1Q41ZFayBnb1JfriNgOioT/pizyVkIJhybgwi5ONXLCAU/0d
         1Atw==
X-Forwarded-Encrypted: i=1; AL+hErHsa7HBcvICzMS9vG2qXJlcCk4aURdrL53RlHtfillpayFe+fnpShu3V1Tg5Z8ytCO2EQx7@lists.linux.dev
X-Gm-Message-State: APuU4Z95qhPuQIednG8sk+RUR+9rxF3YEf/W7d+oMh1f0gXmnJLMyezW
	spzPgJ6JzgJZzFfbuWsaiOCBvU27ZsYAj1LFSNEbA2C3H7ZMm3Ja1QXiVC9cW6cVqfs=
X-Gm-Gg: AZFdTZd+Ju82Zi1nDDjaa9+f3BZxoCgnbRdqGBUC6MWajMX/Reexw8JunV2NyL5tA6X
	9c/dJ3gSO+TxbtMRCAnZgHG46xsaz6rsW0KHKXqmp8d/vfAnHGU0nWuL7MXZlntvs5dwrBTfYlD
	6ecNWJMBxXLgKM1Gq7z66Ulh+sxJ6vq3N44vZX8EcfUyJxXk671UsxmhkkvhcHPtkOBCWaXY1Ls
	3sVhJiqw9yW8KuXebx78iBiDExeelOyV2L8c+uk4mt1RTx3a0BMMZv6Y6v4EjnVGXVrtPHZ9jge
	QDvgwOwh8f7kJCnlz7J7+etB/C87j3WJ+DFoFKJX0U1DYy8Lqhp8mAR9OWqLWs7W5/VCcqOIww2
	dYzY9jdz1PL+f+wpN26WVCibpJ8OqrXQvWt/oc+F/RllA8RG/8tNg3ALY0mAuhaXalbc2GLZYyG
	C3w9jBF//WTWjpkAYEY0uOsxBzT254suImc5praUhkzE5BiJvIZKC87jtkLzET/QEDnMWlFn0Jx
	8aWqUiPIZ0XGtX4EJjVinDCV6eq3jY+8Gjbob9ImS25EnmShOpV58To0u5XXwpMqHtcg1zvJUgO
	AXRuiNLS28Uq6B2vgh2PDhDeqMn7oyTh2zMRg1cSy8+u3Rb9ZK0xVwfpRqxjfDcijntr
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-4014c253962mr41619162637.43.1796306291061;
        Thu, 03 Dec 2026 05:58:11 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:58:10 -0800 (PST)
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
Subject: [PATCH v11 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Thu,  3 Dec 2026 21:53:28 +0800
Message-Id: <20261203135328.32990-11-cuiyunhui@bytedance.com>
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
