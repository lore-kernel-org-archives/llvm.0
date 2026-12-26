Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249209;
	b=S2NIeg342tQW0/yXUQkJKDAG5+jyyo8KAXk5ERuH8Ys11drsoX8tBjRRvpvNoSVnjElB
	 1zBBTdyGHcrAkTQM1uceVHyKH4ttVQPR0CwNg6TYEUoApBDiJ8TbRV2B72I0Db2LQRUrS
	 hshEO8RdbLY7SFI6qnzUTFjJpDzJG5l/3r3iM5N4NxUlS+lRDyUFRnoYzD+vjCHwW8Pss
	 DiHFiCqwmQrmjEE/AdlgdmiNCvrgShnVEhSR6BdPFli3J8uZxRJJAHEY7MSMXgvgURywM
	 p5QEw0z7N913duEfc3z0ra0nVf/OzDwx5KRm184p/FNugsTS7FWVwtK5NlegUwZKuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249209;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RZFdmFXjaPRulsPgGuX4JfnGzUgPOmMXsBtxytAF0AU=;
	b=IWp9aeepxUqT0QTmAYBOLF9XPVOBbtFCwpq6u2HIIPhWaNjTx1G/MoNhkPjdkU5dJbqy
	 JFH/YIfcPaBPOShjMalxKM1V66GuWBEcs08G9SKYTuPtXkHmPTRDJmqgC1Y/ytqzCxV6I
	 pjV94b6WnL1R7/2FlQ9z92MYLwlXKUE7DAJ0Yo/i1D43a9CdDwI2AD0p/6oMmamBzYpqy
	 N0RT1CNLnnypD7OgQnFmjOJF7pAIZxrDOlKY9wjStcl+26/MZILxwOLr7kX8TN3afFr45
	 oWNWejw7+qpBxWiKsGQtkCSwjpA+o+JZdOJ5GmDcr9jOyb75C5p0tPrkoFXIW04PiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ID3FWcWf;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B6D606A31A;
	Sat, 26 Dec 2026 01:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ID3FWcWf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798249208; x=1829785208;
  h=date:from:to:cc:subject:message-id;
  bh=RZFdmFXjaPRulsPgGuX4JfnGzUgPOmMXsBtxytAF0AU=;
  b=ID3FWcWfduyZGRPL+/50ifND5XZgIFe8WyfWgduRX3sPceID0xFx1mno
   o2aEENPs1uskQJ5xeYyL2Kwt9bjxePtSueYkFeBLigVNUADj2MHi5UU2q
   ONwuH+Lwq8Nwd9wwg1/pEyoMBun990Z+2R/+u+73ihLjn5xzNZ+l6Mail
   0caz1H0FbOFZEWVAqH2BY3WIeyFyeZn5m0IVKmHXnTDh/Fd+/mTWfOOOD
   XovXRGPHRS29rOuKnwQWtAfF9melYRBSEujYR4F5pFirzWRft7dVYO/uW
   MCRxIMyANYIjrsPa/ID0YeGGCQr+4LNHFcYieFGxWyl4Sai2KBRztpx6J
   g==;
X-CSE-ConnectionGUID: XuDJ7eEjTGKdQ4KePaVkyA==
X-CSE-MsgGUID: 5KLcPuK8QJ6pQf9tFhc1NA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7301390"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7301390"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 17:40:07 -0800
X-CSE-ConnectionGUID: hUVaJumySJS7FnNy5zj9ag==
X-CSE-MsgGUID: agkO4O8zRzOwgec3trG3bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="17605727"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 25 Dec 2026 17:40:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhGlP-000000002jj-0rnq;
	Sat, 26 Dec 2026 01:40:03 +0000
Date: Sat, 26 Dec 2026 02:39:10 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 57/84]
 ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol
 'spi_mem_compat_dummy_nbytes' undefined!
Message-ID: <20261226023659.33CGRoXt-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: 23da862023f567c8783bb8a0cdbe4d62ac8612af [57/84] spi: rockchip-sfc: Consume dummy cycles directly
config: riscv-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261226/20261226023659.33CGRoXt-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226023659.33CGRoXt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226023659.33CGRoXt-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-bcm-qspi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_op_is_dtr' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-hisi-sfc-v3xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-nxp-fspi.ko: symbol 'spi_mem_op_is_full_dtr' undefined!
ERROR: modpost: drivers/spi/spi-nxp-fspi.ko: symbol 'spi_mem_op_uses_mixed_dtr' undefined!
>> ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
WARNING: modpost: suppressed 3 unresolved symbol warnings because there were too many)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
