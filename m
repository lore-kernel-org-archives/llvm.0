Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328682;
	b=kdERJDcO7N+IKhQ1CnEVDrbbWy7T/OeUHYvBsqa0PFK8QTpb5yG92p+Jga5orUmNZ43B
	 0E8Oo55RfmUveAGozqPNfxfJxpB2G52yxfiENDg6x+/3LXygTAzgdm5pIi1+TU8+uKI5k
	 F4C1PI1bRSLLMGE1vXezm1h6rvUtFeAvVnBzLz6MoWbUvehrvC6F3DvZSJg2m2eo4v1mt
	 Y6NtCc0LcSv4T0pZO3n2FeUiAzLe4E3vMs05XaiZyjaAvBoZ7S9GKyBuyFLKiUWaqXIJi
	 Dtd84J7gfpDgZJL5u3oQS5SFv7kiFmaDyeTcCA1He6GPZodoUcXkAJAT12ZZB1uatCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328682;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=F0n6XWlIU0OfmuGUw77cL0VnYGZ/xcrhIjDLaNpnngY=;
	b=NVDVPs3RkORQwGgm/LEr8Jv7S4z/oxggL2273qeLIuIL+2R61i9qTrXkg91G8rU1+yrI
	 noFkUIr1cjcVCmPF+b0EnBnuXddK6NJjl0+uAUpP13gJ2mcN0BlqE8FAFQsRdbD6IfyHq
	 ahZrWre5q9h2VWwIbTZbr9ZEFi7MSvuLZ+DE0RIK+Nl608Us2/Go8kFu0UGFBc9lEJr3l
	 rGueX8swpBUn0ZkclRrKCuhEiHBrJCpfn7oboDJkZ2KRosnKIBnra36mZ4Gi3zx3G4qGh
	 5GEYtyUF1tK3miP76QL9odARwiUYnCor+ozwj8bQwVgvNuaaTAJGK6zMgoCF0GGLq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W9jMSgNR;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA91606A68E;
	Tue, 15 Dec 2026 09:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA91606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W9jMSgNR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797328681; x=1828864681;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=F0n6XWlIU0OfmuGUw77cL0VnYGZ/xcrhIjDLaNpnngY=;
  b=W9jMSgNRQFrSHx1p5oBZU7Cq9kzaAC96W6d7L/bg9wPsvdu1I3FVpm7P
   /vNcdYqAgX6beFFX8q5f5iYwMlwXZPVtV2TwJRKdigpD+NuqdrFlEYvjl
   o3hBp6i+70luPOX+UlsBdYinlflnw1bFETspdF0ksBSDK+kod0RaMsxus
   hfv1k2qH8aSmWbAhkzQtTc2wxWIicZVe3nFH3CblfO7keAzZ5KaSVME4m
   +6kXGgBFxGCNK+jCHgdjmP1fyMw29xDUUDHx7a6qLjd2tqW5Tc6s5pEkz
   H4TAZkS6/ziECQDyjkxtcSiXqkgILkTEWKZZni3tHZbs9X07M8Ctu7Mih
   g==;
X-CSE-ConnectionGUID: faAIn7QOSQGLIq1sZXiI7Q==
X-CSE-MsgGUID: fK6QQVjbROCrwLpfcPPR7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6345969"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6345969"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:58:00 -0800
X-CSE-ConnectionGUID: bvjfZAaoRZK/IimYaCv/Ow==
X-CSE-MsgGUID: TQEIyysURaOwLEwOmZ+WTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16762040"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 15 Dec 2026 01:57:58 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdPIB-00000000Iiv-2dMA;
	Tue, 15 Dec 2026 09:57:55 +0000
Date: Tue, 15 Dec 2026 17:57:32 +0800
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 45/46]
 kernel/time/timekeeping.c:2391:27: error: use of undeclared identifier
 'TK_AUX_MONO_CONV_REFRESH_PERIOD'
Message-ID: <20261215174900.4XlF8LHb-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   72cac890598ac7e944948d2244156d0297be3f6f
commit: 2ac1fe685f38a33488ffa9662ddca03ebac0fed4 [45/46] nohz
config: x86_64-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215174900.4XlF8LHb-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215174900.4XlF8LHb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215174900.4XlF8LHb-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/time/timekeeping.c:2391:27: error: use of undeclared identifier 'TK_AUX_MONO_CONV_REFRESH_PERIOD'
    2391 |                                 ret = min_t(u64, ret, TK_AUX_MONO_CONV_REFRESH_PERIOD);
         |                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   kernel/time/timekeeping.c:2457:13: warning: variable 'suspend_timing_needed' set but not used [-Wunused-but-set-global]
    2457 | static bool suspend_timing_needed;
         |             ^
   1 warning and 1 error generated.


vim +/TK_AUX_MONO_CONV_REFRESH_PERIOD +2391 kernel/time/timekeeping.c

  2358	
  2359	/**
  2360	 * timekeeping_max_deferment - Returns max time the clocksource can be deferred
  2361	 */
  2362	u64 timekeeping_max_deferment(void)
  2363	{
  2364		struct timekeeper *tk = &tk_core.timekeeper;
  2365		unsigned int seq;
  2366		u64 ret;
  2367	
  2368		do {
  2369			seq = read_seqcount_begin(&tk_core.seq);
  2370	
  2371			ret = tk->tkr_mono.clock->max_idle_ns;
  2372	
  2373			/*
  2374			 * Skew introduced for phase offset is intended to be
  2375			 * recalculated each second, as is the proportional
  2376			 * ntp_error drain. Ensure a tickless kernel wakes up
  2377			 * for that and does not overshoot.
  2378			 */
  2379			if (abs(tk->skew_delta) > 1 ||
  2380			    tk->ntp_err_mult < 0 || tk->ntp_err_mult > 1) {
  2381				u64 nsec_in_sec = tk->tkr_mono.xtime_nsec >>
  2382						  tk->tkr_mono.shift;
  2383				u64 remaining = NSEC_PER_SEC - min_t(u64, nsec_in_sec,
  2384								     NSEC_PER_SEC);
  2385	
  2386				ret = min_t(u64, ret, max_t(u64, remaining, TICK_NSEC));
  2387			}
  2388	
  2389			if (IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS)) {
  2390				if (!bitmap_empty(tk_offsets.conv_aux_valid, MAX_AUX_CLOCKS))
> 2391					ret = min_t(u64, ret, TK_AUX_MONO_CONV_REFRESH_PERIOD);
  2392			}
  2393	
  2394		} while (read_seqcount_retry(&tk_core.seq, seq));
  2395	
  2396		return ret;
  2397	}
  2398	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
