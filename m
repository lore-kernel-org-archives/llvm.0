Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769675;
	b=WDU9zgDYMWSxW3Fc+4fT86rQMHV0GBHabuGwwhhoQ21p3uWC2YwSqaRkYeVmIHaxQUnR
	 zgj62WpLJdIoQEo6OzZR7pxI5KIM7kLUNk3qZ0g8RzV2mq+kY6CrV/7p4FXjMywWtS1zG
	 6Gis0Ea+6wG9bj2iUhuaUiw29j9OGO+8wk6+Ov5bAxxQrbvOecuU6oov0VnOhXy/Ph+5e
	 vZiiUs66wVmQkMKuzSl1Sej801OIshEqXCXw8ypjVMTmXMXNEzhZdGEfiVif59RqB1W/A
	 0KwBn/uVN+wVdlZsIH0bIMgFXd99pM/ma9nJo/ZEOL6wpHs2fnqUSYpTll8fH7CNpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=M8hVGfbYh/OZ3G6K9VJCEwyOPlKUdmTWZcBepa9KMc0=;
	b=ew7RFBDmZHPIZs81/RrdYNdX60KaQbbwwtZDpmIqbyJpna4CzQvsiDsMvD3nxLdAY1zC
	 0fCFxErCUOf+7YXPHN94w7DOMl45hPyM6IQ1ETsBrZLcjzMzLkQLIoXMVs3JFFrbqVxuE
	 UgMgWbh3xtcfWXxeAlbo6e2fDgODu0jPXpK/GyDzIgchaFzNhCBZedvDiwUJ0nLPKC5na
	 CMAKg+cDwd9RBwuHaFXCnGUtkk5jyIRBdgoONQdIdYRSt+Wk+T5/DAC47gxAaKMFZGTr3
	 vuaJkXz/tuXk945gYNzkBh/ulAmD9Qs/fpoq3LM00IItwP5Cf/+rx76NaOdiMVRESdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzedofkb;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C91606A683;
	Fri,  1 Jan 2027 02:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C91606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzedofkb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798769675; x=1830305675;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=M8hVGfbYh/OZ3G6K9VJCEwyOPlKUdmTWZcBepa9KMc0=;
  b=gzedofkb5pFZy4EzDb+unqv9w3ZCyu8PFuNrqAY+W5R/j/qE75y/pbRj
   FixzLGBS4EqX0Kl/aZKV6H33qCRZMgsYRlEawK/Q0//9BIqMYVzFHGdbD
   xC1tx0l2lgiObWecYCVaMoDAcdbggZeLyM11sHAepfdvejrwYpoyWmeb+
   fiLUMpgM8iQu0jOMA8ymuR9hrxGVnlvhuStrgDdhCO0sXo3ZzjcYW8v5n
   OztNmjxPFfk4WG8UunGRYS6GFto6qRcZINmF8Hfw3+ZGLIGZ6gZ/CMUBc
   RwiU7HIR/Ij+eG/8x8wmR3S8x6D8m0rsS7TLaxA1dXAI0lp6vTL4I+Kdc
   w==;
X-CSE-ConnectionGUID: vQ5fWirxQLOHeCEu8AmNLw==
X-CSE-MsgGUID: 50u6wvwlScykq18JZ2/Vbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7594392"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7594392"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:14:34 -0800
X-CSE-ConnectionGUID: wpQrYCJuRVSsUnsSiKdc4A==
X-CSE-MsgGUID: dlglcaUGRTqIGjPIc2ycrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21326559"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 18:14:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSA2-000000000lX-0Brn;
	Fri, 01 Jan 2027 02:14:30 +0000
Date: Fri, 1 Jan 2027 03:13:50 +0100
From: kernel test robot <lkp@intel.com>
To: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Drew Fustini <fustini@kernel.org>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not
 accessible
Message-ID: <20270101030348.fTpuIGNI-lkp@intel.com>
References: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>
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
Content-Disposition: inline
In-Reply-To: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>

Hi Han,

kernel test robot noticed the following build errors:

[auto build test ERROR on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Han-Gao-via-B4-Relay/riscv-cpufeature-Disable-Ssqosid-when-srmcfg-is-not-accessible/20261231-233009
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20261231-riscv-ssqosid-probe-v1-1-0de6118995a2%40iscas.ac.cn
patch subject: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not accessible
config: riscv-randconfig-2007-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101030348.fTpuIGNI-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 485b3a68b5d0ba37f4ac754eb6e55f1223025ddb)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101030348.fTpuIGNI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101030348.fTpuIGNI-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/riscv/kernel/cpufeature.c:394:4: error: expected ':'
     394 |                  _ASM_EXTABLE(1b, %l[fault])
         |                  ^
   1 error generated.


vim +394 arch/riscv/kernel/cpufeature.c

   387	
   388	static int riscv_ext_ssqosid_validate(const struct riscv_isa_ext_data *data,
   389					      const unsigned long *isa_bitmap)
   390	{
   391		/* Firmware may list Ssqosid without setting mstateen0.SRMCFG */
   392		asm goto("1:	csrr	t0, " __stringify(CSR_SRMCFG) "\n"
   393			 "2:	csrw	" __stringify(CSR_SRMCFG) ", t0\n"
 > 394			 _ASM_EXTABLE(1b, %l[fault])
   395			 _ASM_EXTABLE(2b, %l[fault])
   396			 : : : "t0" : fault);
   397	
   398		return 0;
   399	fault:
   400		pr_warn_once("Ssqosid detected in ISA string, disabling as srmcfg is not accessible\n");
   401		return -EINVAL;
   402	}
   403	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
