Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305935;
	b=iy7YUg/PWKhvsVTV6Vlta5eBZED9gkteEZ/Zn5jcWA1v3MqTO6R2wr5AzadRvYpA4buE
	 4pImolwvd4GyEVTTXN30+ekkNTB0/34A6hPjU9hbjBhvlodm2UwrbZ/rdjUM+OWETepvC
	 jgihq2sDl3/TY4RNta9SJ0jOGUJFNoGVbbjgs+kTWEgj8eFP+wH21QwfxgOEMC3lFvMPI
	 +CrvIzGvRlDr6mgGm1XvBDngTfZYfeRURvFpggnrLrIqOhImbDkx98y3tUo3YjC9NXWt2
	 rqKz9ZPW9ydE2zYI+zW0idKJniKBl0rova+f/WqWe383SshKPaMM+NSuUUNCvLz/HhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305935;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mc1RaXRBJDfsZzpHH42e2oaB7wLx/vvNj+foVanBPt4=;
	b=SSpk2OBQnAzihQYr9i88BvoOKG/D9hrzI12lPO+fDi9/I9EQR4pjp1QvmOV1T5MP0yGe
	 D/+sj8s58r0uxnbECzkg8o/NVku1qnKwA+GR1ZBaU4N2zdS7xEklwtTNjQz8cUeAoHCXO
	 88+9WuG/OlyXBTEcBn9jVOKGeTSd4uD16Fw9ekNKGSHDl3g7pBNH1r0dBPQBivrWUBnvN
	 X64CCzQP9k63ZHRbzKK/e9MXv6oqFYMnatk2H1Ml7WXDwhkkD7aCs4WKcucvqVSMUipOu
	 2EZHFmUYS4wUawDiw75B43PSzMz6RGUTvSAAmZI3rNarj4poUVg5hDmx0jacoqcok+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=anb9X2IE;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C79F606A31A;
	Sat, 26 Dec 2026 17:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C79F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=anb9X2IE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798305934; x=1829841934;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mc1RaXRBJDfsZzpHH42e2oaB7wLx/vvNj+foVanBPt4=;
  b=anb9X2IE/wdac4pdI2cFUNIeLJH0KRrX4LGyrEF+RR/LMTj05LqbGvhS
   czP8wXc8WKPeWxbd0WqCPfLbyM1pmb6fFxIQ3ilZ9pd8w9lJkOEHrvqbO
   AUFNsGIfYlcC5XR6SA5B5XkVRMFOnAFGmnNSOOFB8lSrVG8jZL57//V65
   KsFgFUQ0DtTSZttTnRUfikuDFoNydPDBvjiEPRcXO+rCKmcEwTHaaWSGu
   66ZDalkUjq7oLvYcNWnume2OZ5fLT9U2dF29ik4owOQqI/6jmWwTSQJjB
   ynRiaUKkvJnhJ/RavhLAcIJv+H43UvoLd3kPYoTDkXrkof9ELt3E0ZPtC
   A==;
X-CSE-ConnectionGUID: ehkmpVIaRQeMbPhxM/T6Ag==
X-CSE-MsgGUID: wAf//05+SVGcSYxhCM1cgA==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7256507"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7256507"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 09:25:33 -0800
X-CSE-ConnectionGUID: LBGzif8jQz2Jedk7qXtoHA==
X-CSE-MsgGUID: FBJzrhZMTSiYc0fT8DzU7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="20250614"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 26 Dec 2026 09:25:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhVWG-0000000031n-0j2e;
	Sat, 26 Dec 2026 17:25:24 +0000
Date: Sat, 26 Dec 2026 18:24:52 +0100
From: kernel test robot <lkp@intel.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	linux-pci@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>, Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>
Subject: Re: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
Message-ID: <20261226181942.atkZvxCs-lkp@intel.com>
References: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223074336.1022834-10-jiangtianfeng@linux.alibaba.com>

Hi Jiangtian,

kernel test robot noticed the following build errors:

[auto build test ERROR on c912c0c963de8cfd561de2f7711a06eb3a623f6c]

url:    https://github.com/intel-lab-lkp/linux/commits/Jiangtian-Feng/IOMMU-Add-safe-group-handling-for-PCI-resets/20261223-154327
base:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
patch link:    https://lore.kernel.org/r/20261223074336.1022834-10-jiangtianfeng%40linux.alibaba.com
patch subject: [PATCH v3 9/9] PCI: KUnit: Test IOMMU-aware slot and bus resets
config: arm-randconfig-2005-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226181942.atkZvxCs-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226181942.atkZvxCs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226181942.atkZvxCs-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/pci/pci.c:7590:
>> drivers/pci/pci_kunit_test.c:415:70: error: use of undeclared identifier 'LOCK_STATE_HELD'
     415 |         KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
         |                                                                             ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:422:70: error: use of undeclared identifier 'LOCK_STATE_HELD'
     422 |         KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
         |                                                                             ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:443:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     443 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:461:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     461 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:497:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     497 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:509:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     509 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   drivers/pci/pci_kunit_test.c:522:60: error: use of undeclared identifier 'LOCK_STATE_HELD'
     522 |         KUNIT_EXPECT_FALSE(test, lockdep_is_held(&pci_bus_sem) == LOCK_STATE_HELD);
         |                                                                   ^~~~~~~~~~~~~~~
   7 errors generated.


vim +/LOCK_STATE_HELD +415 drivers/pci/pci_kunit_test.c

   390	
   391	static void reset_test_reentrant_lock(struct kunit *test)
   392	{
   393		static const u16 expected[] = {
   394			RESET_EVENT('S', 0), RESET_EVENT('S', 2),
   395			RESET_EVENT('S', 4), RESET_EVENT('S', 5),
   396			RESET_EVENT('S', 3),
   397			RESET_EVENT('P', 0), RESET_EVENT('P', 2),
   398			RESET_EVENT('P', 4), RESET_EVENT('P', 5),
   399			RESET_EVENT('P', 3), RESET_EVENT('H', 0),
   400			RESET_EVENT('I', 0), RESET_EVENT('R', 0),
   401			RESET_EVENT('I', 2), RESET_EVENT('R', 2),
   402			RESET_EVENT('I', 4), RESET_EVENT('R', 4),
   403			RESET_EVENT('I', 5), RESET_EVENT('R', 5),
   404			RESET_EVENT('I', 3), RESET_EVENT('R', 3),
   405			RESET_EVENT('C', 0), RESET_EVENT('C', 2),
   406			RESET_EVENT('C', 4), RESET_EVENT('C', 5),
   407			RESET_EVENT('C', 3),
   408		};
   409		struct reset_test_fixture *fx = test->priv;
   410		int rc;
   411	
   412		reset_test_activate_stubs(test);
   413		fx->recovery_remaining = 5;
   414		pci_lock_rescan_remove();
 > 415		KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
   416		rc = pci_reset_bus(&fx->dev[0]);
   417		KUNIT_EXPECT_EQ(test, rc, 0);
   418		KUNIT_EXPECT_EQ(test, fx->hotplug_probes, 2);
   419		KUNIT_EXPECT_EQ(test, fx->physical_resets, 1);
   420		KUNIT_EXPECT_EQ(test, fx->recovery_remaining, 0);
   421		KUNIT_EXPECT_EQ(test, fx->callback_failures, 0);
   422		KUNIT_EXPECT_TRUE(test, lockdep_is_held(&pci_rescan_remove_lock) == LOCK_STATE_HELD);
   423		reset_test_expect_events(test, expected, ARRAY_SIZE(expected));
   424		pci_unlock_rescan_remove();
   425		reset_test_deactivate_stubs(test);
   426	}
   427	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
