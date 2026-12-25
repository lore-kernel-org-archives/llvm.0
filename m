Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160339;
	b=t1Du0XymOYdgdI99tEQyHLPddzMR5NjvdSr41RzMJvtS+T0tU+OzbQJqvxJQIuP2/Ki0
	 ZKojAYgBPiwsLdBhKxYZ5fjuY0dDHjfsdFjX3TUV/iXJIMCrp8S+NuPL+Rg+Oxk4Xzx/1
	 4s06tUSfQa3bfp2KDSRm5heSdTKMqOV5JzPUj1KjXzJ4oq87nH1saZTK7i/D3u9QDz2uo
	 BcBhplERVQ+FBsQA/hiXF0r/Gkq/1upEVQYoEGoyzIVjA1PUY/0OZbVPl4RjnIWHdXLZG
	 Ol4d3LIVnhCzBcfyJ5Da4/Bs1gp1BzvQWgBBXJlxRsxGS04iKqteero7/XlaSJE5TYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
	b=uSHIZwWCFQPf2uDKcrlmSCAsq+EYL7YIoWQcW53oB36po3p1lrammJ3KCRvmTTw/wXq1
	 mVAGoc6bUL8euiIg4NQZ4MMezkEaT8oE+iGbEdjg3G/ZUHSDHJ/2gZLEHgnZgDv0UeWEG
	 IxYRG8jAd/VrMNkxbDuny9fpSSXVTb+Vb1Z+0e33py2NfRHXQmg3nrhO/mUF+BnuC9i80
	 BNNKpYIoEu5IXbCLDNEw8bfCvdQi3ql5POasojUMO5AiZ7KDdvIw7T49FPRhPi2SIR/Ce
	 1D6BOs5CeHAtxmV/JtBXNTRkE8RJr671aSOKqezs/Rrg1Ut/PP5cRq8d9GQR91+0UgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRbmXy3x;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDC2606A334
	for <llvm@lists.linux.dev>; Fri, 25 Dec 2026 00:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDC2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sRbmXy3x
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so22282095e9.1
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=sRbmXy3x8ywAEsHNOkKSbhpDeQ4TL5MNgLJym2pkElvi/dKgrXXnIsYVFehtW/Jt/M
         2z0lr2cG0muMCPQbvabopofmCzjhwGX4fOpWjHDkW7SXaJrELnicPPmOIuPm6K+4cHJU
         kdxC0HhXYgGPBVxkMyKvIfbsvKErk80bb7MdXP0OdmGh9PDQbPxP93QuxJSCN+bB3F4a
         HGeHzrJ2enrMEWlLroBoLdekcia7WeZDGNcDtwcT8vn0cbMfET21gbRWPgu06ahyExUq
         XdqF8XLPsqQiJdw2DlXq18qPULlH28RKfXjNWFsHQdMf/zn5we+n5vfqeCrvD+/Zuh7r
         WziA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=by7vWuXV7AW4v4Vo2IdrFp833s54twMCRkuOFnmPvNGy2qu/zJ9YPv8rL/n1FCrQ0y
         KLxabdZZ6W8K6jzus145oiCyHm5O6KuTIrn4Cal9Mns8TpD7SS1c4SNNsUyVtEr2SX8L
         9W8FMrIchaCElyvZlKgARDz0uYgqrctw/Oc27bLRcR9fq93DYsmfoVutp5YpE+enEok6
         zYDRo+tH2T+6HB39AWC+bfVm1qOUyn4sXD/5MR4MdnE6QBYLwAhbmLK871fmYJlfzqlF
         w6vSc1n9z3quY8aowqZbsaTapAHXsSYFjWJimDW/W336pByBM7UqZ2ldYq6SP3E5h74Y
         K7gw==
X-Forwarded-Encrypted: i=1; AL+hErHpAfwjiQTQp94dK7kLIVfJkpMhuprtIXdwaLA54wdJr3kxe2dRqECYUu5Qta+EVNLLSZsc@lists.linux.dev
X-Gm-Message-State: AB4q+uHJiiuOyQpnXaXHtqF42BY77HpIcES+1zGCBQKuWE7DEq/HbBiG
	+cE9cBZfAQ59TQ2m6vugYj07NPDS103mrzsKXaUo79HXGlxis5Vpj/F7
X-Gm-Gg: AZFdTZfrzAA/iAP89MXhkTVAyuRlmlQaVTmDSsy+p3BDul5yBYZBycF0iaB0GkK/Iye
	qoSkZ5IIrtP84uRSIuGFPlnxb/365bmguIpRpkPNzwabZly4PU40JLBd2gaGBdXevfsqeneJi8x
	ywj+v8vgrwN7k4e0tFFATNUzC81TmgZlOJfPEoaoBZGnOHbNY1UGEyuT0e7fsuXelRIwMKbkSSY
	bEYI+kKZB8Iy5K9EYMmYlyE80orZWhTLL7TD+HFAsbr4k0Sm7iTOnq0TAu1yE/MAixzOTkKtOzL
	rT7cHhJQpxC9s44r1iIzkGjiFUJtwTxO/m1ujQfdsAus+Rn6pUDENSqsCWq7UKGdzYu9QMp2Cxv
	RO+DUcnOJnVyBuhwwEGwsxM23FJFj2+X54m8ca6TFgGltPQvXv1pYZtONtY2BQSVJUOGa1JE8Bo
	12RIgVyLTf3rj+UmaxaPpAwObVVlPvFyxq5dGm32zYWjrE7f93aaNqcozmY0BVyPl2e+hf21yXN
	Fhf0eHQc49G9Qwv4q0rbtk3QPURnawoEHdNUZDI933Z5WazdmaMfAO10LZ3duQUjnp5bDESUzVH
	+LT71cYMX8za2d68vCQ+k1C5ewDFfrCnHkT9i4cFZfIO1Y5Cq84jk0pKrkfPgj3ptooffOYE0mz
	lxqD3EHz8GBp6ua18UJ8qvkjcbD7eUyGCYIB0q2PdpSl0Gg6M97Pidz+NWbCZTROo+9MHBQyUhK
	NiHY41gTv1KGWgJIm6aRLS+j71pcwPPROMHIa9tbvoU+F6aWqE2Hdg9ZZvxAeOx4zKZ2ZKZas1Y
	66EiJwjCyryvYmaBqpSgyuH
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr180131915e9.0.1798160337470;
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Fri, 25 Dec 2026 01:58:51 +0100
Message-ID: <20261225005854.61216-2-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores, and the help
text of CRYPTO_AES_PPC_SPE, which names it.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/crypto/Kconfig            | 2 +-
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index b247f7ed9..28ab15a4e 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -15,7 +15,7 @@ config CRYPTO_AES_PPC_SPE
 
 	  SPE is available for:
 	  - Processor Type: Freescale 8500
-	  - CPU selection: e500 (8540)
+	  - CPU selection: e500 (e500v1 and e500v2)
 
 	  This module should only be used for low power (router) devices
 	  without hardware AES acceleration (e.g. caam crypto). It reduces the
diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

