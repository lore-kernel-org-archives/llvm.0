Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=bdcoXoOKHCY9yiM4MjqBVbSGTRlTfw4kLIOsXVR/Vbp9pVDW65OzWyC9y2/vYmR8D/Qa
	 3dbjsYGZgaNqf9BOFloRRD4E70Ue7kFjK9CFr0Ff1YrvQ9VCEG2ZMr8cnNVy+S880tquO
	 2p8i6xQEMKrjxfZzTXshF/bpC3dNgaUWc/B9NFIKgIs05rX5BQRPkl/kUguUCvaYhR7iQ
	 WI1r9X1RUoaZMBK7eiM41fIlIWcu5Qr6ScbUigw/NTiU8U4YYHyxZPV+xQyUcnYtdTQH6
	 YOAUlYNX6JJoS8oggT8G7MbjimQoSZOhgYwXLYJ2PbJAIgJUwKAAAstnZUjPrbz1pvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iDkmKw+pWpWkZNxOcYYicyYw35czfJZnsUPbpXRTrvE=;
	b=JEkP+JrIf4tDfwtyCuMwqhET3mivEkgSn9k6Ek8RINHKy/GjBiaKnpeS2U1rKDF6nm17
	 mt8FRn5VtJWeGJMkuGf5ZM4c0gB5bTjKv3wdgNCK1YaqPRAZdpPvDR0q05Jv+gMaNwQgm
	 04abZNDXAqCyGxJkYhE5we30HRD/VAQDjn0+vodrt+ZNdXyRzpYMNr3rf6YHvV0L4Zw9E
	 XpEp/YP4UZMH1C+95XijF83ZMbgUY2y+pGhEp4TELf4Rv9sj0ygSyvxVWPShLQsf8kfYm
	 uFQjB+11Mr2EBxAfPiWvLQuCk3bWyh1ioUWr1PH9LmmIXVovSPVvrcVtgXaW3elUV8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jkrCgPzn;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A27606A68D;
	Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A27606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jkrCgPzn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464564; x=1828000564;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iDkmKw+pWpWkZNxOcYYicyYw35czfJZnsUPbpXRTrvE=;
  b=jkrCgPznOoQFM5jzHiiRR2VS7gpm1256b/wW7Oi4HXSIjI7C36/mCWPH
   6P6S7m6pzXI73+ZyM8m86sBdC+hvQi4xavfX7VH1Sb3wcPejH0bzz1iaU
   npj4KTtL6b2dxVlvzd0VOoDmn2Ip0RkPyS2kQo6sHqL+/bwNkpAZCBzIg
   t63W/8F+ff1O0CWlnqgQ2+0B241qWHlgd6Xh5mcJeU5VF2p2QQn0wRkQI
   UB6OJomOnJdplTTWmIQcQmJAyafBzIGw7jgoNAa3L/mzvZu2oNgHjaHKa
   N76NL8YO1sGvf/NyNAx5W5vghZ3S+HQUP1jGOy+uC112uJtkVY3t5wVEA
   g==;
X-CSE-ConnectionGUID: 4lxo3wQvQlyZaEt/MrvRCQ==
X-CSE-MsgGUID: MWMHVWo/SOelsbE48EYo+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457053"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457053"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: /Zzap5/aSr+RqqeGCFUJ2Q==
X-CSE-MsgGUID: HqQZjkzbRFGHHgiVQoh14Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169144"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1R-2uAZ;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:54:56 +0800
From: kernel test robot <lkp@intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	derekjohn.clark@gmail.com, i@rong.moe, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for
 common WMI implementation
Message-ID: <20261204204204.q82KETVp-lkp@intel.com>
References: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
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
In-Reply-To: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>

Hi Mark,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mark-Pearson/platform-x86-lenovo-think-lmi-Convert-name-arrays-to-pointers/20261203-212010
base:   linus/master
patch link:    https://lore.kernel.org/r/20261204022032.3074618-6-mpearson-lenovo%40squebb.ca
patch subject: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for common WMI implementation
config: i386-randconfig-1006-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204204204.q82KETVp-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204204204.q82KETVp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204204204.q82KETVp-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/platform/x86/lenovo/tlmi-config.c:73:66: error: call to undeclared function 'MKDEV'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      73 |         td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
         |                                                                         ^
   1 error generated.


vim +/MKDEV +73 drivers/platform/x86/lenovo/tlmi-config.c

    52	
    53	static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
    54	{
    55		struct component_match *match = NULL;
    56		guid_t tlmi_attr_guid;
    57		struct think_lmi *td;
    58		int ret;
    59	
    60		guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
    61	
    62		/* At minimum need to support BIOS settings */
    63		if (!wmidev_exists(&tlmi_attr_guid))
    64			return -EOPNOTSUPP;
    65	
    66		td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
    67		if (!td)
    68			return -ENOMEM;
    69	
    70		td->config_wdev = wdev;
    71		dev_set_drvdata(&wdev->dev, td);
    72	
  > 73		td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
    74					      NULL, "%s", "tlmi");
    75		if (IS_ERR(td->class_dev))
    76			return PTR_ERR(td->class_dev);
    77		dev_set_drvdata(td->class_dev, td);
    78	
    79		/* Register the other components */
    80		tlmi_attr_match_add(&wdev->dev, &match);
    81	
    82		ret = component_master_add_with_match(&wdev->dev, &aggregate_ops, match);
    83		if (ret)
    84			device_unregister(td->class_dev);
    85	
    86		return ret;
    87	}
    88	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
