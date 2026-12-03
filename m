Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288449;
	b=YsvppwWTdfUhtCPPBIpgSzNNwafTby7Q0UTqXTULbAVQ/SyEu+W+9z9ZpbJAHK15q6fQ
	 /lxroqHtevJU8Qh9YrokdNpmadhkcIVf9V+YukeJ0dAlldU4opV1kkZZhZf43lOpEM2H3
	 btAbjU2ZgQoPRXc5BlLOCUD16b4Crj3WdiXe8BiPn6seO8zhU2ZurK/n52IAEx0QUlxiD
	 mVxXk2drxPqGf/Jy0ynsn1C5HoklkGOn2l2eMBio64yCimsSnKTgEZUWggXtt0VD5MzL1
	 xix8wWtotQVam8IHiZTbi3PcATJy83Uwwo3dYpR79hhIUlEo1SAzCh0lR7kH+M/+n6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288449;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zk5PrYGx2MNzuxqW8qha2fnz9s3iSoW7g30xH5u309Q=;
	b=llw95ZO2StLg3ulKiRS0Sxj9rEevLJFWAjGKWvIBuuJkU6RuOCyWf1l+0a5hRzVgETkr
	 VWBo5qaJeiTtj/F2FPMF+6m5nPOOJ4NWm+m0tKWeGGHFngs3tQ3FCQYRKb459uJf0+soH
	 QjccuTgVqLsouI/l6fdCFMFaHre2cniYco3EVmQrY3xsLOvaqMShGIlPX89LDs2WaBVvu
	 dvFVl1ftVd3En1TtjzoprOa6HHkp52gaGqekzHZOmfjXL3tFHDPgKqig078p1/8Hhq1eC
	 AiOsQU62rCtXxS5tORUzbfSuXM+q5pWb/VbfNBmYP2sqYelgYtVYmS43/qFcNY0rq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WK9ij5fG;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F46606A32C;
	Thu,  3 Dec 2026 09:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F46606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WK9ij5fG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796288449; x=1827824449;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=zk5PrYGx2MNzuxqW8qha2fnz9s3iSoW7g30xH5u309Q=;
  b=WK9ij5fGZz4GXJnFkH6kLQlf9/oc/HfKVbLdfMN+mU/jesNDLya65cNK
   EHF1tsBvqLEiWV86sKpTO5DlpoIsR+kehVXORZC+mfensFWQplawls5EG
   sHxRl8bIWgvvk/osmxPMem5etY8SEi+9Zugl0ULFIRmRVtG8z7ig0DOZ0
   zqYwcOtWH3rdoZgEsfQQdM67d86zsvN91dOQycgiFzYbdnFkY1jN9KE7g
   PTxgnsFhsRjrF86TPKSEqkOmvK1UoVvngFKnZF7LQb8pw+8IXyv7az6qs
   run3lmiRo/h4jrBnaoXXk04W4/D4o2YPMByPrU1MD6OJhskX57K4uh2n8
   A==;
X-CSE-ConnectionGUID: 1Ei0mc5sRRiNQktu+7uQbQ==
X-CSE-MsgGUID: 2+XYGW73RtW7kGtLtg+NOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5147263"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5147263"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:00:42 -0800
X-CSE-ConnectionGUID: zWJ8EFf4TJ24bVDEcjOO7A==
X-CSE-MsgGUID: EQO4qLYHTFGWUU8zJvO6Dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15404893"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 01:00:41 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2gA-00000001hGT-2Xdl;
	Thu, 03 Dec 2026 09:00:38 +0000
Date: Thu, 03 Dec 2026 17:00:22 +0800
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 5/14]
 arch/arm/vdso/vgettimeofday.c:23:9: error: call to undeclared function
 '__cvdso_clock_getres_time32'; ISO C99 and later do not support implicit
 function declarations
Message-ID: <20261203164849.eC3L0ERC-lkp@intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/l=
inux.git b4/vdso-no-fallback
head:   e7585172d6d3d2531251aa75b9e9d84b1634d58d
commit: c0e895b7273d04bdf8b313acba5f4aa887e2ea41 [5/14] arm
config: arm-defconfig (https://download.01.org/0day-ci/archive/20261203/202=
61203164849.eC3L0ERC-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 21c=
85ffc5771af718a41402f20b1cd1fd3289984)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203164849.eC3L0ERC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203164849.eC3L0ERC-lkp=
@intel.com/

All errors (new ones prefixed by >>):

>> arch/arm/vdso/vgettimeofday.c:23:9: error: call to undeclared function '=
__cvdso_clock_getres_time32'; ISO C99 and later do not support implicit fun=
ction declarations [-Wimplicit-function-declaration]
      23 |         return __cvdso_clock_getres_time32(clock_id, res);
         |                ^
   arch/arm/vdso/vgettimeofday.c:23:9: note: did you mean '__vdso_clock_get=
res_time64'?
   include/vdso/gettime.h:23:5: note: '__vdso_clock_getres_time64' declared=
 here
      23 | int __vdso_clock_getres_time64(clockid_t clock, struct __kernel_=
timespec *ts);
         |     ^
   arch/arm/vdso/vgettimeofday.c:41:9: error: call to undeclared function '=
__cvdso_clock_getres'; ISO C99 and later do not support implicit function d=
eclarations [-Wimplicit-function-declaration]
      41 |         return __cvdso_clock_getres(clock_id, res);
         |                ^
   arch/arm/vdso/vgettimeofday.c:41:9: note: did you mean '__vdso_clock_get=
res'?
   arch/arm/vdso/vgettimeofday.c:20:5: note: '__vdso_clock_getres' declared=
 here
      20 | int __vdso_clock_getres(clockid_t clock_id,
         |     ^
   2 errors generated.


vim +/__cvdso_clock_getres_time32 +23 arch/arm/vdso/vgettimeofday.c

8512287a8165592 Nathan Lynch      2015-03-25  19 =20
95216f4647e7828 Thomas Wei=C3=9Fschuh  2026-07-02  20  int __vdso_clock_get=
res(clockid_t clock_id,
95216f4647e7828 Thomas Wei=C3=9Fschuh  2026-07-02  21  			struct old_timesp=
ec32 *res)
74d06efb9c2f99b Vincenzo Frascino 2019-11-04  22  {
95216f4647e7828 Thomas Wei=C3=9Fschuh  2026-07-02 @23  	return __cvdso_cloc=
k_getres_time32(clock_id, res);
74d06efb9c2f99b Vincenzo Frascino 2019-11-04  24  }
74d06efb9c2f99b Vincenzo Frascino 2019-11-04  25 =20

:::::: The code at line 23 was first introduced by commit
:::::: 95216f4647e7828de5d9d3a69978e7b8ba21e700 ARM: VDSO: Respect COMPAT_3=
2BIT_TIME

:::::: TO: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>
:::::: CC: Thomas Gleixner <tglx@kernel.org>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
