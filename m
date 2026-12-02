Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238805;
	b=thmd3R1YKc5+cPmwLetz7G/9iz4ZnTXWkM8c2Le1JflQjKsUueAamCwgFHZUnFTR1Rbm
	 bMkg9F9We3A9x/6Jn8w9SxKtacbxiZcN+frHxzoW6DpzrdKPUGBIysZs/kNBavlEXxv0e
	 gnisz9eYF0t7M50cn+ZdgxkJDJvcc5uiOA+PrbVMKDQ1hBdOo7C+DorH8uFbYsyYoXB+h
	 Ejl1Q7M4Yb1snuGDdfdrWRnafPceatYKL+KD3pjp+oMzHfz0/iOhL9PnHEhIX3l6Aukfh
	 UIiGqYLHIDz/7NGuRIMDU2nAIRu/O8QenFb6z/dInWAesOZSBrkiz7GQNTyh4kJDkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=XkCrjrTfusPiDVKL4/a9N+tvtigSqoHnnOJKedApvgU=;
	b=4lArsD1bI3Nnukk0zsDhMG/IGtmYtJMOF/Y0Fh7TnGVDy3bhh4ujGZ/DXGxzC5G0CK47
	 RMEdlxWPKJWydRnQ6wX6atnH9WePxQA3/yDjI1+okYVJBDPyWzqfhlEAws16tyM4ceIsa
	 0rcSViaqUn0l0O00on05mFxQZgVZjE7ZLLw/H9GOxg1P8dT5+nuP3SIhLEW/F/pDSYwN8
	 yyUbfWmJryY0BnuKwZpAOTd5O1Yq2dR0YdeolVvhSs0cZQWZ72n285xqvpjChG95S298h
	 JB6tKUWq6J1QAWEOZSegqEUoBYZ00boxdhZkaeMJkseCdy2HJuFXHN3FmCOy8JnFM8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gryvaVUd;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38553606A322;
	Wed,  2 Dec 2026 19:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38553606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gryvaVUd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796238806; x=1827774806;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=XkCrjrTfusPiDVKL4/a9N+tvtigSqoHnnOJKedApvgU=;
  b=gryvaVUdCrpfm3KoBlI8UPiXqhyIifz9tFAuTcTDxMLn/mUum8Wz6dON
   Wgin5Ua/jygoy6EDv4U4GElQVUC9ttwyvqf5ocxqZev7JX0PhNhoz4hSI
   GLtViNdt5iHK6ItOWZ3nYhnvYLhvaV3qIc4i147MhOnEtB4ZhvvTbQqzT
   19Mw1ijip0TZ8GgWUDx1+OVltRpQJXK699bmtuK4suNqnMC+UrCnKRaqR
   Rg09Hxc6N8kjjbAuT5uhu3v+60shkLejviNttUe30DVhoMa94NJUJzgAW
   FJHECxAX/iFjB8M6RNIRPOx7PBNBJL/KnSeZud1nK3adr8kj9vZPsSE50
   Q==;
X-CSE-ConnectionGUID: 3Shv8TmzQXm7zQH6oBFlNw==
X-CSE-MsgGUID: ABaJwyp9Rz+FP7fV0sXXLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5193326"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5193326"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:25 -0800
X-CSE-ConnectionGUID: xeecFiX8RG+hiIYBBx3TJQ==
X-CSE-MsgGUID: pC8peIE5QgaaBih7RHIWkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13469188"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 02 Dec 2026 11:13:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYplY-0000000039u-2OMu;
	Wed, 02 Dec 2026 19:13:20 +0000
Date: Wed, 02 Dec 2026 20:12:52 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 12/14]
 arch/s390/kernel/vdso/vdso_generic.c:18:9: error: call to undeclared function
 '__cvdso_clock_getres'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261202200647.qnS74FuF-lkp@intel.com>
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
commit: 7934ed68df752c047bee0ace215821ec2c2c535c [12/14] s390
config: s390-randconfig-2001-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202200647.qnS74FuF-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202200647.qnS74FuF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202200647.qnS74FuF-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/s390/kernel/vdso/vdso_generic.c:18:9: error: call to undeclared function '__cvdso_clock_getres'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      18 |         return __cvdso_clock_getres(clock, ts);
         |                ^
   arch/s390/kernel/vdso/vdso_generic.c:18:9: note: did you mean '__cvdso_clock_gettime'?
   arch/s390/kernel/vdso/../../../../lib/vdso/gettimeofday.c:337:1: note: '__cvdso_clock_gettime' declared here
     337 | __cvdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
         | ^
   1 error generated.
   make[3]: *** [arch/s390/kernel/vdso/Makefile:64: arch/s390/kernel/vdso/vdso_generic.o] Error 1 shuffle=50773325
   make[3]: Target 'include/generated/vdso-offsets.h' not remade because of errors.
   make[2]: *** [arch/s390/Makefile:159: vdso_prepare] Error 2 shuffle=50773325
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=50773325
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=50773325
   make: Target 'prepare' not remade because of errors.


vim +/__cvdso_clock_getres +18 arch/s390/kernel/vdso/vdso_generic.c

4bff8cb5450287 arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28  15  
4bff8cb5450287 arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28  16  int __s390_vdso_clock_getres(clockid_t clock, struct __kernel_timespec *ts)
4bff8cb5450287 arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28  17  {
4bff8cb5450287 arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28 @18  	return __cvdso_clock_getres(clock, ts);

:::::: The code at line 18 was first introduced by commit
:::::: 4bff8cb5450287e246d365b719148b2d9364c292 s390: convert to GENERIC_VDSO

:::::: TO: Sven Schnelle <svens@linux.ibm.com>
:::::: CC: Vasily Gorbik <gor@linux.ibm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
