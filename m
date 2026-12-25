Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177287;
	b=yQfcx+TRfHdqR9G4lGHedTG5KJCYOJecnbjgBcJ1H7Py0hTIhSUZo2CbbrnzB/4bInWV
	 aEjrWfEGKmBIw8PQWL1F22z6XGsOSaEX2HrLXY8wVI2GAlkSCob5AeVwgQAA4jIDwZASW
	 O7T08l+zdfc7JdqO+QtSyLoSbS0Itwn9L++mJxoOvON+yh5u3OZXcpzXhaGrPFbFtiQPc
	 9pJtmay1vbCTvmADSKx9/gOROHN1g5A/aEWW4rfG3VgBt5MYu4zayItGz0VMNT3qpKcsR
	 zyoEQX/xO/m0AExbrmFAXQHoMpHuSag8C+1+S69roHKrhRPsk0MtzHBMEj7A8NmyaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RPI10b0JrjylY6B/wZ18rSFFl3F3s0ELrCOXbnj6EH8=;
	b=JWXXHumYSEJAuItzKQTZO+AdYt51xk76gP6ff0QE0UbhftHSZJPKc3r5gyUQwKHSRi+9
	 zXBRiqUlwgAxLiUdJ13d4N7g79iwA0FBHq0+ARNrQnUZi2zF56B9rrN7acAVfKLs6W+8s
	 lTPAhSfrcXYH5xp+hR8Li6mkp8R07y2U/BU3wGAFYDTDeobBloO2Tjwmg0N5B61jJn8+i
	 IW/ac3kj3j/3nqq5BYNADCu6eIQ2G+Di0j0fPbffUJDvTNQ5TsHjvztWVSsP0rWymq1cn
	 FtiWWRkMQEhx4A/03I+NoR7cyFZIzIpJG2/TEWUN2rIU+fvDGDIiZIL8Afqtjb0qv9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="eTNk/Gwx";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834EE606A31A;
	Fri, 25 Dec 2026 05:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eTNk/Gwx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798177287; x=1829713287;
  h=date:from:to:cc:subject:message-id;
  bh=RPI10b0JrjylY6B/wZ18rSFFl3F3s0ELrCOXbnj6EH8=;
  b=eTNk/GwxcasHC/lEkl0Ef41BiyxOSHIvckEY1vRNRZ8IrdmyatKyr9ZP
   v3wJRFUzcLpf4t9+b11CSCzLK8qRl2/wBRdH6Et4UvY+ArwnzMsyyhd3k
   0cmhLN6PYXkPIG9bTaCqjagNv7kdk4/8j37+Uvbk/7kl+oLih4sfIbOCe
   bNW6R/ah9s5t/7b+H6lvu97ORBMpweP+dCtuKmiK/r5x1BDPKEXEU50So
   n7XDc6/iRVhlPvDeI9LTv/HiABs4Sqw3rpAsZ3+VEoaTESBcwudm9dU1I
   G9l/HgyehByWIilDMi0vDn6YlyVBdv5kAzmg6RQhlOHfCG3t2O9awtX81
   g==;
X-CSE-ConnectionGUID: 9z2djBC4TbKT3NWrI3unMQ==
X-CSE-MsgGUID: I/9NlSRjTgmbRtr2wmjcWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7238883"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7238883"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 21:41:26 -0800
X-CSE-ConnectionGUID: MjZOjQOQRZKp7FuW0H+yxQ==
X-CSE-MsgGUID: 5VuGIbQeTPy2wIp6V6O1RQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19754564"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 24 Dec 2026 21:41:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgy3O-000000002Cv-2w1O;
	Fri, 25 Dec 2026 05:41:22 +0000
Date: Fri, 25 Dec 2026 06:40:47 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 26/84]
 ERROR: modpost: drivers/spi/spi-bcm-qspi.ko: symbol
 'spi_mem_compat_dummy_nbytes' undefined!
Message-ID: <20261225063241.iGeW8MGj-lkp@intel.com>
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
commit: c0aba5446e0b473caec7d97c7947561b69b5aef3 [26/84] spi: bcm-qspi: Consume dummy cycles directly
config: riscv-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225063241.iGeW8MGj-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225063241.iGeW8MGj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225063241.iGeW8MGj-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
>> ERROR: modpost: drivers/spi/spi-bcm-qspi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
