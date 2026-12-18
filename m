Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588240;
	b=mqoRwGdyWDisSwIx8OZ8kXE8nC7xY/Vp26Iqnan2M/2ENsMAzQgK++Tosm5YdXNbQ3t4
	 WVaNZ5Iyc7VSGWQg3Y/LquOxoGvmRM11VNVcqt2Bd6Cjuv+74Jw7X7PVUikmp5Vsg/IAB
	 8GHpgtbwvWu3OAQL2pDZZaV5wYabqsAY82IiyAQyY12Yp0BFpodr3mFIOnuAwlt3D4mzE
	 1rjvOIuZqRtqMejZ9Ac/68MLazLqiEfqbHYCn5gfMi/fZ19v9Od2pJ08aXrDPBfs8MZbG
	 DlliSb8hNnIMc8slyI6itdelX3XErO0WX9ormoDoJj+EIkDOWUNW18V9nbuFRB/wXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588240;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dJ5Y8GKI6wB3wkwHnFWrJAVew5FWLT57y/iPHLqFLe0=;
	b=T9MAXAqNC1nP5AyyUUQVRFhCJOeH6+syRHRD6TyOF+qEryYc+YsfFbMvgTF3lhA76KAX
	 pZ+7ZrTt5vUWSrT8IAC/3M4NkO4tW9EOjv758cqj9m0MVisTIhw54EZdSwTmU/+8NQTLb
	 oS359GDvtuHf2a3xZVfSOnjWIyj13IPF4pNNHQjDSO2FmuPGnxzWmgwMBSqwy3TrMpPha
	 fNNnD9k0pioj7YGC1tQnDw/lu1VyuaffOkjEB8G4MOc/gHdSDgxDOF82RM7l3bolW1frR
	 Gqxcj4sleM/haROOlR3yc8JExhGw6hAszzmrj8NGc/cLEL1ErgeM40uuQ7FiyLEcdwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EZoqWRE1;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B42606A32D;
	Fri, 18 Dec 2026 10:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B42606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EZoqWRE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797588239; x=1829124239;
  h=date:from:to:cc:subject:message-id;
  bh=dJ5Y8GKI6wB3wkwHnFWrJAVew5FWLT57y/iPHLqFLe0=;
  b=EZoqWRE1y4F8PQLYfrqtQoAZm8AN/GBGF8GTPk7P6iqtZNn23A3HhnX/
   MMKsQHsVEN6KYyT5ldUqY+mQCtDrYcyS6tzOIVXEs1yRqol6wQ1djx8go
   rDhgmIq1zSuMlze+2Ybwhebj1tUcZKfkg9jvu6u6ZTp/wITr2uKhWmYx1
   Mvgc2Szic/1gM/S0Z1o8AJJExEoGdrAssRZxlbAdcjypVW8RHh5nk5AX1
   3BFxYIxz0LtfvfZDnhc0mgcGGrYvywozboRGAEkgBpjIR2IsvNI4G+fob
   xuu+zlVr0+wlK26T+ArJJEyfyq1fV3yspIkAS5UIglJv7C/T2G91V2WEp
   g==;
X-CSE-ConnectionGUID: UZyOMZ0nQhmgcSEKb9N1Xw==
X-CSE-MsgGUID: MV3V/w+PQMWEDhsX9HWgjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6747467"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6747467"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:03:58 -0800
X-CSE-ConnectionGUID: JZ8qJtbKSuSkaPHp/AK8OQ==
X-CSE-MsgGUID: lFbQ9EpCRkKJbFvog+6NZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18086797"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 18 Dec 2026 02:03:57 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeUob-000000004Y5-41jT;
	Fri, 18 Dec 2026 10:03:53 +0000
Date: Fri, 18 Dec 2026 11:02:55 +0100
From: kernel test robot <lkp@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Arvind Yadav <arvind.yadav@intel.com>
Subject: [linux-next:master 12659/22923]
 drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of
 constant 18446744073709551 with expression of type 'u32' (aka 'unsigned int')
 is always false
Message-ID: <20261218105759.VRXzBhcy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

Hi Tejas,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
commit: 13c06626da71b9c87587ca4af60aba9937832241 [12659/22923] drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
config: x86_64-randconfig-2002-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218105759.VRXzBhcy-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218105759.VRXzBhcy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218105759.VRXzBhcy-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of constant 18446744073709551 with expression of type 'u32' (aka 'unsigned int') is always false [-Werror,-Wtautological-constant-out-of-range-compare]
    1223 |         if (val > MAX_JIFFY_OFFSET / HZ)
         |             ~~~ ^ ~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +1223 drivers/gpu/drm/xe/xe_configfs.c

  1211	
  1212	static ssize_t bad_page_decay_secs_store(struct config_item *item,
  1213						 const char *page, size_t len)
  1214	{
  1215		struct xe_config_group_device *dev = to_xe_config_group_device(item);
  1216		u32 val;
  1217		int ret;
  1218	
  1219		ret = kstrtou32(page, 0, &val);
  1220		if (ret)
  1221			return ret;
  1222	
> 1223		if (val > MAX_JIFFY_OFFSET / HZ)
  1224			return -EINVAL;
  1225	
  1226		guard(mutex)(&dev->lock);
  1227		if (is_bound(dev))
  1228			return -EBUSY;
  1229	
  1230		dev->config.bad_page_decay_secs = val;
  1231	
  1232		return len;
  1233	}
  1234	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
