Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130828;
	b=JLrtW6I9Do+LrDvzBHaLg40JJiqsOIa1+M+sVLyYVlqWSCdVndKDhmHAeMeY8YyoptlG
	 SxZqmeK6mpaXOiGJGK/nelgFIOHDO4fk0OtwCbk66gGiOBnOozGCi8/QsdhS11v4Y9VrB
	 g1obsGaeeaEcPO6oUtXYUMpieIVGfKszNQwyaDVvO8eGMhO1ZzrLimZFXnrnsERgo9Jpp
	 mfsoJfg3CVcx0rcBj/69XKVhpghiT5vYG5EySY43XJrPQ9uAiI/8AdFg7R++0M2i/Z7Bl
	 LOc5lwFQVZP7xJsogIRIi1+9/myr3x5Q1QZvbqx6e8Nu3OrrEGbgFmFFrzsHOoKb4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130828;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bYGF4kRcfqXBLaDmGFIPaC4LUXpixn3O7igPgN5dmfQ=;
	b=ZdlsSZLqC8KY7tnzznT8lEUxCVbKST0KzfBOpHerePUkyk/HNZAy3Qdz1oqw85SiaYsm
	 Ah9wUCTlgN02J6AA8p5Aj+Q+3I5Ul85/C0jQqR8oZ9LS3M+abN6R746zWl0yHZtFl3J7z
	 BUJ7q0JviBZYKEzp/Khvspz93fJl1mGCPnOAyxcSP8+h8XT40VhSiOHpy9c+pcgsb8q5Y
	 Wt2aOI83zr+2/xOJ2HnnUCaL87jwjjagI6fZ/CDX45QW67niZTiLwghdci5+SzIy1PGA9
	 uv0QpcDou1DGQ8HpDfWzoCZSAdyNE/tcs/MgonpgXll4/ZvPPGIju4HfdYC8G7arsDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fwQ9fz+B;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E36606A31A;
	Thu, 24 Dec 2026 16:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fwQ9fz+B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798130828; x=1829666828;
  h=date:from:to:cc:subject:message-id;
  bh=bYGF4kRcfqXBLaDmGFIPaC4LUXpixn3O7igPgN5dmfQ=;
  b=fwQ9fz+BiwC1nrw1JVXbWF7InTTbcODFjIBF//9CgV02MbarsaqtPtnR
   RwCK6n7efGTa1UbtuM4GrPbDBk5Nvh6MLlOlICGcUY5dbi4Bk5pACx5rw
   7skhqjHM/d6VyxW2aKYeJBezBIdd2bhWLy0yCKbkiWGj2NUyEoZ9hX4C3
   lhpL43DzRSeTMMS7IDyTddekUEcd+LJ4PkQxI1c7vvQ+150GHzWUYOR+Q
   eY3yVEJZN+ei1hySwcbSy0V/kPYAPMyd9FpRu1hQr1ERFe4yOHBiWHVDT
   KYwo74bP2m8VXt/w3qWpVPFta6mq3rZNjOiMKI3L0Rcf3TwhZZ8vgmjiV
   Q==;
X-CSE-ConnectionGUID: yEZz4wiVRS6RWk3BW5+01w==
X-CSE-MsgGUID: 7rsAeEjdRvGG0bHfpDeCNg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7125437"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7125437"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 08:47:08 -0800
X-CSE-ConnectionGUID: ZDyeCKxMQ12Ut/IHkbHVhA==
X-CSE-MsgGUID: NaDUTbkSRR6XYDqZrq3idQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19345350"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 24 Dec 2026 08:47:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgly3-000000001u7-1Erc;
	Thu, 24 Dec 2026 16:47:03 +0000
Date: Thu, 24 Dec 2026 17:46:16 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 13/84]
 Warning: drivers/spi/spi-mem.c:256 expecting prototype for
 spi_mem_compat_dummy_bytes(). Prototype was for spi_mem_compat_dummy_nbytes()
 instead
Message-ID: <20261224173739.ar4DYZrG-lkp@intel.com>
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
commit: 9902ed9da768029890f0d79f5f974022359ce771 [13/84] spi: spi-mem: Add support for dummy cycles
config: arm-sama7_defconfig (https://download.01.org/0day-ci/archive/20261224/20261224173739.ar4DYZrG-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224173739.ar4DYZrG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224173739.ar4DYZrG-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/spi/spi-mem.c:256 expecting prototype for spi_mem_compat_dummy_bytes(). Prototype was for spi_mem_compat_dummy_nbytes() instead
>> Warning: drivers/spi/spi-mem.c:353 expecting prototype for spi_mem_compat_data_dummy_bytes(). Prototype was for spi_mem_compat_data_dummy_nbytes() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
