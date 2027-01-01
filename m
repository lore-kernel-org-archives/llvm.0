Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836779;
	b=DnTF+EBSP3+HU7Ug+aWkCg1Tt55qwG29cEN6Kk6WwRHmoI9fbj+o27UleV++xVnhiU2F
	 F54szy0yidhyH1PIjrFF2FWYyC/tIhVNz63srYGcvW3RA7oUTqmqDVyHw9BXrZCf+JQoS
	 p/dxjoXW1u1gE3nl9mPJ2u3kxuUpHkI99afXusqc2gZeOjz+jg3Q+eA72n4Xirf88ijQX
	 eHLuqsNijweBF6k6uCqdBsjkc0YwASXw/EU8NzNGEENA0BzW6PXfXUstEfyeJKGgW3ytK
	 Ca4FoZ8X/A2Bz8mMtbd6c6PU4/uq57q5bxrVOz5AQD90u6hUrwqhh0ZHD3H3M2wpmAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UUBQwq/SfSy9thagoPlPNZkwoU/zbQowI11OaxPITe8=;
	b=tBuL1FaRbY7w/uuT5XnxxdI7WPCV019rU5kcaSj/6B51mhvjQUaoZvAlBKWT5pJAO6At
	 36qynwb6K0YeP7uMfIwx/7vAbJGsoL9lUDQpEgEhVceqa4PRlNynzGNatjkpkZmtHA8W5
	 HuFTA2JRqmwwi7Pt2/pDqj05AYwdTWgbHNb2O0B9cqoNIHqzA/NdYakGJqu62n8HnDz77
	 ldxa9w0MPwnqPcpWBdQiPO1zAz9+k6aB+S0JeUSjXTOT8u5PHQAaLIHXZgfxi8gviU3tY
	 JlpyLrup+YNBcFkh8us8duNQEyXdjR5M4HrkuJdveOkDkEvsaY0hmpcdYjWBO9R3ouA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OA0OuBGP;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22238606A683;
	Fri,  1 Jan 2027 20:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22238606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OA0OuBGP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798836778; x=1830372778;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UUBQwq/SfSy9thagoPlPNZkwoU/zbQowI11OaxPITe8=;
  b=OA0OuBGPukyo9gZVYWzrNNt4Gqe+mNQyz1kZ/3DeWQWNm4J6acHq+ZGU
   bmxoLUyppZ6h0o5SFGKeS3MYtSIMs3BsUtZobMovBjskL9igWkjdlOWC6
   cXKiW55YazlvlVxJCDgCUE6IW+B0Vq4x2kd2dIwJRLFW6xrmhsIIsfVnQ
   NTAfWtx8i40klDIJxAswmiim61Yvl+Tu5/5tRVW3yVLISAtLVi6MeaxoC
   NRfS/315lN5USf07vomPYDaBV2o2uWPHODCwnrCZAZS9mmB/jbzoTqlfW
   UrNB6a2YMAjY5xBsbiOEGUi0DGUTXCI5RyWmcuXXnRest0nSzbv4wWaU+
   g==;
X-CSE-ConnectionGUID: 3DhdG2OXTLu6Ct/9hEClUA==
X-CSE-MsgGUID: Ft1O56qMTcq2Fvib+rAeug==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7689252"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7689252"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 12:52:57 -0800
X-CSE-ConnectionGUID: RjjznBDYThaVP/kTR4dTlQ==
X-CSE-MsgGUID: OJcaCJOsQMyidXoSbIs2BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21168331"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 01 Jan 2027 12:52:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjjcJ-00000000123-1D7X;
	Fri, 01 Jan 2027 20:52:51 +0000
Date: Fri, 1 Jan 2027 21:52:20 +0100
From: kernel test robot <lkp@intel.com>
To: Conley Lee <conleylee@foxmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org,
	Corentin Labbe <clabbe.montjoie@gmail.com>
Subject: Re: [PATCH] net: sun4i-emac: add TX DMA support
Message-ID: <20270101214943.MHWZLF5I-lkp@intel.com>
References: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>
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
In-Reply-To: <tencent_32965FD37C812A1B82C7C4BB70816129C706@qq.com>

Hi Conley,

kernel test robot noticed the following build warnings:

[auto build test WARNING on sunxi/sunxi/for-next]
[also build test WARNING on v7.4]
[cannot apply to net-next/main net/main linus/master next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Conley-Lee/net-sun4i-emac-add-TX-DMA-support/20261229-183207
base:   https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git sunxi/for-next
patch link:    https://lore.kernel.org/r/tencent_32965FD37C812A1B82C7C4BB70816129C706%40qq.com
patch subject: [PATCH] net: sun4i-emac: add TX DMA support
config: arm-defconfig (https://download.01.org/0day-ci/archive/20270101/20270101214943.MHWZLF5I-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101214943.MHWZLF5I-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101214943.MHWZLF5I-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/ethernet/allwinner/sun4i-emac.c:1240:26: warning: unused variable 'db' [-Wunused-variable]
    1240 |         struct emac_board_info *db = netdev_priv(ndev);
         |                                 ^~
   1 warning generated.


vim +/db +1240 drivers/net/ethernet/allwinner/sun4i-emac.c

492205050d77bc Stefan Roese 2013-05-30  1236  
492205050d77bc Stefan Roese 2013-05-30  1237  static int emac_resume(struct platform_device *dev)
492205050d77bc Stefan Roese 2013-05-30  1238  {
492205050d77bc Stefan Roese 2013-05-30  1239  	struct net_device *ndev = platform_get_drvdata(dev);
492205050d77bc Stefan Roese 2013-05-30 @1240  	struct emac_board_info *db = netdev_priv(ndev);
492205050d77bc Stefan Roese 2013-05-30  1241  
492205050d77bc Stefan Roese 2013-05-30  1242  	emac_init_device(ndev);
492205050d77bc Stefan Roese 2013-05-30  1243  	netif_device_attach(ndev);
492205050d77bc Stefan Roese 2013-05-30  1244  
492205050d77bc Stefan Roese 2013-05-30  1245  	return 0;
492205050d77bc Stefan Roese 2013-05-30  1246  }
492205050d77bc Stefan Roese 2013-05-30  1247  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
