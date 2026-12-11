Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966439;
	b=cI/+ObodcUEGtCol7IksXjrGqOD2j5D/HPsuGY5ek1ytBENKc/mMf+xvYowNvYGcRTAb
	 PQQunmeOWqPff7aCUb78RdXjPQ1jzyNrnPPLVp84xg18JGrmgxzrhIx6QR+QAOI0pCMiX
	 0BwOLynEWs7cs4aI2rlSTSmaRC3UoE+AQlK0NYQ8MWoHfjqJjTgmaZjnfYkEzle3vqX0g
	 4XMyDPYMpUDLsrve09NyZjlYSrc56akQAeT+ZKzrcniEnvXTnvzZAOt6n8jGQazeL59qo
	 nlWXzwiCYuj4ntic5+zPTeybj+1vCJ7WTbmSCj8ZjacKvifF/EPohP6VKF8XbTQUA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966439;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8QNecDPv5IP5IJtZC8samA2dMqLLx+1gHlNKN1+adyM=;
	b=zNxbq4IMZm53903gX4sKNW4Od0jS90b1j3s+j2C3KnHXrVJsidOBUgd+fHlJ1aH7ifTr
	 3VaaLNBQZtK+8dEo0+PEW1linbKQpvzjzCaOS3LS4uQSnjgatzZXWR8SisX9E4pXuzdpz
	 +Oppm23t44bTITMf/88fO90tg4sO+SUT9tvJ7onGaIImEsQ8QW75nkPusOvx8wNIyekgD
	 FCFSGd4RSSmUx0K1DCsIiBMs+MBiLCU7OxVGd7qc5weuBnz6Onz8w3/UUvPtfW6yGD9QT
	 +8hSKOdTy8xp/FOJCOFGLfxy/mT2PpPCmakdGmmEfwdeIRE1V7oF/Rs/bBQ7VGHhyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bH2XSZxG;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E09D606A327;
	Fri, 11 Dec 2026 05:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E09D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bH2XSZxG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796966438; x=1828502438;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8QNecDPv5IP5IJtZC8samA2dMqLLx+1gHlNKN1+adyM=;
  b=bH2XSZxGP5KXlK7ey2GBKs+7W3xrfxtKblwRYhGGqozce3cpu5OPmnrQ
   EktXQW1wu52RCw1J7la97ZEwQOMp9vmkVkAQOQ/WoYgRMwD673tuzzQTV
   RZmch9JHPy99XU2hXMXs1xKqPAa2hwMsq3wr3a691mczWTD9zSU62+M8H
   xRKotc/9k203YixsuHLkhtadiK2C6LptE4LBfE1gY+yucaizrEW4C917Q
   XlpB/QIxRW0HSxcaJVEmwbQoHmJ47263IyOvKZ9wp+tD3aTJQtpwnDcb5
   lfvxVnq/uXQmcIgG8/VJNAo+4sKRJ2PZVyUK5e4mi0Rp/tLdELHRsxqUo
   w==;
X-CSE-ConnectionGUID: R8L7+RJuSQucgGIY7nTnpQ==
X-CSE-MsgGUID: FabtddsQT4yJmQTiTi5PpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988794"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988794"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:20:37 -0800
X-CSE-ConnectionGUID: 4rXvfWPvQqazJEys6UQStA==
X-CSE-MsgGUID: jtOKNEXlTtqucqyc6p0x5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15681709"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 10 Dec 2026 21:20:34 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbt3X-000000008Sp-0RVJ;
	Fri, 11 Dec 2026 05:20:31 +0000
Date: Fri, 11 Dec 2026 13:20:00 +0800
From: kernel test robot <lkp@intel.com>
To: Justin Yeh <justin.yeh@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-media@vger.kernel.org, Fish Wu <fish.wu@mediatek.com>,
	Bo Kong <bo.kong@mediatek.com>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Justin Yeh <justin.yeh@mediatek.com>
Subject: Re: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial
 landmark support
Message-ID: <20261211130640.cAJIuUdS-lkp@intel.com>
References: <20261209130227.1089985-5-justin.yeh@mediatek.com>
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
In-Reply-To: <20261209130227.1089985-5-justin.yeh@mediatek.com>

Hi Justin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Justin-Yeh/dt-bindings-media-mediatek-Add-MT8188-AIE/20261209-210203
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209130227.1089985-5-justin.yeh%40mediatek.com
patch subject: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial landmark support
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261211/20261211130640.cAJIuUdS-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 1058f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211130640.cAJIuUdS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211130640.cAJIuUdS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/mediatek/aie/mtk_aie_drv.c:3548:6: warning: stack frame size (1688) exceeds limit (1280) in 'aie_get_fld_result' [-Wframe-larger-than]
    3548 | void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
         |      ^
   1 warning generated.


vim +/aie_get_fld_result +3548 drivers/media/platform/mediatek/aie/mtk_aie_drv.c

  3547	
> 3548	void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
