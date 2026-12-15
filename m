Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359524;
	b=mBf1+n9lGP1vvDzLF1Y4U7jcixuv23Uwv62V7YGcjvRB9+jZmNc+MercIfJTH4maTXMl
	 nIklVBZEBaUhL5IevNHrT+lXKJ40pFVjL1S9U2osGQxNMbOia9Ki4wa7r2B9W07qypc7C
	 3WL9ka6JdJDF3w1HA11vkv8K0TrIIt2Yd2Tt1yvnMcta8nt05Y6xqBWNUlX2gyOiLUj1U
	 2JtzRWKh/WOjZ22USUkuUIucUXm6DfMrNQhu92KWHCk0IqOGG4Orwa7cyhvOEoF2EcSAh
	 YEUsxwF2iGzS9091FFs8g9XIjQLVHzkx/7Xt74yGlyJjOBDZ3ACgmKL8uLahTTfNHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359524;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xEjM5zJidBzdPFqNpaSYVonTbbeNy+ombaiAVoJedoc=;
	b=YWkm6ZTd1kiVBk8EdtNEoZlXUBtnHg1F4Z/Dv2zYLmdgYJarMAjraq856coj72/K1ojf
	 a8srklEN2l+GYjXamSl0UVJ7R+kV8Emse/husEz86v2vxAtzR/HhGd5Yi88e5BVApTxrB
	 4ANAYgyqL7ug0UTbZTIzNFNmxCSOxwFrkB82KZOA+pUuqpwKf6IbSJQFzF34nc5Dmvs9j
	 IEkynx2eoKa4xiiXWxArpW0jJbhAfNILPFW6oeINwz2yboaWbBdGTf9awNxhwT57ZxYrG
	 uZzAIBstqWQ0gAU7yQ4G9kO9yJGMx1QgSEJqYGkPJxoJl9nh7HUcj6J2wg+iYRUtgbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0j6zwTJ;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD1A606A33C;
	Tue, 15 Dec 2026 18:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD1A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0j6zwTJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797359524; x=1828895524;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xEjM5zJidBzdPFqNpaSYVonTbbeNy+ombaiAVoJedoc=;
  b=G0j6zwTJRc4+myMYZojVseFvxyO2EiN8lRLZTxf7Sd3MlJYBfooYvXO7
   DiZQib35tF/k8Kkbj9sQS1CJJoyMKqX4xsMUmrFdQJXrRcQe9k3QAfe/C
   vz83yMRAIBVRmM4aGwqJC/LHS50hQ+YKFyeO7TzVuUgYXNoHmhxEmEgEc
   ED3tFHf0z6kzj38RfgBoFfpG0JupT+n8NcU5fnM50fJtb7vpwCD+Ik6/d
   OLcZNFA/0c+y5AhUjRBLTkeJ9ExzyT6iNbaXhqQ87KvqiYKjYd/KxsCsV
   5iSdSQFecTgPtLA/T6UjULZK0S43/L3rhVGuSDwWAEeON7FjTRbs0Tvae
   Q==;
X-CSE-ConnectionGUID: T6uTaeBnSzOeEXBuDVspEg==
X-CSE-MsgGUID: 5p6KxymYRhCCGP1FcBgP0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6446535"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6446535"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 10:31:52 -0800
X-CSE-ConnectionGUID: kiDcPgqBTUiiVP7URxHlCA==
X-CSE-MsgGUID: N7H49V4zQxScVRFdVS49iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16986483"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 10:31:49 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdXJS-00000000Jd9-2vmA;
	Tue, 15 Dec 2026 18:31:46 +0000
Date: Wed, 16 Dec 2026 02:30:54 +0800
From: kernel test robot <lkp@intel.com>
To: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>,
	matthew.auld@intel.com, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	christian.koenig@amd.com, alexander.deucher@amd.com,
	Pierre-eric.Pelloux-prayer@amd.com,
	Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Subject: Re: [PATCH v2 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
Message-ID: <20261216022027.kjLvyt1o-lkp@intel.com>
References: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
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
In-Reply-To: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>

Hi Arunpravin,

kernel test robot noticed the following build errors:

[auto build test ERROR on a7adef83e9f82291b13f1fa9b6effbb06c2d925d]

url:    https://github.com/intel-lab-lkp/linux/commits/Arunpravin-Paneer-Selvam/drm-amdgpu-clear-only-the-dirty-ranges-of-partially-clear-blocks/20261214-152933
base:   a7adef83e9f82291b13f1fa9b6effbb06c2d925d
patch link:    https://lore.kernel.org/r/20261214095933.791794-1-Arunpravin.PaneerSelvam%40amd.com
patch subject: [PATCH v2 1/2] gpu/buddy: track the dirty ranges of partially clear blocks
config: arm64-allmodconfig (https://download.01.org/0day-ci/archive/20261216/20261216022027.kjLvyt1o-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216022027.kjLvyt1o-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216022027.kjLvyt1o-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error[E0609]: no field `link` on type `gpu_buddy_block__bindgen_ty_1`
   --> rust/kernel/gpu/buddy.rs:522:34
   |
   522 |                 __bindgen_anon_1.link
   |                                  ^^^^ unknown field
   |
   ::: rust/kernel/interop/list.rs:332:35
   |
   332 |             |p| &raw const (*p).$($field).+;
   |                                   ------ due to this macro variable
   |
   = note: available fields are: `__bindgen_anon_1`, `dirty_extents`
--
>> error[E0609]: no field `link` on type `gpu_buddy_block__bindgen_ty_1`
   --> rust/kernel/interop/list.rs:335:66
   |
   335 |         const OFFSET: usize = ::core::mem::offset_of!($c_type, $($field).+);
   |                                                                  ^^^^^^
   |
   = note: available fields are: `__bindgen_anon_1`, `dirty_extents`

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
