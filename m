Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611189;
	b=RYr3+u2Kz/oOxa+DZAfR/08BaRRZyJdZobA+Y1koYHFg0WXfnY2G+66pj0w6DdubQrCn
	 HxhDZ8v2vQzqKPNwEsx+Zp1su+uuSZ7CQTBrlLnExNj1vjLJtdlSPGGFE/UdbITnQhMf4
	 IoyXcBcPzhIsY968dbLRrY5MJsx+PPMUgcm42COFQY1lccuWTmxWnP7580oBFWpAhz5FZ
	 dFC4nq8YNrsK1JRiKbmNYThXEPcCwOzETDl6BuQwdKYrcXerRAXMG7DTVhJKdVc4HaUMl
	 Ag1v0LgSByJ2oMoXvSKQ0yKhCcvMazvGcTKd141Q993SmGJDDNV+yBSKJ6oi38IXDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611189;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gHBWnz6sA+C2M/agL7DxmdgYYmUzY746iIbdy/jE2JE=;
	b=ocbKk4u1ShigPLcH9XjJ/5r9DF8pQbCKSRAtbD1zOU2r7T3NUI4+aW+J/Aanckeo3IO0
	 QHCCAlhL4Eeckc9Yr6BHl8dYf2BfBvIdcpKIH1rQLgCrKYp//6wFaKV58hBiHHOO3uDQj
	 putNXmETyFNHEkN2VFoEEdAkvpyvya1TiCyRaiZNEvdkD8M/g/JoKZVP3FDaOFOHSG4tW
	 0bjbN1F5YDES+rLB6nc4YtV38Cw8HevjmVi243XU8Pzni8gFOSoi2Z8kHaztfKRwJuIbA
	 V4itLDkY+Ghhd9t2wwdmx9BeTg10kl73XY7rSD1bEx9L3AQ6m+Vk0Gko1/s2/jDfIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+KDAOe2;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5986606A681;
	Fri, 18 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5986606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+KDAOe2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797611188; x=1829147188;
  h=date:from:to:cc:subject:message-id;
  bh=gHBWnz6sA+C2M/agL7DxmdgYYmUzY746iIbdy/jE2JE=;
  b=A+KDAOe2J3tbj6dmreq7lvSVpbZmyjVirPfxYjvRTVZ8fmfi9hjO3o3n
   A0sPyAI5AYHQk0WvLTQKph9GcQyloRJTJV/L47mke82cMI1IHjn3cZgPg
   eEjJ8sppInKmsxfaWhJql2115qi9pBU7JdS1BOBJzIM8QST5S8VaZPndp
   +Z0llnYmVvNIwHrcl8dcR723kYac/WhUBVCIm0kufA1mL+6vYRKDCk6y6
   jCRiQOD9ZpicvmxvUWs++hzGHgoAYKMqNroevI2AHLupUyKfom/thCrTO
   pQUU4b7sPcPN/FYxerEMzwhIRIUlyZHCUwQIAFElzDhl/1uU0QvQNRQIi
   w==;
X-CSE-ConnectionGUID: o79LGrVPQAyG9+J6bHhzqw==
X-CSE-MsgGUID: DLZCv8qCToKA8B5I/aUrpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6697051"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6697051"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:26:27 -0800
X-CSE-ConnectionGUID: 4aLXrpACQ4aTNYfhQmaDBg==
X-CSE-MsgGUID: kIxUFbh5Taayy16mWXpstw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18330878"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 08:26:25 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeamk-00000000RP5-4BWw;
	Fri, 18 Dec 2026 16:26:22 +0000
Date: Sat, 19 Dec 2026 00:25:40 +0800
From: kernel test robot <lkp@intel.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 David Woodhouse <dwmw2@infradead.org>
Subject: [dwmw2:xrx200 9/43] drivers/irqchip/irq-lantiq-icu.c:37:12:
 warning: variable 'ltq_perfcount_irq' set but not used
Message-ID: <20261219001210.zE5wGJ93-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   git://git.infradead.org/users/dwmw2/linux xrx200
head:   7251433f4b38cc75ed4492309f4ccfbd7b582afe
commit: 835ea19349deb8aa470d529262ddbc70e0254f75 [9/43] irqchip: Add a driver for the Lantiq ICU interrupt-controller - WiP
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261219/20261219001210.zE5wGJ93-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project efc8d1c02a1b2efdf2d531c2fc5c371139635f79)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219001210.zE5wGJ93-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219001210.zE5wGJ93-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/irqchip/irq-lantiq-icu.c:37:12: warning: variable 'ltq_perfcount_irq' set but not used [-Wunused-but-set-global]
      37 | static int ltq_perfcount_irq;
         |            ^
   1 warning generated.


vim +/ltq_perfcount_irq +37 drivers/irqchip/irq-lantiq-icu.c

    36	
  > 37	static int ltq_perfcount_irq;
    38	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
