Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164203;
	b=vpap2DYTb9EzJw1mt9JEWHL3ei0yYJVuXO1Xk4QGfkipmhY7O9AaD8lhMzf5pe+gGtuc
	 NzdCUzvLXgVBB6+3rCAPorPiRrtzBl3ZwNtvu63i0btQmWWC5NZSP7IitWsexPKNqVXil
	 r2DxMtie+Wk27DeHDsjyVaDHi+pshb+oSSpLn31EFxCLu9pnL1krgAhifxySqsiveYOIo
	 FbUqJox1leyHgfM9VY4fgr2mvaaohCPF6s2GiK1XH4OpKbZ64AWcWBQv4KeakopP7w0NT
	 d2JWfoLmO5MkM4xLr1Ee71pIcahHpbbS/JKhPt1tHVBExspo60hfPUWrHZSM59j8gyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YCXozVgCjs23heRIxYE8D9tibi0hDzAmD8ao3ZfZLwY=;
	b=4jAsXCPEIYncs2Q7duiNb1lzB0H+rvbvNrlHW/cmDaObUOGI6kg1/V7zxEDO6gk/RRaR
	 QJvwO4BqjkLrneuM8/6qMH0ROsP/jkEjPRKpbhsqQcUnEHy/8fP3tNlsVKt+LOGxHuP3e
	 4dgqKIryxhVhcdZ9X6bMLkRbMsGuZbnTUt+LTDMfkbtB2HDboWsk5Th3PpnZSQo1sOKzD
	 LY30+1iTRJQXPQmP//5Pwz6COdd8iWNy+uEfxuWuI+Artmehd+8xlbE7Pc2IIHEhuUwYd
	 GP3oNb7Pw33JogvaUK4+Y/V0iTs6Mf78v5aCCUCeNJ+An7jd/vIdJHduiyH3pmae52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g8c5gQZz;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D06A606A31F;
	Fri, 25 Dec 2026 02:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D06A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g8c5gQZz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798164202; x=1829700202;
  h=date:from:to:cc:subject:message-id;
  bh=YCXozVgCjs23heRIxYE8D9tibi0hDzAmD8ao3ZfZLwY=;
  b=g8c5gQZzkABFmv8XFc1dhs5wCnQayMbPfmtFV1k0z0ctmdGpbrnykGnC
   23fPWU4YpR5t5nRL1HGeOQJIqky5NSbe4mEijqST2oM+qVTvt2h4KSKbl
   83O/+UIqlakaWUatU3Cf/JoSEKA+BE4n0KgQFnMHaGZTSqxfJ319Ui960
   NbQUNx/uhY9eskCvL9TqBi6B+eycG0rHUzI+qDi+byL6bdBUYMKUKODo5
   qtQeYywYgueagkcOey5DRU9ZO80L7maA8uMbeGyI1EGksG/foTR5arnVe
   4kNvMfEcGhnYHXV9Aqe1H1vzd/BiHqCq2ySBf67xwYY+1FUbbTARIjaYp
   w==;
X-CSE-ConnectionGUID: EqZBBSzCS+uvZYXaoMY7Pg==
X-CSE-MsgGUID: 6+fEjjnyQ6uGzIZyFrgjFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7299055"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7299055"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:03:21 -0800
X-CSE-ConnectionGUID: fTR+uIV/TFKHL3BSVv4UUA==
X-CSE-MsgGUID: uha4DgJUSx+SvVzeMJgPqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="17447258"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 18:03:20 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgueL-0000000027j-3wpB;
	Fri, 25 Dec 2026 02:03:17 +0000
Date: Fri, 25 Dec 2026 03:02:27 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 16/84]
 ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol
 'spi_mem_compat_dummy_buswidth' undefined!
Message-ID: <20261225025525.UM2XPVMp-lkp@intel.com>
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
commit: 545b4374125f06a3e87a3916df5a160c07f65f64 [16/84] spi: amlogic-spifc-a1: Consume dummy cycles directly
config: riscv-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225025525.UM2XPVMp-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225025525.UM2XPVMp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225025525.UM2XPVMp-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
