Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353198;
	b=cTRaP6TlxB3QjKAF+yJZBZ0rZrzQ3LQCBlmojHU4YZangdyndc/Tbrdp1MxmvGVmDq5z
	 cka9815aoSNmx2xQFEqhT0z/hQbC6B8cwrez20PjkOAIp3AQaxJZunteI5rTCxAj6zxx9
	 57ea1cwGrDDUCU4hpDb2kQkq8V49bERsuw/nYkCMOmHHlx5FHiua0tI2kO54Kv0tqGgK/
	 Pti6c7TNf8UR8KmllrNRucAaJUgVm7zVDFj2nZwNi405zCl21O0x8DY2nrtrZFIJRr6Jj
	 AnNh8mH40fRk178IFVhlkmy3eJJ1LUptNsRpMfmNPl6HDbXcsmQhCwkw/y3FCu7h6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353198;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=520tdI13P4ZOFD3NaG3icPqZDxLYr8V6YpCQXlsBSdE=;
	b=y538SqOHkgujOCh/rme4/1EUe+vztK8gP0u+8Kmm8J6ccKrJVDUpEilZGoXDmKub/BrC
	 qkl7jgGRbot7Pv4O4dpOfHue15GF9JVGAmNQU4RmgdoARVZ63X77nq+ISrQZzUsdU/ahk
	 o0FZj4SZTyBGa8a9Te7Xfxtckl1WtJe1JW6DQ1Zch5bxrpW6TlKTyjhpxYOk4fTxmC+MH
	 Lgy+wGHbf8eyblXZjNJt0CtLn72FUjOp6boIlpnYGY3gVcA2sMqix587eFjj12UcXAESz
	 WUR9Gst/2v83RTfSnJq5VtPnXZ6sAkwkZOCEAd0QjGaw/9Wo+9hCuGFN6TWuBtn+FrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+JPwX1I;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89A8606A32D;
	Fri,  4 Dec 2026 02:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+JPwX1I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796353198; x=1827889198;
  h=date:from:to:cc:subject:message-id;
  bh=520tdI13P4ZOFD3NaG3icPqZDxLYr8V6YpCQXlsBSdE=;
  b=j+JPwX1IJhXPVe4sO6qIgyFsu223GuxFHl+OpSiH8L0CA79Fz4bDxEUl
   PHjvg/a/TXSKP8s+93CSD6+Y07ne7xKZxMfDeQhAWtuO1nbitsPMk5fK5
   T5OwoQdMwx6y76XeCDxudeO9l4YkrqRcyXVlnn7OmvU1hxIBtSC/GA4HP
   OZaU8q/kN/Z/KlYazZWrd/CklE4xYzpg02mGNsYFF2KwJfmrWc6U8RXFw
   xtHBUn//zUAbzjq9VH4SlsPPPWYgIY2IWBI6ZDHQUAtEnqkYzowKMlLjM
   sHv+2Wy69Qp8iPFZl0S3IgUxbZCUtXO870B2fX1m4ZBNUrMZUtjJGsiL4
   g==;
X-CSE-ConnectionGUID: yM5yUtjsQ2qmiq7cfUnRsA==
X-CSE-MsgGUID: HtqdpA1bQ2uTWICHe4Sn+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5211024"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5211024"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:59:57 -0800
X-CSE-ConnectionGUID: Rjw0FjGCTRyWgTzP8CEGAQ==
X-CSE-MsgGUID: OGN3wY8IRfeDuF1oiMmsjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14534973"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 18:59:56 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJWb-00000001irR-0xGD;
	Fri, 04 Dec 2026 02:59:53 +0000
Date: Fri, 04 Dec 2026 10:59:51 +0800
From: kernel test robot <lkp@intel.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 11025/14229]
 drivers/gpu/drm/msm/msm_iommu.c:738:20: error: incomplete definition of type
 'const struct iommu_domain_ops'
Message-ID: <20261204105341.R4vUoLyg-lkp@intel.com>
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
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 1600c10eeda01241ffc4d385639d573e0fafa27c [11025/14229] drm/msm: Convert iommu map/unmap to helpers
config: arm-imx_v6_v7_defconfig (https://download.01.org/0day-ci/archive/20261204/20261204105341.R4vUoLyg-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204105341.R4vUoLyg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204105341.R4vUoLyg-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/msm/msm_iommu.c:738:20: error: incomplete definition of type 'const struct iommu_domain_ops'
     738 |         return domain->ops->unmap_pages(domain, iova, pgsize, pgcount, NULL);
         |                ~~~~~~~~~~~^
   include/linux/iommu.h:40:8: note: forward declaration of 'struct iommu_domain_ops'
      40 | struct iommu_domain_ops;
         |        ^
   drivers/gpu/drm/msm/msm_iommu.c:746:20: error: incomplete definition of type 'const struct iommu_domain_ops'
     746 |         return domain->ops->map_pages(domain, iova, paddr, pgsize, pgcount,
         |                ~~~~~~~~~~~^
   include/linux/iommu.h:40:8: note: forward declaration of 'struct iommu_domain_ops'
      40 | struct iommu_domain_ops;
         |        ^
   2 errors generated.

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for QCOM_SCM
   Depends on [n]: ARCH_QCOM [=n] || COMPILE_TEST [=n]
   Selected by [y]:
   - DRM_MSM [=y] && HAS_IOMEM [=y] && DRM [=y] && (ARCH_QCOM [=n] || SOC_IMX5 [=y] || COMPILE_TEST [=n]) && COMMON_CLK [=y] && IOMMU_SUPPORT [=y] && OF [=y] && (QCOM_AOSS_QMP [=n] || QCOM_AOSS_QMP [=n]=n [=n]) && (QCOM_OCMEM [=n] || QCOM_OCMEM [=n]=n [=n]) && (QCOM_LLCC [=n] || QCOM_LLCC [=n]=n [=n]) && (QCOM_COMMAND_DB [=n] || QCOM_COMMAND_DB [=n]=n [=n]) && (QCOM_SMEM [=n] || QCOM_SMEM [=n]=n [=n]) && PM [=y]


vim +738 drivers/gpu/drm/msm/msm_iommu.c

   733	
   734	static size_t
   735	__unmap_iommu(void *arg, u64 iova, size_t pgsize, size_t pgcount)
   736	{
   737		struct iommu_domain *domain = arg;
 > 738		return domain->ops->unmap_pages(domain, iova, pgsize, pgcount, NULL);
   739	}
   740	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
