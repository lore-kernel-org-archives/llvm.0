Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556479;
	b=x6kPDX5FOcYD4BkB77vqYgRyJw4VxYRUIHelxpuIL4qcTwXNEcQDo7STuOv702N8yIsQ
	 2gl9QzFtVMZ4Hs4tSqQ7yN0+Do8WQFRKKtj5aSDgHHSZXf476xoaKvBhicLlPNKyoKu0K
	 vzTrNH6IGBD23t8DDHilQ6Q5FKSOiis3TgggPRVZQzL4pAEvu9QruUqs2/1IJ3pYyeXtA
	 yuhJpTFl9FRVCpIj587Ki8yCX8/JiyDlfCOZh5gZHGkbKoavVsu/4HYi5wKx/Ig0SiHlS
	 OrAZs+hnIa8RkLEIRUb7ET7tKqENyQjGrQYQTcaFN2WoWvcjXvaDUo4Rv+j0IRnAyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=V3rGMMMTca0m8A/8evulKzxlZfoJY2yuq8RTFz+8y+o=;
	b=SQ0SYg+0XBIL/xhcCQVSLMnl9afM03Xf5WmUTLL4ZaQ4b8ka/SUc4cTS/Zitxd9FXrej
	 Qe8H6XkmcwBNBi/MXA92boC08yhYi8oX/QqbDPROF8+3IYYv4sj1D6IvOLnRKwuWq5DB/
	 2zhTUa557YK4711Ltb/VW6axG2jaaioIWlRbw3jgQfHjgVrBsldTd5qqqlmDU+1JVqmIk
	 C0GEDNKlkolUUhvXjodj/80lBKATaUOfzlE6wnAxNv49sGM9LXeI1HRQa9+83oE8FroGJ
	 y5udhVqV517NXU2Im0dBe4S06Av9+AOKBnbXBFML9QzMq3AoQVROVqhmSjg60AJVQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="TYT/oTrs";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102E7606A693;
	Sun,  6 Dec 2026 11:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102E7606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TYT/oTrs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556478; x=1828092478;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=V3rGMMMTca0m8A/8evulKzxlZfoJY2yuq8RTFz+8y+o=;
  b=TYT/oTrspcuGaYn25+vuxYd4zdLGSwxw+wM8dj+fPF277Cx7H42vEKCE
   dTu0VbLJgTC8sqCpNoFez0eSUo1JQHaBBzMOPon/WmGCI5+fZz1zz2O34
   ZgYGtnPwgd7drbbFiy7iafuIcMjlvvW7l7/DhXznXUP8I7KN+zOAzDnRg
   YSByiYe+cZV6sScAza9RNoH6QfiGypxXoThRedFrBT0Pk+o+ovULDjfSk
   LUKvkCBb7N8I0iVQWvb1ycsS9+4Q2bYOGR3eQlYyuDRcf1tz+KiNHwUd8
   u1lwICWh5JSLZT4UyWy/WyF2JQiohBbD/njCDq1zOFJ/DqzY66LgKPkvm
   g==;
X-CSE-ConnectionGUID: uxDzqvpIQh+cyP7gUoE6MA==
X-CSE-MsgGUID: eYzX95t9QuWgsoyWIgayWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384256"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384256"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: pagEiED3R5iPtPoWs6Kjzw==
X-CSE-MsgGUID: 9WQmlHhfTCOWZXOpMdLYaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498762"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tg-43Tb;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:15 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <thomas.weissschuh@linutronix.de>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-asm-clocksource 5/5]
 drivers/clocksource/hyperv_timer.c:395:2: error: call to undeclared function
 'vclocks_set_used'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261204085132.M5x4pzoD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/vdso-asm-clocksource
head:   a611ef1068f2973fe37b382aa0c8b02117eb06fb
commit: a611ef1068f2973fe37b382aa0c8b02117eb06fb [5/5] clocksource: Drop inclusion of asm/clocksource.h
config: x86_64-randconfig-2003-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204085132.M5x4pzoD-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204085132.M5x4pzoD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204085132.M5x4pzoD-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/clocksource/hyperv_timer.c:395:2: error: call to undeclared function 'vclocks_set_used'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     395 |         vclocks_set_used(VDSO_CLOCKMODE_HVCLOCK);
         |         ^
   1 error generated.


vim +/vclocks_set_used +395 drivers/clocksource/hyperv_timer.c

bcc80dec91ee745 Naman Jain       2024-09-17  391  
3486d2c9be652a3 Vitaly Kuznetsov 2021-05-13  392  #ifdef HAVE_VDSO_CLOCKMODE_HVCLOCK
eec399dd862762b Thomas Gleixner  2020-02-07  393  static int hv_cs_enable(struct clocksource *cs)
eec399dd862762b Thomas Gleixner  2020-02-07  394  {
e4ab4658f1cff14 Michael Kelley   2021-03-02 @395  	vclocks_set_used(VDSO_CLOCKMODE_HVCLOCK);
eec399dd862762b Thomas Gleixner  2020-02-07  396  	return 0;
eec399dd862762b Thomas Gleixner  2020-02-07  397  }
e4ab4658f1cff14 Michael Kelley   2021-03-02  398  #endif
eec399dd862762b Thomas Gleixner  2020-02-07  399  

:::::: The code at line 395 was first introduced by commit
:::::: e4ab4658f1cff14c82202132f7af2cb5c2741469 clocksource/drivers/hyper-v: Handle vDSO differences inline

:::::: TO: Michael Kelley <mikelley@microsoft.com>
:::::: CC: Wei Liu <wei.liu@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
