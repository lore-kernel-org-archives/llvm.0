Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885392;
	b=xLTkqf6OqWrYKcTq/lw6p6YEiNthbQIBq0OWIujm7OAjCx0J2yaaZw13cfhO0LoQWnkd
	 kBxxv2chw+in47JRkdNLa6pn7bt1xmn2xxzAq6i3ciRCgoS5FhTjs3WIVbc03gLD+4qg9
	 BWVOIpuz6UhW9CiD90mEVgwJdxJYTwk/Apqhtn/4m55vTnUX8q/c2fSSRUsm4DBGDVnIh
	 rZD0Q6bLE4Gt9Lf+jU6qYOqdQgeOXBjs8bokGE2jrsi87tdEjDeBy6JajEAmaiMcyw5V7
	 byxR9sgm+kqOn0dGCug39KD9WQfz0Byb3BYkJViRfO+jAaLZAx9oZuaSdZff0JDYQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885392;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=mePfkf5GrSrHCpSRGYtbDqoTZiikJEx7PW3iDD59Ejo=;
	b=ti3QzRUfuDwRvswxxeAWjZKC2CprS/wntoH8qVSIBGCRgn/NE6recAcb01nRmRH8Nfvy
	 N3x1zHaDAXs3UonV0mq+mcf1WdBjMfup9FAMxs3xHBWDzfUOmLe5S3amJpDVnzXgcRydg
	 3LmCkgntK3ZJbrniZEHGo5HGJIyXUpIIp+17LEtJdTDYu4yz7e25KwGCvyFi1zDLo8eXv
	 GrtgfbXJD0Xo8F7JM3JsZF3ORbOabu0C3IxwXUwxGbDbV6DhawNCVomWNNWLFUqPpwYgc
	 ZwFdgvllNi0hcRPvAlR2Xw5BcWX1amRqgsun0Z+X/GjXlYGXQR0QeegLsuaoXzdq2mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=elMKW+cf;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D614606A686;
	Sat,  2 Jan 2027 10:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D614606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=elMKW+cf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798885392; x=1830421392;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=mePfkf5GrSrHCpSRGYtbDqoTZiikJEx7PW3iDD59Ejo=;
  b=elMKW+cfjyemF3MXSmEX/+lc8/84AA5yZu9sLRUUwSvq/xD6sWdADpwj
   K8axgGUGd8eekf0geHAvLyAsHyq4AVVbZuswrnXHX0sMm9/qsKYPciOoV
   qwt/NUgnRgmC4/wENZ/0m9vqjTYQriq7L2K5AZswg4aM37NOjVnhrK17N
   Q0SUP/vUOc0MWzwSjruUheTbtUC6MiCDb5CkBppPb9Zx+qgb8ZF/FeGJS
   5DeybzEdpdTlVbMsRJju1gu/BPjAZB2WfmlXv20DEjkUrGmeEJOY+WFHQ
   SW6ylV6Yb4LyKUdQyrIqJpA2UUIK94byCJUGyUIGoT8TC28KKGFd/ch6d
   w==;
X-CSE-ConnectionGUID: DsxqJeSXQQKcmyMN7dhndw==
X-CSE-MsgGUID: nDR1YnFQSVqtEILaFbAzUw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7616936"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7616936"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:23:10 -0800
X-CSE-ConnectionGUID: eRB+XLuLSi2GfBMWbo0Vxw==
X-CSE-MsgGUID: pFnppSpGS0GyHvL8AR/uGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="23155762"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 02 Jan 2027 02:23:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwGQ-000000001ER-0Q1C;
	Sat, 02 Jan 2027 10:23:06 +0000
Date: Sat, 02 Jan 2027 11:22:50 +0100
From: kernel test robot <lkp@intel.com>
To: "Stefan =?utf-8?Q?D=C3=B6singer"?= <stefandoesinger@gmail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [stefandoesinger-zx297520:dlink 17/154]
 arch/arm/kernel/head.S:129:2: error: instruction requires: armv6t2
Message-ID: <20270102112136.0G5fiFXM-lkp@intel.com>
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
config: arm-pxa3xx_defconfig (https://download.01.org/0day-ci/archive/20270102/20270102112136.0G5fiFXM-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102112136.0G5fiFXM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102112136.0G5fiFXM-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/arm/kernel/head.S:129:2: error: instruction requires: armv6t2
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
