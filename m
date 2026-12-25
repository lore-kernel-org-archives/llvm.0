Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218055;
	b=XUxcoIeN+akWpCUoRWNWDy9USIUO0Bffw8Tqi46hIg9iSljKkqDvjAaioRegjXva/eQU
	 wPLCi0t7bF3cDzeRFbcjhztAcd3HRzVTGVZ/erxpj00jdQT3AK6c88rtixQpjOH9u+sbw
	 6f1EehhrlDeTWiACUJ5HvrkNPd19l4npXhqR8p71IhluuOs3ZuYfHz3gdc0zIVqjBNX42
	 CHBZhD6hSjRfitFxGBpwXAfQi5N0laFSf2Vsr2X6mfS8ihH2qmkb01LIuWlYqF/25X6a5
	 jZ8VZ//AJq7R771chYQ1Q1tDwQLJ0FRDBIlXHIsGOyTS0K/vrgyemd8wthoKs0DFxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1Y683w3Z3B2FDi+vTGj0R0ilxF4RcqVXIUY5jyPSUP8=;
	b=h/XMrSgv+djJreEZ1Vczcd7NevKweMZhX29L89rRC+mGzzdZV8CJLFoM07oSMKM17iRV
	 Qmp7AK6Vu/LHo7Xeymy4XoRVHdhgJLiR5OGMUcsR/f1hq7uzcXYOSeARmYPeu8wN7MGsI
	 U+BuV7Iv+R4Ga59uoGFjamQBa77U4y7ZF2UBUmXueK4ZRpjwhufNDUvXtrvHl3a+ODffF
	 0SK7Fq06coSENi+YDh5m56QqQmPHpk1uLhsLAJFJZY6cINInGMhE/S0X4ENUDJznWzesT
	 AvmnDTbcVSGPtsJZnyfQRqNLlec/iQeuveq+Lc7eC02fVG9KEyZ+sz3XvCJVF0NfVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LvNRb1zO;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359D8606A320;
	Fri, 25 Dec 2026 17:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LvNRb1zO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798218055; x=1829754055;
  h=date:from:to:cc:subject:message-id;
  bh=1Y683w3Z3B2FDi+vTGj0R0ilxF4RcqVXIUY5jyPSUP8=;
  b=LvNRb1zO3Zbl+F6+ZHCMmQOfKMBF0V8T9ps4ZINFDBkydc2ZR+W3GSvw
   Cy085kJ/3iisAOPtxd14oSeW+SmHqG517IWA8XdkWh8Uwal/KBycWKFUz
   Y3IQ0m9O9VDtWxTmaEFr9K1AJhkDp5SllU2jYYhtuMfsUcG/s3EMl0K7E
   wzZwvam8IW0XJj2xq66Yk8tY2ztZoNIoHUUXnjsS3BXGBDsvLxUQ++c++
   GkEGQxb6R9bbVStM0xOKe/U18BTUWADsoWQklgyUi22ha9mhksKxf/7Zc
   7RaUwlsRvqJXpX+rqUj/Fc/ozm4ZFZB33v5eLPec+6eXEu8M9SC1hqjJt
   w==;
X-CSE-ConnectionGUID: PEv8z7UgTQuufy9hGXLYPQ==
X-CSE-MsgGUID: b7kuAhsNQw2QX3Yd1agNEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6890983"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="6890983"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 09:00:53 -0800
X-CSE-ConnectionGUID: ZCtSQtlTTse04iEwm9Bs0g==
X-CSE-MsgGUID: uoyptnLkRXW4u6MnRQy5/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21675831"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 25 Dec 2026 09:00:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh8ev-000000002VN-3qFe;
	Fri, 25 Dec 2026 17:00:49 +0000
Date: Fri, 25 Dec 2026 17:59:51 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 40/84]
 ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol
 'spi_mem_compat_dummy_nbytes' undefined!
Message-ID: <20261225175245.uAavAJg7-lkp@intel.com>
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
commit: ad849b0b2dd9f019b5257ead9ddf393ee3cc5e66 [40/84] spi: mt65xx: Consume dummy cycles directly
config: riscv-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225175245.uAavAJg7-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225175245.uAavAJg7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225175245.uAavAJg7-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-bcm-qspi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_op_is_dtr' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-hisi-sfc-v3xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
>> ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
>> ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
