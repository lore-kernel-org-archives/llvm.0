Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525219;
	b=OE9IIrTeCKWJxnEuuZgNtKVcIo/vPvPidihqCC4gW5JwFzFd3fLX3oAaJwczsPgoydPO
	 i/aZIM1FNswAJRKYQz3s7O7YEz91p7ryWltxqzJ/Gz5OV2wFGopUt0i4dWVn+7JBfEZ6P
	 SX+ran0c1tW453rrw3WcVJf8kOess1qOPKJUVWUWieg2XBavc3I+ak3GdiDR2dBhXu5OK
	 k5lL0Fe/sQauJ8nLTHf2PZs2urd54TQzm3g65qt7Rc43q8nZG1lDqc/bdbZzWq/De77iD
	 mo+wT1TCC/d+Jg/2wpE8+b/t8dhXdUlqN9/BsLlD7WEKprp/J3TdhFjFjBjFBCEEtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525219;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uFVv7MZPZhYGYjn7bCCpl2ugU7JjaIva9JVZLF4TZ+o=;
	b=h4qz3PfEAgFVbncAI/eL01baqT46ZJQTR1lTXz0mqqs55BGgNxVp2PwtYUmYUOG5tMbD
	 C7M5S4wb2bcJXzm5KiG6BgzVImZZx7fPtdDXBv26XvS5NQZOjZuaGDGNn3OkDjveXYuUf
	 rKLEafoHPlRPqIubgXf2B/yDXs/qleOq/S2fpAloWWMTg+DpXZPCq1dybn2mQyqJQ1dC9
	 16172zwszhvQq34IhSRUIipTD6lIYOqUov0LrJqBncWPTN+PowqSPVnSacjRv8Xaf2k1q
	 7CPsm3ZIblhpMSUnvoTDAjinpULB3Swq/NSOZPDYR3Ze3iNrCSiYqwNvS05OevBjn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q5WoSkP1;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ACC606A31F;
	Tue, 29 Dec 2026 06:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ACC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q5WoSkP1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798525219; x=1830061219;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uFVv7MZPZhYGYjn7bCCpl2ugU7JjaIva9JVZLF4TZ+o=;
  b=Q5WoSkP1yGVwZ2qm/JPSf1UgiggurQoWEHnebvTyXHZ2rhGPBzd+XMYE
   cb+TiEQKzInHClJdi+0238NWDzkgTZnW76oCpKw655flDO5MFyjEJij8r
   j59WibT89WAPtI0YtynwuDwQnZez1KfNBoRc6VuTFlohKlA7hLovJVFdY
   f/8ltgFLL954+lPP0Oh5sJ7O8pHK6nGFj55r3V3t2YMCYS0iUuyOQdbMt
   XQI/7TbPMMoWrhSx+fTIt14kAQYCCOjcGz/KfFmpo9sag9WBY0qWu7jH8
   jJVbR/nufWhFhasFAUwrRbEq64prTJ2UAEEhXkXUOjcHyaTToqUCRSfts
   A==;
X-CSE-ConnectionGUID: 9QgDg6gfQBuhcnA18Cj12A==
X-CSE-MsgGUID: 16QT/34rS22edZpWkX9IEg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7493794"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7493794"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:20:18 -0800
X-CSE-ConnectionGUID: yIBd2TaDQm2om3RteTXQUQ==
X-CSE-MsgGUID: tXH3VCa3QcCMA+S0T4tCwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20693987"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 28 Dec 2026 22:20:15 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiQZA-00000000GGk-3uOy;
	Tue, 29 Dec 2026 06:20:12 +0000
Date: Tue, 29 Dec 2026 14:19:30 +0800
From: kernel test robot <lkp@intel.com>
To: Cong Nguyen <congnt264@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] intel_th: Free IRQs before removing subdevices and
 on alloc error
Message-ID: <20261229140900.oPGT9aN4-lkp@intel.com>
References: <20261228151934.454791-1-congnt264@gmail.com>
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
In-Reply-To: <20261228151934.454791-1-congnt264@gmail.com>

Hi Cong,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Cong-Nguyen/intel_th-msu-Cancel-msc-work-on-remove/20261228-221934
base:   linus/master
patch link:    https://lore.kernel.org/r/20261228151934.454791-1-congnt264%40gmail.com
patch subject: [PATCH 1/2] intel_th: Free IRQs before removing subdevices and on alloc error
config: x86_64-rhel-9.9-rust (https://download.01.org/0day-ci/archive/20261229/20261229140900.oPGT9aN4-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229140900.oPGT9aN4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229140900.oPGT9aN4-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/hwtracing/intel_th/core.c:949:1: warning: unused label 'err_chrdev' [-Wunused-label]
     949 | err_chrdev:
         | ^~~~~~~~~~~
   1 warning generated.


vim +/err_chrdev +949 drivers/hwtracing/intel_th/core.c

aac8da65174a35 Alexander Shishkin 2019-05-03  869  
39f4034693b7c7 Alexander Shishkin 2015-09-22  870  /**
39f4034693b7c7 Alexander Shishkin 2015-09-22  871   * intel_th_alloc() - allocate a new Intel TH device and its subdevices
39f4034693b7c7 Alexander Shishkin 2015-09-22  872   * @dev:	parent device
73656a6ab6d428 Randy Dunlap       2025-01-10  873   * @drvdata:	data private to the driver
db73a059de00ee Alexander Shishkin 2019-05-03  874   * @devres:	resources indexed by th_mmio_idx
73656a6ab6d428 Randy Dunlap       2025-01-10  875   * @ndevres:	number of entries in the @devres resources
39f4034693b7c7 Alexander Shishkin 2015-09-22  876   */
39f4034693b7c7 Alexander Shishkin 2015-09-22  877  struct intel_th *
a525ed1787abfc Alexander Shishkin 2021-04-14  878  intel_th_alloc(struct device *dev, const struct intel_th_drvdata *drvdata,
62a593022c3238 Alexander Shishkin 2019-05-03  879  	       struct resource *devres, unsigned int ndevres)
39f4034693b7c7 Alexander Shishkin 2015-09-22  880  {
62a593022c3238 Alexander Shishkin 2019-05-03  881  	int err, r, nr_mmios = 0;
39f4034693b7c7 Alexander Shishkin 2015-09-22  882  	struct intel_th *th;
661b0df8489a35 Alexander Shishkin 2017-08-23  883  
bf4afc53b77aea Linus Torvalds     2026-02-21  884  	th = kzalloc_obj(*th);
39f4034693b7c7 Alexander Shishkin 2015-09-22  885  	if (!th)
39f4034693b7c7 Alexander Shishkin 2015-09-22  886  		return ERR_PTR(-ENOMEM);
39f4034693b7c7 Alexander Shishkin 2015-09-22  887  
0f373e6d91b9dd Christophe JAILLET 2024-04-14  888  	th->id = ida_alloc(&intel_th_ida, GFP_KERNEL);
39f4034693b7c7 Alexander Shishkin 2015-09-22  889  	if (th->id < 0) {
39f4034693b7c7 Alexander Shishkin 2015-09-22  890  		err = th->id;
39f4034693b7c7 Alexander Shishkin 2015-09-22  891  		goto err_alloc;
39f4034693b7c7 Alexander Shishkin 2015-09-22  892  	}
39f4034693b7c7 Alexander Shishkin 2015-09-22  893  
39f4034693b7c7 Alexander Shishkin 2015-09-22  894  	th->major = __register_chrdev(0, 0, TH_POSSIBLE_OUTPUTS,
39f4034693b7c7 Alexander Shishkin 2015-09-22  895  				      "intel_th/output", &intel_th_output_fops);
39f4034693b7c7 Alexander Shishkin 2015-09-22  896  	if (th->major < 0) {
39f4034693b7c7 Alexander Shishkin 2015-09-22  897  		err = th->major;
39f4034693b7c7 Alexander Shishkin 2015-09-22  898  		goto err_ida;
39f4034693b7c7 Alexander Shishkin 2015-09-22  899  	}
62a593022c3238 Alexander Shishkin 2019-05-03  900  	th->irq = -1;
39f4034693b7c7 Alexander Shishkin 2015-09-22  901  	th->dev = dev;
3321371b5d6484 Alexander Shishkin 2017-08-18  902  	th->drvdata = drvdata;
39f4034693b7c7 Alexander Shishkin 2015-09-22  903  
db73a059de00ee Alexander Shishkin 2019-05-03  904  	for (r = 0; r < ndevres; r++)
62a593022c3238 Alexander Shishkin 2019-05-03  905  		switch (devres[r].flags & IORESOURCE_TYPE_BITS) {
62a593022c3238 Alexander Shishkin 2019-05-03  906  		case IORESOURCE_MEM:
62a593022c3238 Alexander Shishkin 2019-05-03  907  			th->resource[nr_mmios++] = devres[r];
62a593022c3238 Alexander Shishkin 2019-05-03  908  			break;
62a593022c3238 Alexander Shishkin 2019-05-03  909  		case IORESOURCE_IRQ:
aac8da65174a35 Alexander Shishkin 2019-05-03  910  			err = devm_request_irq(dev, devres[r].start,
aac8da65174a35 Alexander Shishkin 2019-05-03  911  					       intel_th_irq, IRQF_SHARED,
aac8da65174a35 Alexander Shishkin 2019-05-03  912  					       dev_name(dev), th);
aac8da65174a35 Alexander Shishkin 2019-05-03  913  			if (err)
988485d85937c4 Cong Nguyen        2026-12-28  914  				goto err_irq;
aac8da65174a35 Alexander Shishkin 2019-05-03  915  
62a593022c3238 Alexander Shishkin 2019-05-03  916  			if (th->irq == -1)
62a593022c3238 Alexander Shishkin 2019-05-03  917  				th->irq = devres[r].start;
ab832e38e4f0f4 Alexander Shishkin 2019-12-17  918  			th->num_irqs++;
62a593022c3238 Alexander Shishkin 2019-05-03  919  			break;
62a593022c3238 Alexander Shishkin 2019-05-03  920  		default:
62a593022c3238 Alexander Shishkin 2019-05-03  921  			dev_warn(dev, "Unknown resource type %lx\n",
62a593022c3238 Alexander Shishkin 2019-05-03  922  				 devres[r].flags);
62a593022c3238 Alexander Shishkin 2019-05-03  923  			break;
62a593022c3238 Alexander Shishkin 2019-05-03  924  		}
62a593022c3238 Alexander Shishkin 2019-05-03  925  
62a593022c3238 Alexander Shishkin 2019-05-03  926  	th->num_resources = nr_mmios;
a753bfcfdb1f31 Alexander Shishkin 2017-08-10  927  
d7b1787161b78a Alexander Shishkin 2016-02-15  928  	dev_set_drvdata(dev, th);
d7b1787161b78a Alexander Shishkin 2016-02-15  929  
142dfeb2020960 Alexander Shishkin 2016-06-22  930  	pm_runtime_no_callbacks(dev);
142dfeb2020960 Alexander Shishkin 2016-06-22  931  	pm_runtime_put(dev);
142dfeb2020960 Alexander Shishkin 2016-06-22  932  	pm_runtime_allow(dev);
142dfeb2020960 Alexander Shishkin 2016-06-22  933  
a753bfcfdb1f31 Alexander Shishkin 2017-08-10  934  	err = intel_th_populate(th);
a753bfcfdb1f31 Alexander Shishkin 2017-08-10  935  	if (err) {
a753bfcfdb1f31 Alexander Shishkin 2017-08-10  936  		/* free the subdevices and undo everything */
a753bfcfdb1f31 Alexander Shishkin 2017-08-10  937  		intel_th_free(th);
a753bfcfdb1f31 Alexander Shishkin 2017-08-10  938  		return ERR_PTR(err);
a753bfcfdb1f31 Alexander Shishkin 2017-08-10  939  	}
39f4034693b7c7 Alexander Shishkin 2015-09-22  940  
39f4034693b7c7 Alexander Shishkin 2015-09-22  941  	return th;
39f4034693b7c7 Alexander Shishkin 2015-09-22  942  
988485d85937c4 Cong Nguyen        2026-12-28  943  err_irq:
988485d85937c4 Cong Nguyen        2026-12-28  944  	while (--r >= 0) {
988485d85937c4 Cong Nguyen        2026-12-28  945  		if ((devres[r].flags & IORESOURCE_TYPE_BITS) == IORESOURCE_IRQ)
988485d85937c4 Cong Nguyen        2026-12-28  946  			devm_free_irq(dev, devres[r].start, th);
988485d85937c4 Cong Nguyen        2026-12-28  947  	}
988485d85937c4 Cong Nguyen        2026-12-28  948  
aac8da65174a35 Alexander Shishkin 2019-05-03 @949  err_chrdev:
aac8da65174a35 Alexander Shishkin 2019-05-03  950  	__unregister_chrdev(th->major, 0, TH_POSSIBLE_OUTPUTS,
aac8da65174a35 Alexander Shishkin 2019-05-03  951  			    "intel_th/output");
aac8da65174a35 Alexander Shishkin 2019-05-03  952  
39f4034693b7c7 Alexander Shishkin 2015-09-22  953  err_ida:
0f373e6d91b9dd Christophe JAILLET 2024-04-14  954  	ida_free(&intel_th_ida, th->id);
39f4034693b7c7 Alexander Shishkin 2015-09-22  955  
39f4034693b7c7 Alexander Shishkin 2015-09-22  956  err_alloc:
39f4034693b7c7 Alexander Shishkin 2015-09-22  957  	kfree(th);
39f4034693b7c7 Alexander Shishkin 2015-09-22  958  
39f4034693b7c7 Alexander Shishkin 2015-09-22  959  	return ERR_PTR(err);
39f4034693b7c7 Alexander Shishkin 2015-09-22  960  }
39f4034693b7c7 Alexander Shishkin 2015-09-22  961  EXPORT_SYMBOL_GPL(intel_th_alloc);
39f4034693b7c7 Alexander Shishkin 2015-09-22  962  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
