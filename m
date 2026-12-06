Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556478;
	b=fEfEY0W5pRrwn4fWZuuM0iY9FKJSBea3uspKNKZ6Kl+21/9sxhTkc3xDHqhHwgZynY5W
	 qwwxZQRLzVdsw7vwUaRQZI/sCaG/bImSCGzCv8TtzuLWw5f5q0Ouhw9u3DODqt/GTMzli
	 VFuA49wx9FjY61AtZWMzgdRuJMc1mZK1Ygxss2MQ+jiVtbUS6vTyW0ofoWQyLbZtrRq4m
	 Y6230Q78Z8MZA4+2t1cn7dUd7mGRAPJYdmfCohrzLlLF4/A29sojMbJRBsFVBQ9mOdkCp
	 kfsTpKT87+pjh0H8jtbbT0bRbJEG1fifQqyQ7ixryEA7De8nUozVUdyznyElzskuPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xiNzXwylq6dRDGoCPg6jpVJY4s/zBkcBq9KpYegPAJs=;
	b=ZO4DQbn7eNXno2dG/ZZzpIpZr6e4XW+GwL4r/jpaM6f7Ll6g7Myg4i9pL9Jw20Ze0v0a
	 lDkBAC2LdwW6MbDIu3eHsZq6wv7Sl2gGbJbEtx1Iv5cdAdFYsOU8uA32kQrE6pNGI1k7/
	 Z2Y3twtnmC17gDEAJQSI6nVPOXiOBOgoEbqTAn33jpXWfbr176dNNz41MXS2LIcuXGScX
	 X5xs08tT8hKxekHDv0zYPp1yZZY/vfgn+7QqCkszmkFk0RLkavIOkamtlbNaiakH7f8wM
	 qD7bCgQ0ZBTymT17qk8zY2o4l7r8qdHEaUN5cr4SkrK31nLwOr1BMk2u3TNVNAqfSrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m3lm0Sft;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EC3606A6AA;
	Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EC3606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m3lm0Sft
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556478; x=1828092478;
  h=date:from:to:cc:subject:message-id;
  bh=xiNzXwylq6dRDGoCPg6jpVJY4s/zBkcBq9KpYegPAJs=;
  b=m3lm0SftzV3nIhTVDUUCZ7tymw5ik3+glQdwuGzx9OTt8xUe9u7I2nis
   48kz2d4aXWRx1/DqYaW1/kCpwQIC9uHyZSAJCZcSt7o2vmFrrFsOvXCJr
   pCRW7N3B6XGd1tYpG7/I+uasEgeeZUXi9Ni40pfQZHiChfJK+v7uYsEXL
   lyXawBPTkBnymQ0lPew5frNdGAsL4jjLW5LrnleYZ/pkCxeQ3mpmIXMor
   k+Uw+DDwZMrAzHF3SNyJnh10xgt3AEhm7SB3oos7DR+ZUe5rDAZW76Z86
   mSYISNxUi7PPrPCZF95aZTVd7UH0feqvDafLNrxNbkW9sOrQdZVeLwHqo
   Q==;
X-CSE-ConnectionGUID: pTq1oESXQ3Gt1yXYCowoOg==
X-CSE-MsgGUID: ALP5fcfkT6GR6XqNJQtW8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384254"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384254"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: FnYOGQWeTqeaAnXBYfmhEg==
X-CSE-MsgGUID: 9YcIu1TKTkqI88QIk9yS0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498760"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004tC-2GYs;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:20 +0100
From: kernel test robot <lkp@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 intel-xe@lists.freedesktop.org, Arvind Yadav <arvind.yadav@intel.com>
Subject: [drm-xe:drm-xe-next 1/3]
 drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of
 constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int')
 is always false
Message-ID: <20261204092810.25U3Dy0o-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   d7746fe25405987f3ff9e28c17474edd8ce662b6
commit: 13c06626da71b9c87587ca4af60aba9937832241 [1/3] drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
config: x86_64-randconfig-2001-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204092810.25U3Dy0o-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204092810.25U3Dy0o-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204092810.25U3Dy0o-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/xe/xe_configfs.c:1223:10: error: result of comparison of constant 46116860184273879 with expression of type 'u32' (aka 'unsigned int') is always false [-Werror,-Wtautological-constant-out-of-range-compare]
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
