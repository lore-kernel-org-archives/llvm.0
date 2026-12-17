Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539235;
	b=beSQPm/bHuB8n+/1haObyOJABnnyRBuUkOvziIok4IuKzY2nZAQNA22bdJVRiwxhwmw/
	 EHAxfboPt0UD7LuvBYoqdao4IVnu1Hpcazbcc+tqOy5ZYJOs+ieZ9fQwvHFao7NU3xk57
	 gBGDLqqxEbRl2UdWhlUjZ3O04LKaVbICO75mzaVoRzHhlSPoBSOiIFJ/HPaNN1/0AtBaC
	 BYlH6vZmGb0CKSRp9wM3MJVgmv3r2w8ue5frfmm8a2uE+IQH6VtTWvRLvpvlvXYUAj6VX
	 fZ36NKWACzL5dXR0YSPNJG8b/UzaLLWy8qHiykkp/+C1OIOnuzZpVwmvI2CqVV+nLcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539235;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qcJfw7JR5VIp2Z7Fjxz2w7Chxm2R9H0H6TwrNNPcwtM=;
	b=ecmdFqDaTor9jDhNDzjpHOz2K1Ty5hXFe0jBEQBOiO2ETgmO2tOMULye2wyckYbL3Z+L
	 wOWdO/p3Hu0Cpf700Y6Gjqpz6U2vuYeQ8NHrcY2Ph6s7uHfvF1mQEgZ4llpKbNOWYRO2+
	 tjjnh9jug68wOws20lkUiqdj98c6eOTJR2ca79kb86hEdVgskeu2mnRDvuc9LEbzHJ3r1
	 XxLcyLiE656RHw5LrCxlrrRogliKXcAq3ZGHcwen+AHSUROvHkhZKxPEPelCREHB7BBXO
	 EJwggJv/hgfYMeDvOujD2JvFoq0GVA1Q1KNcnH8qQC7ZhmUffWcIudMw9nE7fAGrs8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hkyYXPTt;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFED606A31D;
	Thu, 17 Dec 2026 20:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hkyYXPTt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797539234; x=1829075234;
  h=date:from:to:cc:subject:message-id;
  bh=qcJfw7JR5VIp2Z7Fjxz2w7Chxm2R9H0H6TwrNNPcwtM=;
  b=hkyYXPTtFp7faBdNuK16zzk58jDMULhZ54JOyL7EuUUJi+W4nLLjLHgO
   5QgpCsOfSA1LkUmTBhJt2duQKfKy53fPRWEtYGYhmBltRqINgzW6c5Rpd
   nXSI2vmfkSMBrQaK1mTUbEm4oxbljClhzR9jvcKzSebi8toojigh6YtaR
   /tto3tpJNqskLlYlc/en0Rmtu9iN5dV/DQVPYDwSniP23V4mRxFAVLswc
   sfiOv2lnstyZWw1J72hPGtUyixIZ7ZtD0noqF7Ma9wKJJKOGnYpx3YZ7/
   kL+odmTRWqQ5YxQGMdJbdzpdoEIB2oRrobPLxBxmChrg+XbGl4Wtu/pWl
   w==;
X-CSE-ConnectionGUID: b+3WDpVMT12Kak4LURCgOA==
X-CSE-MsgGUID: gbiMeAo4ToKSBXYD7OYxAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6553719"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6553719"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:27:12 -0800
X-CSE-ConnectionGUID: zh1vrb+cRAaOJtfI7fFT3A==
X-CSE-MsgGUID: NQ6gjDwvTHCcqGt8zDGWNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17687807"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 17 Dec 2026 12:27:10 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeI4C-000000004FJ-27nT;
	Thu, 17 Dec 2026 20:27:08 +0000
Date: Thu, 17 Dec 2026 21:26:57 +0100
From: kernel test robot <lkp@intel.com>
To: Ilya Dryomov <idryomov@gmail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 4052/22923] net/ceph/debugfs.c:269:42:
 warning: unsequenced accesses to volatile qualified 'jiffies'
Message-ID: <20261217211833.MJBtTgYf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
commit: a407f99619029b76548774af1006319f810bb345 [4052/22923] libceph: include current latency in debugfs osdc dump
config: powerpc64-randconfig-2001-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217211833.MJBtTgYf-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217211833.MJBtTgYf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217211833.MJBtTgYf-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> net/ceph/debugfs.c:269:42: warning: unsequenced accesses to volatile qualified 'jiffies' [-Wunsequenced-volatile]
     267 |                    req ? jiffies_to_msecs(jiffies - req->r_start_stamp) : 0,
         |                                           ~~~~~~~
     268 |                    lreq->is_watch && lreq->committed && !lreq->last_error ?
     269 |                         jiffies_to_msecs(jiffies - lreq->watch_valid_thru) : 0,
         |                                          ^
   1 warning generated.


vim +/jiffies +269 net/ceph/debugfs.c

   255	
   256	static void dump_linger_request(struct seq_file *s,
   257					struct ceph_osd_linger_request *lreq)
   258	{
   259		struct ceph_osd_request *req =
   260		    list_first_entry_or_null(&lreq->osd_reqs, struct ceph_osd_request,
   261					     r_private_item);
   262	
   263		seq_printf(s, "%llu\t", lreq->linger_id);
   264		dump_target(s, &lreq->t);
   265	
   266		seq_printf(s, "\t%u\t%u\t%u\t%s%s/%d\n", lreq->register_gen,
   267			   req ? jiffies_to_msecs(jiffies - req->r_start_stamp) : 0,
   268			   lreq->is_watch && lreq->committed && !lreq->last_error ?
 > 269	                        jiffies_to_msecs(jiffies - lreq->watch_valid_thru) : 0,
   270			   lreq->is_watch ? "W" : "N", lreq->committed ? "C" : "",
   271			   lreq->last_error);
   272	}
   273	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
