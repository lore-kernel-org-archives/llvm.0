Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770178;
	b=Ouyecx5ioHn7qNgX2IhbtkuKL5fBHKAYpItM9eS1XPZVI/ddSBSevlheULJMY7kwY2ow
	 GPsSY91gWUO2HQzg81KMx7tlUBI8EVpwxdDMATc+ojBLYRWDoGeGeLC8EFV0Xw2QU66/i
	 PdzhWB30aPHaiYx4OGfUqXh6tb9fSU/Guy8T0bxdgPe80AQYi+4BouSgLnzZTBa3N0Vu+
	 imSUcyxJ2rFmTEhdBMytl/qFx2zpXuItQ+0GKravQJVddz5jKRxizQD7M8a4cpqHsC9cb
	 aYksb4kcWZAZL1uqYiuy8ZQcUv1Oq6kgi3jXZ7WlsagsbDiVagXfjaMqqciENAxvL0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770178;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l+h656rOql6L6sxhL5HpjP/i+kzCZQlgx+PAjNd9Y5A=;
	b=16Si8WVxu7ZDN+V3QMnSRGlYP8J6kukqqcGLWQrLcly5MUlRq/czRdFaxKCAd9mwFZWk
	 dB4FeEUEydZ9sLuSHkoMp7pRumKlpvbFnaTu6lp4bES4UvMPAwZbWtQ91i/ZX4vQ3q27w
	 +USEFwyzA1ksqUxAg/m+qdGCiFUg1WNxpKa8vfCPy3Qo/nKYEKKgoyG41oAU0XbJRDH4y
	 xUmhk7BI2D9yjMmQ40wStv5pK7pwgjwScLKuCeck8Eh4cQXLWeCP4ag6IXe8kia9PLlfc
	 htdP+kqj8wQa9gVgugksWSKJyfde+tOWue9Dk7Absid1R00DTDBkOmnqNjZ1IkGrjmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5JD65TZ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD28606A32D;
	Tue,  8 Dec 2026 22:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD28606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S5JD65TZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796770177; x=1828306177;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=l+h656rOql6L6sxhL5HpjP/i+kzCZQlgx+PAjNd9Y5A=;
  b=S5JD65TZKg5/QGDPhkPZPhmql2nO8/ijvbLXUXAh40iEK8jzplHWW2so
   GAtUVrNZ1drb0qh/7SfqGcLZ7NQ5wb43HRDsR7Bss4Vb7fwUiuur1VTqO
   tbRpn5YGNDhf/jrMF5DdnIGaclt2uS1CT087RaJf1ekihbNQqYXCtKNVi
   vBUGp8C5uXo+FIg55Vu7sEu4hgSFgclQ2kpvcGgbnFa+GF1fVbHtXL1hj
   Y+jyBE+TKABqUyg9D9Ta9gsoq9R5paEFOYZnA+gkSST/708RGMMmvbpFO
   gSMGhI/vNtykhO7SlOMQxojD1gzRseH9e9C0v01R0P13gssoV8ChsqZri
   w==;
X-CSE-ConnectionGUID: +7zZyw+MTtG/S0lPqjpWnA==
X-CSE-MsgGUID: qLicL2I8SPmBwW17WPRQYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5738171"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5738171"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 14:49:36 -0800
X-CSE-ConnectionGUID: byjmkMdjTZK7uoO4gaD/vA==
X-CSE-MsgGUID: nPxhRkJWQyGI3DQ2N0Bp3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="17081582"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 14:49:35 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb405-000000001Kh-0GP0;
	Tue, 08 Dec 2026 22:49:33 +0000
Date: Wed, 9 Dec 2026 06:49:16 +0800
From: kernel test robot <lkp@intel.com>
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH] btrfs: always bounce direct reads for inodes with data
 checksum
Message-ID: <20261209064419.JNSpWEQ4-lkp@intel.com>
References: <95ab7e00c65fe7ecc21278a359b0173a631d94bb.1796717222.git.wqu@suse.com>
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
In-Reply-To: <95ab7e00c65fe7ecc21278a359b0173a631d94bb.1796717222.git.wqu@suse.com>

Hi Qu,

kernel test robot noticed the following build errors:

[auto build test ERROR on kdave/for-next]
[also build test ERROR on btrfs/for-next linus/master v7.4-rc6 next-20261208]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Qu-Wenruo/btrfs-always-bounce-direct-reads-for-inodes-with-data-checksum/20261208-183708
base:   https://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git for-next
patch link:    https://lore.kernel.org/r/95ab7e00c65fe7ecc21278a359b0173a631d94bb.1796717222.git.wqu%40suse.com
patch subject: [PATCH] btrfs: always bounce direct reads for inodes with data checksum
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261209/20261209064419.JNSpWEQ4-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209064419.JNSpWEQ4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209064419.JNSpWEQ4-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: fs/btrfs/btrfs.ko: symbol 'bio_alloc_bounce_folios' undefined!
>> ERROR: modpost: fs/btrfs/btrfs.ko: symbol 'bio_free_folios' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
