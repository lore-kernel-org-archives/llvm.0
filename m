Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939052;
	b=ZdNzT7BKY7X4YXi2dyU+pGQlVluLhFnlmp6GvFDwTTZsjlk9vnini61QcrS7cQZkEH/6
	 W2qtfCj+TnivGNsPNKgY9EBiP4GIISIT2cWitV/bfYAr3Z5gVZLflHb7RcQdMMrjJpj9x
	 KExldnCqoAWtTZNMabjUYe63PQkEOIeuqaNFCsE3sbJL/Nu5ciPECHipJ+sGvfxnBPf14
	 ygAm8jSrNHDEhvnSnbK0T4rsOqU7huTptFZexSEbEK3z67FgueONa8/wVLdD0eFGp6pGZ
	 jUfnxMB6Ct19xMxLsKrq4Kjgwf0p9gVAz7eUF7Wvw8/Q0oK/rD7WwKiXFaJWiazgkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:X-Rvlab-Draft:Date:Message-ID:MIME-Version:
	 Content-Type;
	bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
	b=LgPoQpIO8tp2FP8BOzrnvdOGq6MyG8EWFw+nxn8izPEJlyshQCzRbHnT8wgJgdNTPVVb
	 3y4YkOGPavUwv7CDAdDG2/xlIc6NSrPaj5qSEjLcASdbto+SnxGCwRrd6ZS5hZJg0n/7E
	 uRHS+n0PW13StitEEHstkdYxOAphoM1ZqA8Fi5Onkr3FpyE8Q+1urHj/NvY2Wh6C+q/u7
	 fGk1MW6r2CQJMdyWyjLsUb4XTH4IcpgtZUxH8BAbGb7jJqAZzCkZvlVRzcfI3MI+j4ITY
	 jjWSiXHzIV3YdAU8Up7go87RXobvT3szr+DNtUQMjrwqot12e/xQyKNY+/ad2e8ajqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DDcK1vY4;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6067606A31D
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 21:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6067606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DDcK1vY4
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b6b22be970so54951b3a.1
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 13:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939051; x=1797543851; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=DDcK1vY4uASYykOLSEhcptozG/F+cCnePjtFmuiw28NnP0KFltx2nu+cbkc8hnot5s
         OTn+cwAQ0O4JIKdUVvx6+ZSp+qEJ/uD2aI8KZE1yYZk7zJcr+t+urb7tnfEwS86fHdyr
         wpa11fiORRb+Ps6AuFnXvTp7bvU7QYXQZygJMtHCrNnfNgSN9PElwZs4trcce54YzUGV
         YMKfrF750w/VfEeh7RsOBYCWFYk7U7I+a4B7z87LbnTFKEhlMXVITL/m60foK99cFwMH
         SSESFJIt7COmTodBfqFsxXmq72N4ueGo/EpZp35iIi1SxcBVgKDfA7ofaTeDrtp7teCM
         pV6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939051; x=1797543851;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=smdsXXdl9CQEkbeBAUadHU8LwjctNWb2e7A/lqcu1CVYnjY04AT4DgdbNl3B3fmmiI
         kwC3IDYxpDgwZyiC78Y8VuZipA/8WKg7GmfdnKaIi/5aZQ42DKU2Tk3jQWX0k7y72Mw3
         6Y35o0PWBXlcSHYcx743dAnjFX4q62vh7kBeqlfWdNMvJNgwA/2yVDGOZ/gaJk8nQ1Le
         JO+sOZfIYH84vKRokq+MrHYkYJ+z+errDPGqoMVKLwPVVHwzy+TPI5wizbyedSuhTp9h
         y9zjcRQ10WS64EbMoytpENBuFxN2Pbra0xiiNnhel9Kwh/tvy+bACEyhLn8NQ+ilqd5i
         pfCw==
X-Forwarded-Encrypted: i=1; AL+hErGJOUrEYdi4ga0vzrL2EjYh0/XDxqVIpABWoVWhyeDG9vo7ynpizXyxfWyaPyhTyRyOm/O3@lists.linux.dev
X-Gm-Message-State: AB4q+uE79N817CBlNn2iaSsjIxI7E09IETC2BuuwP6lFRpJ06SIaGBIM
	4T86Ke3Uah5u/9M1/LxB41T3JaZx62VZDlpdHGI6vHSTP/RFpGiWR5NVajYb7FT31Zo=
X-Gm-Gg: AZFdTZdYYWTN1gdmvI75uzKq1YVgvuWisAcoA1flf2hhniUyV59W0cDATdhKUHjZNpu
	lqR88B+L011hChlqY9fuaUg0RIoJaWWtB+kZJzXjZ6TkrZlqDQp0n9Dno9H6WIepOCSayXrNPS5
	kMH5oLypl2QkQcxkCNV8fGbiOeCjtPhvnfr0ji8wTLjLnyiJtPOFGpA1GWc8ZPsGpG9YpRpi5wr
	PGzWIa7u1BXOp6rkkDCROLYLnak4XEoGmycQXZIoXLE7BcedgpyU0BNpjOabpU+xCRu3e1uykb/
	5OigfPCvtl4ZSzMCF2PCTb+Ae+xAj0OPAWlGR5Ik+Wqr1RLf1KePFSiaRsUZGqGHURpKZPiw/dn
	mgPo2G8frvh3I8O8vVw9/8qBZCk7ZIaum+htkXi7vfw+z3dNYw6Wjemeb9TMWAk5jMstGpI+gEk
	nXVJPz78Iwsv6Xh7/cHIZFgv6Vjuv20mNInVK30m1NPsDG+dsZPyLLFwm6Keb5Q6xnnYqImcTl1
	gwJzxDza8j5Ii62oUUxA9aEatOmvbftfqVFuaSfC0mEA51BqGtJgZke2s9+AbynllP7EkUcwsnF
	421II29q6pK3xnQYebivPXxuhg==
X-Received: by 2002:a05:6a00:23c7:b0:8a0:7c97:52a1 with SMTP id d2e1a72fcca58-8e7c5b3b496mr749244b3a.48.1796939050906;
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f24565f7sm197221b3a.35.2026.12.10.13.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
    Li Zhengyu <lizhengyu3@huawei.com>,
    Han Gao <gaohan@iscas.ac.cn>,
    Nathan Chancellor <nathan@kernel.org>,
    linux-riscv@lists.infradead.org,
    kexec@lists.infradead.org,
    llvm@lists.linux.dev,
    linux-kernel@vger.kernel.org
Subject: [PATCH] riscv/purgatory: move the stack to .bss to keep it aligned
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:44:10 -0800
Message-ID: <7hh5gkn74l.fsf@baylibre.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The purgatory stack lives in .text behind an ".align 4".  With linker
relaxation, that is only NOP padding plus an R_RISCV_ALIGN relocation,
which nothing resolves: purgatory.ro is linked with "ld -r", and
arch_kexec_apply_relocations_add() ignores R_RISCV_ALIGN.  So the
stack's alignment depends on the toolchain, and with clang 22 it ends
up 4 mod 8.

Every 8-byte stack access is then misaligned.  On SiFive U54 cores
each one traps to firmware for emulation, and the purgatory's sha256
check takes ~3.5 minutes instead of seconds, so kexec appears to hang
after "Bye...".

Move the stack to .bss, whose alignment the kexec loader honours.

Tested with kexec_file_load on HiFive Unleashed, VisionFive 2 and
SpacemiT K1/K3, built with GCC 14 and clang 22.

Fixes: 736e30af583f ("RISC-V: Add purgatory")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
Found while testing Han Gao's kexec_file series on a HiFive Unleashed:
https://lore.kernel.org/r/20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn
This patch is independent of that series.
Found and fixed with the help of an AI coding assistant (Claude).

 arch/riscv/purgatory/entry.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/purgatory/entry.S b/arch/riscv/purgatory/entry.S
index c5db2f072c34..816d31079989 100644
--- a/arch/riscv/purgatory/entry.S
+++ b/arch/riscv/purgatory/entry.S
@@ -28,10 +28,11 @@ SYM_CODE_START(purgatory_start)
 	jr	a2
 SYM_CODE_END(purgatory_start)
 
-.align 4
-	.rept	256
-	.quad	0
-	.endr
+/* Not in .text: .align there relies on R_RISCV_ALIGN, never resolved here */
+.bss
+
+.balign 16
+	.skip	2048
 .Lstack:
 
 .data

base-commit: b06114f8e74680fa61f5f3fd403ab9f21c01e5f7
-- 
2.47.3

