Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082335;
	b=RFbmQJ9gKn3lkOi8I6SMRmuj7MNRCGgcvqH7YL23zb1/nob8jBhQ1Q3kZ4/hNtxTPgTK
	 /eL2TpfFbT9GDL+UkG4jOG0dhmEfGCVvsOA0f10M/0FzzaD9eY60GLY2e//T6d0dnhetC
	 HSDVEYXC68CGyxK78TF1pjxPtK5f+hW/84Fa6hyR2NSHF1YeDWZ3mq17z7PULZxiZqMJQ
	 aQX409+TzlhNMGAY9uhh0tXg+iftxgikryPeqK9xQaxT5JZE6A1gsKWY1yU0KO4sYmR0S
	 vQr0mCR/91msfrPWYHwK/AavmQn3KyrbofOGoTqH2EEuMS0SjqgXuHRNmQUo8qzAQaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082335;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cXiFQoc5ULYDYBtWBo9mqCxrYcFFpjx7T8wGB3dL4JI=;
	b=pk/ulAPvAxHjh1m0XRk6kxutSrrLmbj9ZhLzqmr4DhvI49hX1GzBkNnirHtzV7ctLbye
	 fMZU3xXo/FDtwZJwiqJ78gCUsR9enJjM5k0hXqTfCeFMgu4U55p6/nnpNoygCO0ccRGEo
	 6FDYgtImEinZyoJsLNNUxRmolxpVnPUbU4WLyY/S3ifaUY9XfMtJ1QcL8QE0AUSyjoQhG
	 UdHu5tP1x7aa2c4pjw5y9zfWtJd1afSnu9mmv4koahRTKRwRpfBtk+sj/L5Fj46RqEy/m
	 M0ExryfCi1lIoMuQWHXEzpLmJNIwIgI1CMJ8BPiopqM78IsDrPwF7DGqtvorOxOPzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dPZMTKcU;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6B6606A33E;
	Thu, 24 Dec 2026 03:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6B6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dPZMTKcU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798082335; x=1829618335;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uGCi2QqTOGmP1tDLXKQMBtvdSvuHQ/wGEXv7MoGTy10=;
  b=dPZMTKcUBz5U5m7RoCg4rRMpADQWpEACrBhlyTnVjgQHgPxQDVVr7YjU
   uIzsi5VMN/6UGdr9y8lnPDtD6o73dfFddkX/Mk/vcP8D3bE3/D/1G4h77
   g0OkYuzSee7CbDYKWUsH86vj6h2lLwprM7QxrcUUW5i8TQ98chqdU+u17
   cXji20z19OUn9/T8JyHKQlf3PjP96cZtaDUUbH90b7UJ7BCAd68p/5AWA
   Q11LaV2R1uLPOMUAbCiZRPjBMyN0tpbvk4KCxQR5wZCsryrie/116GvM5
   srK7pqFBq4CEbXqgkt6lF7Z1YNuV2yuDTcYvY1n5+psgUGD5Ds+l8CMqh
   Q==;
X-CSE-ConnectionGUID: cRh3hX+ASfK2tSfJFcVaIA==
X-CSE-MsgGUID: fvSYWiQESgG/WyYxVLSY2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1097914"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1097914"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:18:53 -0800
X-CSE-ConnectionGUID: DbuMLYvxTtiAdOouZPCp2g==
X-CSE-MsgGUID: YfNYdB4FS5GuKVBYW43eRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19588211"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 19:18:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgZLt-000000001f1-0H4N;
	Thu, 24 Dec 2026 03:18:49 +0000
Date: Thu, 24 Dec 2026 04:18:43 +0100
From: kernel test robot <lkp@intel.com>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224041201.Sgwnh38K-lkp@intel.com>
References: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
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
In-Reply-To: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>

Hi Ruofan,

kernel test robot noticed the following build errors:

[auto build test ERROR on xfs-linux/for-next]
[also build test ERROR on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/xfs-dispatch-zoned-write-completions-from-the-ioend/20261224-010207
base:   https://git.kernel.org/pub/scm/fs/xfs/xfs-linux.git for-next
patch link:    https://lore.kernel.org/r/20261223170207.76274-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH] xfs: dispatch zoned write completions from the ioend
config: mips-maltaup_defconfig (https://download.01.org/0day-ci/archive/20261224/20261224041201.Sgwnh38K-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224041201.Sgwnh38K-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224041201.Sgwnh38K-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: xfs_zoned_end_io
   >>> referenced by xfs_ioend.c
   >>>               fs/xfs/xfs_ioend.o:(xfs_end_io) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: xfs_open_zone_put
   >>> referenced by xfs_ioend.c
   >>>               fs/xfs/xfs_ioend.o:(xfs_end_io) in archive vmlinux.a
   >>> referenced by xfs_ioend.c
   >>>               fs/xfs/xfs_ioend.o:(xfs_end_io) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
