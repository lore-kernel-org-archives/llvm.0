Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154896;
	b=K03HHlN7adY4AdGuPJmKqRQQUz7fbpGpCGjchyTB4TzoofK76b9Lki0bLXE9aKYmKc8r
	 GwnvD4qOOdSi8FX/yrpxkJLR0d/FkwmlzUzjEfCRzRe3uYu7uVBrN09vCDcZT3GEW45ym
	 r5pgy5b4t/5tsUU9wo+qbgnLyJ9UGDvP0pLNSLvNEVTOOVfnQk/B4l4XGNBElvzI+8R7W
	 k2naO5NUTSKDPB2mxVZdx203trLFmkCyChhlPebSc+4c2oh5zEue37B6PeVIDh3m22jao
	 7ePKs2XEcFCQCRoPBu4cXR8Q9ETQ7k8fxzYBFq3jraGT0Fc/vy539IEH3jTAK6o3+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154896;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent;
	bh=HG/B9eOH2c8qtQwQP03/Zz2YbmSL+e7zplB3VWFP09Y=;
	b=M+yYYwFY/qvy19HXvRTuyHD9pN/XlrZ5SDO8UuhIra9+0eF5h9scFnaLIwT/ClZFV5fQ
	 SU3yhDCc20zTCF2Rbpcw7Xs4vyVwCHiqUKGlZA28r4JgQNkpR8ozJTf3AmkuHqwaEyVxG
	 E/CZl1y05GxqIfzMTd6OZ8m+3DAoryUEiZlEIA9qG2N4lIvasYsA5ZLdSI8ODgnBNAXiB
	 Z9TeA2khz2Mzb6azKYNLuGU5cMSyAVJf8KNDhQh6BA4xz7uKF2rzOU84faFNAlm6XZhlw
	 GG/DxBfPE4ipHUqYjlR+0lTjuA7IE0f7EG8Y+WAMQmbL8kZj+0ZIRQyMe0nEcJ6jx6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z400lPyZ;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696BA606A31A;
	Thu, 24 Dec 2026 23:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z400lPyZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798154895; x=1829690895;
  h=date:from:cc:subject:message-id;
  bh=HG/B9eOH2c8qtQwQP03/Zz2YbmSL+e7zplB3VWFP09Y=;
  b=Z400lPyZmhoddkSyFo9DnWYPAJ9RZuIbFfHhAX+e1mQofGy4TWX5d4JE
   f14xe03IA+TSoGH42OApn+9uHmgZQoO39B8yW5mPXhhKZWtjurAGJpbcW
   PqIClo+YKSpwyaaIQ9kn7GI5syf6C/yGokyfolQEetwHitGlRe7Ka5UEp
   uJk6JLteLIBO/CR6xegLS+o8WW/bCLlghPqrvWwj8xpIpEksSdeTKYd3R
   tzbNwQDhqXSWnaBITBH72glxhSySsQNNc4tSHVZ5Xylgb1SDdgKc0Jkro
   xGDm0Z3mp2XXhSR9MZzqOPxigcSbJmKkJxAa39yjvvsCMddHnzAkR+FhD
   Q==;
X-CSE-ConnectionGUID: ZkZoHrJERqaLVmGs2+gjew==
X-CSE-MsgGUID: HEdgeLKeTNqkyRXz9xPnag==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7322085"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7322085"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 15:28:15 -0800
X-CSE-ConnectionGUID: STrvN1pnQe6c5ZWyH0vFiw==
X-CSE-MsgGUID: /N9o3US6Q/iMHXSfdgubvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19911791"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 24 Dec 2026 15:28:14 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgsEF-0000000022z-3iA9;
	Thu, 24 Dec 2026 23:28:11 +0000
Date: Fri, 25 Dec 2026 00:27:31 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, llvm@lists.linux.dev
Subject: [mm:for-test 6/6] ld.lld: error:
 vmlinux.a(drivers/crypto/ccree/cc_request_mgr.o):(function cc_req_mgr_init:
 .text+0x128): relocation R_RISCV_HI20 out of range: 534794 is not in
 [-524288, 524287]; references '.L.str'
Message-ID: <20261225002524.BAi4ZXd0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

CC: David Hildenbrand <david@kernel.org>
TO: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: "David Hildenbrand (Arm)" <david@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/linux.git for-test
head:   b0e1fee93685cda454a0b31913c8a45242c7203e
commit: b0e1fee93685cda454a0b31913c8a45242c7203e [6/6] Merge https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new into for-test
config: riscv-randconfig-2003-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225002524.BAi4ZXd0-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225002524.BAi4ZXd0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225002524.BAi4ZXd0-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: vmlinux.a(drivers/crypto/ccree/cc_request_mgr.o):(function cc_req_mgr_init: .text+0x128): relocation R_RISCV_HI20 out of range: 534794 is not in [-524288, 524287]; references '.L.str'
   >>> referenced by cc_request_mgr.c:107 (drivers/crypto/ccree/cc_request_mgr.c:107)
   >>> defined in vmlinux.a(drivers/crypto/ccree/cc_request_mgr.o)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
