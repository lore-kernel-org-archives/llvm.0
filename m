Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754595;
	b=w3JDuIWpBlfLJ+gmgdwYq9YyoE3kpobsKHEInaiojij9SxEBQvq9k4auRwgsa3aVl5yb
	 GvT9rJJrgRBx0bNjKKY+e36AXdHUVUK0oQIotzY9ucXQKf2pd3e0Gp/K9+N8L4XFHSNu1
	 ucY3uKQjNEfa2/RqUUygbWNxahzLjy3pLaB+iXypX0171mUF33XKhPxb37O8YkGLqjP60
	 FLGewxIhPwAFgVi08pKoj9xTaGPqUhXF+obyWbo0sjW6Aa7zqu4T9wjbY67r+ZA65XUFF
	 4yU40J9GwQeEkHJhrZ0I4QO7UNRoV5YslZ4HLhKmwQkJIuubnvEKibpaVP94KUPbY5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OUQvv56zAixDX3FDyg0WUmCnRMnl0ELy9yNzS94C4JI=;
	b=fKEgiw2QjrRYHrAYz3ncqOHeb7P0HKxrhN7ocvder+c1SbBTu5YhEhjst1y857rmJfG6
	 dEqVz6zKjDLXYlZBxq8LnwjfwS/WIvbf/XwsGrxf9KDaEe2PVzWcfC0OnPbQiDV0XAceg
	 X+wSXGTszvmQumJmFEMtdRQigUVmZGFrW/PFdFc68F3hszRe9JDKNO3bujPoe5ZFAClad
	 L+LKjduVuf5tjrRUafux2AS8nDy1G2/QZIFKDEqnvebJln+Gf+Dwo1uh5fnx9AiR5oQse
	 7vgChbya/6WNiEORUz/E9VN7S4lQY3noWgTKV3dKBee6kWSK49LuecGBReyGstxYWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TkI+KTMw;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9375606A683;
	Thu, 31 Dec 2026 22:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9375606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TkI+KTMw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798754594; x=1830290594;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=OUQvv56zAixDX3FDyg0WUmCnRMnl0ELy9yNzS94C4JI=;
  b=TkI+KTMwsC25O76/1866jQ1Zxh44in5+RuHMuw+lHrUHnh7TgJfXgMfy
   8yhz/ZHC3G983CCyEIcWdH6N2KCGEqr/RlddflcS1eWDZDl5XS2kdYL07
   TcCWG35obWvGT8lwY9uZMZ7CdMCTEOaRAU8aUZ/Vus7VjzuVcSnMmrQ24
   3yqDXQGMC1c7wmcgr9pSOtgVfLklncqKTF2Aza5YhA/qgnsN+qN9k5DZV
   X5B6d0wpoIoXQ+ov3xvNFIQ1TopAccMtLOP6p2ZtyDDI7joph4sBZ966Z
   tVDceI7E/73D+LfVC6f+CJx24P5+ClppoxKUUBe2Hy3dGXe9wEOO7iYL2
   w==;
X-CSE-ConnectionGUID: Bi/P3KrkQyKyX51/SKNZNw==
X-CSE-MsgGUID: 1dMUKZsKTViVhdzskVg00g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7695279"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7695279"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:03:13 -0800
X-CSE-ConnectionGUID: BGq9n7RkRnyVnU8W251qTg==
X-CSE-MsgGUID: /GyhaX+UQ/q7NyaCQIg3Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17756690"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 14:03:10 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjOEl-000000002Wd-2UuD;
	Thu, 31 Dec 2026 22:03:07 +0000
Date: Fri, 1 Jan 2027 06:02:37 +0800
From: kernel test robot <lkp@intel.com>
To: Karthik S <karthik.s@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin
 controller driver
Message-ID: <20270101055206.2g7J5yJl-lkp@intel.com>
References: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>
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
In-Reply-To: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>

Hi Karthik,

kernel test robot noticed the following build errors:

[auto build test ERROR on next-20261229]
[also build test ERROR on linus/master]
[cannot apply to brgl/gpio/for-next v7.4 v7.4-rc7 v7.4-rc6 v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Karthik-S/dt-bindings-pinctrl-qcom-add-QCS615-LPASS-LPI-pin-controller/20261230-121719
base:   next-20261229
patch link:    https://lore.kernel.org/r/20261230064720.2583405-3-karthik.s%40oss.qualcomm.com
patch subject: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin controller driver
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20270101/20270101055206.2g7J5yJl-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project d741ce75768c1989872c791779fc91ab8fbb500a)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101055206.2g7J5yJl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101055206.2g7J5yJl-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:178:32: error: static declaration of 'lpi_pinctrl_pm_ops' follows non-static declaration; behavior is undefined
     178 | static const struct dev_pm_ops lpi_pinctrl_pm_ops = {
         |                                ^
   drivers/pinctrl/qcom/pinctrl-lpass-lpi.h:149:32: note: previous declaration is here
     149 | extern const struct dev_pm_ops lpi_pinctrl_pm_ops;
         |                                ^
   1 error generated.


vim +/lpi_pinctrl_pm_ops +178 drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c

   177	
 > 178	static const struct dev_pm_ops lpi_pinctrl_pm_ops = {
   179		RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
   180	};
   181	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
