Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200706;
	b=3dVV6lCzJShRd69cidmiL6fXe5FghrstTIkWN2sdD1hVcYeBmCwq8avgj2eLdYPhHcwM
	 W5dF2Pk6pIYvkHDZEpocdSRFfSc0xp0k8u8I4X5rS48xHaOvgN8+OEQQVB0V8YPX+bGJO
	 c8Kolz0vM463BWph+eG+9SmetPbifAumOpqmMWd8ojWbMVHDo2FraiKIiaZr6D3XdgeoA
	 uQXIqcHoERYe3iCFYruQ+3rrAZRFLRGLl11b+U0B8cKMo9hC5DvtHVGlddiWrFt7Xnqq+
	 zix1s6w6HZpdomEvzK+o5pVwe8NpwEBeTpGMwD/VfS9gYCUtivlkERDiUWZZzIYwbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200706;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BGKp6/JtpIePx8w42rwDUvQF3MQajrBpyaFvd9bB5mk=;
	b=WDaWukyD2kH8R+tIxPcfJHvAur6xBxLJ8ogfwtZpF6XD91lpPperfNLrK+AyjeBrQNtB
	 w4FBufC4R6rmbonpztnlqf2IHL2dBeBSENARgvHQGvwVQPgC1fcldD1qOvi05nYOgMHBK
	 7fqQTh6Jgl06VdhvdMHveu+HPmPtdptwyRyGX9rfybi64iXODBWUbDs53kl4aOaP02uW7
	 2cTHdw9IO8f/QVojMwa021Ak9He1umld9YdE9o+j0FHV7oo9nbS84zQzifw8DWrh5xMik
	 B9AvR9n7Vp15iJEWHiMMfyF/bAlT8sZN88CKK+QxDvQxBCJJHoUZSDoaYnZ4WRR5NjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZqINI2Vb;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD782606A320;
	Fri, 25 Dec 2026 12:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD782606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZqINI2Vb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798200706; x=1829736706;
  h=date:from:to:cc:subject:message-id;
  bh=BGKp6/JtpIePx8w42rwDUvQF3MQajrBpyaFvd9bB5mk=;
  b=ZqINI2VbN5pNijWSe5Num9PCHtPXZDqV//ZAugAOIgDBdNQ3ck0SElfp
   ED3T1i3Kk/imJ5UMysN9RCN5t224Sf0kUsH25/Xvqn04aWVHpOnACXCHH
   CLcOf20SAT9AGSglSAHacNQcg5UXUJ936sxXYyUEBN7u3RYqaALjO/aOw
   J/I11PfET3tnrKG2Ahr3BoEIvo2WnPmrp/j5CyGspi/nLlaBOOm0wvTgn
   p94W9KfFqbgDvgUUpcYaDIst7i27qL3Dvkt0S2Vm2loLbr8geefwz0yRl
   n8IGpuabEZmKbEOyNuJoK3i6gYMlBxI3EmKT1UaBt3gHzqGM2ffDdBwXV
   w==;
X-CSE-ConnectionGUID: 24M4SjCDSzGD2hrWe4zAjg==
X-CSE-MsgGUID: W1fLr14tSDi+Dy3fv1eONQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7296584"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7296584"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 04:11:45 -0800
X-CSE-ConnectionGUID: 5vru0TUZQzCycLRXGNAbRQ==
X-CSE-MsgGUID: JoIzomHRREKKyjKOJ5mCeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19724368"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 25 Dec 2026 04:11:45 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh497-000000002Mr-41Hj;
	Fri, 25 Dec 2026 12:11:41 +0000
Date: Fri, 25 Dec 2026 13:11:10 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 74/84]
 ERROR: modpost: drivers/spi/spi-zynqmp-gqspi.ko: symbol
 'spi_mem_compat_dummy_buswidth' undefined!
Message-ID: <20261225131009.QtzHKyHi-lkp@intel.com>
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
commit: b66ea7dcdcd525b7650374c08fbaac2bea3ff7cf [74/84] spi: zynqmp-gqspi: Consume dummy cycles directly
config: hexagon-randconfig-2000-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225131009.QtzHKyHi-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225131009.QtzHKyHi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225131009.QtzHKyHi-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-airoha-snfi.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-airoha-snfi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-atcspi200.ko: symbol 'spi_mem_compat_data_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-ti-qspi.ko: symbol 'spi_mem_compat_data_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-rockchip-sfc.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
>> ERROR: modpost: drivers/spi/spi-zynqmp-gqspi.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
