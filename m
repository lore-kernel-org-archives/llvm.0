Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888633;
	b=CYpkKD08/9tnNiBIua+OiHXqPaOAo2S/NEgr298AQYJwj6c19zC4lMJH0C6PJYDjLKj6
	 cNvsY5YNKnAIGzMCsY5A0fqFZSeBUl7IyOgc+aRxIxPZ1jgAhO1KGyHW8sHZqcNQRXHpl
	 oxQwpGDvt4GTa6Z1c6Oh/h4Kl2RKRzhxfAQuYDS9UXk9hrziWfkVFiAvozc172rdmP3Sa
	 cYas/2mCKVBNyFMm1/BFCgHJuPE2ZBPds///NVXOggEOuc2Kjjce2sTdOVPbHCGlxBaoy
	 tX24g4H5vaqfQgphuPO8RNGtoxvMbPnXeV6pweNXz1WejR/aGEbb8SRqKZKJA1+2Jhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888633;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=tMuSEFNKr7Vx7F2xxGU4hKfuJbksu637ikQn8nLrhic=;
	b=dOEC3zYBVnOX9SSfc3/CFZ/ZjPmGshUL7aRW7/5nwDRphk9ZEF1xOEWfolTjXC9iN56O
	 BCNF7FqwLqa+xZEO2iJl1bjpfJE47ggjupyTtRHzBAtamqD1GH7aUYfoMO/EJJvvlaazr
	 peCwMGBSim4C4CLONPkWARgsaB3yvkI7/sSWxXUuocW95YOoo9m5jf90yZR65lCtH4CNt
	 X4+LmTpJCJCDnUUKixBn2tzvTZSgxgcMF+CsMYMgLRHx5Rakw0lLa5r3IX7kketEHNrwE
	 qty+v9xvx7MuAVAuZEOUvbcc+ta6ew+BZzoqOnozhjVGfJibegyOK4GUfUCblHR0fKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ghXKQcux;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AAB606A68A;
	Sat,  2 Jan 2027 11:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AAB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ghXKQcux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798888633; x=1830424633;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=tMuSEFNKr7Vx7F2xxGU4hKfuJbksu637ikQn8nLrhic=;
  b=ghXKQcux2ziVaes8Ce7fehFCHwlp40g0WFVfmxYrAZ2Mh9PNngrhK803
   thV5ttxZqFylhQfvbuItoYpP1L/0UunFAkw+Nl6vFStxtFmX/91N7xobD
   7dDufDSJfZbZtaqCOW0O5s+S337Ow42IWXXznOalZzBqJVSs7645VfTU4
   K4JsTN+0HPKUb7Ke42IbtVd6s1rRWhgkoLp2Kay1CE2fDe5oePCYczNLj
   9RwMWU6G67QzykNNwCaiuUveHK19arRN+ORvZBUCK+AXeajCB7cagOR08
   mLgFsPgzEV81rYg628kMeDv2afFOO+K8dYaDT9CGx/b6hI/dvsZ6zDbwh
   w==;
X-CSE-ConnectionGUID: amDYGuYuRMWuMZwuLt5ZRw==
X-CSE-MsgGUID: eC2mhlsfQH6i8r1eQqJ6hg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7722658"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7722658"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 03:17:10 -0800
X-CSE-ConnectionGUID: f5EL5GPSTjSJTOl55VIEng==
X-CSE-MsgGUID: KUE/Lx3WRmutfVDPL6eHuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="22954366"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 02 Jan 2027 03:17:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjx6h-000000001FX-01JB;
	Sat, 02 Jan 2027 11:17:07 +0000
Date: Sat, 02 Jan 2027 12:16:55 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 17/154]
 arch/arm/kernel/head.S:129:2: error: invalid instruction, any one of the
 following would fix this:
Message-ID: <20270102121351.RMTqAOfk-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel dlink
head:   e670c28bf33fb8a93621dd2537cffbcac687087d
commit: 00109eb7253b6260ef1f3272a4e933a1f886e3d7 [17/154] ARM: zte: HACK: Set up GICv3.
config: arm-randconfig-2001-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102121351.RMTqAOfk-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102121351.RMTqAOfk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102121351.RMTqAOfk-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/arm/kernel/head.S:129:2: error: invalid instruction, any one of the following would fix this:
    mov r3, #0x131 @ non-secure
    ^
   arch/arm/kernel/head.S:129:11: note: invalid operand for instruction
    mov r3, #0x131 @ non-secure
             ^
   arch/arm/kernel/head.S:129:11: note: operand must be a register in range [r0, r15]
    mov r3, #0x131 @ non-secure
             ^
   arch/arm/kernel/head.S:129:2: note: instruction requires: armv6t2
    mov r3, #0x131 @ non-secure
    ^


vim +129 arch/arm/kernel/head.S

   105	
   106		@ FIXME: This needs to go into the bootloader, it has no business being here.
   107		@ zx297520v3 has essentially an ARMv8 CPU with a GICv3 and secure mode support, but there's
   108		@ no ARM TrustZone firmware. So we have to set up the CPU and GIC according to arm64 boot
   109		@ requirements specified in Documentation/arch/arm64/booting.rst.
   110		@ Leave r0, r1 and r2 alone to preserve the DTB pointer.
   111	
   112		@ This allows EL1 to handle ints hat are normally handled by EL2/3.
   113		@ Detect sane bootloaders and skip the hack
   114		ldr	r3, =0xf2000000
   115		ldr	r3, [r3]
   116		ldr	r4, =(GICD_CTLR_ARE_NS | GICD_CTLR_DS)
   117		cmp	r3, r4
   118		beq	skip_zx_hack
   119		ldr	r3, =0xf2000000
   120		str	r4, [r3]
   121	
   122		cps	#MON_MODE
   123	
   124		@ Work in non-secure physical addres space: SCR_EL3.NS = 1. At least the UART seems to
   125		@ respond only to non-secure addresses. I have taken insipiration from Raspberry pi's
   126		@ armstub7.S here.
   127		@
   128		@ ARM docs say modify this bit in monitor mode only...
 > 129		mov	r3, #0x131			@ non-secure
   130		mcr	p15, 0, r3, c1, c1, 0
   131	
   132		@ AP_PPI_MODE_REG: Configure timer PPIs (10, 11, 13, 14) and the PMU PPI (7)
   133		@ to active-low.
   134		ldr	r3, =0xF22020a4
   135		ldr	r4, =0x40
   136		str	r4, [r3]
   137		ldr	r3, =0xF22020a8
   138		ldr	r4, =0x50
   139		str	r4, [r3]
   140		ldr	r3, =0xF22020ac
   141		ldr	r4, =0x14
   142		str	r4, [r3]
   143	
   144		@ Enable EL access to ICC_SRE (bit 3, ICC_SRE_EL3.Enable). Enable system reg access to
   145		@ GICv3 registers (bit 0, ICC_SRE_EL3.SRE).
   146		mrc	p15, 6, r3, c12, c12, 5		@ ICC_SRE_EL3
   147		orr	r3, #0x9			@ FIXME: No defines for SRE_EL3 values?
   148		mcr	p15, 6, r3, c12, c12, 5
   149		mrc	p15, 0, r3, c12, c12, 5		@ ICC_SRE_EL1
   150		orr	r3, #(ICC_SRE_EL1_SRE)
   151		mcr	p15, 0, r3, c12, c12, 5
   152	
   153		@ Like ICC_SRE_EL3, enable non-secure access and allow register based access.
   154		mrc	p15, 4, r3, c12, c9, 5		@ ICC_SRE_EL2 aka ICC_HSRE
   155		orr	r3, r3, #(ICC_SRE_EL2_ENABLE | ICC_SRE_EL2_SRE)
   156		mcr	p15, 4, r3, c12, c9, 5
   157		isb
   158	
   159		@ Back to SVC mode. TODO: Doesn't safe_svcmode_maskall do this for us anyway?
   160		cps	#SVC_MODE
   161	skip_zx_hack:
   162	
   163		@ ensure svc mode and all interrupts masked
   164		safe_svcmode_maskall r9
   165	
   166		mrc	p15, 0, r9, c0, c0		@ get processor id
   167		bl	__lookup_processor_type		@ r5=procinfo r9=cpuid
   168		movs	r10, r5				@ invalid processor (r5=0)?
   169	 THUMB( it	eq )		@ force fixup-able long branch encoding
   170		beq	__error_p			@ yes, error 'p'
   171	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
