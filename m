Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533168;
	b=lHCMUjOlwVMlQR740M5vKNGu/NaU0Ae8ytcLtkFhCZiUiKKpCY4AxbzsdphdKOQF7xN8
	 FPl1NGqxOsuiLPDmKwGtdNy2zv94mwAGNMs5D32j+msh0ld2i3hIVVH06aFBY8qJdrB+Z
	 u4XrrEmH8JeG83MkWHt//VL/vHnpmStyVQ6O0YXGIa1j5tEtW3Tu/NSnRsZ/gHCqOmim5
	 2xMDJXnm3k+Gi0cCy28itpwRn7pa8biJfUtf1Ob9XVASuEdybbkrnkfs8YVWmBnMz3FcZ
	 2u7w2odAUJ7ClPwwgAA8yPQJVIohm5ab8ysvju4a/h5/jEKTbIkqUKWymtMFVRs7HGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533168;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v4aZOLo+cEZ9kvuSiFv9U8CdsWiMF19csju10t0/oXU=;
	b=GZ5OgHR9HnvxEhc734lkYeeTpWT/WS519idiWR2ofMrxVQ54VjduIc71lLuqU4ZAyAhk
	 KW9dPAotvfS5+XOCj9qbBQ/T/mlgqzPOtFDWw8kWMP7lvjoTG4Pu4STLkBUdouYtyA3fC
	 iPyPqkEAMH+ERBt58Tn8NZlEE9PG4H4VWx+xJLI1/rV95u4fU6+DFfbQCm4hp6Z+z/3D5
	 hdJswuaYB4PxRGuXzFOjNh66Nbe6sDb3DhtkawgbsWNreChbSPuYXEQb76NFfEuczqMxS
	 8Y9fNvGy2lwRNgwI3opLWAckfeQSVmhgX9JJqLpfaDyBqnBiNUc/nkqUXHmCYhsdi6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="hbwsYU/E";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BFD606A31D;
	Thu, 17 Dec 2026 18:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hbwsYU/E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797533168; x=1829069168;
  h=date:from:to:cc:subject:message-id;
  bh=v4aZOLo+cEZ9kvuSiFv9U8CdsWiMF19csju10t0/oXU=;
  b=hbwsYU/EqtC62UobbQONsAo5fN6eJOO3ruGy+501JbfcPvMfoGiq+yVv
   aCIe5tNNACHMipfHLSBqyKPQsqF8JRy2lxh08mnocs/Gr2s+OJfYwqNrK
   Nn9YjrO7OgapPb3bvxfrXwG7/PE6UBCmMhIH9cHefYvovGbh3UiJgOxVx
   urDoNbruun0XGbpdskOgycWsl2Q3l1WpyLISL3K8yHMFoVf7tBL+tl27I
   sPipJJupDOBj6rW+fvCpoUHCAfx9EXbdq07C6L5To3jpZoCOUflC3lcB/
   0vCPW3spkkPTpHxkAzXzoaPAV3mbBWdla42i/ZUdFVlF1T34J3+R/ECQE
   g==;
X-CSE-ConnectionGUID: G8UVQBcESLOWsyqb0qj5mw==
X-CSE-MsgGUID: vpHPV1FiT+OcgxJoSnzKIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6676172"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6676172"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:46:07 -0800
X-CSE-ConnectionGUID: VKMnqMUDTxam73/ICXEqLg==
X-CSE-MsgGUID: Ha3f25oHQo22Rx/WCu3qng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17855191"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 10:46:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeGUN-000000004EP-0vQI;
	Thu, 17 Dec 2026 18:46:03 +0000
Date: Thu, 17 Dec 2026 19:45:07 +0100
From: kernel test robot <lkp@intel.com>
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Clement Leger <clement.leger@linux.dev>
Subject: [linux-next:master 22516/22923] arch/riscv/kvm/mmu.c:210:7:
 warning: unused variable 'flush'
Message-ID: <20261217194358.O55jXhkd-lkp@intel.com>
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
head:   4ec6bc80cce1534fe02ad10f031a47952b7affa7
commit: 664c6a508d930cafd9d3c7d7d63d693eed30a180 [22516/22923] RISC-V: KVM: Introduce gstage TLB flush and yield callbacks
config: riscv-defconfig (https://download.01.org/0day-ci/archive/20261217/20261217194358.O55jXhkd-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217194358.O55jXhkd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217194358.O55jXhkd-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/riscv/kvm/mmu.c:210:7: warning: unused variable 'flush' [-Wunused-variable]
     210 |         bool flush;
         |              ^~~~~
   1 warning generated.


vim +/flush +210 arch/riscv/kvm/mmu.c

99cdc6c18c2d81 Anup Patel          2021-09-27  203  
99cdc6c18c2d81 Anup Patel          2021-09-27  204  void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
99cdc6c18c2d81 Anup Patel          2021-09-27  205  				   struct kvm_memory_slot *slot)
99cdc6c18c2d81 Anup Patel          2021-09-27  206  {
756e1fc16505c3 Sean Christopherson 2021-11-04  207  	gpa_t gpa = slot->base_gfn << PAGE_SHIFT;
756e1fc16505c3 Sean Christopherson 2021-11-04  208  	phys_addr_t size = slot->npages << PAGE_SHIFT;
dd82e35638d67f Anup Patel          2025-06-18  209  	struct kvm_gstage gstage;
60aa6734f542a6 Jinyu Tang          2026-04-12 @210  	bool flush;
dd82e35638d67f Anup Patel          2025-06-18  211  
ec92248431be7a Fangyu Yu           2026-04-03  212  	kvm_riscv_gstage_init(&gstage, kvm);
664c6a508d930c Anup Patel          2026-12-07  213  	gstage.flush_tlbs_range = kvm_flush_remote_tlbs_range;
664c6a508d930c Anup Patel          2026-12-07  214  	gstage.yield = riscv_mmu_resched_rwlock_write;
756e1fc16505c3 Sean Christopherson 2021-11-04  215  
cc98f006c63c8e Jinyu Tang          2026-05-17  216  	write_lock(&kvm->mmu_lock);
664c6a508d930c Anup Patel          2026-12-07  217  	kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
20bca73f7af4c9 Kyle Zeng           2026-11-19  218  	write_unlock(&kvm->mmu_lock);
99cdc6c18c2d81 Anup Patel          2021-09-27  219  }
99cdc6c18c2d81 Anup Patel          2021-09-27  220  

:::::: The code at line 210 was first introduced by commit
:::::: 60aa6734f542a6c4b63cfbaabc544c3e67412ce9 RISC-V: KVM: Batch stage-2 TLB flushes

:::::: TO: Jinyu Tang <tjytimi@163.com>
:::::: CC: Anup Patel <anup@brainfault.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
