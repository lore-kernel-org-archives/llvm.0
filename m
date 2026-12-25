Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160339;
	b=zLP8F6UFQ4mBHcPPtol+0XB3jLhMAUodRlVO2mQMda7oVyGbgShYQpevsRVAgcbrjUck
	 uvzl8gw0V1TkYHcSbs/CQmXMx15I0tRwizH7qMyOQ42MjWFdQInVn3/LlmpK3gLH2Nq7K
	 lMrxxYqyJaqQAFJuRtz0pb0FyHEShiUChDUOOQRsNfNxLJqzcZfjN+W/j22MGkELDGSSh
	 hmfpd6gLU4oJotwk1dno+QxefijvwGR0VPSUY3e2yNHkIhQbjGFiawM4wyqf4eXOL9tfN
	 F0SpEcOAyt6IIn3JPwp15DqcmzyKkkB0HqyBxXk35MwDHirZwmie8nOrFadeVDg4NpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
	b=Icp6MlgXMbUcHNWQFHGUyCK1sGp/K9u6Z0D52df2oP6GP21qUF29IHPTVOxLpzBL7o1S
	 xN1X1WGqHheiNA4FVWH0+AdRrXE/f5hkX6xt24CKgDUXoQmpZvP/9hNnHALvzuUblDKZJ
	 h2K11NZD5uG7sfb3LvY9xSj85Rn03vLmj/VfluPjyR7YVwA3gJYS4zDszXGujqHxIXA1X
	 4QPkBcLrmfEDWDM+XIxzBNcfahNcV7LAPfOdWv9ECzWXEJjyt6C1FZFns5K8SZFQiyQ1k
	 8VE+G1n/DvWe5zbxUBP6VZ0p2UNIhmENvBrQsBXz766zgRvz5aXHH25opE1Y/k1sg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXVHmprD;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7331F606A320
	for <llvm@lists.linux.dev>; Fri, 25 Dec 2026 00:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7331F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXVHmprD
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so20256095e9.2
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=JXVHmprDTtSxpwe6L/fzvJhdLmxhYbkylfJIiyCI81BbVohIz89xq2rJrqQ0HCPQQt
         KjDoojxP7f5Tn1cvwdtc0edS9DFbMhkeEM1WiagsfklQLbaq9ZAYoh/d0P4z8JPBtnfl
         1RRbg4QVU3YjjOP1XRyRFLCRptYeCwgvP2ESrFT4o/IrpOT0t93dlrX16WfG2pORiBSX
         s+EX/JNtY58KZrKxPmcAS2Y3CjpvuzWZL2+1XM35p4iufF40ha60E2opHw1BGAfPniaQ
         8VndHnkZELjqL7pidwwB60FHQUNa3RoTWYflPRgGv+gRvMiTug4C9Rl2nlLViB8kSGhW
         VMpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=qe05qJ+lpMjnA/alNDNn4wTqYArYfw4Pnfn3sUuAdkff6ekNpRkH4MXcbQCcxfychs
         gyCtW5AdXEFbYIJqv9ZGBW9IYt+eC1nAqbfFa9dPmAPwal/vfs7k0hejDeuVmTawbBKL
         LTbMNvxZibb/VKfd//r0d1WlnecKkTRc2yKdk5r4ltQfoC4M2MUIf7TDha/VGTW3DFzI
         jYTjHpPQIwB7Q3xsIKdLLPq2hRsEWkcLNxNeUa9Cf4RjMOFJbPI3yJlagb0fnkWPlAvQ
         tVC+n4HHY286cMLxVfgZAPDd+dd6XbDgqv6qnP+2JumgwwdSK+/VEZpbyzG9DVCNLmC9
         Rnsw==
X-Forwarded-Encrypted: i=1; AL+hErGnXPqEAyziT1ZyOsszNzFaRaQZg8KL29zVwHbWd+E/otPypQhS8WcuUsT7HhiUqsDO6pJk@lists.linux.dev
X-Gm-Message-State: AB4q+uFsXMtMxGMBrhP4ftt2iPPwpAyJHNwoOuxztQPrXcYsZIeT1vib
	BIz2IhMZVroFOuJoV519d2m89u5E9tHDjlviVkBNpy0OzBeNH3gZpYNv
X-Gm-Gg: AZFdTZdETWZrdA1SbDDDeIEfFLFV/LtPv+kILsArOOXBGrqgLpOTygb5m+ZgXp6Ss81
	CJqp7bGlCkvQzfEFF1MtBTBaBoLfP305CEoBG8dJjZcwXXFM3DZ6T3VMbopM+MIm4iaY2PM304E
	LhI/JwtPVh6QfQMPvWhxSC4EDfTXetG6k7/SQsJHdETwB0YazLPVP+ZWQ1xodxsyU9VOmt1K6fQ
	yzP43KO6gnvac2yR7WpN2s0DgRlVCteZdrTOeIDisVkEVJO1qjRUUCir3nAHDWL2crFFGxqUTwl
	+hBmpOI7rLqzeZLwyMV8wN3blMATIwjxwEJHEMMxdbG0DPwYb7+IQYvbg2lW2tEgP8aKx48AcP0
	KjwrL7/dVs5igxSfyKJa1Q0uAeDLHt1tRR/l2ON9CWk21yxWEkou3IUJPsMwSLsiKEOQ1MW6Vv2
	3kysg05b/bogN3G/Sua3AICfrJqIP/MlIcIoT5ClUNo4HI6zmoFdPl2EQSDZt84YTO3MlqIt7g4
	q7xHLZN4dhqw8a291dWvIz0X4xSQkzXFlgXLW49iHnsVl47V3C9hL+PUyIIS4OMFkxqCt09Kpjp
	Xre6CaJKkzrR2ptAnPFD9mumDrOJQIV1W2S3JHZXZXHOPwqm8rhExVgs2tTAFmpuUQHDarxD5zG
	YIxgEMK03jz0vzicxUGsC00iYhYtSaDHZkRmIv5PmJVr658UAFudepy/p4cfE0CHMWbHsMO2ekC
	z+8uGNRWzRSWeZ6sSibx9Jb76HSpxPRXDMJHcOAg9If8zffInseIjWNOOkcJS66yEQ7yAp+cEqp
	0g=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr188946825e9.13.1798160336573;
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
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
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Fri, 25 Dec 2026 01:58:50 +0100
Message-ID: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

Building a kernel for e500v1 or e500v2 with Clang fails because Clang
does not recognize -mcpu=8540 and its integrated assembler does not
accept cmpi, cmpli and cmp with three arguments. The first two patches
fix these build failures.

The third patch fixes an early boot crash caused by an lwsync
instruction, which these cores do not have. QEMU executes it anyway, so
the crash only shows up on real hardware. The last patch fixes loading
modules linked with LLD, which marks the .plt section as both writable
and executable.

I tested all four patches on a Turris 1.1 (P2020) running OpenWrt with
Linux 6.18.68, built with Clang 23.1.8 and LLD. The kernel boots, loads
modules, and both networking and the SD card work.

I also tested the series on top of powerpc/next, using
mpc85xx_smp_defconfig with debug info disabled and a few test modules
enabled. Kernels built with Clang and GNU ld, and with GCC 16.2 and GNU
ld, both boot and load modules in QEMU (mpc8544ds, e500v2).

LLD still fails to link vmlinux with this configuration.
CONFIG_CRASH_DUMP selects CONFIG_RELOCATABLE, and LLD rejects the
dynamic text relocations needed by a relocatable 32-bit PowerPC
kernel [1]:

  ld.lld: error: relocation R_PPC_ADDR16_LO cannot be used against local symbol

With both options disabled, the kernel built with Clang and LLD also
boots and loads modules in QEMU.

[1] https://github.com/llvm/llvm-project/issues/255879

Changes in v2, both found by Sashiko:
- Patch 1: Update the help text of CRYPTO_AES_PPC_SPE too.
- Patch 3: Test CONFIG_PPC64 in asm/synch.h, because the 32-bit vDSO of
  64-bit kernels got sync instead of lwsync. Nothing changes for 32-bit
  kernels, so the test on the Turris 1.1 was not repeated.

v1: https://lore.kernel.org/linuxppc-dev/20261224205552.40369-1-pepe.schlehofer@gmail.com/

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/crypto/Kconfig                  |  2 +-
 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/include/asm/synch.h             |  2 +-
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 10 files changed, 26 insertions(+), 15 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

