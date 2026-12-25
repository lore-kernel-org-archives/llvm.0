Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191521;
	b=xxAuEmVORBK5l3gJ1E/yYpix9rAdh7vgsX/5PZ0eD+e7MzBgYj/pxAIvJu+uJSSmJWLR
	 Chzk8nMBQaK7dDxoREpUjENhcoMQieTE7DQiX5BcL6ak8FEhKuYHyEHrTIPn/gi3ApcrO
	 KIlr8yyjwd0KEWDqGYRYHAHmckSCvQMfACUzJkPKNS461rQNc2qN6O1jPoCCAg8BRLC76
	 9uhu/vREia7jiblJecEnsNF+1vSEmjLHLREl3z4t8y01MnZqKIV+AHZbjizz3HCwvUR7Q
	 9w4UBUq+tEzdmDZcB0+tHPzKvBBxPrGcDkbJEY/0l1kbDA/w0IbdH5cvHcRKART3vMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191521;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 User-Agent;
	bh=u0SGcD7oqJWarVCF9esqg5PmrPBIXWYuOdKspuTPA8Y=;
	b=GXqzEXlVMb7gyovWRNzLcU/nIrg6ZrrWJAnfAXjlsv9Rvd+geYFKzvGC9QCqDZawXztB
	 grFf4AzTe4krpyd91eU7iMYdusJO1IXVT7jsH++E8qpaJDUhWzbLwgeNAcC+Tp1Y6znSo
	 ijNOTPKOM8w5A1mGV+RpJZFAbfk32EctPW/LKkbmmauoDQTfCv1yHxgVGtPS+FOZfT09E
	 BaTv1x8cQHXRjYeDzB6atX/p0rxP7JxtemAiYyyG0+tp46EGddy4Wdo6u7NZau0aB4Pw0
	 cVxtGFkEJ/T+wPt/mh1Fg7uOcb2r7SDtqrAWlsCOyuqow+s00vvwuorRbDv+hM6iV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XeGshMCj;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3B9606A31A;
	Fri, 25 Dec 2026 09:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XeGshMCj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798191521; x=1829727521;
  h=date:from:to:cc:subject:message-id;
  bh=u0SGcD7oqJWarVCF9esqg5PmrPBIXWYuOdKspuTPA8Y=;
  b=XeGshMCjdKBisNx0TYm2Wk71/fv1k8VkMmqvqtsy5XI/nmsNxrJttWWx
   qDHyvoJGqJckpZi/sjDuZ/7cnVc1quIhoGzxLFV4kdit3Qg6bA+UIbBe9
   nId38RsOHYHKAIrIAU10i4ouZ2S+RGnq+wNtwKVlvtQO+Sdtv7PFZLQUb
   dZRh8PUOqlYegnUsehZQIJrgPC2fridcGeLHFRSXOqIM4VmaLmzyCebL0
   TBqA8BrCkelBzaIcj0G5HotWZm+FU3pyJS6rxbOR/1FCliz4GPS9NyDde
   t4h3/mh8zM1GEvAwxH4C4AKS19sovou6PF/xD2fRlVbCf7XXOdxc/EhBA
   w==;
X-CSE-ConnectionGUID: hPFRXtnOTVKVtGVbyZQPvg==
X-CSE-MsgGUID: FCg0GwfgTXK59ndZubG0Yw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7289435"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7289435"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 01:38:40 -0800
X-CSE-ConnectionGUID: 8XSQf6KgRM2FaKuDxZ/ltQ==
X-CSE-MsgGUID: 34M6Jv0vQ+uPx+85gATA9w==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="16529723"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 25 Dec 2026 01:38:39 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh1ky-000000002Ih-4BHq;
	Fri, 25 Dec 2026 09:38:36 +0000
Date: Fri, 25 Dec 2026 10:37:37 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 20/84]
 ERROR: modpost: drivers/spi/spi-atcspi200.ko: symbol
 'spi_mem_compat_data_dummy_nbytes' undefined!
Message-ID: <20261225102858.8MAeCNuW-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: 4e925efb87ee599ad6f8aebc4435c10e02b2b63d [20/84] spi: atcspi200: Consume dummy cycles directly
config: hexagon-randconfig-2000-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225102858.8MAeCNuW-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225102858.8MAeCNuW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225102858.8MAeCNuW-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-airoha-snfi.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-airoha-snfi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
>> ERROR: modpost: drivers/spi/spi-atcspi200.ko: symbol 'spi_mem_compat_data_dummy_nbytes' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
