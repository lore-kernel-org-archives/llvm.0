Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181609;
	b=m6DVDZnbYUN36qTOLjv/DV94xmXSdd89lAARkZXQAC3hgd4mMMEkJaGo0tD1Kj/Bzj1y
	 m2p+Z2n5OkSGSP37uL6MzEMYOcnKFLfe2yhOkbLNVaWYXiY5SPYmbeUEfr4KzGpl+mMSV
	 oddYqt1ZTqXiNYG3ZPrf0MR5FzRQ288sQToywgezhi9GNG2Qt8VF4eOLItJEI36XGa1SF
	 fjZIFaSpHRBXb3KNG7U+vr5UeKkVXtmkGeTIXP0iDMI1+2wGnFBdQrdKK13TFE5T1Zhgw
	 u8JuQ5+YjetuKfHdVJVSx9RFaeQknagzeuVTIPmmm/mF2BTiPcCdBkV4zjvy7nz5Fsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181609;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ni9LgMpAM5hK7l8ev1DLGtu0g64piEcK06xlbvBRabs=;
	b=vlhBFTToBWzekgF1oqzk9BCEngU/4IyATRqFbrUKBM0H39hD0jDxr430Z+94k8o5YT8L
	 fu1wietTpHgq15n5jJaHPxYVPWi/YagPdfTAzGnbCwtNm5RHXQ6TxYA/euANfCBJ1MHil
	 9Uviu//kjG8Z8ZMiZqkc4/6JaCYxTerbw/HHe1ttru2uFlH8tk6ua4+4g3ATGEdJFhnme
	 iCArAMkzh0ugVPsvt0Hv7xDUE8XcWg4od71deVk3OnUieLaFfCJnSl44hmEUt3ikX+WMl
	 paH3K0uhmW70DrVHQ5VnXyCD+D52EoKXpXPdPE0PuoTCFA7k4dgL6ZmLPTJbdBEwCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzFfW3Tw;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A69606A31A;
	Fri, 25 Dec 2026 06:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzFfW3Tw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798181610; x=1829717610;
  h=date:from:to:cc:subject:message-id;
  bh=OeHMZAP6m6jHvJgdIJOhlvq0vwjyPZRCXFGe8QOW1r8=;
  b=gzFfW3Twh+JI9xl95KIlepnfvUmbBufx07Sdws956/UfqD8wqj0pBh6C
   d5SU+QxXkrbOocsgi2kKC9gHi6zIuuEF9gL0qr+l0r0xnsByFadJOmAQs
   Dj8+9JPs9DpQFQXL6FF9+BRby7/D60QoDAP6uhlA0tapSK/B4LpzHHAam
   YTisbCButV3fPNIV57nHhV8Zdls9Us8LU6XssG5aQuaM10/yCSCpHs6lk
   8z8OeIRtdVEMErEdehxIR4L4BvMSI2uot74V0j43Xms/0UZtemHOumUnC
   tuNz1R0NaJu8kaApD9x3WW8KKwPGO648fG2XlLGEePy/MmXh6EO84dPlu
   A==;
X-CSE-ConnectionGUID: D2oz/D99Q9e9iGzYymAFPg==
X-CSE-MsgGUID: w2EXPgqmSJuaKf4fOirLYg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="2021128"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="2021128"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 22:53:29 -0800
X-CSE-ConnectionGUID: B+M3pkIrS4Oo7ZGGzZshmw==
X-CSE-MsgGUID: gdQIVEa2QEivB3XZlpu/yA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19987275"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 22:53:27 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgzB6-000000002Ep-1u0T;
	Fri, 25 Dec 2026 06:53:24 +0000
Date: Fri, 25 Dec 2026 07:53:07 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 14/84]
 ERROR: modpost: drivers/spi/spi-airoha-snfi.ko: symbol
 'spi_mem_compat_dummy_buswidth' undefined!
Message-ID: <20261225074546.6xT4mG0b-lkp@intel.com>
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
commit: 5d1cb6ededb2702c3e77ea7e9b18d33e82034723 [14/84] spi: airoha-snfi: Consume dummy cycles directly
config: hexagon-randconfig-2000-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225074546.6xT4mG0b-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225074546.6xT4mG0b-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225074546.6xT4mG0b-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/spi/spi-airoha-snfi.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
>> ERROR: modpost: drivers/spi/spi-airoha-snfi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
