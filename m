Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798776577;
	b=cSVX6iHz9+THmKJfZj+NfQMEJBYZ0EZuMcQkxGc8qJsH8BEhzAd7SGNsaxUU+gr5PC91
	 20XC48E/mVrcBed/RNXSuERG36mBvg4rA9We48ihm5H8Z1fmlWgDpvyz68ft8YzkoAorj
	 +xZV1cM7lbfqzeEvDiuk6cN9fdWS9noozgxmrc1aZk4/8x1fb6Qrvk738kQog7IeljYHd
	 tWhe8AalMqGAtMCbuMlYsvFaSZFir+FSavVSnBHHQPo/JFjeUlSnTDv8rES7BRL6BgYN3
	 B2ptCiDBKaydZac+Ec6Oc4B9uAc7PNw1zfXpfrrdi1wS647rlV2x+R19V9DQIL2ajmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LdP3N8VAx0L4kHLRvIhQAb+hl+rIXtgTK8dMosWzzUk=;
	b=jqcvD8f+DyXb+jQN9t2l5yWtcH6P2FZzBOvrJcvL0aCXE0LpNW1Tfjv56AxxMD36Tpnb
	 OOPECE9/Z1zjkpS0zL0RgBAwDtKnNFqFmZG+Sw1lPVvSd1PTNN/eyhqqF+978F2XXYbxv
	 TQNG5nGfZkZCSlasLn009KHJm/49aX9C2A+9jr7V30M1nN+nnxiWq4CAm0kYRi0IG0O18
	 F+2hSnSBAfv5v8K5LNuRn/YgwvhkBpicDrOz72JCqbx7KZB8EH23W1PfU1pPi4A/T8boA
	 xMo3Z+cEArbmwSSVixn3tJwnzXsYp8Ul0jaIyB95ixK+bt7ql9EJI1bWBkGF2BJ8bFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="D4FOvT4/";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB72606A683;
	Fri,  1 Jan 2027 04:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB72606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4FOvT4/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798776576; x=1830312576;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LdP3N8VAx0L4kHLRvIhQAb+hl+rIXtgTK8dMosWzzUk=;
  b=D4FOvT4/xQI2Ha6M23A2mYF0DI/mabv7/dBpOcGVEYsfVRdp8bixjliC
   AqjgMrNnHHlWZuZ/kAwHwhUvmXv1DvCZAZ9VmxPMp0Nmx2Tlv8esIhhOH
   m16M5uckmocpMxT3SFEDH2+FPyhNBMvqIhMTDnuRCAlHvhscwrofS+dLQ
   7x+F4BpT0EOwzqUkNy5mSxwvpSBLc7FeTqNFy5AL8hEum4vyqsWBtn5Bn
   0qQtbGz0PD4xpRcpzKWH0N09fwMRNY+1o7G9e4oZ4LXClu2REqhoGl9p0
   bZobYXB7wR/n7e/CgHEbLwqCOU3JfaXz/DSvCigtO4acaZaNxNuZbu5sf
   Q==;
X-CSE-ConnectionGUID: c3bEyGQdRFy/cha7M2n7IA==
X-CSE-MsgGUID: u+A4r0xORiaNCAs3oaJ2gw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7597063"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7597063"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 20:09:36 -0800
X-CSE-ConnectionGUID: p+C0UuNpSwG95M47yvCaSw==
X-CSE-MsgGUID: tKYJ4e2PRmiWGtcwhwEJ0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17794033"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 20:09:34 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjTxL-000000000nX-3QXe;
	Fri, 01 Jan 2027 04:09:31 +0000
Date: Fri, 1 Jan 2027 05:08:51 +0100
From: kernel test robot <lkp@intel.com>
To: Jacob Robertson <jdrober98@gmail.com>, dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: int3472: Add board data for Panasonic
 CF-33 Mk1
Message-ID: <20270101050426.1vjjv7uB-lkp@intel.com>
References: <20261231172441.3932-1-jdrober98@gmail.com>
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
In-Reply-To: <20261231172441.3932-1-jdrober98@gmail.com>

Hi Jacob,

kernel test robot noticed the following build warnings:

[auto build test WARNING on sailus-media-tree/master]
[also build test WARNING on linus/master v7.4 next-20261229]
[cannot apply to sailus-media-tree/streams]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jacob-Robertson/platform-x86-int3472-Add-board-data-for-Panasonic-CF-33-Mk1/20261231-112441
base:   git://linuxtv.org/sailus/media_tree.git master
patch link:    https://lore.kernel.org/r/20261231172441.3932-1-jdrober98%40gmail.com
patch subject: [PATCH] platform/x86: int3472: Add board data for Panasonic CF-33 Mk1
config: x86_64-rhel-10.3-rust (https://download.01.org/0day-ci/archive/20270101/20270101050426.1vjjv7uB-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101050426.1vjjv7uB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101050426.1vjjv7uB-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/platform/x86/intel/int3472/tps68470_board_data.c:419:41: warning: unused variable 'panasonic_cf33_1_tps68470_vio_reg_init_data' [-Wunused-const-variable]
     419 | static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
         |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +/panasonic_cf33_1_tps68470_vio_reg_init_data +419 drivers/platform/x86/intel/int3472/tps68470_board_data.c

   418	
 > 419	static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
   420		.constraints = {
   421			.min_uV = 1800600,
   422			.max_uV = 1800600,
   423			.apply_uV = true,
   424			.always_on = true,
   425		},
   426	};
   427	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
