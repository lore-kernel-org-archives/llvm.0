Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798232761;
	b=ectJ0N421tRUk5XLzcDGB+GTxDnMP+UytfKzJbejeKpXUfaW1RvEqGQI/8Wf8n4rPMwm
	 Afz7ONwbLVWSp16Yw5O03+YWGyargHGp/u1xFpmusOkU020oGPLn5nbzNFWxVKwSz2NyM
	 QNDlHJS17XKe4oD7fa+Dq84guYyJ/8P4FzE20MpBXSXr4MnTi1K5XO+4aSqcz9Zv6+gCn
	 tMfwXk6sDf7QhdjyArNt9qboSHjbdLGopni0se3dybMlE863+Ix4ig37zJ09VWxR591IE
	 ouaKvFXPS1uOusmoax4KQ+gnvdP+vDZxMtx/v5lo8iyRq9vq6ITJcQk5QsH/2+EY2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798232761;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PW22NTMx4OECG5FHccme9agVqsgawTya0e9ImVI2d0I=;
	b=zgbKSEgr+UzpggYgP5ehuVnaNF2aCPG2hPAwHLL/gM5+kKfNGKnYqygF3ErEd2AkAZC/
	 DVJqAZZT5SQZWogPKMgUzGQcVPDTM3HteawS5DXXY4HuvQXHe1HrlLaqKJUYc4TOrX2jL
	 xGHu9B+828+07oBlj6A9f4h85NQtMciQ7ejBPvvy0Yabi8XFsBPs0HE9FPLVA7l2hNJ4O
	 jzAlxifab08a9UzPZUPQOIOZC8f+wF1Ps/izFuiuU8w8EZyhi0JfjX0zBHfZhFi/4G4dj
	 O/sTa8U+2ViCwVRjEzZtQ2dtP3QWEWu4cEla6M11XYWo+qdx6DEZn0Q3JRnkp7GgFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYQmRM+F;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E25C606A31A;
	Fri, 25 Dec 2026 21:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E25C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYQmRM+F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798232760; x=1829768760;
  h=date:from:to:cc:subject:message-id;
  bh=PW22NTMx4OECG5FHccme9agVqsgawTya0e9ImVI2d0I=;
  b=QYQmRM+FGz0Ih1OfrY94ytal8RHliWmGe6lEgBUooZFlb0EcLZlVpObv
   PFfXDIpGBME/Vvlqeq5aXcmG4dZku6uCOQXnEVw465Ldod5Ozh4PHyaPc
   kkMSkUJXJuOR8w833iaocgqG/8W+OiJmNX1tdEtEjiiNB6OtJ9gOsFybd
   p53y6eUx47cXA3BCAJemhNDpzMwP0X8+ij9/wMxwhhi90hNO8ewZd5cYb
   Zw43TKvi8L86TZ53D9qy7Y6hxHa8lMpGm/9Vqo6RQjxIO2DTPzIn1vPWE
   eCoCTu+B5AogVOn/HDzVOIcJ/dkcHPRmGwV4ssnh2eK3cWXUFVNMXY+Yi
   Q==;
X-CSE-ConnectionGUID: P1cAm8ZTSw69Uww3VcSp3g==
X-CSE-MsgGUID: uxFFTCw/Q/Sl8Fp/PjScMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7290774"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7290774"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 13:05:59 -0800
X-CSE-ConnectionGUID: aYPc5Au2RzyK8yUp3zN/gw==
X-CSE-MsgGUID: NJP0eMZPQJSDZWSTIrxdpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="21703227"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 25 Dec 2026 13:05:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhCU7-000000002bT-2qzV;
	Fri, 25 Dec 2026 21:05:55 +0000
Date: Fri, 25 Dec 2026 22:05:54 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 48/84]
 ERROR: modpost: drivers/spi/spi-nxp-fspi.ko: symbol 'spi_mem_op_is_full_dtr'
 undefined!
Message-ID: <20261225220054.QGlZyvpQ-lkp@intel.com>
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
commit: 6de9f8ada0b3aa13f43fa961a8f2ec88beddb4aa [48/84] spi: nxp-fspi: Consume dummy cycles directly
config: riscv-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225220054.QGlZyvpQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225220054.QGlZyvpQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225220054.QGlZyvpQ-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-bcm-qspi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_op_is_dtr' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-hisi-sfc-v3xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-mt65xx.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
>> ERROR: modpost: drivers/spi/spi-nxp-fspi.ko: symbol 'spi_mem_op_is_full_dtr' undefined!
>> ERROR: modpost: drivers/spi/spi-nxp-fspi.ko: symbol 'spi_mem_op_uses_mixed_dtr' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
