Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288912;
	b=vie+ygbUfX9HzWPOtWbkotG85DgqxUkgxLjCLxS8BxNt5W2uOOS9r6P8NY1IAD9wrbjn
	 SiIMRw3vNGFcUeTWUC4UNTWaHaOQPY8yKs0x9yyH6DpSM9SHcu/TK0f5bkopyw0IRzGoz
	 C0dSVpkzOeV21K4TtUkjQoS7vLdRNm3fwdh+09LCdkFpT+31JeA8jNQ3vmb1MM7Qo95Oa
	 6Zm7PG8ffyWwpujKn4isSYKHtH2zi4B1a8JwA3RSq4ElvGFjxgjYNWQGh8bM0y+d/iWiu
	 WaDH0kQHBZbAzWN9rng9HjxXi4VXTFas654czGkfNqrKnHMy9puOEg/p/sOSNUs63/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288912;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2JV37ljody40dnjWPpbTyBTAiUspN3TqEj+rlMYcbU8=;
	b=LMFMHJhJJscAVyzCAEdVf8bs+4LLukB5kyvMGOITDtAGf3j3Jwms6T6Q8AIyva4wm8vm
	 jetXmj+2gXyHrLi+jancYeHVnV8KePZfw/eniybBFK4M8Lbb5re9c2j3L8TnJI6q8PHgt
	 r6RneFUFYokpZTBeWcrbbzz9GQW5FbIuuxLgRFHlNUONCiHEiyFzU2bCFJujvE+6wcrQC
	 Ii+aHXgXSGzIkgU+wywtpb9dOYbn8J0uhxFM4Z38pAXYoDmQBv2mwwnKnDN+FA9NIIk0E
	 d6Z0shOddBYtqyaDSE+m1dGLLL+LWHZGDYBP89Y3I+mZNGeT16ZoFXpwKwnqtG2J7hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaSvrmEF;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D73606A326;
	Mon, 14 Dec 2026 22:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D73606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaSvrmEF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797288912; x=1828824912;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nNPkN20I6KhdfmrOqbhd1ZaSe40YMCSCWvJRLOvJ7z8=;
  b=UaSvrmEFZY/AJm5Wx2dLMXQNGLybYG8aPm+Ae3wfzJw1VuHuXxyOBwza
   5VPIt1cKIRGm8Bk2Ky7Q+laDk1Ky+dCRyDI6nGxnDYopyYD1qpHZzFXDn
   YV9XpCMr4baWGaLh3Qc6ZSAhms5CDnWNCTg3EHJhjtFBRzQF+iWDzA1gr
   F+GcA0xn1d7+hvSDVOBM/OegbIcHxRZRcSzj7ti0tL9GpeN7BppO0Dvit
   /vxnlF39ZgvtRBhxMRkHzsmwjIr0aIdLfP6iI7Dm/5Mn9my+FmVGBvyor
   uuKstMX3bbDcl5pl28//9s8ug0sjMm02zXLO8Q9DidniZB9ADM4IpgcfC
   g==;
X-CSE-ConnectionGUID: MdwwAyNVTealaREzChw2tA==
X-CSE-MsgGUID: mAojpkvoRK2/yMMhFygrvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1093354"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="1093354"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 14:55:11 -0800
X-CSE-ConnectionGUID: 0qT+6e6iRh2seTUc1BQ71g==
X-CSE-MsgGUID: iYSSksGVS5i5cYBB5Mskiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16590604"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 14:55:07 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdEwh-00000000Hsf-3Qxb;
	Mon, 14 Dec 2026 22:55:03 +0000
Date: Tue, 15 Dec 2026 06:54:13 +0800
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
Subject: Re: [PATCH v7 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
Message-ID: <20261215064327.1iuX85gV-lkp@intel.com>
References: <20261209130227.1089985-3-justin.yeh@mediatek.com>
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
In-Reply-To: <20261209130227.1089985-3-justin.yeh@mediatek.com>

Hi Justin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Justin-Yeh/dt-bindings-media-mediatek-Add-MT8188-AIE/20261209-210203
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209130227.1089985-3-justin.yeh%40mediatek.com
patch subject: [PATCH v7 2/5] media: platform: mediatek: Add MT8188 AIE face detection driver
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215064327.1iuX85gV-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 1058f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215064327.1iuX85gV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215064327.1iuX85gV-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1256:23: warning: variable 'aie_debugfs_dump' set but not used [-Wunused-but-set-global]
    1256 | static struct dentry *aie_debugfs_dump, *aie_debugfs_trigger,
         |                       ^
>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1256:42: warning: variable 'aie_debugfs_trigger' set but not used [-Wunused-but-set-global]
    1256 | static struct dentry *aie_debugfs_dump, *aie_debugfs_trigger,
         |                                          ^
>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1257:3: warning: variable 'aie_debugfs_srcdata' set but not used [-Wunused-but-set-global]
    1257 |         *aie_debugfs_srcdata, *aie_debugfs_dstdata, *aie_debugfs_root;
         |          ^
>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1257:25: warning: variable 'aie_debugfs_dstdata' set but not used [-Wunused-but-set-global]
    1257 |         *aie_debugfs_srcdata, *aie_debugfs_dstdata, *aie_debugfs_root;
         |                                ^
   4 warnings generated.


vim +/aie_debugfs_dump +1256 drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c

  1255	
> 1256	static struct dentry *aie_debugfs_dump, *aie_debugfs_trigger,
> 1257		*aie_debugfs_srcdata, *aie_debugfs_dstdata, *aie_debugfs_root;
  1258	#endif
  1259	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
