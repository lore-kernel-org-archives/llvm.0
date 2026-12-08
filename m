Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737844;
	b=smV4abtcyxDzBcFJ5I8wd/zLgw4fzWW0AgnkCY+jGxRiFWPX0ItR/WZL05gBBYecGqDy
	 awsVkCOQlvqqENOjbRAdRYEqmubgLDliGTI9B9SMeMOe2aW3Pwjr8GFGBzXBXgSmtG+Mt
	 GWZ4MAHY7m7uW33I0gzjRs5TI5T6LeibplNPPGZn8oSP9zlb3tRbCaBGCFdQ7lVLD26gW
	 8TCTin+YV0WH/Y1+o0wTD4U66d1Nxw+6i2YTE2YFalK4L4Qy8f7dpMNt20QwkD1mjKp6E
	 N6waeDhtEMlXyhJ3GIuO6LvB42ZswBp2quBseo2ePmHD0EPlJbVd5mFzZGkj3VdM83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Xs5Qqn7nZgPNdHDy34V/mLSL7V+8abBzeebWnLnd0sU=;
	b=bIzuseFh2FhqJMk7bLVZTLHZehgcJmd4EMMOyLqjNQVzKEftQzPnWlbH8C7OiNJWRXOP
	 Hegd6gVZDpU+F/nSv9r1Wrlgk0rKSymXC8HkSUtt9JCcBFk7eUpctDs2NMf57OpJXTp4n
	 ifJ6G8L7HdarF+NU2WWEF52t+GaOyIp51Tw9xLJ4Vh62oOyYY1m3oG5Ep23Sp/HOJyrTV
	 KPJITgfCd/ZuQgKSEq0MM54lFHpIVsOlPeCALDK/3yVVe2Qf3hCmYtWrqAlmcDPRXMWQl
	 M+u7oqKkrJuB0ORqCovK96+ZxECQf8WVHdONz7gYza7dkLUdHOxxRkAEcWEsgfZnD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=McBnQHwE;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8F1606A32D;
	Tue,  8 Dec 2026 13:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=McBnQHwE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796737844; x=1828273844;
  h=date:from:to:cc:subject:message-id;
  bh=Xs5Qqn7nZgPNdHDy34V/mLSL7V+8abBzeebWnLnd0sU=;
  b=McBnQHwEq2TABwSY9XUnymXpb/6UcjDMoOL/vpOCcplNT/M5N8PIo8Gd
   vltw+JFHj/8Nli+fD07p70kSHRSOY8kw7cJ7NvsmLVKO/ls33+78mmAZq
   v9CyW/nfp+Wj9ATaXmSrMieomiGtVPH0jLoR2AXQz8JK9f+kn6TuemM3q
   T0u22kjCEFKcrf1npuK9taUjy2dhjvGEkB26TMI6nyrbBK5JWFBCzZnkt
   jm/qcGALpqjiwL6Xl8OFbEB1s/w02KcayrVAJ+DdQ/IWKuYAkhF6mZddF
   vme5Fk7/WOZkSIcY2gskC/Ef+1sjA0f3HER94Z8K0ZqpKGfgRRMNTVpnn
   g==;
X-CSE-ConnectionGUID: EgwANHnbQMCXaA+Sc1rsZQ==
X-CSE-MsgGUID: jpWq5Z0wRA2Gq86zyNDorw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687129"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5687129"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 05:50:43 -0800
X-CSE-ConnectionGUID: etibTMPWTDKIb43tCD2rmA==
X-CSE-MsgGUID: 9MyHrgoUS1SE9XmYrJVCUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15579715"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 08 Dec 2026 05:50:11 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xava4-000000000Hj-2Ty3;
	Tue, 08 Dec 2026 13:50:08 +0000
Date: Tue, 08 Dec 2026 21:49:19 +0800
From: kernel test robot <lkp@intel.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 11259/16297]
 drivers/gpu/drm/msm/msm_iommu.c:224:2: error: a randomized struct can only be
 initialized with a designated initializer
Message-ID: <20261208214010.50REoroj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

Hi Rob,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   29beb21c21ada7207692b2d69fc58dcd15dab6e9
commit: aa20cf2a2960b170c25152ee00cece5f021efc63 [11259/16297] drm/msm: Extract out map/unmap helpers
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261208/20261208214010.50REoroj-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208214010.50REoroj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208214010.50REoroj-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/msm/msm_iommu.c:224:2: error: a randomized struct can only be initialized with a designated initializer
     224 |         __unmap_pgtable, __map_pgtable, __flush_pgtable
         |         ^
   1 error generated.


vim +224 drivers/gpu/drm/msm/msm_iommu.c

   222	
   223	static const struct map_ops pgtable_ops = {
 > 224		__unmap_pgtable, __map_pgtable, __flush_pgtable
   225	};
   226	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
