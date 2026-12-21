Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830642;
	b=f5hwLGrAM9vILhenptqKrnvt+8qmVOuICvu3Qz1eOOJ5yn/bHnyH3DD3GXFuPFKPTsxx
	 SqJcQiCRGlVrhQYXUPEomN+ezDnZ/Lt6hRH5cQZILdigGIyPGeQYY8xNqEMnexuOIOrV8
	 KurhnB9vTK/E0yQoW+M7NKK7F87y3AyZatLO36RR3YYSZ2my1a28h84jULGtaefvRPybR
	 tee/KLm9uxF/xrsGa4n1B3LS7ak3tNLtP0Hc1a/SRIZU1p8TzM+kKDQFPoi2ClSkKRboE
	 DhY7kAkFiros7Pd8cyU1OYxgSYR6DhqKcj6r4POdaLJ3jUx9iPwqCPknD0H6CVL9NuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830642;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aWsNOOljmssJPRiKQmk8vVW+T82cbAR7MC4M6cpxS3I=;
	b=tUorRWro+Uw6DK4YIRdhoOrqDQWFIQN525rs80o5sHccEFBG5oYDzGMxp0X+Bq/dSBSy
	 vqM7po58oUx8UZ0l6JOpZEcwC1sS5lw2/PVmMwAeEXLWk9xD46aMBtek7eahJQ+rFkCIF
	 PSF8mh7DKzp8/B4rWKfKstAfauRYf4wUYbM3I2k7gQY8UyqGBMA5xFMSLLTAt2OZtBX89
	 UYAGi3fWKUN/gXfKRF1l+RgGh9xOV8DTCirBd0m7rhGFrIhLvz9ltAXCVv7t1h0dX++sl
	 S1pZjrgCw7XTcYsviC8+9tPI3uCjffYNBleMV+3EmHGWknN0qtZ4sPYUOI5o7QNSAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SebymCbt;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA65606A31A;
	Mon, 21 Dec 2026 05:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SebymCbt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797830641; x=1829366641;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=aWsNOOljmssJPRiKQmk8vVW+T82cbAR7MC4M6cpxS3I=;
  b=SebymCbtDgn+n/gf8bV18K3nDyGJ04gxcsTu0jcyzpfZQrb53gbJC67j
   iLN1pDLolc/G+0BXc3TsXSN2vpMpO5osjdJxiG1qyXf9q0SNPkT7MbuJc
   3AvxYiN4PLNSJAuJn2Ws7iYU12nNzOs9YChFZ6xZmwjxzc/7xzno7GuyZ
   sPbYGljyn7Z7YDzW4bsFxe1nG0pRiTg9KXFkqDlFNg2MQ4ji07SEzyx8Y
   +KpxB4r5yGZsxYiIcbrMOKXqrKA3rjDr//2l0IoyTBrSkFGqxQxdBJ8Zz
   7ayp/C1GXNRwWQyU48l3XhRRCjl6y2hHaj0v1S8POz/JmQXZoepOGufMO
   Q==;
X-CSE-ConnectionGUID: /CQb0O/7Q/a4HZkPXW/J9w==
X-CSE-MsgGUID: qGuz85CuT5aIjgk4SCdMqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6882312"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6882312"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:24:00 -0800
X-CSE-ConnectionGUID: /Oik1wgXRzaxu+rhOj5jfQ==
X-CSE-MsgGUID: VuEzFBKcRjqH+Teg+wxTZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18511554"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 20 Dec 2026 21:23:57 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfVsI-000000000KN-42wD;
	Mon, 21 Dec 2026 05:23:54 +0000
Date: Mon, 21 Dec 2026 06:23:13 +0100
From: kernel test robot <lkp@intel.com>
To: Yu-Chun Lin <eleanor.lin@realtek.com>, lee@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, tglx@kernel.org,
	radu@rendec.net
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, james.tai@realtek.com,
	cy.huang@realtek.com, stanley_chang@realtek.com,
	eleanor.lin@realtek.com
Subject: Re: [PATCH v6 3/6] irqchip/realtek-rtd1319: Add driver for Realtek
 DHC RTD1319 SoC
Message-ID: <20261221061728.CIEACVAN-lkp@intel.com>
References: <20261220154408.2351892-4-eleanor.lin@realtek.com>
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
In-Reply-To: <20261220154408.2351892-4-eleanor.lin@realtek.com>

Hi Yu-Chun,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tip/irq/core]
[also build test WARNING on lee-leds/for-leds-next robh/for-next linus/master v7.4 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Yu-Chun-Lin/dt-bindings-mfd-Add-RTD1319-and-later-system-controllers/20261220-234403
base:   tip/irq/core
patch link:    https://lore.kernel.org/r/20261220154408.2351892-4-eleanor.lin%40realtek.com
patch subject: [PATCH v6 3/6] irqchip/realtek-rtd1319: Add driver for Realtek DHC RTD1319 SoC
config: um-randconfig-2000-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221061728.CIEACVAN-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221061728.CIEACVAN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221061728.CIEACVAN-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/irqchip/irq-realtek-intc-common.c:9:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:24:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
   include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + port;
         |                                                   ~~~~~~~~~~ ^
   drivers/irqchip/irq-realtek-intc-common.c:105:2: error: call to undeclared function 'guard_chained_irq'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     105 |         guard_chained_irq(chip, desc);
         |         ^
   drivers/irqchip/irq-realtek-intc-common.c:382:17: error: call to undeclared function 'devm_irq_domain_create_linear'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     382 |         data->domain = devm_irq_domain_create_linear(dev, of_fwnode_handle(node),
         |                        ^
   drivers/irqchip/irq-realtek-intc-common.c:382:17: note: did you mean 'irq_domain_create_linear'?
   include/linux/irqdomain.h:443:34: note: 'irq_domain_create_linear' declared here
     443 | static inline struct irq_domain *irq_domain_create_linear(struct fwnode_handle *fwnode,
         |                                  ^
   drivers/irqchip/irq-realtek-intc-common.c:382:15: error: incompatible integer to pointer conversion assigning to 'struct irq_domain *' from 'int' [-Wint-conversion]
     382 |         data->domain = devm_irq_domain_create_linear(dev, of_fwnode_handle(node),
         |                      ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     383 |                                                      32 * desc->bank_num,
         |                                                      ~~~~~~~~~~~~~~~~~~~~
     384 |                                                      &realtek_intc_domain_ops, data);
         |                                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/irqchip/irq-realtek-intc-common.c:339:22: warning: unused variable 'node' [-Wunused-variable]
     339 |         struct device_node *node = dev->of_node;
         |                             ^~~~
   2 warnings and 3 errors generated.


vim +/node +339 drivers/irqchip/irq-realtek-intc-common.c

c7de2a8082672c James Tai 2026-12-20  334  
c7de2a8082672c James Tai 2026-12-20  335  int realtek_intc_probe(struct platform_device *pdev, const struct realtek_intc_desc *desc)
c7de2a8082672c James Tai 2026-12-20  336  {
c7de2a8082672c James Tai 2026-12-20  337  	struct realtek_intc_data *data;
c7de2a8082672c James Tai 2026-12-20  338  	struct device *dev = &pdev->dev;
c7de2a8082672c James Tai 2026-12-20 @339  	struct device_node *node = dev->of_node;
c7de2a8082672c James Tai 2026-12-20  340  	void __iomem *regs;
c7de2a8082672c James Tai 2026-12-20  341  	struct resource *res;
c7de2a8082672c James Tai 2026-12-20  342  	unsigned int total_subset_num = 0;
c7de2a8082672c James Tai 2026-12-20  343  	int ret, parent_irq = 0;
c7de2a8082672c James Tai 2026-12-20  344  
c7de2a8082672c James Tai 2026-12-20  345  	for (unsigned int i = 0; i < desc->bank_num; i++)
c7de2a8082672c James Tai 2026-12-20  346  		total_subset_num += desc->banks[i].subset_num;
c7de2a8082672c James Tai 2026-12-20  347  
c7de2a8082672c James Tai 2026-12-20  348  	data = devm_kzalloc(dev, struct_size(data, subset_data, total_subset_num),
c7de2a8082672c James Tai 2026-12-20  349  			    GFP_KERNEL);
c7de2a8082672c James Tai 2026-12-20  350  	if (!data)
c7de2a8082672c James Tai 2026-12-20  351  		return -ENOMEM;
c7de2a8082672c James Tai 2026-12-20  352  
c7de2a8082672c James Tai 2026-12-20  353  	data->saved_en = devm_kcalloc(dev, desc->bank_num, sizeof(*data->saved_en), GFP_KERNEL);
c7de2a8082672c James Tai 2026-12-20  354  	if (!data->saved_en)
c7de2a8082672c James Tai 2026-12-20  355  		return -ENOMEM;
c7de2a8082672c James Tai 2026-12-20  356  
c7de2a8082672c James Tai 2026-12-20  357  	data->wake_active = devm_kcalloc(dev, desc->bank_num, sizeof(*data->wake_active),
c7de2a8082672c James Tai 2026-12-20  358  					 GFP_KERNEL);
c7de2a8082672c James Tai 2026-12-20  359  	if (!data->wake_active)
c7de2a8082672c James Tai 2026-12-20  360  		return -ENOMEM;
c7de2a8082672c James Tai 2026-12-20  361  
c7de2a8082672c James Tai 2026-12-20  362  	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
c7de2a8082672c James Tai 2026-12-20  363  	if (!res) {
c7de2a8082672c James Tai 2026-12-20  364  		dev_err(dev, "Failed to get memory resource\n");
c7de2a8082672c James Tai 2026-12-20  365  		return -EINVAL;
c7de2a8082672c James Tai 2026-12-20  366  	}
c7de2a8082672c James Tai 2026-12-20  367  
c7de2a8082672c James Tai 2026-12-20  368  	regs = devm_ioremap(dev, res->start, resource_size(res));
c7de2a8082672c James Tai 2026-12-20  369  	if (!regs) {
c7de2a8082672c James Tai 2026-12-20  370  		dev_err(dev, "Failed to ioremap shared memory\n");
c7de2a8082672c James Tai 2026-12-20  371  		return -ENOMEM;
c7de2a8082672c James Tai 2026-12-20  372  	}
c7de2a8082672c James Tai 2026-12-20  373  
c7de2a8082672c James Tai 2026-12-20  374  	data->base = devm_regmap_init_mmio(dev, regs, &realtek_intc_regmap_config);
c7de2a8082672c James Tai 2026-12-20  375  	if (IS_ERR(data->base)) {
c7de2a8082672c James Tai 2026-12-20  376  		dev_err(dev, "Failed to init regmap\n");
c7de2a8082672c James Tai 2026-12-20  377  		return PTR_ERR(data->base);
c7de2a8082672c James Tai 2026-12-20  378  	}
c7de2a8082672c James Tai 2026-12-20  379  
c7de2a8082672c James Tai 2026-12-20  380  	data->desc = desc;
c7de2a8082672c James Tai 2026-12-20  381  
c7de2a8082672c James Tai 2026-12-20 @382  	data->domain = devm_irq_domain_create_linear(dev, of_fwnode_handle(node),
c7de2a8082672c James Tai 2026-12-20  383  						     32 * desc->bank_num,
c7de2a8082672c James Tai 2026-12-20  384  						     &realtek_intc_domain_ops, data);
c7de2a8082672c James Tai 2026-12-20  385  	if (!data->domain)
c7de2a8082672c James Tai 2026-12-20  386  		return -ENOMEM;
c7de2a8082672c James Tai 2026-12-20  387  
c7de2a8082672c James Tai 2026-12-20  388  	for (unsigned int i = 0; i < desc->bank_num; i++) {
c7de2a8082672c James Tai 2026-12-20  389  		const struct realtek_intc_info *info = &desc->banks[i];
c7de2a8082672c James Tai 2026-12-20  390  
c7de2a8082672c James Tai 2026-12-20  391  		for (unsigned int j = 0; j < info->subset_num; j++) {
c7de2a8082672c James Tai 2026-12-20  392  			ret = realtek_intc_subset(pdev, data, i, j, parent_irq);
c7de2a8082672c James Tai 2026-12-20  393  			if (ret < 0) {
c7de2a8082672c James Tai 2026-12-20  394  				dev_err(dev, "failed to init bank %u subset %u: %d\n",
c7de2a8082672c James Tai 2026-12-20  395  					i, j, ret);
c7de2a8082672c James Tai 2026-12-20  396  				goto irq_domain_cleanup;
c7de2a8082672c James Tai 2026-12-20  397  			}
c7de2a8082672c James Tai 2026-12-20  398  
c7de2a8082672c James Tai 2026-12-20  399  			parent_irq++;
c7de2a8082672c James Tai 2026-12-20  400  		}
c7de2a8082672c James Tai 2026-12-20  401  	}
c7de2a8082672c James Tai 2026-12-20  402  
c7de2a8082672c James Tai 2026-12-20  403  	platform_set_drvdata(pdev, data);
c7de2a8082672c James Tai 2026-12-20  404  
c7de2a8082672c James Tai 2026-12-20  405  	return 0;
c7de2a8082672c James Tai 2026-12-20  406  
c7de2a8082672c James Tai 2026-12-20  407  irq_domain_cleanup:
c7de2a8082672c James Tai 2026-12-20  408  	realtek_intc_teardown_irqs(data, dev, parent_irq);
c7de2a8082672c James Tai 2026-12-20  409  
c7de2a8082672c James Tai 2026-12-20  410  	return ret;
c7de2a8082672c James Tai 2026-12-20  411  }
c7de2a8082672c James Tai 2026-12-20  412  EXPORT_SYMBOL_GPL(realtek_intc_probe);
c7de2a8082672c James Tai 2026-12-20  413  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
