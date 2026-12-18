Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559846;
	b=cUJqQIy33r77P3bLcAHKyo9aTgMl+zVD95uVje0pT1BU4ZnwC0mgwqXDT3jxBZ91Gdn+
	 XM/znMQvc78nf6Q4vKIZ2/siIOIxpA8JMqg1RJGxTi5T/zrDfYgoDvOK5x5EvgTOgQ+ne
	 jUpBN/nwgyGgppkkyztOyT/OrC32zwsrr+x/gPNPvemo+ox4r/PKddo64QPCll5vN+ee0
	 JI8ruT4OD+3u2RIlFUUFpWreq6HsO6mXO0C9t2kqCHFEOFeQgh2L/1bhJ3dd9ZTVGNoMP
	 fpCE+uELup7j1yc5mmwHuPniSmtZtXG3qSzyTGJb6s27unGnZV1HqKKFAXjAoeWmI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559846;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A0yPYnsxhatfOJDrMnevw7U7UZ0hlNIzRCiF7S9eh7Q=;
	b=m9zOUejZY2SDRu2IfRfw/bioZNm9mNyNuDK+6TmccqkD+YV6igwb2i+LYhx8rOdPQJm5
	 sp6j9O/wMjQ+Uc3IeK2sY1gQaTuAHdV+9E4aIMtEYn5GQTLx6puOFS+d3DKaupE5on11J
	 7nvOIuAR3WDKk2GIZxJ7pwOFi9QFkbCtqJWdPYv4HUnGEdmRNtC+mmifMO/mKnVjxJiN6
	 EdNHCyp6OJURs/7NFifouYPo/wj2xf2YyCRPQIgVSEBXihT2r0JFHHBYkS1+uGJfxfpbR
	 r5/NPtuEiAL9HIVLTIGXBIHOuQGZcMrohUogZtTH5KS8Yxtz09nVLrFSC9Ad5psd4lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XmHHteZI;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FBF606A31D;
	Fri, 18 Dec 2026 02:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XmHHteZI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797559846; x=1829095846;
  h=date:from:to:cc:subject:message-id;
  bh=A0yPYnsxhatfOJDrMnevw7U7UZ0hlNIzRCiF7S9eh7Q=;
  b=XmHHteZISuKCkuR1IUUdQ9mTcVTwqZQCHGBayVo7FjAjJG9WEgXu7hMM
   gLadD2DSw1DHtBx24hkrdcyHcOlxacHJoPBxnv959XZqzzPKLB1mKb9YJ
   bF9qSZd7IqqgWj2C70HwuKXwelemJKoBTxMIkkDtdRYkJbILRaFxQT3Vl
   CMo6ksFZGYsqtuumIwE6+WkBOlkKm3rBAjRMFtyDuUt4bX3nCx4Wgl+H+
   U06oOphRL6wdhtoCsG02hqRTTsgCBf/iY5IiNbiLZ9oRa/YQHeB2qgiAL
   /5Y99JlE5jLruo6j1zxAnhmUaRjTWO3KPsr5//A1+QrdFRogRBsDvMgsK
   A==;
X-CSE-ConnectionGUID: J35QZE6zQ8y8SE/DvYIbmQ==
X-CSE-MsgGUID: 6PJqep6aRkub6WWHqO0dFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6602236"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6602236"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:10:38 -0800
X-CSE-ConnectionGUID: Z+oLoxquTtCY0tWtgkMXbw==
X-CSE-MsgGUID: 6N4/1JynSjCC6RyPp4EUYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18146190"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 17 Dec 2026 18:10:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeNQU-00000000P9n-1tAQ;
	Fri, 18 Dec 2026 02:10:30 +0000
Date: Fri, 18 Dec 2026 10:10:09 +0800
From: kernel test robot <lkp@intel.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 David Woodhouse <dwmw2@infradead.org>
Subject: [dwmw2:xrx200 9/43] drivers/irqchip/irq-lantiq-icu.c:20:10:
 fatal error: 'asm/time.h' file not found
Message-ID: <20261218100504.Zqf4ux2j-lkp@intel.com>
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
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261218/20261218100504.Zqf4ux2j-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 9c4b495ab92255f36fe36b8492c58de401e91207)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218100504.Zqf4ux2j-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218100504.Zqf4ux2j-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/irqchip/irq-lantiq-icu.c:20:10: fatal error: 'asm/time.h' file not found
      20 | #include <asm/time.h>
         |          ^~~~~~~~~~~~
   1 error generated.


vim +20 drivers/irqchip/irq-lantiq-icu.c

    19	
  > 20	#include <asm/time.h>
    21	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
