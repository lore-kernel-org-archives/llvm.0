Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000746;
	b=3ULXvnSEt6MyAegFqM+s1UgbEySOG7+n9+DW/aKDnZ8NvEwP/VI3DecVragiOcCh9gpn
	 T6T+J1P33WfgAjNSysizLvsgFllEmXcFY5pmF7e1vWOKUcral9Qk4tRZt6uBz6Wo4K9/o
	 t6SlwTlxsj2oYpSmIOeRzYxTrP07tJ5Nj0mDoUc0x50QIEDEftZ2LyssgtsEg4lziuFI+
	 pgIlsRzn/KPw4YmlHhCclE0nTinOwpcxcjS/m1ScQcgox2Uv297YZmvHRgJkDrNSPfMIA
	 Px/k3XeUH4C8grgkyzx2Igng3PcA/FGdLKehXrp/nxrxmAT3p7SN5phYP0joJCO+uHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000746;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LXppZzmpwISW+1jNx+fJ6zNUUg3qWrmRgaX8H+Jp0HM=;
	b=EHZ9TUeK4dn4DdBHw634X5MxusDHm5DEDkhQmGS84eFaRMC7xH1Yx6x7iRI2kDeT+UL6
	 GiBZVZtwXAXApJH2KwQWJoDq31Rzd9CAQKHFKfjb7ePmOH76W7i+NEeK26eLbfx+Ttozp
	 DwVO5JlKC6KC6K3nk0mSolvWwk/q5hglHyGTMUjC4F/uzC3E/M8oSOu5kZSQLK15Eb1o2
	 9pH8Ej7LE+r6LpcaYaKIkJv7ePOk097++8MW6/V+/ZffZvNDO2n1MVUlYnYPVJYVjFJf1
	 TtERi9w1ZF9gB+bROCxfy5/+NhVIAV3zuwoDNWhYdSYUjgDGFWVF+C7QSdC/sfFpLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dCXR71hn;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A746606A31C;
	Mon, 30 Nov 2026 01:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A746606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dCXR71hn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796000745; x=1827536745;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=riUZFWjxImRt9DWRtjHHAazZM8MdYtQO+cBp8ufV1OI=;
  b=dCXR71hnbeZJj3WRilelFKUIVQK4FdBx4BsJDqqGqj/7J1QNh0wP+kz3
   bSQRx2/wKEbAePdQmRX3oLHCu2R4i5PhSUBdagwXnrCwwiY8hiEXiOrFY
   2Uk/68EAwZd3QVrTeilZUVX9XNG3CH2oy7JObk9IcejMHa9xkANZpIYeR
   yV+SpWtT1+RjUqDJ4euc4GJwk5E1AB5rbvtH3/QEJwv5KorKHeNv/iALN
   N+u/FbHX1dT0bC9MLzO6XYK3YB2e6YJvP9rDDGiewszL3djpRBbdTxRLF
   SZOBM5HklM49HOEnJX7FP3na4LmPeqjDJalGz4Ziw5gsBKhUz8fqQwmZc
   g==;
X-CSE-ConnectionGUID: 0pSv2YYxRESJYJiAy12Oag==
X-CSE-MsgGUID: ciAtl5vxTcW6Q/vOBB82Dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4816848"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4816848"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 17:05:45 -0800
X-CSE-ConnectionGUID: FY693HxNRESx2Ck3LubYqA==
X-CSE-MsgGUID: 9mwDNUCkTgaAP8g+k6A3KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12974101"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 29 Nov 2026 17:05:40 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXppp-00000001ZlJ-03Lq;
	Mon, 30 Nov 2026 01:05:37 +0000
Date: Mon, 30 Nov 2026 09:05:01 +0800
From: kernel test robot <lkp@intel.com>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	linux-phy@lists.infradead.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Thanh Quan <thanh.quan.xn@renesas.com>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
 driver for R-Car X5H
Message-ID: <20261130085824.jctLCHNP-lkp@intel.com>
References: <20261129173739.282027-2-marek.vasut+renesas@mailbox.org>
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
In-Reply-To: <20261129173739.282027-2-marek.vasut+renesas@mailbox.org>

Hi Marek,

kernel test robot noticed the following build warnings:

[auto build test WARNING on phy/next]
[also build test WARNING on geert-renesas-devel/next soc/for-next linus/master v7.4-rc4 next-20261127]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Marek-Vasut/phy-renesas-Add-Renesas-Multi-Protocol-PHY-driver-for-R-Car-X5H/20261129-183704
base:   https://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git next
patch link:    https://lore.kernel.org/r/20261129173739.282027-2-marek.vasut%2Brenesas%40mailbox.org
patch subject: [PATCH v2 2/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261130/20261130085824.jctLCHNP-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 04597ff5c4eda9d66da39a536aa26a7bab2fb2dd)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130085824.jctLCHNP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130085824.jctLCHNP-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/phy/renesas/phy-rcar-gen5-mpphy.c:455:13: warning: variable 'tx_ack' is used uninitialized whenever 'if' condition is false [-Wsometimes-uninitialized]
     455 |         } else if (priv->num_lanes[phy->id] == 8) {
         |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/phy/renesas/phy-rcar-gen5-mpphy.c:466:11: note: uninitialized use occurs here
     466 |         return !(tx_ack & BIT(9)) && !(rx_ack & BIT(1));
         |                  ^~~~~~
   drivers/phy/renesas/phy-rcar-gen5-mpphy.c:455:9: note: remove the 'if' if its condition is always true
     455 |         } else if (priv->num_lanes[phy->id] == 8) {
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/phy/renesas/phy-rcar-gen5-mpphy.c:445:20: note: initialize the variable 'tx_ack' to silence this warning
     445 |         u32 rx_ack, tx_ack;
         |                           ^
         |                            = 0
   drivers/phy/renesas/phy-rcar-gen5-mpphy.c:584:12: warning: unused function 'mp_phy_suspend' [-Wunused-function]
     584 | static int mp_phy_suspend(struct device *dev)
         |            ^~~~~~~~~~~~~~
   drivers/phy/renesas/phy-rcar-gen5-mpphy.c:635:12: warning: unused function 'mp_phy_resume' [-Wunused-function]
     635 | static int mp_phy_resume(struct device *dev)
         |            ^~~~~~~~~~~~~
   3 warnings generated.


vim +455 drivers/phy/renesas/phy-rcar-gen5-mpphy.c

   441	
   442	static int mp_phy_read_poll_pcie4(struct phy *phy)
   443	{
   444		struct mp_phy_priv *priv = phy_get_drvdata(phy);
   445		u32 rx_ack, tx_ack;
   446	
   447		if (priv->num_lanes[phy->id] == 2) {
   448			tx_ack = readl(priv->base + MPPHY_PXTXREQ(2 * phy->id));
   449			rx_ack = readl(priv->base + MPPHY_PXRXREQ1(2 * phy->id));
   450		} else if (priv->num_lanes[phy->id] == 4) {
   451			tx_ack = readl(priv->base + MPPHY_PXTXREQ(2 * phy->id)) &
   452				 readl(priv->base + MPPHY_PXTXREQ((2 * phy->id) + 1));
   453			rx_ack = readl(priv->base + MPPHY_PXRXREQ1(2 * phy->id)) &
   454				 readl(priv->base + MPPHY_PXRXREQ1((2 * phy->id) + 1));
 > 455		} else if (priv->num_lanes[phy->id] == 8) {
   456			tx_ack = readl(priv->base + MPPHY_PXTXREQ(0)) &
   457				 readl(priv->base + MPPHY_PXTXREQ(1)) &
   458				 readl(priv->base + MPPHY_PXTXREQ(2)) &
   459				 readl(priv->base + MPPHY_PXTXREQ(3));
   460			rx_ack = readl(priv->base + MPPHY_PXRXREQ1(0)) &
   461				 readl(priv->base + MPPHY_PXRXREQ1(1)) &
   462				 readl(priv->base + MPPHY_PXRXREQ1(2)) &
   463				 readl(priv->base + MPPHY_PXRXREQ1(3));
   464		}
   465	
   466		return !(tx_ack & BIT(9)) && !(rx_ack & BIT(1));
   467	}
   468	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
