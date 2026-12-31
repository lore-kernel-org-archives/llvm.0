Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683409;
	b=qIxmo4ZTLJtBHwxbqHFQaNNXAcoAxEIUU2pujZiLuZMpEbhmOCBwr/pD5/q2uNjIs00Y
	 SDSmqDfcKeCVWDXPdbCavk897YY8RqTECqZJR4stwAVuNAvTI6QJni5DJLFyvqvjVz/9r
	 26KchR6CoHtZVG8O3bAWbV+4d/AIN+xuo10spAqVH/TEp7Bahq0XUKqwAAfG5pswWhzoA
	 VXY34bQe6vYQCIznhnc1d97nJ2gWY5TTEsFY3eUvqwWTRftZT2dvtK6S4OwWU/LaVgXeH
	 v6zplUBJoYQk/1y247mxZg7IO2ai6A/vNM0B+WCMtz5h/va5jUzTfIUYiz5tMyUr7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FPxAO6k5n/M+QoG3znw7RzI62Ddany+bC5fim2Ez7bw=;
	b=Ox2DsU9yflimoBZuvpJnuwVIyAvDH30q+BW6hRgI9roxCxLl2wYAvhLZQjDGs79UB8q+
	 GtY4P5pQFPXEodWtflz88iBnespKp0MKjrga6koCRpP+WlBQi9EH4F8eLo8GqOCI90qld
	 98ELGQbAqLNVAQyuK1mUNbA32q3LRDsipMwmVKkmXZo+x6PJckb+9N9q+vxzC0gA1oaM0
	 vCwE9Ie6qJ9SHsoyY/mLeaUizOE33aU+9qOX/gySnereJisaYMFdC50l8d/0EPDevyEg/
	 PWeKk5gwTv5h71EJDr9m6jU0baRcGnzjP1GAY/VrdvQ5nUTTE8rR2gUE0Epf3Y02euQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GjZNV6cT;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60605606A68A;
	Thu, 31 Dec 2026 02:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60605606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GjZNV6cT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798683409; x=1830219409;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FPxAO6k5n/M+QoG3znw7RzI62Ddany+bC5fim2Ez7bw=;
  b=GjZNV6cTHeARy/IYn7w4zgXf+ChGUN5+vKiA1/RO4BhxH13xx7ILPbdm
   vikfgqOwg9SgTD0stfsf2/gIvIco3at3ye5fM8UH2mL00hjGk06lbTxOH
   CzOsFtYiAXRWdl+x0hZUX4j3MYPhnK1EbzBMODz+KU9sBP3ShW4iK9k8Y
   rY7ttQE9W43kWS+rmO400iEDCm2kKpkIHi6osfeeUSH37004ITrx/kq5H
   gO/kQ/9KzudnVCzDWk4c1sduP4MTtqyKx51iGsYQlJ10dVkcs64yllmdB
   +LRmVPPJiBjbVeqlDZKcnm5n9Rx8k05+GVe3D8x5GOeGEjZujzqg9jhFr
   A==;
X-CSE-ConnectionGUID: vFb+NzIfTna6wJxPIhCbxw==
X-CSE-MsgGUID: J+g5zPnTTQeG+sj0Lkrtaw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7475864"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7475864"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:16:48 -0800
X-CSE-ConnectionGUID: ITKSMUzbQB6DknsJH8iC1Q==
X-CSE-MsgGUID: VoH3vsG1SGSAyqRXIz8lrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20865748"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 30 Dec 2026 18:16:45 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5id-000000000DJ-0xwL;
	Thu, 31 Dec 2026 02:16:43 +0000
Date: Thu, 31 Dec 2026 03:16:13 +0100
From: kernel test robot <lkp@intel.com>
To: Olliver Schinagl <oliver+list@schinagl.nl>,
	Olliver Schinagl <oliver@schinagl.nl>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: xhci-pci: Power off Apple SD card reader across
 system sleep
Message-ID: <20261231031514.x5mW8Ykr-lkp@intel.com>
References: <20261230115558.28863-1-oliver+list@schinagl.nl>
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
In-Reply-To: <20261230115558.28863-1-oliver+list@schinagl.nl>

Hi Olliver,

kernel test robot noticed the following build errors:

[auto build test ERROR on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Olliver-Schinagl/usb-xhci-pci-Power-off-Apple-SD-card-reader-across-system-sleep/20261230-125558
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20261230115558.28863-1-oliver%2Blist%40schinagl.nl
patch subject: [PATCH v2] usb: xhci-pci: Power off Apple SD card reader across system sleep
config: s390-randconfig-2004-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231031514.x5mW8Ykr-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231031514.x5mW8Ykr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231031514.x5mW8Ykr-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/usb/host/xhci-pci.c:970:22: error: no member named 'runtime_status' in 'struct dev_pm_info'
     970 |             pdev->dev.power.runtime_status != RPM_SUSPENDING) {
         |             ~~~~~~~~~~~~~~~ ^
   1 error generated.


vim +970 drivers/usb/host/xhci-pci.c

   950	
   951		if (xhci->quirks & XHCI_PME_STUCK_QUIRK)
   952			xhci_pme_quirk(hcd);
   953	
   954		if (xhci->quirks & XHCI_SSIC_PORT_UNUSED)
   955			xhci_ssic_port_unused_quirk(hcd, true);
   956	
   957		if (xhci->quirks & XHCI_DISABLE_SPARSE)
   958			xhci_sparse_control_quirk(hcd);
   959	
   960		ret = xhci_suspend(xhci, do_wakeup);
   961	
   962		/* synchronize irq when using MSI-X */
   963		xhci_msix_sync_irqs(xhci);
   964	
   965		if (ret && (xhci->quirks & XHCI_SSIC_PORT_UNUSED))
   966			xhci_ssic_port_unused_quirk(hcd, false);
   967	
   968		/* Runtime suspend leaves the reader powered for card detection */
   969		if (!ret && (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
 > 970		    pdev->dev.power.runtime_status != RPM_SUSPENDING) {
   971			xhci_apple_sdcard_disable_wake(xhci, pdev);
   972			xhci_apple_sdcard_power(pdev, false);
   973			xhci->apple_sdcard_off = 1;
   974		}
   975	
   976		return ret;
   977	}
   978	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
