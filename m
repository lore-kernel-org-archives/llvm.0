Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697456;
	b=SIZ7ln3P9NxmipuomYszU/tDvjyK1WWXfy9JnsEoG+p5vhIY4EWK/w2yHBZ/2jPoUAHk
	 kKEuhyCIzNhms7okTAXrrrvrUlWoksJGRb5uZPRTZxHzk34omxwkdyVTOvqntqvIvhkV0
	 PmvO2XW8xUq1z+nboQApE7alanubC6Zm7YN4ARh0rQ7KpjM3Q5VhX81nhOT0kuPhK5+El
	 y+n87WgtZRsCudNPJ7xKJuTQDMO3s7jmNefVzwooJdl15phO9T23bnjjR4TCvkUzsNB/t
	 2IZLCcwEBqS5aWCGFlxSv3/lKbGNxv6j+dtmxk2gZ9AMAQsjynOh6NXUMYhSSxJ18mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697456;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=P7B8HV/kEP9ktN8lZfKmYTD99uOvAJdLB6pqC5MONYE=;
	b=dTDxa0uud3lKhsQ0bX281swted3SByB/jbEjT127B3GpwtioWQpb1aqtv2wuGbX2GJvA
	 WcvCvsEJJsBJlKG4BO05agePegYfxplFMJwqTJuRI9978p8SU0Wm82ClSCCrwxtHiKbIY
	 27oJxm3qSBtmXQKkqw9gkXCVvTGgLbXxt83SzoieZgDsnWRO95m2oSktGvCbNOHd5uZ7V
	 c/Z0AYMlMRCJRx3sL3CrdHqzjt0JO72rKl/RFUJYGxgacZRt1xbCBIQIrtJ6wJJ6H2Xd1
	 2DoIuE1I3pM63s9s36q8jMa7J6rwWQ5x8w16R2/gox8ZPBV/LN0ONxRJvW0eVbANHUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SOm//JB4";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93557606A32D;
	Tue,  8 Dec 2026 02:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93557606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SOm//JB4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796697455; x=1828233455;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=P7B8HV/kEP9ktN8lZfKmYTD99uOvAJdLB6pqC5MONYE=;
  b=SOm//JB4DjxBwyXKlMgduYqSIsoZptGvCR5/Xcg9DeBGZx1yiAy34R86
   2tpZmtJ+HMKA45teSEDgHhlDUUPLXtIlT1/KXDNRIT/rMo2shcjrI4eeb
   HmgWCIaqUdqn5GJUU5Zn6Rn51r2AkbHC5J/WxS4d3tCnjhY37hLWF8TCU
   bcaWNjvOwSr6+uBvBjhQ1OJTm5YQ2YF/By8chzN3WjDl2STvtZQYsdAPX
   Il2Ry0hdfiqJfUg69r286E6li9O4TfE29odXuiD8O0Ok8Sr7UaEaCV3l4
   CEjEqjqMzaaHo7TBvCnQXC40NuC4438KRVZlrWIBhXbthZuKkKY9ltG/m
   Q==;
X-CSE-ConnectionGUID: qs1l9ZRYR36Rh2jD0w06Qg==
X-CSE-MsgGUID: nQ3uV2cRTfGCA8PLtMy6GA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5567389"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5567389"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 18:37:34 -0800
X-CSE-ConnectionGUID: Hl7LU6MASKO/ErdkshsEmw==
X-CSE-MsgGUID: xFNsHv6HTj+gz2ZFQtKM1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14723353"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 07 Dec 2026 18:37:30 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xal55-00000001qzv-1SfW;
	Tue, 08 Dec 2026 02:37:27 +0000
Date: Tue, 8 Dec 2026 10:36:57 +0800
From: kernel test robot <lkp@intel.com>
To: Siva Reddy Kallam <siva.kallam@broadcom.com>, leonro@nvidia.com,
	jgg@nvidia.com, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org, vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com, dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com, Raqib Jones <raqib.jones@broadcom.com>,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: Re: [RDMA v2 02/13] RDMA/bng_re: Add MPC, XID management, doorbell
 infrastructure
Message-ID: <20261208103456.ylGSt7Tm-lkp@intel.com>
References: <20261204155249.1002019-3-siva.kallam@broadcom.com>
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
Content-Disposition: inline
In-Reply-To: <20261204155249.1002019-3-siva.kallam@broadcom.com>

Hi Siva,

kernel test robot noticed the following build warnings:

[auto build test WARNING on rdma-rdma/for-next]
[also build test WARNING on linus/master v7.4-rc6 next-20261204]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Siva-Reddy-Kallam/bnge-Keep-the-RoCE-MSI-X-minimum-for-the-MPC-vector/20261204-074753
base:   https://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-next
patch link:    https://lore.kernel.org/r/20261204155249.1002019-3-siva.kallam%40broadcom.com
patch subject: [RDMA v2 02/13] RDMA/bng_re: Add MPC, XID management, doorbell infrastructure
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261208/20261208103456.ylGSt7Tm-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208103456.ylGSt7Tm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208103456.ylGSt7Tm-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:26 function parameter 'root' not described in 'bng_re_xm_rb_insert'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:26 function parameter 'data' not described in 'bng_re_xm_rb_insert'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:26 function parameter 'fn' not described in 'bng_re_xm_rb_insert'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:83 function parameter 'root' not described in 'bng_re_xm_insert_by_id'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:83 function parameter 'data' not described in 'bng_re_xm_insert_by_id'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:95 function parameter 'root' not described in 'bng_re_xm_search_by_id'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:95 function parameter 'xid' not described in 'bng_re_xm_search_by_id'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:129 function parameter 'root' not described in 'bng_re_xm_insert_by_free_range'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:129 function parameter 'data' not described in 'bng_re_xm_insert_by_free_range'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:143 function parameter 'root' not described in 'bng_re_xm_search_best_free'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:143 function parameter 'ids_required' not described in 'bng_re_xm_search_best_free'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:169 function parameter 'xm' not described in 'bng_re_xm_reset_pending_ranges'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:194 function parameter 'xm' not described in 'bng_re_xm_search_best_free_wrapper'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:194 function parameter 'ids_required' not described in 'bng_re_xm_search_best_free_wrapper'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'start_id' not described in 'bng_re_xm_init'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'max_ids' not described in 'bng_re_xm_init'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'max_active_ids' not described in 'bng_re_xm_init'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'avoid_reuse' not described in 'bng_re_xm_init'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:298 function parameter 'xm' not described in 'bng_re_xm_alloc_range'
>> Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:298 function parameter 'num_ids' not described in 'bng_re_xm_alloc_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:298 function parameter 'tag' not described in 'bng_re_xm_alloc_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:385 function parameter 'xm' not described in 'bng_re_xm_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:385 function parameter 'id' not described in 'bng_re_xm_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:385 function parameter 'decr_active' not described in 'bng_re_xm_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:447 function parameter 'xm' not described in 'bng_re_xm_trans_range_by_pointer'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:447 function parameter 'nd' not described in 'bng_re_xm_trans_range_by_pointer'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:511 function parameter 'xm' not described in 'bng_re_xm_consolidate_ranges'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:511 function parameter 'prev' not described in 'bng_re_xm_consolidate_ranges'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:511 function parameter 'root' not described in 'bng_re_xm_consolidate_ranges'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:542 function parameter 'xm' not described in 'bng_re_xm_free_node_matching_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:542 function parameter 'tag' not described in 'bng_re_xm_free_node_matching_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:542 function parameter 'nd' not described in 'bng_re_xm_free_node_matching_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:575 function parameter 'xm' not described in 'bng_re_xm_free_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:575 function parameter 'tag' not described in 'bng_re_xm_free_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:606 function parameter 'xm' not described in 'bng_re_xm_get_stats'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:606 function parameter 'stats' not described in 'bng_re_xm_get_stats'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:26 function parameter 'root' not described in 'bng_re_xm_rb_insert'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:26 function parameter 'data' not described in 'bng_re_xm_rb_insert'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:26 function parameter 'fn' not described in 'bng_re_xm_rb_insert'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:83 function parameter 'root' not described in 'bng_re_xm_insert_by_id'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:83 function parameter 'data' not described in 'bng_re_xm_insert_by_id'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:95 function parameter 'root' not described in 'bng_re_xm_search_by_id'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:95 function parameter 'xid' not described in 'bng_re_xm_search_by_id'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:129 function parameter 'root' not described in 'bng_re_xm_insert_by_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:129 function parameter 'data' not described in 'bng_re_xm_insert_by_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:143 function parameter 'root' not described in 'bng_re_xm_search_best_free'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:143 function parameter 'ids_required' not described in 'bng_re_xm_search_best_free'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:169 function parameter 'xm' not described in 'bng_re_xm_reset_pending_ranges'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:194 function parameter 'xm' not described in 'bng_re_xm_search_best_free_wrapper'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:194 function parameter 'ids_required' not described in 'bng_re_xm_search_best_free_wrapper'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'start_id' not described in 'bng_re_xm_init'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'max_ids' not described in 'bng_re_xm_init'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'max_active_ids' not described in 'bng_re_xm_init'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:241 function parameter 'avoid_reuse' not described in 'bng_re_xm_init'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:298 function parameter 'xm' not described in 'bng_re_xm_alloc_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:298 function parameter 'num_ids' not described in 'bng_re_xm_alloc_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:298 function parameter 'tag' not described in 'bng_re_xm_alloc_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:385 function parameter 'xm' not described in 'bng_re_xm_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:385 function parameter 'id' not described in 'bng_re_xm_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:385 function parameter 'decr_active' not described in 'bng_re_xm_free_range'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:447 function parameter 'xm' not described in 'bng_re_xm_trans_range_by_pointer'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:447 function parameter 'nd' not described in 'bng_re_xm_trans_range_by_pointer'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:511 function parameter 'xm' not described in 'bng_re_xm_consolidate_ranges'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:511 function parameter 'prev' not described in 'bng_re_xm_consolidate_ranges'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:511 function parameter 'root' not described in 'bng_re_xm_consolidate_ranges'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:542 function parameter 'xm' not described in 'bng_re_xm_free_node_matching_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:542 function parameter 'tag' not described in 'bng_re_xm_free_node_matching_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:542 function parameter 'nd' not described in 'bng_re_xm_free_node_matching_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:575 function parameter 'xm' not described in 'bng_re_xm_free_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:575 function parameter 'tag' not described in 'bng_re_xm_free_tag'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:606 function parameter 'xm' not described in 'bng_re_xm_get_stats'
   Warning: drivers/infiniband/hw/bng_re/bng_xid_allocator.c:606 function parameter 'stats' not described in 'bng_re_xm_get_stats'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
