Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251831;
	b=blumXMvGO3kwxP4/K48Vdwcs0BezYnj+pUofI6jKU4HcIw9WPsbtvzn44Vy4FM7+R6y8
	 R2pUTvQ1qXFYga79bblsU4iDsm3vigABm7rcmMUav/LPco7OrVnOIfgiouHbQM1EK8ZNB
	 qL821+Ja0+FuEecjW0l7KTclWL+9hWw2+7VFynsQeWyz/Hbia2vDugIiPRZ0yOmPwG9YQ
	 0V0F5mVJNhgzCZoLBKQPIEYL8lfUhkEsazko8nZGK3Tn29zUgo2ocyshn1HmFDRq2CBeu
	 /olM+qTFVurdY34du0OMorYxZU9075krcjc5jM/UkBhQPdWrMTBJmiyYITNLGvyYKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251831;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent;
	bh=2AI+3LihXItYBkBM0vhz2EEeODf6ecOyeRe38ZiRfck=;
	b=vH8U+CIrulgrxiK4e0RoXYQMG+rwqr9IRmbjU2xdlYG+yfzIftOrdrGMF0c7dFxo7CZT
	 kiSb1Dv5K/1oAYhRjcpQ2CGLQef5flZ6emQ4IpvUZu8p4BRioL5ljvBVXFzFOjGHuAfx6
	 0XS1nWtzPWwZSlfmdj4VtSixq0Wp8afqsMJZh8hjQBHs0Fixf7B9Pha2RDA5zjmzKnkxd
	 IeR6EDUzAc834LAk+bV/RMb980+zgqkHS3sLGasMiO3FSr8r7LPp5BTctYKdzQCOdfy9L
	 FiPA/4zJL5LTbnLPAHNI2aWyhWlWmbpWpNpUkwJHMyAAgxP9qVYohUyaSnyzEzF1rDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GquUOoMA;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7E6606A686;
	Wed,  2 Dec 2026 22:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7E6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GquUOoMA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796251830; x=1827787830;
  h=date:from:cc:subject:message-id;
  bh=2AI+3LihXItYBkBM0vhz2EEeODf6ecOyeRe38ZiRfck=;
  b=GquUOoMA0hGbL2LTHJd+AThzwY230n+B7cwluJnPvqzFbOh7ojXzQwng
   iMWT2XVHHzNOrqxRgHtvujpwwGCMis07iqYWmlxUwa4QPjdnPj7IzBpyT
   I0fZxS+T2WqgbxM73kVQXg6DyZusoUFG+et++4nao6I6VjRNismZTAa/q
   dVpoBU8GfMeDRe3u3WjCmfonUSQwhkIQrXxaNfRulBaocFRTZNQ2flLP7
   kgWaRlpFnOVH5gW6EGQs28fG4lEwdnagNE4kuJRVV4R/akTfGRvCWO/Lz
   1E2E3HgETL7eeHNTuIYndvL5UQVkzxxIv2qORRBoAgbc3NWjutGr2WJMF
   Q==;
X-CSE-ConnectionGUID: i+1Hw5l1QyqwV70nsIQpvw==
X-CSE-MsgGUID: QzTp2BLgR3+g5EK3o0c1Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5053548"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5053548"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 14:50:29 -0800
X-CSE-ConnectionGUID: enMKjAAqQZyMFFDDGm2dAg==
X-CSE-MsgGUID: 20zk+ENKR1KZtUtu5NH4Nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13846578"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 02 Dec 2026 14:50:29 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYt9e-000000003Fm-2zXh;
	Wed, 02 Dec 2026 22:50:26 +0000
Date: Wed, 02 Dec 2026 23:50:25 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, llvm@lists.linux.dev
Subject: [ardb:single-pass-kallsyms 8/8] ld.lld: error:
 vmlinux.o:(__ftr_alt_97+0x74): relocation R_PPC_REL14 out of range: -23926976
 is not in [-32768, 32767]; references section '.text'
Message-ID: <20261202234619.HDS5nl5F-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

TO: Ard Biesheuvel <ardb@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git single-pass-kallsyms
head:   d44ac1c961133ee48e858699c94d13fbee643b76
commit: d44ac1c961133ee48e858699c94d13fbee643b76 [8/8] kallsyms: Generate the tables from vmlinux.o
config: powerpc-randconfig-2002-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202234619.HDS5nl5F-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202234619.HDS5nl5F-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202234619.HDS5nl5F-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: vmlinux.o:(__ftr_alt_97+0x74): relocation R_PPC_REL14 out of range: -23926976 is not in [-32768, 32767]; references section '.text'
   >>> referenced by xarray.c

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
