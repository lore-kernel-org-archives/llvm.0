Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238144;
	b=xG2SSBCSoepgRuZpJOUH74EMDplKC7Kr8epFpDbJasEhWsgpDW/teenpouiW055x39U/
	 ay86ZTHpAluUy+yFr53GycGHaQV6vGeD0pmpLZHKpF2VaK7DCiiKdsPkWDzsUf7L2Is/A
	 Xe8pM+n3IsS4gfE6kTLAxaea7pQ/08WmjNPiGU0ftEM7aEpdrw8J5cnBR8cesNhElo9KM
	 xbB7yS7xQvY4Ocs05K70j9sRWvetobhcqF11beTsRzJe8dBueqUZR/kBp0YIRejTPD3lu
	 VKjN1hCUptzDmL+4+IBxXZOthiTO3cV6TAoYJNMhW112FKCxubAcmjxs55zuP4m2Jcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238144;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=bhjiwNhM3rOo8+bJQy1snMfOIGfZV3loLe35wIbuD3M=;
	b=x0PT7cmvbT953rA0PbSfj78TtCB3xQI7SGuDIXK7v2Ncwu73Ag5zXvEbk+NCQkjSKKWK
	 dMU4i3+Z2R3a0ucTotvycn7yHVs3ILHTY+IqDberRmUmCH1Iatvu/GxdcHOeAn7fddDDZ
	 AxIOB2/eN+RJo/gtPTiHsCrzXVdvbAyFAWYMpIqCoZeLgpPkbMznsJ+/UugOGinJ4v4Cy
	 tz6fORQbRITcOcWc7MBHuzQiQ6oxtR1r5n8PCGFRDBtqzIQndGQRr/zdzRg4F1zUIQk1/
	 CTjj2kD6eObNW/+4AEIBo5ngQXb9Wdi3P8x+3es5oAVD3LkhqInk3ALai1Jm6eOALxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="UG/Xp2ks";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B6B606A322;
	Wed,  2 Dec 2026 19:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B6B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UG/Xp2ks
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796238143; x=1827774143;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=bhjiwNhM3rOo8+bJQy1snMfOIGfZV3loLe35wIbuD3M=;
  b=UG/Xp2ksu0i99C+XlG1+7atmmTyQxDA2WItoyE+Qbto3nOdlowVnYm7v
   LN0AmmB33pYgW6DarvzWae6ZnmaSBPRtjtXGm1AKFSy1ThONppE5OhdoW
   CMA36gEpC1PNWC7vAegYlYHzYPGlc8Ny9te597XwuUTyCg669m/6Ddy4S
   eww1OcGUDMugHip031PAgrV+M3xiiIDGZtY99DKCe63/Exd7OVx+3kP3C
   tPzGM8X57AJH+vl9jOT4ynWqRUW82lvAM/5aXh+enZXnYbykJuDMTQhbu
   7BWwzZ4bQMg/IjcgjE91YtjCRYXt9758Q5o3q50VHA1z3xltkhBBi0Rc0
   Q==;
X-CSE-ConnectionGUID: 5ih9+tfbRVWJc+RNpapsjA==
X-CSE-MsgGUID: FT/FttYdQkG6K9U6EX/zYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5250463"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5250463"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:02:23 -0800
X-CSE-ConnectionGUID: moSSuhf+R1iZ+Ro++g8y+A==
X-CSE-MsgGUID: n9/ITMJwTGelPnJEaI8woQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13423423"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 11:02:21 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYpat-00000000396-1bfr;
	Wed, 02 Dec 2026 19:02:19 +0000
Date: Wed, 02 Dec 2026 20:02:11 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 11/14]
 arch/riscv/kernel/vdso/vgettimeofday.c:25:9: error: call to undeclared
 function '__cvdso_clock_getres'; ISO C99 and later do not support implicit
 function declarations
Message-ID: <20261202195408.yGKw6sDc-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/vdso-no-fallback
head:   e7585172d6d3d2531251aa75b9e9d84b1634d58d
commit: a0f17d0fecca3ef7c9fd8cf0f0240027d1cf5733 [11/14] riscv
config: riscv-randconfig-2001-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202195408.yGKw6sDc-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202195408.yGKw6sDc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202195408.yGKw6sDc-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/riscv/kernel/vdso/vgettimeofday.c:25:9: error: call to undeclared function '__cvdso_clock_getres'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      25 |         return __cvdso_clock_getres(clock_id, res);
         |                ^
   arch/riscv/kernel/vdso/vgettimeofday.c:25:9: note: did you mean '__vdso_clock_getres'?
   arch/riscv/kernel/vdso/vgettimeofday.c:23:5: note: '__vdso_clock_getres' declared here
      23 | int __vdso_clock_getres(clockid_t clock_id, struct __kernel_timespec *res)
         |     ^
      24 | {
      25 |         return __cvdso_clock_getres(clock_id, res);
         |                ~~~~~~~~~~~~~~~~~~~~
         |                __vdso_clock_getres
   1 error generated.
   make[3]: *** [scripts/Makefile.build:290: arch/riscv/kernel/vdso/vgettimeofday.o] Error 1 shuffle=3777578357
   make[3]: Target 'include/generated/vdso-offsets.h' not remade because of errors.
   make[2]: *** [arch/riscv/Makefile:156: vdso_prepare] Error 2 shuffle=3777578357
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=3777578357
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=3777578357
   make: Target 'prepare' not remade because of errors.


vim +/__cvdso_clock_getres +25 arch/riscv/kernel/vdso/vgettimeofday.c

ad5d1122b82fbd6 Vincent Chen 2020-06-09  22  
ad5d1122b82fbd6 Vincent Chen 2020-06-09  23  int __vdso_clock_getres(clockid_t clock_id, struct __kernel_timespec *res)
ad5d1122b82fbd6 Vincent Chen 2020-06-09  24  {
ad5d1122b82fbd6 Vincent Chen 2020-06-09 @25  	return __cvdso_clock_getres(clock_id, res);

:::::: The code at line 25 was first introduced by commit
:::::: ad5d1122b82fbd6a816d1b9d26ee01a6dbc2d757 riscv: use vDSO common flow to reduce the latency of the time-related functions

:::::: TO: Vincent Chen <vincent.chen@sifive.com>
:::::: CC: Palmer Dabbelt <palmerdabbelt@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
