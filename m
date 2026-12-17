Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495126;
	b=zHzuc2UEdlqeykJtNGCADMRY7F8UErRyFmH1ZFar8lXW+Gcmrth71Y14NHIaWFufx++x
	 +QBdwOUmMESx4ug/VMtMURDJ+woIhCuQpVA6fCOoCVsfTYVH18/EMOIMq0f9Am51fKE35
	 0Xxg7wvUwLjRW4MNJWTh5rfyiyAsdHitap/hdMZ872BEK1m1c2doxBEz158rM1UmiEyoc
	 CqUDEwkN1NzVmTWPMOkb1CEOZCM+wJcPftUhnGGeF1goJKqw8uwsiqU7brQWyXOFBv4CF
	 g6cQpMQKyVGuY91WX23zRv0kZ/2fMlE59zHE3YRGVtm4IbwxC/DbO6fmuRpGY85rYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495126;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QsBlwbrofB6I+IBMtuqmPekSi1RWvVU1/RgbbLsZ2qA=;
	b=t4kKlmZCtj5SyOJ2lBKo+dd78ZEuZgsuak2/JstccXtRdE9edpeObu2BoH+6wuovZCST
	 z1fHBd3rlOJPUdDCjzrgD+3fiB0d+c8L9sKW9Yfqh2XodSaXj4OSb3FcCXbXc1UjcIETi
	 kaM5EobrRR+QFdgiwLyUjd6nGNwHZdoJmZ8n2rfidiLD6BuqYxAGJp9Nm//j1EgkKUwng
	 39Cx/7qTqSr/8MBk0Uw6wAGK8Ri7veVUV3pU2QWhWIFvGf7Pgpz4eLVs/UIh7AXRBe32u
	 MF6LE5T1sziDKRTWyFtsdyq/Kh3UeK38hGm0BDQN2zR9adBIGRzyCz9lSufD9P+cUiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdtIj7GJ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AC9606A329;
	Thu, 17 Dec 2026 08:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AC9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdtIj7GJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797495125; x=1829031125;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QsBlwbrofB6I+IBMtuqmPekSi1RWvVU1/RgbbLsZ2qA=;
  b=FdtIj7GJPfnCRrkpDHHYerldHe6Fz87dh9Z7w1l72vnN1JDVhNXHMWRn
   uG9LqwH/B1VIqp7Mgf2bW9rG1EquCFpWZOeWKzap9RCWlMvMZxLfgOI53
   zZT5ZS/1Hs2pzuLgat4U7Zp+eoCI1T9C+lmhDjjdVS07bLXJ+uSz01w58
   YJD/vSaIHirY9ZIkK9mAkkzqAN0oJB30Nxji7Vb7rODN9GbXLHd++NPt6
   VHHj6vbawoiZ9fwKdal31SHHxc6gVVGdtxb1XiPt+bbX00OrXahxrMXqI
   IlFAhVeATEtc+AqxGIQ42kz/Swebp8o5IDRp84EwzekgVftgAVc679f8p
   w==;
X-CSE-ConnectionGUID: k4by9O3uQ76549/1uV8pQw==
X-CSE-MsgGUID: lUBZgOdCSXS/fdz3H/iWLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6611926"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6611926"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 00:12:04 -0800
X-CSE-ConnectionGUID: M91Ymrt3QQS9wvBpGjjDpA==
X-CSE-MsgGUID: ctDC0k/RQ1aAZOWoZQwnOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17465232"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 17 Dec 2026 00:12:01 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe6ak-00000000Mdj-0Cz9;
	Thu, 17 Dec 2026 08:11:58 +0000
Date: Thu, 17 Dec 2026 16:11:15 +0800
From: kernel test robot <lkp@intel.com>
To: Justin Yeh <justin.yeh@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-media@vger.kernel.org,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Justin Yeh <justin.yeh@mediatek.com>
Subject: Re: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
Message-ID: <20261217160342.fHelcXqz-lkp@intel.com>
References: <20261216103924.1202381-3-justin.yeh@mediatek.com>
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
In-Reply-To: <20261216103924.1202381-3-justin.yeh@mediatek.com>

Hi Justin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0]

url:    https://github.com/intel-lab-lkp/linux/commits/Justin-Yeh/dt-bindings-media-mediatek-Add-MT8188-AIE/20261216-183904
base:   25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
patch link:    https://lore.kernel.org/r/20261216103924.1202381-3-justin.yeh%40mediatek.com
patch subject: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face detection driver
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261217/20261217160342.fHelcXqz-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217160342.fHelcXqz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217160342.fHelcXqz-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2323:40: warning: shift count >= width of type [-Wshift-count-overflow]
    2323 |                 writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
         |                                                      ^  ~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2325:35: warning: shift count >= width of type [-Wshift-count-overflow]
    2325 |                 writel((u32)(fd->reg_cfg.rs_adr >> 32),
         |                                                 ^  ~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2327:35: warning: shift count >= width of type [-Wshift-count-overflow]
    2327 |                 writel((u32)(fd->reg_cfg.fd_adr >> 32),
         |                                                 ^  ~~
   3 warnings generated.


vim +2323 drivers/media/platform/mediatek/aie/mtk_aie_drv.c

  2296	
  2297	/*
  2298	 * Start the FD or the attribute engine. Both modes program the same set of
  2299	 * registers; attribute mode is selected by passing nr_pyramid == 0.
  2300	 */
  2301	static void aie_execute_face_attr(struct mtk_aie_dev *fd, u32 nr_pyramid)
  2302	{
  2303		u32 loop_num, loop_reg_val;
  2304	
  2305		writel(0x0, fd->fd_base + AIE_START_REG);
  2306		if (nr_pyramid) {
  2307			writel(0x00000111, fd->fd_base + AIE_ENABLE_REG);
  2308			loop_num = FD_LOOP_NUM / 3 * nr_pyramid;
  2309			loop_reg_val = (loop_num << 8) | (nr_pyramid - 1);
  2310			writel(loop_reg_val, fd->fd_base + AIE_LOOP_REG);
  2311		} else {
  2312			writel(0x00000101, fd->fd_base + AIE_ENABLE_REG);
  2313			writel(0x00001A00, fd->fd_base + AIE_LOOP_REG);
  2314		}
  2315		writel(0x1, fd->fd_base + AIE_INT_EN_REG);
  2316		writel((u32)fd->reg_cfg.rs_adr, fd->fd_base + AIE_RS_CON_BASE_ADR_REG);
  2317		writel((u32)fd->reg_cfg.fd_adr, fd->fd_base + AIE_FD_CON_BASE_ADR_REG);
  2318		writel((u32)fd->reg_cfg.yuv2rgb_adr,
  2319		       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_REG);
  2320	
  2321		if (fd->variant->hw_version == 31) {
  2322			/* The base address registers only hold the low 32 bits. */
> 2323			writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
  2324			       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_MSB);
  2325			writel((u32)(fd->reg_cfg.rs_adr >> 32),
  2326			       fd->fd_base + AIE_RS_CON_BASE_ADR_MSB);
  2327			writel((u32)(fd->reg_cfg.fd_adr >> 32),
  2328			       fd->fd_base + AIE_FD_CON_BASE_ADR_MSB);
  2329		}
  2330	
  2331		writel(0x1, fd->fd_base + AIE_START_REG);
  2332	}
  2333	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
