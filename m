Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145757;
	b=zXUZPkK0mZW7lU4IMpBVMTwBOmYsLxESl5WjZJhP15rmf1ErAl6OqXMBCe72+77Kg/rD
	 gZA8eeSu3uZnOBd4gG4bZqXbcH9BjR10D9azHdfoMaaRk/q5WxNkShzWMoqX0XqrYrrEP
	 MeL5X+vVyBi47ZkUWXAWdtLYJCE1YNHktOpa0gFQ8rnVjuqMEAgTgRemzLBFRMmMqYgyk
	 nPfvOgE7CI8V/71jMhKP3X4OTx7X9GYrx/G5PIhJe+R2htfcD2QMpOKrzWNlMvVuOV5Ac
	 mB7VYHK782iEvitIR6kf1STl2riM2txCT6sQMGbRdVQLFgrHSey3KR39CD+vrYbSgeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
	b=BGG3jLJn1xIDaoj/1sygeKdsV1+hMoQ24PcLKxdaGXq5W3I/CicmwZKpMQJggKknXENZ
	 4M6HezZTVTiipglppdTDdfKB9lYTkyvkCp8raUMxhJ0B7w1yVodjcE4tMLnqMcx54WxAY
	 3t2XjXgRRISbxwdBcEedJFo6vMhpHiGJ082QsAZ3Qlb6zMmWnNOGx/UZLkkprp/WDcQYQ
	 gNZjEvuKl1e8FiMZUyyZjHXeNec2SrjCN/VdFVLSDeGddaY2aa4HYfs0pM4enaRznrErt
	 adV8ByziUdYIq1p+Nn9dQWPoQeO5+TE3cLsaJ6/CThfY6tgciTJhBdz3Lws7TSSBsfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHHWzI4B;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6709606A31F
	for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 20:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6709606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHHWzI4B
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so1958180f8f.0
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 12:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145755; x=1798750555; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=YHHWzI4BQMZwoEVlC3aqcdMHulJzhC9HivfC1ooMGAW9oYTF6IIsvn8vfhCs7qLzFN
         Es0cdUC5KfrGt8mG/HBKy0eefa0V8vmiKcabUK+afnIkr/zZAGeQaLPzp5jEKtZwbKAP
         QAQ/CNBX7X0Lmg105XngC1Z9PkFelj69PVNSSd1mte10p/3z6nHfO9DV+xOBO9tJHaNk
         EVYluNy+zBfeygE0snFR1DzePxjLgDIC21ObfyrsjQqulMb0GuJyCs4O/Q5hopyZtBwQ
         Oi1JlL1Fbl/o5vrGPB2tLgesBB5PCFzyVqlZlLH27+brU5lutc1bgOZzg3fl9bVXiNtv
         buLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145755; x=1798750555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=LEuprUb9ENgTBbMXaHcZqvkLcXmkCm5LZJj4UaPrvbAiwkDS+mMDqo9m9VsBZ1vqQ7
         Pb+vPvPkn38rwpw02D/Gn+ownlaAQRomCLmXHARTCCQt/jH0wWwZFVE1Bmyo7PmS0Dtu
         9FHqpJ6blcMI7PYvBKCkz7YZCzg8cjtGOhvuZiWk9VI18Orddx166fx4MgmLkShUAAvS
         A1+TpV9xZhU5WW7o/H+4W2zk3wgz/U0T73E3i06mTWdH57J0Y7vtPM492rlidWIzLaJM
         vKpzF2xPhrdAq5/t2O3zX8lVPwkiHyZbmD0ou7JtKKfmrlgAKmazK8LHZGyzPBrYzLol
         vL7w==
X-Forwarded-Encrypted: i=1; AL+hErGT17DPa/4aY0CHFVedt/JZFD7MYLhtaXlT6icY+eK5pSKuPz9p7LUFBWap/fF7CqCHE8lR@lists.linux.dev
X-Gm-Message-State: AB4q+uETzadL+442+F/p5xL+efkYqjroKKZ1WvHNj42c97fc7CD8P05F
	i6pUeq6QhM00GnIs+g1+VWvXFpNyp3V+iZQV82kKQ4xfWTI9EMuPgHW1
X-Gm-Gg: AZFdTZe6J4F/80u+yj4XUO2g1Fc8zhzrQ+qUO+QPhx+onPAhZcY5vEdc0ju798kdBWS
	pJbMhUJdcl3OmgzVG3+jL6fJNxzhrmAGvMBPdASHplDoz9pLotc6dx06y/ZpS8MLR+ZFuh7XNAK
	q8U33YmgICB1uDBnbcMTS48A0dWaNyuyXNdIxGP6vrtcda3iZuV0gR/r1xcZ3s52Z9evpHP9egB
	OhfOm60416oFa11mnvg0BEmMGWcQkGkU4aEGb0fQEr4ZkXSpn/rpuWXby4hEw01ORbwRaRWq4/Q
	WTk7hbtptlbFzJo7J4OVkv9f1mh6Cn0upNBezqgF7FNUntke5AMRoRdkLHbZ393rg23lvDUYpKd
	S2BXJF1p2KXtc8jzqxpOd5ZDjtvdeHTcIs0bQS4hu0Ees6woMnVtFgTuiOOt0lf5AeoZpGXb82O
	271RwMu1HxdX14J8FJ78MeNDAR/sM8eRzl2Dr/jkGDaA5Js+rqaOzxqOFhSBA3m4dKECPfnwNkh
	YY+YVc101ix/HnKDakGa58jeqQZepbgp1liYA3bclzEffr8ldvhVxFkgPvOjctmiQyMNa7bbaCs
	R0HKBJ/c1Jf2fiHBKizb8Aqx+Oy1cDTjGaUgl45TUsfaqTFKra9nJlNoafWnb13h8DV+9F8EtgW
	p+217utVbb/bk5lVFeA10GuoFHHemNmOYr8UE4vFGV3vDzRQYUGy2nbaXM34E9cwHHg5nVinUEV
	Ks61i6JMlb5p/0zyM2h/3zSwopaCiVeu8M6w+pFMawe5kNGc1Nz1zuOTNxtq+1QNRvLJwVUSmcn
	8Y=
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr18077639f8f.9.1798145755069;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:54 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Thu, 24 Dec 2026 21:55:48 +0100
Message-ID: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 8 files changed, 24 insertions(+), 13 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

