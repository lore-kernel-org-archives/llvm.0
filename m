Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719940;
	b=p5SVEuvl524584jVpY7Ab1mwfggJ/YvTla6upSgbKXDzcrEt9qAOvYN60CMAPSyhz3RD
	 mhCLUfq0lXofP5eNLHqTqnv/fpsrzkcaQlabnyMy+jzB2JL+GZlsSvfqSuA0lJKXrJd51
	 FQel+Z2t9rZ2ROyUimgosW7IjY59Rm7LvRe5xsJcj3oAE3GCa4XhgRZ5k0cs6mIoAvce1
	 KJ9TKEmTvgdds8vTxRKF5Sp+bjPN3l4mcxlnXwehyUYk+QiM4SQvrCOeehNMaiF4M5sPy
	 EfE90m4PBxjlZrkapTQMUkoNjVGPajOIEHyNIMx8EmQTTo5YElVJ/oCSPz9TxgYzSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719940;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nV6uDSfVZwh0rSsgNRBi8ZA4ufadooCmXAwUhv1hFBE=;
	b=yZg8WNqP/jHg11jya7MpJV0hRbhR7N9yfBIuAuvjBxEqpRkel8t8uaUBcuG7g+BRsBLy
	 3qhz+EkmApeB1tDnuZCMFI+X75uU7g7Ftsid/3meQorGyadtWE0HjFv2hEQQod9sGPF02
	 iCwTubj8pKiqFIFwKKGDNR9AwCDL6zXrC+HW1XKMjq0zw4oHmoxe1hEBGNy5gNZTWbbPe
	 LFeX0PuR7ozBYf38XZvMK2hWwl7B/jqp+10weF2/pBFi75jG+9x+VS6G7ZFFOFNpxeraT
	 7wwcc2jz7y33rOTMimmrzQZGUoBbz+6RXvLiR+1mk2Qk3pXCIOhWuqMef0jMnqK+/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jK5rlCXO;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D67606A32F;
	Tue,  8 Dec 2026 08:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D67606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jK5rlCXO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719940; x=1828255940;
  h=date:from:to:cc:subject:message-id;
  bh=nV6uDSfVZwh0rSsgNRBi8ZA4ufadooCmXAwUhv1hFBE=;
  b=jK5rlCXOlotrJYgnlrQ5URNkfBg9I0QsIoEySWRDMCcvgBQLZc3yfmIC
   vGTJPNuPsN6i1U6ETqwNHaKcjarjgd4XTtYO+M0xa1yqJeMHpUzlvdmIR
   BbcAUtgi02Hmc9mbmGwp8ianNB55fb+BEGyobkTfUJwn6YzDSFa+T+XgU
   +1GEmyd+uaHue0F9xFsAKis7HJODLPnQjMRlpBVNRmcjb2PkUvROavOSp
   K7U4M2VUC3VnrpHRyEJ89QiGyz5yVntiw/+ExuF6J77+L8g8Cto4DuwUF
   jDs5/4PYPEcHj+GgqkS05HZMIELWM3awT1XmTNGiTlJZe2J3wKPLLYBWQ
   Q==;
X-CSE-ConnectionGUID: YMQeHiPLSZGOJjHUHP0G3w==
X-CSE-MsgGUID: Fs/jZ65VTPim8JAx4V9tng==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5663578"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5663578"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:52:20 -0800
X-CSE-ConnectionGUID: gxy9QzntTm+tmAIBhhw0wQ==
X-CSE-MsgGUID: a1eZeNKaTbi/6onxc930TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15219892"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 00:52:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaqvn-000000005pd-2gao;
	Tue, 08 Dec 2026 08:52:15 +0000
Date: Tue, 08 Dec 2026 09:52:14 +0100
From: kernel test robot <lkp@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [linux-next:master 14107/17698]
 drivers/gpu/drm/xe/xe_device_sysfs.c:256:8: warning: unused variable
 'dev_attr_tjmax_fan_control_enable'
Message-ID: <20261208094611.8asDPXSm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   065bc586f60ad077f3887e9d1ebf3b8b9600aecf
commit: 6cd31c727241a30163081afaa736a5066d331a1e [14107/17698] drm/xe: Expose tjmax_fan_control_enable device sysfs
config: x86_64-randconfig-2009-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208094611.8asDPXSm-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208094611.8asDPXSm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208094611.8asDPXSm-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/xe/xe_device_sysfs.c:256:8: warning: unused variable 'dev_attr_tjmax_fan_control_enable' [-Wunused-variable]
     256 | static DEVICE_ATTR_RW(tjmax_fan_control_enable);
         |        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/device.h:253:26: note: expanded from macro 'DEVICE_ATTR_RW'
     253 |         struct device_attribute dev_attr_##_name = __DEVICE_ATTR_RW(_name)
         |                                 ^~~~~~~~~~~~~~~~
   <scratch space>:6:1: note: expanded from here
       6 | dev_attr_tjmax_fan_control_enable
         | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +/dev_attr_tjmax_fan_control_enable +256 drivers/gpu/drm/xe/xe_device_sysfs.c

   233	
   234	static ssize_t
   235	tjmax_fan_control_enable_store(struct device *dev, struct device_attribute *attr,
   236				       const char *buf, size_t count)
   237	{
   238		struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
   239		u32 val;
   240		int ret;
   241	
   242		ret = kstrtou32(buf, 0, &val);
   243		if (ret)
   244			return ret;
   245		if (val > 1)
   246			return -EINVAL;
   247	
   248		guard(xe_pm_runtime)(xe);
   249		ret = xe_pcode_write(xe_device_get_root_tile(xe),
   250				     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
   251				     val);
   252		drm_dbg(&xe->drm, "pcode WRITE_TJMAX_FAN_CONTROL_MODE: val %u, ret %d\n", val, ret);
   253	
   254		return ret ?: count;
   255	}
 > 256	static DEVICE_ATTR_RW(tjmax_fan_control_enable);
   257	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
