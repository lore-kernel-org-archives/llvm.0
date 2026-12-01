Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156456;
	b=mVc/M/ZwvkdRzsVTd/kAAZuDprXmMiGJVWz+w6F/cDn/jX6xkQZTteY9dVPrdwjIV1oJ
	 IbfEPLSjzyOKqhn0XPh+x0atI0UK4bbdRT+Wm3AkXmz4aJ/dz1VhhLfjVGbdTI5qKgdhH
	 Ncg9cNxdBAHJ3qcHc+ySRzBTle+Zg4x3m32rsXB6cqtgd0E5PUGJjXoLSdDdINpP8XkWJ
	 DAmKIXt1GCTZbB+fgQROExJnkqAbHlfLPh1ZmZqguUnJB/Y/8XQuwHVy127n45A94Jtne
	 5cxx3gRB11lZXyHHw5D7EJ7Shgs08/BGEVSQh18FnDTb74PGa4+pMWREKuKoqWpjXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156456;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iySETMU2FKuD3HAcsKCe2U6C6pVWm8c39fWhTH2e04M=;
	b=f+RQwKZiNT6ZS2w093WGQzUQMeNiS40Uz3EGn1yC251CMdt9CrL7DKvi0GGkq/XwO/G4
	 ojO5hyEArmWInEPAHcKJeMvL61s6bWjsijjbu27tg0D12qV6kpGWvW+Wd/jrccti3kTbv
	 uCmtRino2oZrtV8YRmv37Vkzx1YXJlPbCxinoUkoXdxEAYFPVGHhje+Z/+Zfg7vIcSof6
	 NHheRe9GsDojs1ExUlgP4FqiDDdd26qDUU1qphyRfReo+lWLjjcagFVVn/yM9CyFpxgN9
	 VNLq+GDOJSCSZDrh5ytMLDJ2Pp1tmPhEaRFn1X+syC4mSL1hJviZnQdVEhssVB0jV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JtzdSk01;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F114C606A320;
	Tue,  1 Dec 2026 20:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F114C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JtzdSk01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796156455; x=1827692455;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iySETMU2FKuD3HAcsKCe2U6C6pVWm8c39fWhTH2e04M=;
  b=JtzdSk01xlUxcXxQG8P7GuvKBqWbhQcTt7QHlkm4mj0MHu0Mc+XplpRW
   qxd8uB3NApqOvN3eAqmnfwPOVYyhIk4/euBH16el6oocj0oX5NTTW+KJV
   pIgIu3LXX3gfdfGJbVUgl/A+4iuCO47Sb9IfzgoOP4bN9OjdgGnTc2llL
   qqXoArkmwuOiOVbYghoMrGT+/wIVE9g3AZk3iRpymNYENOCFmehsOWIlX
   vaGIfZ62Xno9zST8+M7RiOMJJny7qfIAQ4yyW4nY602PkekXPtlA0v7Zj
   7kBxek5ckWrYBt7jmmmBAEP1SCy/oM4j3rREvKRea6F01f7ZRFDFw2sap
   Q==;
X-CSE-ConnectionGUID: 5LQycDvlRX6tfP6IERNBmQ==
X-CSE-MsgGUID: 4k405gYbTQWqWA7slqsijg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4898598"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4898598"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 12:20:48 -0800
X-CSE-ConnectionGUID: YzyTF1dgSf25NpyGkWZpsw==
X-CSE-MsgGUID: lAg2M2KqQECGedEhdu9gNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15070530"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 01 Dec 2026 12:20:42 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYUL8-00000001don-1MYf;
	Tue, 01 Dec 2026 20:20:38 +0000
Date: Wed, 2 Dec 2026 04:20:03 +0800
From: kernel test robot <lkp@intel.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v6 5/6] net: phy: mediatek: add calibration
 logic for AN7581
Message-ID: <20261202041619.Ya62giqM-lkp@intel.com>
References: <20261201134415.137116-6-ansuelsmth@gmail.com>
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
In-Reply-To: <20261201134415.137116-6-ansuelsmth@gmail.com>

Hi Christian,

kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Christian-Marangi/net-phy-mediatek-move-MTK-GE-SoC-registers-define-to-dedicated-header/20261201-144202
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261201134415.137116-6-ansuelsmth%40gmail.com
patch subject: [PATCH net-next v6 5/6] net: phy: mediatek: add calibration logic for AN7581
config: arm64-randconfig-1000-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202041619.Ya62giqM-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project ed93dc8f7a98c7dfdbf6f203bf72e6e9a82cde3e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202041619.Ya62giqM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202041619.Ya62giqM-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/net/phy/mediatek/airoha-ge-soc.c:1533:2: error: call to undeclared function '__mtk_tr_write'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1533 |         __mtk_tr_write(phydev, 0x0, 0x7, 0x15, 0x0055a0);
         |         ^
   1 error generated.


vim +/__mtk_tr_write +1533 drivers/net/phy/mediatek/airoha-ge-soc.c

  1424	
  1425	static int an7581_phy_config_init(struct phy_device *phydev)
  1426	{
  1427		struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
  1428		u8 phy_offset;
  1429		int oldpage;
  1430		int ret;
  1431	
  1432		phy_offset = phy_package_offset(phydev);
  1433	
  1434		if (phy_package_init_once(phydev)) {
  1435			ret = an7581_phy_package_config_init_once(phydev);
  1436			if (ret)
  1437				return ret;
  1438		}
  1439	
  1440		ret = airoha_phy_calib(phydev);
  1441		if (ret)
  1442			return ret;
  1443	
  1444		ret = airoha_phy_auto_select_transformer(phydev);
  1445		if (ret)
  1446			return ret;
  1447	
  1448		ret = airoha_phy_tx_amp_compensation(phydev);
  1449		if (ret)
  1450			return ret;
  1451	
  1452		/* RX setting for 5R_TXMR before AN setting */
  1453		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe6, 0x1111);
  1454		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe7, 0x5555);
  1455		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe9, 0x0001);
  1456		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xfe, 0x0000);
  1457	
  1458		/* Long Loop Reach setting */
  1459		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x11, 0xff00);
  1460		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x202, 0x2310);
  1461		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x203, 0x0025);
  1462		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x204, 0x2310);
  1463		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x205, 0x0025);
  1464		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x206, 0x2310);
  1465		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x207, 0x0025);
  1466		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x208, 0x2310);
  1467		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x209, 0x0025);
  1468		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20a, 0x2310);
  1469		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20b, 0x0025);
  1470		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20e, 0x2310);
  1471		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20f, 0x0025);
  1472		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x210, 0x2310);
  1473		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x211, 0x0025);
  1474		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x212, 0x2310);
  1475		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x213, 0x0025);
  1476		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x214, 0x2310);
  1477		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x215, 0x0025);
  1478		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x216, 0x2310);
  1479		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x217, 0x0025);
  1480		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21a, 0x2310);
  1481		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21b, 0x0025);
  1482		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21c, 0x2310);
  1483		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21d, 0x0025);
  1484		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21e, 0x2310);
  1485		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21f, 0x0025);
  1486		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x220, 0x2310);
  1487		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x221, 0x0025);
  1488		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x222, 0x2310);
  1489		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x223, 0x0025);
  1490		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x226, 0x2310);
  1491		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x227, 0x0025);
  1492		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x228, 0x2310);
  1493		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x229, 0x0025);
  1494		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22a, 0x2310);
  1495		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22b, 0x0025);
  1496		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22c, 0x2310);
  1497		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22d, 0x0025);
  1498		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22e, 0x2310);
  1499		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22f, 0x0025);
  1500	
  1501		/* RX Setting */
  1502		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3c, 0xc000);
  1503		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3d, 0x0000);
  1504		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3e, 0xc000);
  1505	
  1506		/* EEE setting */
  1507		phy_write_mmd(phydev, MDIO_MMD_AN, 0x3c, 0x0000);
  1508	
  1509		/* RX */
  1510		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x41, 0x3333);
  1511		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x44, 0x00c0);
  1512	
  1513		/* 10M settings */
  1514		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x1a3, 0x00d2);
  1515		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x1a4, 0x010e);
  1516		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x27b, 0x1177);
  1517		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x27c, 0x0808);
  1518	
  1519		oldpage = phy_select_page(phydev, MTK_PHY_PAGE_EXTENDED_1);
  1520		__phy_write(phydev, 0x14, 0x3a18);
  1521		phy_restore_page(phydev, oldpage, 0);
  1522	
  1523		phy_write(phydev, 0x9, 0x1e00);
  1524	
  1525		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x269, 0x2114);
  1526		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26a, 0x1113);
  1527		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26f, 0x0000);
  1528		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x271, 0x2c63);
  1529		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x272, 0x0c2b);
  1530	
  1531		/* EEE set because power down can't set tokenring */
  1532		oldpage = phy_select_page(phydev, MTK_PHY_PAGE_EXTENDED_52B5);
> 1533		__mtk_tr_write(phydev, 0x0, 0x7, 0x15, 0x0055a0);
  1534		__mtk_tr_write(phydev, 0x0, 0x7, 0x17, 0x07ff3f);
  1535		__mtk_tr_write(phydev, 0x1, 0xf, 0x0, 0x00001e);
  1536		__mtk_tr_write(phydev, 0x1, 0xf, 0x1, 0x6fb90a);
  1537		__mtk_tr_write(phydev, 0x1, 0xf, 0x18, 0x0e2f00);
  1538		__mtk_tr_write(phydev, 0x1, 0xd, 0x26, 0x444444);
  1539		__mtk_tr_write(phydev, 0x2, 0xd, 0x3, 0x000004);
  1540		__mtk_tr_write(phydev, 0x2, 0xd, 0x6, 0x2ebaef);
  1541		__mtk_tr_write(phydev, 0x2, 0xd, 0x8, 0x00000b);
  1542		__mtk_tr_write(phydev, 0x2, 0xd, 0xc, 0x00504d);
  1543		__mtk_tr_write(phydev, 0x2, 0xd, 0xd, 0x02314f);
  1544		__mtk_tr_write(phydev, 0x2, 0xd, 0xf, 0x003028);
  1545		__mtk_tr_write(phydev, 0x2, 0xd, 0x10, 0x00000a);
  1546		__mtk_tr_write(phydev, 0x2, 0xd, 0x11, 0x040001);
  1547		__mtk_tr_write(phydev, 0x2, 0xd, 0x14, 0x00024a);
  1548		__mtk_tr_write(phydev, 0x2, 0xd, 0x1c, 0x003210);
  1549		phy_restore_page(phydev, oldpage, 0);
  1550	
  1551		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x120, 0x8014);
  1552		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x122, 0xffff);
  1553		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x144, 0x0200);
  1554		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x14a, 0xee20);
  1555		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x19b, 0x0111);
  1556		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x234, 0x1181);
  1557		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x238, 0x0120);
  1558		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x239, 0x0117);
  1559		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x2d1, 0x0733);
  1560		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x323, 0x0011);
  1561		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x324, 0x013f);
  1562		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x326, 0x0037);
  1563		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x268, 0x07f4);
  1564	
  1565		if (shared->transformer_type[phy_offset] == TXMR) {
  1566			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00, 0x0187);
  1567			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01cc);
  1568			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c2);
  1569			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0109);
  1570			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x020b);
  1571			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0202);
  1572			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0387);
  1573			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03c5);
  1574			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c2);
  1575			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x09, 0x0309);
  1576			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0a, 0x000e);
  1577			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0002);
  1578	
  1579			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0880);
  1580			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0880);
  1581			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0880);
  1582			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0880);
  1583		} else {
  1584			if (shared->soc_pdidr == 2) {
  1585				phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x269, 0x1114);
  1586				phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26a, 0x1113);
  1587				phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26f, 0x2000);
  1588				phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x271, 0x4c88);
  1589				phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x272, 0x0c2b);
  1590	
  1591				/* 100M sharp */
  1592				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00, 0x0190);
  1593				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01c8);
  1594				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c0);
  1595				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0030);
  1596				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x0208);
  1597				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0000);
  1598				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0318);
  1599				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03c8);
  1600				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c0);
  1601				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x09, 0x0230);
  1602				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0a, 0x0008);
  1603				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0200);
  1604	
  1605				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0885);
  1606				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0885);
  1607				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0885);
  1608				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0885);
  1609			} else {
  1610				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00, 0x0190);
  1611				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01cf);
  1612				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c0);
  1613				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0030);
  1614				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x020f);
  1615				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0000);
  1616				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0318);
  1617				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03cf);
  1618				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c0);
  1619				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x09, 0x0230);
  1620				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0a, 0x000f);
  1621				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0200);
  1622	
  1623				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0003);
  1624				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0003);
  1625				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0003);
  1626				phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0003);
  1627			}
  1628		}
  1629	
  1630		return 0;
  1631	}
  1632	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
