Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605106;
	b=4/XogyDVhmCW+IG4jgzm+b1xCQLhwG0T/wrhekxWG+4fttxyDgWbJuGSAeltZPY5L89D
	 Bi9NgNtfVCqr6oilK1Rkf1qtzIDez8KHLxZBo+Wy+9sSy6qxoki+Vu5ey/DZyn0CsrFQ3
	 /R6GqzTpGO+W+dUGejpyAwqHXvCF85aW0+MWvhu0ZeqOWPN/2uLmOkrfUga2DLE2dG6r2
	 j1Gtjgqmi4846wwAlJ1QoB1Wsm9TaBck12afNJQE2bWtZEEX7fEDDfKx7uXAxf3+Jann8
	 luUuo8P5tJHNz0JHqrvM+1bbewB9c44YLXU7CNW3dXF1tBmS5PH/7CM++5lJroWcK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605106;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=C/RwcJk4LlK8I9mDKQ+u6Rs8nZMIpywkMETKvwEg6E0=;
	b=xnvOIKlf1I3USdRE1qDHMM+iEDi8WPrQpxlvOc7L3dtJ9R9dzzIGn/rfv9COjPHaW28m
	 LIcRrkQ2UJCapFujsnWTM4mejapC9cv+6hzK30IRiLsGx+liekfJTxtTlfWL9nlA7lS7b
	 Vhm7gDzXKfPXaDjYibgPDJcQ5Wf5o7PuwbJu7Awt9B1l2hpCa40I6MJwj5MMr867+vlZA
	 oQUlL/jE2fOPNAdG1TmJ4HF2LtZMyXgS2GHW7P9/he8yAUjrwACyAHFx/aSdm4G0FoQwd
	 fhIXZIicp3uHDsOGiZ58nxYA/LAU9GgFXhAOsot/uZWdzfGgN3VLDUVC2GUjjRFEO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BpGgUGsq;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DE0606A334;
	Fri, 18 Dec 2026 14:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DE0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BpGgUGsq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797605106; x=1829141106;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=C/RwcJk4LlK8I9mDKQ+u6Rs8nZMIpywkMETKvwEg6E0=;
  b=BpGgUGsqM+Th1AktiUewaHs6KchSo2TtHnRv0lKoJlmKf3sysVMr509S
   Pv0r2uEnySuK7nsMCVIoiZDafghvoRlXFvwBTP0emRYHsgonq2xCxsf9A
   Dyd5XQANikabtcmNvUJerjNDMR2WxhzbuCuq6LSdILHVpcy5WihgVSTX3
   dkyra6ch0SWhxgqOmRkBhAdAcfByAjIw6ngGPZB0ZwWvn1MEMHhDJj+H2
   ixR92d7Xz89/PDWi5V86WWOnljqpOBwoc7MAdLVFpnS8SOC0j/9y4Yo/5
   q0o5qjFv724jh1eVVpNpfzxsJe292ATtg1B1jo2UYBe2SDcxNI+YhqLL4
   g==;
X-CSE-ConnectionGUID: 3/2eNCUNRaqSw3RNIe+frQ==
X-CSE-MsgGUID: AUsTTGsdStqVAPKdQJS5ow==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6645004"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6645004"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:45:06 -0800
X-CSE-ConnectionGUID: OCi53W/jQ4KMBr030y8pXg==
X-CSE-MsgGUID: aA0JaWnnTpmfI/1tqtr1qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17943686"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 18 Dec 2026 06:45:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeZCd-000000004dJ-1ubH;
	Fri, 18 Dec 2026 14:44:59 +0000
Date: Fri, 18 Dec 2026 15:44:04 +0100
From: kernel test robot <lkp@intel.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	andrew+netdev@lunn.ch, horms@kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com, dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com, Vikas Gupta <vikas.gupta@broadcom.com>
Subject: Re: [PATCH net-next v2 5/8] bnge: keep NQs across open and close
Message-ID: <20261218154113.xT2x6EJb-lkp@intel.com>
References: <20261218055227.1230321-6-vikas.gupta@broadcom.com>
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
In-Reply-To: <20261218055227.1230321-6-vikas.gupta@broadcom.com>

Hi Vikas,

kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Vikas-Gupta/bnge-rename-bnge_napi-to-bnge_nq_info-and-bnapi-to-bnq/20261218-112218
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261218055227.1230321-6-vikas.gupta%40broadcom.com
patch subject: [PATCH net-next v2 5/8] bnge: keep NQs across open and close
config: riscv-randconfig-2003-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218154113.xT2x6EJb-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218154113.xT2x6EJb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218154113.xT2x6EJb-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/net/ethernet/broadcom/bnge/bnge_netdev.c:3138:13: error: call to undeclared function 'bnge_nq0_vector'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3138 |         enable_irq(bnge_nq0_vector(bn));
         |                    ^
   drivers/net/ethernet/broadcom/bnge/bnge_netdev.c:3138:13: note: did you mean 'bnge_nq_vector'?
   drivers/net/ethernet/broadcom/bnge/bnge_netdev.c:1461:21: note: 'bnge_nq_vector' declared here
    1461 | static unsigned int bnge_nq_vector(struct bnge_net *bn,
         |                     ^
   drivers/net/ethernet/broadcom/bnge/bnge_netdev.c:3432:24: error: call to undeclared function 'bnge_nq0_vector'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3432 |         unsigned int vector = bnge_nq0_vector(bn);
         |                               ^
   2 errors generated.


vim +/bnge_nq0_vector +3138 drivers/net/ethernet/broadcom/bnge/bnge_netdev.c

  3130	
  3131	/* Hand NQ0 from nq0_work to NAPI. NQ0's NAPI was already enabled by
  3132	 * bnge_enable_napi(). The caller keeps NQ0's IRQ disabled; it is re-enabled
  3133	 * here.
  3134	 */
  3135	static void bnge_nq0_wq_to_napi(struct bnge_net *bn)
  3136	{
  3137		set_bit(BNGE_STATE_NQ0_NAPI, &bn->state);
> 3138		enable_irq(bnge_nq0_vector(bn));
  3139	}
  3140	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
