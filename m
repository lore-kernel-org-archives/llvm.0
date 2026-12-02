Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196717;
	b=fje7mdGUi2LcDb7AD8x1/9ek5rR4UNrNGCdSCjbOva3a6KlJdQTZhNkuA0PgJoMMVcBi
	 hYDfg04zU8vyIwJWg+kvH6TUUExusG2amGOR4YcGRGWy2fEXtyDptMmODAZgnHc0fKcn7
	 KMcUXphWlKbEFuI3G6H4+0kJSMXe0+Dy5QBieXdkvSMeUAATrMurMKZo02zdQcM+L0v71
	 pxZ725Lj/H84bhybOzL5nHtrpqAsWKUEEZjuB45ILahDYRu2k/W9vMdmrGi7FjUquWjfs
	 tW1MSpezX4MZKMj4gTcJAC/d5oNjk1xDdsjUgPqyjOJMK9VPjU9r9pgwY6kJotnbg6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196717;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 User-Agent;
	bh=z0h47YeRyiJNnjTvb8fKpsEhTX6n/CZpehEiyjddZ48=;
	b=A7m10v9pu3lAEveHywEgCTTger/TBCuQ1Nyign3bBj5KistSe+B2jVNnhYroRfTgnQud
	 IXRe+F2YAM1BZwJ6NPeuD58GCidb0IrGMW84R2lbkwsNeVSqyZqsiuNhYSCoYGytreDxD
	 qd9K63yJLaN9/ItQT5D37HvTxQIIQJNJAWvMCfcPiZ+/c7j3b+43oH59NDasLo/61kZLD
	 CZUQ+TXHvgWk/dgcqdJGXNKTE7LIRVoAJ0Vt1EGgujZveUdaJFLDNSzPbZV1mHXkt9NoH
	 g0X/JuDxN+YgLKXdLNDepujtdxfsS2Qe1fhwwCems2xXZQcjvr9ufW/z+yIf0wbaO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="InibNKR/";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C883C606A323;
	Wed,  2 Dec 2026 07:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C883C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=InibNKR/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796196717; x=1827732717;
  h=date:from:to:cc:subject:message-id;
  bh=z0h47YeRyiJNnjTvb8fKpsEhTX6n/CZpehEiyjddZ48=;
  b=InibNKR/vmnzlYQfbNI9mUMBIefvWfmaULcOn4YLV7jJs/NWP9cIkrM8
   2r/TqLAUHRW/yhORL3sok8WUboVU8rM8s4otFDzTfBTAwvxEDXjcEfl8i
   4sZikGPkzkB81aJ1IuJF4hfvbwK/8paY3qLgxa9dFJ2vBvRtL5ps/gM3V
   FXtElFX3sO2x9fKrAgorLIuprSfk9HSwfQJn535M/1WNJOSpYnz1k4bJn
   Z7ao4qoYcLQQLHon7gk53vky46gbAhubiyA2GzuQsacwURelxVYK+gpgD
   asTQIIJLlCb9xas3zuIwhZ+e7S63ukcUXhZsn5z8iegZ5EApB0c46roI4
   w==;
X-CSE-ConnectionGUID: 76G460GoSFKfaBx3jHC20Q==
X-CSE-MsgGUID: Z3Cc/r0CTCeQQFoZTS3awQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4959886"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4959886"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:31:56 -0800
X-CSE-ConnectionGUID: aGfw0VgETkq8tBiO0xT5Tg==
X-CSE-MsgGUID: VFYuTzI9S0SzDRzs/FTREQ==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13775792"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Dec 2026 23:31:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYeoi-000000002rk-2AEM;
	Wed, 02 Dec 2026 07:31:52 +0000
Date: Wed, 02 Dec 2026 08:31:28 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 2/102] drivers/video/fbdev/udlfb.c:370:52:
 error: use of undeclared identifier 'PAGE_SHARED'
Message-ID: <20261202082703.BfMjfwHE-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: eb6b2ab77d828964fbf7bde6695fc2593819ec95 [2/102] hexagon: fix the page table model for the Hexagon VM
config: hexagon-randconfig-2001-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202082703.BfMjfwHE-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202082703.BfMjfwHE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202082703.BfMjfwHE-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/video/fbdev/udlfb.c:370:52: error: use of undeclared identifier 'PAGE_SHARED'
     370 |                 if (remap_pfn_range(vma, start, page, PAGE_SIZE, PAGE_SHARED))
         |                                                                  ^~~~~~~~~~~
   1 error generated.
--
>> drivers/video/fbdev/smscufx.c:806:52: error: use of undeclared identifier 'PAGE_SHARED'
     806 |                 if (remap_pfn_range(vma, start, page, PAGE_SIZE, PAGE_SHARED))
         |                                                                  ^~~~~~~~~~~
   1 error generated.


vim +/PAGE_SHARED +370 drivers/video/fbdev/udlfb.c

8de779dc40d35d3 drivers/video/fbdev/udlfb.c   Rajat Gupta        2026-05-03  342  
4574203f45eb26b drivers/staging/udlfb/udlfb.c Bernie Thompson    2010-02-15  343  static int dlfb_ops_mmap(struct fb_info *info, struct vm_area_struct *vma)
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  344  {
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  345  	unsigned long start = vma->vm_start;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  346  	unsigned long size = vma->vm_end - vma->vm_start;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  347  	unsigned long offset = vma->vm_pgoff << PAGE_SHIFT;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  348  	unsigned long page, pos;
8de779dc40d35d3 drivers/video/fbdev/udlfb.c   Rajat Gupta        2026-05-03  349  	struct dlfb_data *dlfb = info->par;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  350  
5905585103276b7 drivers/video/fbdev/udlfb.c   Thomas Zimmermann  2022-04-29  351  	if (info->fbdefio)
5905585103276b7 drivers/video/fbdev/udlfb.c   Thomas Zimmermann  2022-04-29  352  		return fb_deferred_io_mmap(info, vma);
5905585103276b7 drivers/video/fbdev/udlfb.c   Thomas Zimmermann  2022-04-29  353  
76f92201b821dd2 drivers/video/fbdev/udlfb.c   Thomas Zimmermann  2023-11-27  354  	vma->vm_page_prot = pgprot_decrypted(vma->vm_page_prot);
76f92201b821dd2 drivers/video/fbdev/udlfb.c   Thomas Zimmermann  2023-11-27  355  
04f8afbec37f63f drivers/video/udlfb.c         Tomi Valkeinen     2013-04-18  356  	if (vma->vm_pgoff > (~0UL >> PAGE_SHIFT))
04f8afbec37f63f drivers/video/udlfb.c         Tomi Valkeinen     2013-04-18  357  		return -EINVAL;
04f8afbec37f63f drivers/video/udlfb.c         Tomi Valkeinen     2013-04-18  358  	if (size > info->fix.smem_len)
04f8afbec37f63f drivers/video/udlfb.c         Tomi Valkeinen     2013-04-18  359  		return -EINVAL;
04f8afbec37f63f drivers/video/udlfb.c         Tomi Valkeinen     2013-04-18  360  	if (offset > info->fix.smem_len - size)
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  361  		return -EINVAL;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  362  
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  363  	pos = (unsigned long)info->fix.smem_start + offset;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  364  
5865889fe431941 drivers/video/fbdev/udlfb.c   Ladislav Michl     2018-01-16  365  	dev_dbg(info->dev, "mmap() framebuffer addr:%lu size:%lu\n",
2685cffa9e79927 drivers/staging/udlfb/udlfb.c Bernie Thompson    2010-09-05  366  		pos, size);
2685cffa9e79927 drivers/staging/udlfb/udlfb.c Bernie Thompson    2010-09-05  367  
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  368  	while (size > 0) {
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  369  		page = vmalloc_to_pfn((void *)pos);
f05e0575ed334a2 drivers/staging/udlfb/udlfb.c Greg Kroah-Hartman 2009-06-03 @370  		if (remap_pfn_range(vma, start, page, PAGE_SIZE, PAGE_SHARED))
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  371  			return -EAGAIN;
f05e0575ed334a2 drivers/staging/udlfb/udlfb.c Greg Kroah-Hartman 2009-06-03  372  
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  373  		start += PAGE_SIZE;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  374  		pos += PAGE_SIZE;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  375  		if (size > PAGE_SIZE)
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  376  			size -= PAGE_SIZE;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  377  		else
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  378  			size = 0;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  379  	}
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  380  
8de779dc40d35d3 drivers/video/fbdev/udlfb.c   Rajat Gupta        2026-05-03  381  	vma->vm_ops = &dlfb_vm_ops;
8de779dc40d35d3 drivers/video/fbdev/udlfb.c   Rajat Gupta        2026-05-03  382  	vma->vm_private_data = dlfb;
8de779dc40d35d3 drivers/video/fbdev/udlfb.c   Rajat Gupta        2026-05-03  383  	atomic_inc(&dlfb->mmap_count);
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  384  	return 0;
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  385  }
88e58b1a42f8c1e drivers/staging/udlfb/udlfb.c Roberto De Ioris   2009-06-03  386  

:::::: The code at line 370 was first introduced by commit
:::::: f05e0575ed334a23dad91b8f6ed0ac42a3996b8d Staging: udlfb: clean up checkpatch warnings in udlfb.c

:::::: TO: Greg Kroah-Hartman <gregkh@suse.de>
:::::: CC: Greg Kroah-Hartman <gregkh@suse.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
