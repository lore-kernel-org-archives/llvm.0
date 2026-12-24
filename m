Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145759;
	b=cz7J7237LG6vKQzYCVM7aGi6SQcPRdtqWogFrf1k63HyqMazivaaBCqQNe7vYnvJCBez
	 l9jSWc28DsuTdFXWacJfXcN5DkOqdloc3Ecc+YAt7IiLfUGZI0Kwk01QrgYMIy5KnJcJj
	 tPOuIGWcsv8IPJcLZBPq4v9PvAVlL2NlJM6JS0lieIUPUtsIQr/iWhHz5jZXiCzQ7u2gl
	 sD8ng7Afbip0B5wv8/mZdrK7U4uLey5l9bxueFebieAefzB98LlZJKVMmRgHJ33umtWna
	 elveFFZjfUoK4PkZL/0ZJX2tbccwrlu8nx6WfDXjkXX1jFY0hT31M5SDQVnkx7Bbc1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	b=eNsvn40oB8pWnmqJMfUWg8eBkX+lzxN/Oq+7MEwEgQ6fnMp1dOsXJGYaBB7vv6hv4L0G
	 LKladVCUHeWKriep/DDqf90MJXBNaWObB9ikb9TT8e5JUKfm9tBV3Jnjhe1l2aLHKu+s6
	 O+BnWDHRexEjCdJwanjo6Lvg+UQLlpra8ziN4rnD/NLfrMR+6huM+DPSw03H8TwuorFz6
	 ioev0IozteLWm4kk8YLab8hFXOyHUv9cbOX0rh+Hju8Wb/9/F3V7yivtuhhCNFFpivlRC
	 ofrPa4fT+X7+kZn5CXXdcMfiCpmxUHNA34cxSBhPBYm6O1QFIRUmHhFCX92gauxEoTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blzjsbY4;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9B9606A687
	for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 20:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9B9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blzjsbY4
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f151f8c807so661046f8f.3
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 12:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145757; x=1798750557; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=blzjsbY4BkI4xuR4CKtLaMjRrqgpdmxEhPaxavg9yyIzI3TGWRqN/AHOUirBnZ+/yo
         uxGU8c3bDxIkuvxYc+JchIbOO+nKfzzqIkW1378jC/XAnGQS2xo+fLXgzpJtk1kBqndE
         BrPnCkI06w8oEwzo+e7VMtgPKyp6OuLx5V/xvcdu+K28YkyOnWw7nNI42l67JnInaUoC
         W+YDRNnKw7TTq6vVAyXCRlnuLf5DIEMOuOXrnm6tZoAKJYhNBpx/JjtpgdnlzlJIbymj
         mWGdMlSGt6D5yTXQZU76SO0vx8EdyECQaat8hdoqdQVs6f0LDZx7Gr344P6zGw1lECbs
         Fbtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145757; x=1798750557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=yhNXSIydY2NAZBG30O+r4ydGf1NrowXkk9MceFngSAY6ZBr3wU4Y4jIWrfSaCfCcYk
         hBGHq+aOKydrvyTph9VpLK6H/LHD47mjBLPD53gSV3/l2P7LY7X/AxqO94+iR8Bjq9Ek
         Y5zRyXfIDNsGuSy3K/ubP1bKO9xM4oyzfkH7vIpV9h6TU3SNDHntEIGqQqwTgfROAtSU
         u5j4/PN3MZmuaad9Zr+RUTHobSR5ZndcP+zVuCCwo1y90Lhy9twBR1etSY+/5hgOpi1S
         WbZtnDLIduG+keQTQfcZokdpgjSyM8gaPdZPswXgV2FAmE5zRVlTv3fSYQyjp+N1dlxj
         Xc6g==
X-Forwarded-Encrypted: i=1; AL+hErHmx3JRthIMhxj9jhALQFJa4Rl6M5d6gIAzpxs1UjGWRs9FYud9AafzFhBgUBVe6aEtDfDd@lists.linux.dev
X-Gm-Message-State: AB4q+uFTfrI/2Imbt7GKiVuLq+m4L2Qov1PMhvbdrSoUhBdmIBcqw0OK
	406GGMcYFcsCTwNP1qfFpYHh/sVTkgmV8NA8H4pmz/KDD6L9ZMRrqnRB
X-Gm-Gg: AZFdTZfIJRSm1mvCcoBYwEBCBmLd272uP803CPNTsU7ehUWAUZzYGUJK/axdUF6H2oN
	kpQUXntlp4g9+EvKQAlm4yvc2pHAMAThAHlUWn1/C8Qlcu2GKLbr84pA05ULQM6zEhY1dI9qis+
	TMIhY8aHW7eepX1qFW1uN9RM5Ff+0ro4Gj5c49f8fOyDEJ990TdYHTKYEt7aOfS+xRHX9QVv8/n
	RMDOcAC9ZkKzNe4ndUbYAhNSWBox903k0JyzOjiL1DcnFMwiYDp8/fT6ybcRqUHtkGKWIU/f5GM
	LJAetpcpVlkXsOlov9n9bgjvXzfsB/V75iHelVKD3eBceZntyoHhNQM/NYbAfxAwTxXw+LjFmhy
	J4G/BFPA/STvIhuTfeZqdvamiTOFeTsPcgk7I9P4cd8m6/Cfx8un5J46I1Tu0hI2L2uLLkUDayO
	7gLLMOi+1pDUjdBqJloi23XcqZnsfp2qf0gYsgSwEoFEQepf1xcTd0bPOsf6a6dFPNjRhZEZRRx
	cFAdt/U8aFTQHwcpjoURD3/1e7rsC/JuYBoee48Ysp0Cr2LphmRy7iuw+spe0ilikLwVQl5XCiz
	d/OBwng7OdZ9pDEq1xGhdH7aLdUy+2hSRoWmJg7Vcmklk4/aG+0qySWQUHYYpFXqC8Z8ZOrUwcD
	JPL/MVedCeRC3qaPp+ZCru/UcK7uFY+Sa2OQrc/Wrw93D88eXg/Wr8V9+E8JCXPEtPNjHF+wz2v
	rTRK09mqSv35xuOJNtxai5JkUN8zRJHwvT9s+pihnhH2lnYg8knrOpIXt5wwwO8E+9bht3hmQcR
	jk=
X-Received: by 2002:adf:f384:0:b0:4ef:8dee:8ae5 with SMTP id ffacd0b85a97d-4f00deeded2mr13796762f8f.40.1798145756828;
        Thu, 24 Dec 2026 12:55:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:56 -0800 (PST)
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
Subject: [PATCH 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Thu, 24 Dec 2026 21:55:50 +0100
Message-ID: <20261224205552.40369-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

