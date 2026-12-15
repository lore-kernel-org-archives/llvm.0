Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342234;
	b=i0VPogRPGbEEoOIjTjufCEhkSjKSMac1DK+hW1MzYQWUXLSj4c3Q+eAFiy7Bfj7q/Hvh
	 j6E+sL9DDtQoCNTlmMzlxUuzfbOwxGC0Yhng++zhvMEaYeDUnj2Xv4sTNALdvhjrklxUU
	 ORyM4dg84WczTykNVTzpZLdCygbHYSm4kM635GaX1RbXF9Uba3fVSiCQXp93TZpPMVz20
	 QUoV9VRM5O+rSkPJS71R4T5FLBcwtPyc6YxgJJdxnJWFCzGiexM7dQ8kT6JytuG/YWe6G
	 9Cs1wTnqIiwK4PB34XXAUgm8heiA7Lps5T1S8ga1FZOEsKIilopnCxgBKdiE2GPIxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342234;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/enf0UX/5YkH/G/H6edqruG9W3FA5v2du3AfkSlHjMQ=;
	b=39wR+EmE7glW+Y30pI/RBY/G9sBBrT8vOuHp4d4xJtHDZbZmFGOaU0S8uuI5G70ABXl6
	 jOn3thl8L4IWMRHCh+LIeKARaHMM7zqfdeTz65XP5OJut2J43qmpxSa444DPlSqh/o4i1
	 2EMsyBtW1XAAdHaSWIMeZqw3gJl2uXGci2Wcqo+oqDIGRfr0kuOj6YvJtfwPWiRqH9p4d
	 yu5yi0DtxVh6kZ761D8yuMArj4c8ZSBOMRL/MQArMAxR0DT2zYYOk32VDaxEH5blCwrjv
	 PV3wbK1F8sQCw3ItN/4djjbrIfbd+HUXGJsuUQunZ17HbUhVsSxvsUtpwJQWQ2YlGmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="b/rHCvw2";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A9A606A682;
	Tue, 15 Dec 2026 13:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A9A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b/rHCvw2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797342233; x=1828878233;
  h=date:from:to:cc:subject:message-id;
  bh=/enf0UX/5YkH/G/H6edqruG9W3FA5v2du3AfkSlHjMQ=;
  b=b/rHCvw2tk2bEwSNhdAb20UaQl5aQpc4mzChZtxlFrJIgPUONUJajc6b
   oUq//aLggTEjuIeJldK72rfD+mePVyvU6eDakK+aDXTyvzddHbi1fUvqg
   PqMU2V9cS/duNyS8QL9EQmGsW20/NPhWNs5v/7MVlpcuB5cuIzr3LsrLf
   B6vgdeGOSkSk+VzmNiz0jEDVyKPZ7GmyUFdbW11bNvYipUVTpXjoa1iLh
   +EdTYWphMLS2NZeiAGgYBGQVV4QPWe9duDEbPD66IrOf64+ktaHA74IOl
   nxkzPq+1ZwbUMnQXFwUEN9/jQ/38jmb2u1LoRZAjSRFUv9l6f+k018jc7
   w==;
X-CSE-ConnectionGUID: r5ICJl8nR3qiid6IgCsN3g==
X-CSE-MsgGUID: B6LGSCQwTAabN++uafmyQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6520186"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6520186"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:43:53 -0800
X-CSE-ConnectionGUID: 9tVl7/u4TYuG2cfroCuQdQ==
X-CSE-MsgGUID: 8Z4vEFv4QMC+sdvN+8b7xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16958849"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 15 Dec 2026 05:43:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdSoo-000000003Jd-030T;
	Tue, 15 Dec 2026 13:43:50 +0000
Date: Tue, 15 Dec 2026 14:43:17 +0100
From: kernel test robot <lkp@intel.com>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [libata:for-next 9/13]
 arch/arm/mach-spear/spear1310.c:14:10: fatal error:
 'linux/pata_arasan_cf_data.h' file not found
Message-ID: <20261215143529.EnAdi9E0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/libata/linux.git for-next
head:   8f8fd3e90c13bf49d47a8293348ed67164fe2102
commit: 783ea2eff53315be78d88d61030aa9970a8af8b4 [9/13] ata: pata_arasan_cf: delete include/linux/pata_arasan_cf_data.h
config: arm-defconfig (https://download.01.org/0day-ci/archive/20261215/20261215143529.EnAdi9E0-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215143529.EnAdi9E0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215143529.EnAdi9E0-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/arm/mach-spear/spear1310.c:14:10: fatal error: 'linux/pata_arasan_cf_data.h' file not found
      14 | #include <linux/pata_arasan_cf_data.h>
         |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +14 arch/arm/mach-spear/spear1310.c

e3978dc7dfcb9e arch/arm/mach-spear13xx/spear1310.c Viresh Kumar      2012-04-19  12  
e3978dc7dfcb9e arch/arm/mach-spear13xx/spear1310.c Viresh Kumar      2012-04-19  13  #include <linux/amba/pl022.h>
300a6856324a56 arch/arm/mach-spear13xx/spear1310.c Vipul Kumar Samar 2012-10-15 @14  #include <linux/pata_arasan_cf_data.h>
e3978dc7dfcb9e arch/arm/mach-spear13xx/spear1310.c Viresh Kumar      2012-04-19  15  #include <asm/mach/arch.h>
e3978dc7dfcb9e arch/arm/mach-spear13xx/spear1310.c Viresh Kumar      2012-04-19  16  #include <asm/mach/map.h>
2b9c613c4ee175 arch/arm/mach-spear/spear1310.c     Arnd Bergmann     2012-12-02  17  #include "generic.h"
c164620ae2f4d7 arch/arm/mach-spear/spear1310.c     Arnd Bergmann     2022-04-28  18  #include "spear.h"
e3978dc7dfcb9e arch/arm/mach-spear13xx/spear1310.c Viresh Kumar      2012-04-19  19  

:::::: The code at line 14 was first introduced by commit
:::::: 300a6856324a56955ab909e1dca93dabb8464c8a ARM: SPEAr1310: Fix AUXDATA for compact flash controller

:::::: TO: Vipul Kumar Samar <vipulkumar.samar@st.com>
:::::: CC: Viresh Kumar <viresh.kumar@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
