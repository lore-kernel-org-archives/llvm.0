Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198584;
	b=WO2yfWvBnncSkNv84hmgnAWJAswEBWqbAjY5Py77fcektQjz7FAJBIWqMoc+Wn3n6bQU
	 llB0I7a2mudfEkPS/U19lTCvcNqEUvaq3gSwShhc8CBOF3r9FajZ6mHOpwUF+HuR58zHI
	 XAsUwYszKD33f/hBE+R4fexHKy4ApX+pWCpNXxvYGKHy75eRpvz43goxv3vdQxSPLc7Me
	 3JqDXxFbM/Cxg8LUBrz5T9duPj/nd59uELia0nQuRe1Rb1jPwioDrnTJHGegoR/VZ8ZX8
	 kqyeLqnwlTjJcJ+VIiI7tWmr0JMUNbnU+4w74wM02Scs1mZuvDb4yOmjPrBmrn672tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198584;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Q86rg7PIxf+0Ppwb4CkYjx4MwKc5VMHSmxlSV0pUICA=;
	b=lKWVXKytAAEDyVq1hMDRCCXDNtSXkwXu0I404kD0a8nFZfLI7dBCKPSAil9VP4m7BzuZ
	 0VqDdTuZIzQNmZnkXGnrZA8CdOGkYh7v6UI6y4cboxXcfNGYGmHWPWrMCPNfprLqylWts
	 2368UJU399YEg9Muoh5toRt+sG2wen8Sxcy/x9+hPO3JvM4X3zwhnI/lW/XFLG+uD0Vw4
	 dz954D7jWlh7jxcun4zyTL5afEtGx52zkkxfBtAA+IdrYRiM/YfoAaP6jbupYuKplg0AK
	 D7z38m+IjFLK2bkt04H+GzOiak4OnlKvL8Kti05XayR/X1Sy+c+d1oBO1JoZ2q8+Kww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CyKsG0NW;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5F8606A31A;
	Wed,  2 Dec 2026 08:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CyKsG0NW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796198584; x=1827734584;
  h=date:from:to:cc:subject:message-id;
  bh=Q86rg7PIxf+0Ppwb4CkYjx4MwKc5VMHSmxlSV0pUICA=;
  b=CyKsG0NWCyA0b2HEUFpS8N6O4XPFHQIpTdjtR8ypyohgTSNU/bGN0NAc
   IdMD5ryKta74ufaDZYtOv2Jv6vSOtP5/54vO0Hi75jWm9TnQ47T3xMklU
   kC8gn1bKp6MVurwmBoCLzUuthteMCQQcRzz5teuAkk21B4VzcGtjvmPiN
   cfreF0a0RKHWi7p571jTmqqy32eb+thEHmk8Ol+K/SaMLn2H5ZEL2oTlG
   gUAxkHslaFtXxuKJCTAinB61IRIwtJgwdDYTNNPp6hzCWx6iDzcd0GsC3
   a2eRqwLWsGiqB1dN10zgk+WK4l1svt9GvURsaMViI0BXsVXNsY2SjmqmD
   Q==;
X-CSE-ConnectionGUID: sWeZCrn+Td2UG8fZDoyZEQ==
X-CSE-MsgGUID: MhPaGNe+QIqWytvRzXgSJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5012294"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5012294"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:03:03 -0800
X-CSE-ConnectionGUID: cB2P7YiiSDKWTLHyVDZBVw==
X-CSE-MsgGUID: ugAl36HzSnaqGGElMovpvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13420787"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 02 Dec 2026 00:03:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYfIp-000000002sY-11jb;
	Wed, 02 Dec 2026 08:02:59 +0000
Date: Wed, 02 Dec 2026 09:02:36 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 41/102]
 arch/hexagon/kernel/hexagon_ksyms.c:22:15: error: use of undeclared
 identifier '__vmhwconfig'
Message-ID: <20261202085708.bNMmAjrU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: e357ce34bb5a360e1bfd8e9479d2a7693df625ca [41/102] hexagon: add the hypervisor's hwconfig call to the VM interface
config: hexagon-randconfig-2000-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202085708.bNMmAjrU-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202085708.bNMmAjrU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202085708.bNMmAjrU-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/hexagon/kernel/hexagon_ksyms.c:22:15: error: use of undeclared identifier '__vmhwconfig'
      22 | EXPORT_SYMBOL(__vmhwconfig);
         |               ^
   1 error generated.


vim +/__vmhwconfig +22 arch/hexagon/kernel/hexagon_ksyms.c

    13	
    14	/* Additional functions */
    15	EXPORT_SYMBOL(__clear_user_hexagon);
    16	EXPORT_SYMBOL(raw_copy_from_user);
    17	EXPORT_SYMBOL(raw_copy_to_user);
    18	EXPORT_SYMBOL(__vmgetie);
    19	EXPORT_SYMBOL(vmgetie_cached);
    20	EXPORT_SYMBOL(vmsetie_cached);
    21	EXPORT_SYMBOL(__vmyield);
  > 22	EXPORT_SYMBOL(__vmhwconfig);
    23	EXPORT_SYMBOL(memcpy);
    24	EXPORT_SYMBOL(memset);
    25	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
