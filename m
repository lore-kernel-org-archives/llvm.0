Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204369;
	b=l0lXc6xXhmqCJbp6dnuzP2oBdiCJS9hXWPNpNEOCbI+/DkHSE1S8VjETBbRJffeg+I8a
	 HZ7rlMnLLX1K3fAGfLYJFa1D/qj9xl/wESQDV/QsnQGrOv0NrvgSyWZ7sQL8Q14HPtA4P
	 6orn3LtyRTBQrAD7LVyADPGeUC0TykKVwoVR2LLxvOi5CfDkDWxe9Z76SLXvD83qi6Hoe
	 r2KYhb2hq/0BGuVGibHzwE0qL6e9RgHcHptxcydhu//K9JTvX6a4LpaUKBwPQkPWLSRLM
	 iukn/f7dDgR0k4RrSiihGc0o8QMU9LEvV4EzXtYbcYQ68BmmFdPpSViFWnULrocEePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HboxY+EF6BOQHB0axFClJ0NjXG2yyc28gVzaqmmkT8U=;
	b=3iSFsOKKCNub/H9ECAQzY432cuedkZ+pqsOJpz2wre/uRwqJDbWt6+7iVoG0OYH1DpL2
	 bpwM7RmZjZSz1bUsJoi79sEtvEr+qQjRGtiL36Ha9ZyoL93B0tKcRWFMyrIehI7Cx6c+T
	 bfMhYDjKMYYhSrNUKkV3KDacev+y1urIpdRDJMY8mOPEJ6/W0bIbc0pHdRAs5EWtpIcY1
	 lYtY3rcQdH/HtNzicEk/Acy9ahPQtApDsioccZXGmizO0sIn/H4cClWGjyf0uiJ4MrR3C
	 N8DdT4nGjr30sSX/moYcYg44WCEFfAbB5UpFwjfWBNue9YjKMxWl9VeVl5xDZPinUCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lv22FFBo;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2495606A31A;
	Fri, 25 Dec 2026 13:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2495606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lv22FFBo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798204369; x=1829740369;
  h=date:from:to:cc:subject:message-id;
  bh=HboxY+EF6BOQHB0axFClJ0NjXG2yyc28gVzaqmmkT8U=;
  b=lv22FFBokjKjZ/upK2GTwbnrg0CQBb3bGP+F4jpP7IBGF/xokSzEMmEw
   qr5ZFzo9maAwlgsonHV8FyDyjna/c5e8psCTqASjLHdaqeyEisQtOVP57
   Z521EHg0vhfx7pAFJ0YgDT0xQtjRYiX8qnnRSLPgtDBh2PTIFKMvYLg6y
   F+SGIZggsCFhkHY0pe/4sdAk6gP3Q6YNAvHsaGcjotsGzErXO38CFGMFV
   sl+eE1nzeDlI6g9sKTyScY97tncldjfdQHI0vvdz+k4rf1hf38nEmf+GE
   uNFCQM7X7NU61nXlzjvHgns++WbztwDjFx5yaFFMc6j7P2As9e0bcYfr1
   Q==;
X-CSE-ConnectionGUID: JZLqJY/WQje14X3CifhXmw==
X-CSE-MsgGUID: jfUdRPUFTeOPC5IVX0Onuw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7169059"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7169059"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 05:12:48 -0800
X-CSE-ConnectionGUID: /NZl0gJnQ16Y72xMYtVZsA==
X-CSE-MsgGUID: kbbhuSXVQISuTszOpgrCNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19880373"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 25 Dec 2026 05:12:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh56B-000000002ON-02YI;
	Fri, 25 Dec 2026 13:12:43 +0000
Date: Fri, 25 Dec 2026 14:12:35 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 35/84]
 ERROR: modpost: drivers/spi/spi-hisi-sfc-v3xx.ko: symbol
 'spi_mem_compat_dummy_nbytes' undefined!
Message-ID: <20261225141148.Lzm0VzJk-lkp@intel.com>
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
commit: dee325b7353f08a390a6f0912f09d53587aae497 [35/84] spi: hisi-sfc-v3xx: Consume dummy cycles directly
config: riscv-randconfig-2000-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225141148.Lzm0VzJk-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225141148.Lzm0VzJk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225141148.Lzm0VzJk-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/spi/spi-amlogic-spifc-a1.ko: symbol 'spi_mem_compat_dummy_buswidth' undefined!
ERROR: modpost: drivers/spi/spi-bcm-qspi.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_op_is_dtr' undefined!
ERROR: modpost: drivers/spi/spi-dw.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!
>> ERROR: modpost: drivers/spi/spi-hisi-sfc-v3xx.ko: symbol 'spi_mem_compat_dummy_nbytes' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
