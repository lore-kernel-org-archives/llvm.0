Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148054;
	b=Wcv8tTEdNpiPnUvA63cehAoD5+S7J9kwEM7RP3CGdUb4uvwR6AociHynomvQ5SM98bSu
	 ThHmIUO16MLtTLTfNv0E2qd3SCCjArPdR2cwFROQwsZjiQ2UQkIYadOyVfUFT+qLo4Pee
	 9AiRNuiWpyKhlWPmbMmvc+KvcqB6EB9lo8bFaKdOA+z0N99vcAEl/8vUrhNP6g4olt8Km
	 GEXX4O8QuyGqW1zA84e7cKp8917xa3PyjCCDxdhPuxqWSnUJpy7DhdZmd3C2oST4NJYeU
	 p/GGA+/FJp3sxcP9fDhDRfiq8+t7Tlxha+LeNve3YY5OJ3LsW9ABWuG6UzXstw1HVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148054;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent;
	bh=u4JhH+WLJRE4U0RbyRSIkNnmr3FhPbaM2P6zog0ob5Y=;
	b=ivtIaPPeCL07OIjPyo0O6J9nppeA5YygWDusz+IZ8UxsdBwvFmex6PAA82kfVhMgt7cD
	 9Er7xVDs3DIP6K3QOBr/cCgCe34EDi3BpUcEYlthnTkf397pcFBX1p7hbL/Z3KgG6fGgi
	 VE9TIvSWtD5xysWlxxyiO32UvEd3ndGiZHb6IvyRG7GR2zW9pPxaVF7i/7n6Y+i5s//fA
	 L/UArPO5RzcLtiQyyIelr7R6RGJ/9SdK9wSyOdGKPscccdwcUBiRkJ9+C/KrAp/qmAFs/
	 gnapgG5q+PbTwUxVQR4yJ/J7N01HPgCLDprJTnh+jBVKSogkInRp0573Gs/L9FFkF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AFREileh;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81B4606A33B;
	Thu, 24 Dec 2026 21:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81B4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AFREileh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798148052; x=1829684052;
  h=date:from:cc:subject:message-id;
  bh=u4JhH+WLJRE4U0RbyRSIkNnmr3FhPbaM2P6zog0ob5Y=;
  b=AFREilehUEElO7OxuDyIhq0ZHbZ+Ilvxd/tr3WPFhYsnLNqBFbSIoGXd
   20I59TRUTfUjkm+MqZLjg9uvTrsXi7nfJW0uNWwqHRsc/p+/ef/sHlcYj
   RmcIncSE6GY6fyhC39rn0p9GOLzaiwq0l8F/pbAVVLtD1DaiGKI03D0B3
   j13/ewHvW3k0rzvJTAqf7YSfxDzGH1+mea2OaQ8ZjMycSNc4AkVDA76k8
   I1KWxuK5NlrjjJpOmaABzS2uz778WjHFI+pQI26mrZeaTXVM6uHf+WUt1
   2bQmBjPvgjmBnKezbc+lv4m+OSvc7zbNlFNeyRhNbejuw2CS0LqAr2LcH
   A==;
X-CSE-ConnectionGUID: ehBz004BSk+focFMtwTlXQ==
X-CSE-MsgGUID: YsqBwqEpTOW9NszxNO2Lbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7171687"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7171687"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 13:34:11 -0800
X-CSE-ConnectionGUID: YBzypVm0RsqZBFbqCHMGuA==
X-CSE-MsgGUID: W5aYkVa8RQmhNzvqMrT2xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19920069"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 13:34:10 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgqRr-000000001yx-3jd9;
	Thu, 24 Dec 2026 21:34:07 +0000
Date: Thu, 24 Dec 2026 22:33:50 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, llvm@lists.linux.dev
Subject: [drm-i915:topic/core-forCI 2/13] ld.lld: error:
 vmlinux.a(kernel/panic.o):(function vpanic: .text.unlikely.+0x170):
 relocation R_RISCV_HI20 out of range: 536346 is not in [-524288, 524287];
 references '__cpu_online_mask'
Message-ID: <20261224222700.UJbCPtAL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

CC: intel-gfx@lists.freedesktop.org
CC: dri-devel@lists.freedesktop.org
TO: Chris Wilson <chris@chris-wilson.co.uk>
CC: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>

tree:   https://gitlab.freedesktop.org/drm/i915/kernel.git topic/core-forCI
head:   9fa2f96677178cdbfe83b7fc714c081312f482bf
commit: 340ce7939ea2a819762e4d2c44a596980fa46598 [2/13] kernel/panic: Show the stacktrace after additional notifier messages
config: riscv-randconfig-2003-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224222700.UJbCPtAL-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224222700.UJbCPtAL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224222700.UJbCPtAL-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: vmlinux.a(kernel/panic.o):(function vpanic: .text.unlikely.+0x170): relocation R_RISCV_HI20 out of range: 536346 is not in [-524288, 524287]; references '__cpu_online_mask'
   >>> referenced by panic.c
   >>> defined in vmlinux.a(kernel/cpu.o)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
