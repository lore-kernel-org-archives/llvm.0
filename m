Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927700;
	b=H8oGSzOYYjNlNfTNNJwnwGZ2UQ+Zbe3wCEH8oB/M3wX8KYSezMH23uXU4njlLhG7lIhQ
	 rauz2vvXbCKI6dT92sOFP+75TDAxCNtUiFdDcgPw6Mo2KLCCn5dnbxH4CFOFf2sopOqAQ
	 g3zj54PJJ1PUcjnMgG5j3N224RAnyZKuQn+ErKMVB0AqFNGuoKp/gHtJCi1PSTaGmjLPD
	 XMUtN28HM+sP5q0166wlaVKzDed9NYWo9pTpVRJWlv5syldUMyvkgd5InOByFGrQV7ZlC
	 7tOpIOGE6zmLSViwRosbsoiuEJrRq8CTompe1x9mNsGG7OVRQl8OsF5nYOXKvl9MFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=H6qS43HToRyxpHP42iigDW6Ar8Upk8awR28Mt/s23Jk=;
	b=gOb/1CJiJbavzho7utpB2r9US8gfdoucpTio1hGXLoGKgQJ/rZ9PmIAkg8xG8g6EQyA2
	 KH+bLyaR/VGRTqrwQgzLXsayGAtUG+DmDkQM6cAkdPS+30h2hIM+brs99e7+Uv0CMNuwC
	 s9nmkCdSf9B249Na5+jMESdikZHgy7jnNKOcehGwepnW2y1XJHOxv3aInj1NvCoXKAiyx
	 Z8mN9AiAbFUpYdfKie1S0s35zow5DRiHxQm6RfvbNXlLhF7CG7UZJrQEld2+Bimw9zdF0
	 qLH69jTJOKHaigVI19UJqh3k5J8Ap5iKV0l1AGngrx2t6ngsaubL7Iw5yq3geaWcVqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFDiHyXp;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F61606A31C;
	Sun, 29 Nov 2026 04:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4F61606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFDiHyXp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795927699; x=1827463699;
  h=date:from:to:cc:subject:message-id;
  bh=S75wHUB1v89lFaPFJe9xA2eWdbDVDcAnn5k7qbcfzmQ=;
  b=fFDiHyXp1meBSeKxMGkCFQZF6Z6J0fKMxqmdWx5eqqbA4qI9jOV9IYvg
   LSFLrl15hdHzHMnZbWjn/0CE71m8BPXGEExUYGR0LFffPJ8vfZePQu0/C
   5X2FhPxAobpPiEWTg1RT4rJPrLoJ3fU0Yj7TaTeNDc+JgcNjTP04TO8YB
   OkWGp15CUJQjwGH0Q3mlAL7YoyZTB6d0VAeflLegrjqDkZabIcqDNSXru
   G5FqgmBC4yepg5ZLBk82SDpWu6RnvpTZ1ptMX6Gm9txX6eVz+uCSMQPhR
   Wwn6SFSygwJZXJ8gnLD9JbicZyG0v/cp4UeSghqBRbEq+Opcrko/Yeht3
   A==;
X-CSE-ConnectionGUID: R6GBpomYQlylv1QK1t+YTQ==
X-CSE-MsgGUID: fGSO0JR9TQeb7LQ42I63/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4739929"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4739929"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 20:48:18 -0800
X-CSE-ConnectionGUID: MARXbaVXTbKCzw29/yDiXQ==
X-CSE-MsgGUID: ZLrUu71oQBu1jpdF1mLqBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12674968"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 28 Nov 2026 20:48:17 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXWpi-00000001YQ9-13Fh;
	Sun, 29 Nov 2026 04:48:14 +0000
Date: Sun, 29 Nov 2026 12:47:17 +0800
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [ardb:efi-zboot-elf 20/22] ld.lld: error: address
 (0xfffffff8830f24d8) of section 'runtime_shift_d_hash_shift' does not
 converge
Message-ID: <20261129124345.eiR8unSx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git efi-zboot-elf
head:   94b1388ecfc14ba4d8eca06120f4cb92712b702c
commit: a7655f7c69d308542da8e9a8187636f87f521f91 [20/22] arm64: Add ELF program headers to vmlinux
config: arm64-randconfig-1003-20261128 (https://download.01.org/0day-ci/archive/20261129/20261129124345.eiR8unSx-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129124345.eiR8unSx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: address (0xfffffff8830f24d8) of section 'runtime_shift_d_hash_shift' does not converge
   ld.lld: error: assignment to symbol __clk_of_table does not converge

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
