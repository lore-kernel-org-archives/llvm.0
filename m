Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160622;
	b=EUHDF0ar5odtEzVm+bd1nkERwBVl686BH0XT5Er9oUyEpJ4bn2g8oGbGD4hZgoS1pVc8
	 LE3EO+VTiSejUd/i9oXVeHr8dQExuiwXX9wnJlClIeD2tezbbjo1d52JQJmiOdeQHwTKY
	 0Tho4tbrp94ua6/QgZGqHqQK5Zx0vsSDuLUUPjPg+xEUlsPhow+sHh6h9yaXfAje2BKL9
	 9N426Y09ttHIFeYpKrxWS4OIZLLinIBy4ri9H2Q247NigimgBTpn4+D/fqEDrApInjNwA
	 wHW64L6lvgKzj3c5bxscU9gsvwbL57ZdmbKVP+Vcp+GjGFg6xRbCtu++z/V14m7EJkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
	b=kZCLpkHHbdweeCeEiEhjp3YroiGKfzTfYEHccW0r2MbkBy9hopdkcBL6ya2iysJOc5Bi
	 0MSyNMvWUkFBOpjy5beDutfPDVMSfEilD6M9mnwccdxrwcsUGVaaT6vJEv95eJj/LMtow
	 uGln92OnjsmX9vZbLaNGXmA2478YxhOWqevQWPkeRQj3p31FPhzuC6TgoY226LXI58aWl
	 tVx+vEH4p9I8iHkjxno6byxS80e92Sr6wbHMAhsYRLZfeEj/q782pP4jjIzHv7Xmfk2Y5
	 /50XbTJoLTseNAnPcxLN55kwUHH8NrRfcOQZpvH/+pAXIU5nylqwuv/t0/mAgqhd7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgHMy6ke;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0816D606A31F
	for <llvm@lists.linux.dev>; Fri, 25 Dec 2026 01:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0816D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgHMy6ke
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1740495f8f.3
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 17:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160620; x=1798765420; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
        b=DgHMy6kesWSqtyNZ+PyPrRgcec4zRY+DMnvnaYLC/HTSczJB/wC53U40m6/tnf/ihk
         KkLP/qqhGwoEPWKfBUJZfrJICUlRhlf1DZyxkfc+n7flJCQw3RiO8m9W9Fq+EMUHuvcT
         R4rJz9r2Zx6vpbz+ed6HybQGtnLjyULamdfRjGatXN31ymctFZihdUSvKEaB+wzZXrld
         AuLm4edmcJzA5BMs5sLL7wuPovj0FaObaioOgFiIab5sD8s/cPAfwWIonnQH7gZG5OFv
         ufj/fRwuwCiNjhBqiZDsYzGdr2g5gqdtNZgA4tgh0gET0MAp2YHQ6hrr/VbOjYGEi1w2
         aULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160620; x=1798765420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOOK+bsD1VxgzGpirHLCvh5mi/JJpKg+rHJv1aMBJno=;
        b=p3NsGsjrZwAgo84u5kPw7oqD2OeBXZS6V8VmP0ivSbDI4McTauXCBial4BGhtouJS0
         Wtt7krQ5I8v/E6HmH2KyutnERwxszZU5L+N4jeJvOvtOsHAfyaREwx5z7g6eCJS+yyE9
         QGfIvhe5Zv9f/JOfm0TUnMA1ZmQl0S8xtp1obTp/EefHibUGi/44IK4smltXcmnwZtgS
         WHhtWUm3A5snsmn/qM753oQepXDypdFXkCEH5sW+6wEPKIGpmy5phkbY2JIKV7yh4YvM
         Us23aA1HwkpZM8zOxsU/RRI2GxjPbJsd7UGE4GBo9hZY2XDOa+fleSnEmhW+uoJZXj9V
         jNlw==
X-Forwarded-Encrypted: i=1; AL+hErHuwUeh9DGA3iNEpSnr++aaZfDL7KOih0eS0AGKbgjdEczeGsW4e09ghbTrAHSR8KNvZgxV@lists.linux.dev
X-Gm-Message-State: AB4q+uHsu06m1n/47A8tpwUdMyvB7GzvQam6kZ45xrr3XwO0ZI5eSxIP
	lJnNzWxqfGloTuXKq0QnXDBj419mlTUe13K72r6e1hIEcxtVek2LamXQ
X-Gm-Gg: AZFdTZe4D/6c9BFvlxr73CFcNC8MLcUnsV8VC7UcyzpQREcSad5aedPywd/z3FRwdzv
	Fke8Y4FfxUo3M+BhsC64umN8ejuoVGzbpH6LJ3ayfsNuxknaYp0MuILKBMZNDL5QTnonw3FSyvs
	2PU1/IyDnEPAhL6mSZ2mFEc/cObd1AjjfS/Tqxbq2einJc9B8fi83srQuLduK51HaGgCXOzo0O1
	mCCOQwTMbPnJH6iG8k4AvmnwJ9+FI3dBhmAxZCtSemMX8XHzgx2rPFxzRhKwmARoAO52mNCTIQi
	wKFLIvmGXTbJwqMgJUlnQ4//oYd5qxoIjtXKYvO3p1rHGKIkyvuSjrJp6TbP5xM2GgVzLEYZsJo
	yTRs2LMscvPb1G0RY3eHE4jfVDUNTx1gDCEXNKmhKUyYA2vP98GPpTWL75I/4j95fuHIxnwEm3q
	wB24gG11vxbQZ48JVWUqLjf2h9EFucQv+AQ/H9wk08nHbnaDsH+WR5oIFg4+pYScoHUQMZn+/Hn
	mKNdX2cWm2O6sBpZmgXwE86/0HJuzSH7PMAEE2u35NmhHQHcv10WW6TZnJoAa8cxUcnOq/5kvpT
	+rCmlRAg0TKUe3uPnPQ3XgIt6sPNHJJq9de3NGlt26Xv20dObktsC6naSdC9eSgtQHZp0/L0c7n
	HfBCzGOMiY/L2u0bsk4Oq30DhlbQv3LnrbX7fRlsAPDVlvpd7mKPTW8drifW9L+vArHee6yGYbD
	4IoKT3HGb2PkkdhYZPfR6FZ5bWZxfr4g7HxXvGccej9oLa+GLPCPBVEfefQyF0+svyF4is8Xf5I
	5A=
X-Received: by 2002:adf:e008:0:10b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4effe7bd25fmr12479050f8f.21.1798160620293;
        Thu, 24 Dec 2026 17:03:40 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm14423675f8f.35.2026.12.24.17.03.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 17:03:40 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Anatolij Gustschin <agust@denx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/52xx: Remove duplicate labels from mpc52xx_sleep.S
Date: Fri, 25 Dec 2026 02:03:38 +0100
Message-ID: <20261225010338.65986-1-pepe.schlehofer@gmail.com>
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

_GLOBAL() already defines the label, and mpc52xx_sleep.S defines the five
labels once more. GNU as accepts that, because the address is the same.
The LLVM assembler does not:

  error: symbol 'mpc52xx_deep_sleep' is already defined

Remove the second labels. With GNU as, only the line numbers in the debug
info change.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
To build mpc5200_defconfig with clang, "powerpc: Use cmpwi, cmplwi and
cmpw instead of 3-argument forms" from my e500 series [1] is needed too.
The two patches do not depend on each other.

[1] https://lore.kernel.org/linuxppc-dev/20261225005854.61216-3-pepe.schlehofer@gmail.com/

 arch/powerpc/platforms/52xx/mpc52xx_sleep.S | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..4d3b165c5 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -7,7 +7,7 @@
 .text
 
 _GLOBAL(mpc52xx_deep_sleep)
-mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
+	/* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* enable interrupts */
 	mfmsr	r7
@@ -64,7 +64,6 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 
 _GLOBAL(mpc52xx_ds_sram)
-mpc52xx_ds_sram:
 	/* put SDRAM into self-refresh */
 	lwz	r8, 0x4(r4)	/* sdram->ctrl */
 
@@ -116,13 +115,11 @@ mpc52xx_ds_sram:
 
 	blr
 _GLOBAL(mpc52xx_ds_sram_size)
-mpc52xx_ds_sram_size:
 	.long $-mpc52xx_ds_sram
 
 
 /* ### interrupt handler for wakeup from deep-sleep ### */
 _GLOBAL(mpc52xx_ds_cached)
-mpc52xx_ds_cached:
 	mtspr	SPRN_SPRG0, r7
 	mtspr	SPRN_SPRG1, r8
 
@@ -151,5 +148,4 @@ mpc52xx_ds_cached:
 
 	rfi
 _GLOBAL(mpc52xx_ds_cached_size)
-mpc52xx_ds_cached_size:
 	.long $-mpc52xx_ds_cached

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

