Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160340;
	b=5B6iEkjjtg0+GDCFON0SIdaQmnuiI5cpCI4XKRHR3U6453klM+RkKsxvMAgtvPfKvYwd
	 myeDTTGxBWOygcNdXaB0ON+k8PA5hBGcFDxeWuOsaBm7sZdjP++ikxtbXTre8Yn2vWr8O
	 YZMJpyvWAShriM0/iTkipMeamzlvdcWNKMrYn5jBksLpIRUf2UJ4YWrC9zXkEc7EGJ3sB
	 oLHy4RGW5wy9WhVGTkChL6shoF4+FdXV4odVsX0wsFzONSnkRe+3LYHAK8eA22rsocxfu
	 QdFpw1m6at3GHBxok7LP5q9LGaYqeJayxt2QTW9AMd46mft/x6wKNDeUm1c62v1w9Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	b=J2kQczHEwNU9pv9PIdekS6LMWw5YItyT2uI1eify36R6dGpMVto2fsWpE7TJcqRRq9qg
	 oxgWGpkxDhryMXuU/6tlAtRBJZWeGpYOqdmbaL5zl0zals73HB3E09of76fZvNKQXuS3l
	 TpxFrGidxL216H3vrTlWmFfhBSM311oJUj8W/8HuPHSNeeBDu2UucoD7PSctr92dK2pJs
	 yisEx4IIT0RhrPNjqMTXHCB87WqgLhs8oPbHrp/g2TnuuqW43RdUDQ9c/7T+iCcIPRtnS
	 +7E9x8ZsIbvpKUUMhuzHyPIegfXTk70QOjCNfBpV8QEj9MbPUs2VaivD2GkH5ElJLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1n4A2Tv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F3E606A68B
	for <llvm@lists.linux.dev>; Fri, 25 Dec 2026 00:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F3E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j1n4A2Tv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so29591095e9.3
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 16:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160338; x=1798765138; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=j1n4A2TvILPfqdh9eS8iGVYYFp3qF/a1GkHvk76NZSQVd4dIEfSruCCYCY9760oK9Q
         h/7tie83JF6zDxA6/7220qFar7O2CJpHC96I8QhiIMB0fs83KyoeN6x8QfYEgAHbHq/4
         Ia3iySyVR1nc51ueD8eZp0qjUW1WCbyfImaKX7aJU7PEzmQesgcmflcAQCJn1dw2hfb3
         G9g2g4S37OEIeGdHr80221OCpw7E7j9/ifB84qJ6hJrjtGOg71RnFI9l9/LhY+vgiH99
         avjqoouF5KqPv3G3IHyCtcH+HfiOWQYzTfZVdPxt3TKrPcYbCp5nTzrsgzo/swRCBHc2
         vaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160338; x=1798765138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=J0Kc4NJbyi8/ky9KQsvI+ydt38THbTWnTf7C0s3HqOxp5oJEJrDdF9HTJ1NgIceaIN
         gzpI9NAPbk4sbgSPdOoPTI1GyZ+K7sFMaT6cZNZr9l7dp6RlfomQtxfzpyEE38puW8f8
         LJLlbI3/0j7FQEY2cLl6MuMzHW5SvWYuM2DfGcw/4hkK0+n3LqL40miv47BQU9cJDbPk
         4gI41C95Pw1cz/HJ1JLor3SgD1Jz8G97VcZuhA1ZGSKrf2kkao7alXFJp1xjkAhdZ/yJ
         /SQUPpmbP+OWToQOFMuO0v4eOjYhpGdfDS0CgdmEk/B0Vr1kGVKm1e3WcGpYjpgSmRx5
         PITA==
X-Forwarded-Encrypted: i=1; AL+hErF8Hf26+9zhgDt6E7JFFqoWCfA/Y57ok8aaQUSTRZ1FLrC3K4cb6EZhKi4o1dQ+b0ta71Pn@lists.linux.dev
X-Gm-Message-State: AB4q+uGY5DP3lWOoXcv+bXUGXX9KKKqYSBuVEhX7z/1cFNL0pjPEzglo
	AIfRGc/DEduvnwiRSYtetSs5WoAEsuyd/J7tZXjZdJbg9gVCLfH4IITL
X-Gm-Gg: AZFdTZeZxLQldEnBkpdYBpGQk0t2CSCJhnaVbdBDQAG0/nQsRJ4yjc8DRVrkpE+mtKk
	FRJ7w9ASFnWqzFXr0QqZ183tnE9rdgVbdZZZd1FJ11oxVzYpvLVHokps44V13t+AS+/uW9T1B1U
	s0Y0xsC54XQkojLog6O/uGmP/hWNtkgn8O4OtzE5O+prTgQoIFm5dytr6UZmtKyKCgTXOa5aPc5
	k0lOdJrasYnoPYzMfMWvb3KoYL1TjNnAFJ9AuQy17GW2fru1lgCxBbOJ9Rh7YxPR06uBabOKoeX
	2XMAqxHJEPIFpv/XLnhbkEKs4cF5rySFW9JajNdy1b/q2Oga/QlmqhktWNgOVLbaTkKE7vsdYy9
	M+FvRj2fxDciubnlTmSp9s28ujjVOPKgOcaX9feuADnV4TsbZbfj1cn1XXnK9NVft77XHs1RKJJ
	DR3O2fMOfsL6LgWEGcTEHBep5ScqCx5uLTzwntKo64PO1rI0vMI1U+zimCgo64n9kQOOfaECaYM
	BvbV6SDbz3Al15U6luEzCno8bOiEQCjPaU/ZuRSRhy+Bj2qkqKzimymcUPvvyZwOia17f4dGvrP
	kqvLphYLiqvoSlYP8kJr2wMlfnuDs9Vf5diXipEzb6i+ef8zTn3t/gyCw4WSIkd63G+jWMUuR+d
	ApsfQwDtWSmqg5kSRgh6j5MBkWnjYc221r5xQCqiYw5hIOeKIgHiwwx7sC54XaNxesJHhZoQc6f
	aY7/N1QJcovXANGIRwVm5RG6oDnYhkC8C4Ouau0xIpdL3XqP+fb9819ZFBoZS45D2oruA6OrMSH
	rY=
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr184944005e9.27.1798160338228;
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Fri, 25 Dec 2026 01:58:52 +0100
Message-ID: <20261225005854.61216-3-pepe.schlehofer@gmail.com>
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

The LLVM assembler does not accept cmpi, cmpli and cmp with three
arguments:

  arch/powerpc/kernel/head_85xx.S:909:9: error: invalid operand for instruction
   cmpi 0,%r5,0
          ^

Use cmpwi, cmplwi and cmpw in the six places that are left, like commit
fef071be57dc ("powerpc/dcr: Use cmplwi instead of 3-argument cmpli") did.
With GNU as, the object files do not change.

Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/head_85xx.S              | 2 +-
 arch/powerpc/kernel/head_8xx.S               | 2 +-
 arch/powerpc/kvm/booke_interrupts.S          | 4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S | 2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
index 8e17c8642..029f1d868 100644
--- a/arch/powerpc/kernel/head_85xx.S
+++ b/arch/powerpc/kernel/head_85xx.S
@@ -906,7 +906,7 @@ _GLOBAL(__setup_ehv_ivors)
 _GLOBAL(__giveup_spe)
 	addi	r3,r3,THREAD		/* want THREAD of task */
 	lwz	r5,PT_REGS(r3)
-	cmpi	0,r5,0
+	cmpwi	r5,0
 	SAVE_32EVRS(0, r4, r3, THREAD_EVR0)
 	evxor	evr6, evr6, evr6	/* clear out evr6 */
 	evmwumiaa evr6, evr6, evr6	/* evr6 <- ACC = 0 * 0 + ACC */
diff --git a/arch/powerpc/kernel/head_8xx.S b/arch/powerpc/kernel/head_8xx.S
index 393e19ee1..93b065be2 100644
--- a/arch/powerpc/kernel/head_8xx.S
+++ b/arch/powerpc/kernel/head_8xx.S
@@ -397,7 +397,7 @@ FixupDAR:/* Entry point for dcbx workaround. */
 	mfspr	r10, SPRN_SRR0
 	mtspr	SPRN_MD_EPN, r10
 	rlwinm	r11, r10, 16, 0xfff8
-	cmpli	cr1, r11, TASK_SIZE@h
+	cmplwi	cr1, r11, TASK_SIZE@h
 	mfspr	r11, SPRN_M_TWB	/* Get level 1 table */
 	blt+	cr1, 3f
 
diff --git a/arch/powerpc/kvm/booke_interrupts.S b/arch/powerpc/kvm/booke_interrupts.S
index 205545d82..ec468ff05 100644
--- a/arch/powerpc/kvm/booke_interrupts.S
+++ b/arch/powerpc/kvm/booke_interrupts.S
@@ -515,7 +515,7 @@ KVM_HANDLER_END /*Always keep this in end*/
 
 #ifdef CONFIG_SPE
 _GLOBAL(kvmppc_save_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	SAVE_32EVRS(0, r4, r3, VCPU_EVR)
 	evxor   evr6, evr6, evr6
@@ -525,7 +525,7 @@ _GLOBAL(kvmppc_save_guest_spe)
 	blr
 
 _GLOBAL(kvmppc_load_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	li      r4,VCPU_ACC
 	evlddx  evr6,r4,r3
diff --git a/arch/powerpc/platforms/52xx/lite5200_sleep.S b/arch/powerpc/platforms/52xx/lite5200_sleep.S
index 0ec2522ee..d6d3e871e 100644
--- a/arch/powerpc/platforms/52xx/lite5200_sleep.S
+++ b/arch/powerpc/platforms/52xx/lite5200_sleep.S
@@ -187,7 +187,7 @@ SYM_FUNC_START_LOCAL(udelay)
 	add	r12, r13, r12 /* end */
     1:
 	mftb	r13	/* current */
-	cmp	cr0, r13, r12
+	cmpw	cr0, r13, r12
 	blt	1b
 	blr
 SYM_FUNC_END(udelay)
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..c87f0ec51 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -31,7 +31,7 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* wait for it to happen */
 1:
-	cmpi	cr0, r10, 1
+	cmpwi	cr0, r10, 1
 	bne	cr0, 1b
 
 	/* lock icache */
-- 
2.54.0 (Apple Git-157)

