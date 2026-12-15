Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376523;
	b=5aYMvj0tQHAbTkXbFhyDb6sGDG4R4QzhLVKYEWtDXNoBIYYvfnhzFTR0JrP1T/sfOf8i
	 0Hn6CjUxWYBJsUe8XfdQcEav/D4vvVRCc/+ItxoPQIn2r/cKAlkv9MLXGq9/Pb3RYx8K3
	 jueHwR7lPe3D/bu/smOYcNa4dL3Z9YMxkWjDIKwgrVwF/ch7ZP3pVHrjH6pLYawDR0Ocm
	 NzkottCumRsr9DWeEtUVPkH9Usoitv1SdywGDgJHTgk9nSi5f4I+rtc5w1boYg5s0nkRP
	 qUJhM7HRXFFUpCXjaleoF/W5EA9owTmxv1Wh2MGzWLYA33+kj3WXGS4oI3UgNiyKkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Cm+zqRKnWzjFYgHEA3EcGfCW4qqPfzCQ2bNFUA/J6p0=;
	b=HKTVDpOSlXeDPL/BU/9sCw3Aiayurc4fPXiYMchNbI75zEePCdYReVhYbAdog6WpcR0M
	 L90bw39mQTxlA/PeSozlVBNEmBfO0N0GyA0ZzNfJeP7zRnlla0OtHRb7Ya+raRMT8CUPY
	 c4MSoAuyJlUFBNWDCsJhFby/bIH6uW/8km7An6c3vPRoajIBUBvx9msI/dBXunsiF+eFY
	 Xzi3HbsQF6al3isLhgMxvSGBJMJi4p4GAfX1YDaP4aOX8f1dYXnJmCn/3C0kFKDHYnlwe
	 xL8U9Vwvnn4cml8m2HZJ6RFBYUdsNEP0CAsZ7og2w9dGZPRo3OZiUE6bhlp7M/pfrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hdJdMtqB;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF312606A31D;
	Tue, 15 Dec 2026 23:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF312606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hdJdMtqB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797376523; x=1828912523;
  h=date:from:to:cc:subject:message-id;
  bh=Cm+zqRKnWzjFYgHEA3EcGfCW4qqPfzCQ2bNFUA/J6p0=;
  b=hdJdMtqB6XSpQ/skFcyX9YK4PUitW1YQ56mVv3AF9CWH6mgro1qskm6D
   pI6coWMMvfHw0auxcUl0ZoTeIEXU8zr4d2eWw6dSe2/bV9nc67X745zIK
   AweRZY++TtcTGDxSqGUComStxviW4ahRQ/ueBrUwJfSG9cp/MkC1Qtsvk
   /t3WpbBzvnhWMu9K1je+NcYcoLAHrMIDctuChI3kQahfT85qxzCJtmJDN
   FfNvCe5/nE5Sv/Dt4IS3BjNCiJdASHLqKrtJBKwMtcmJxrXKIIkZ8CUDT
   75yFRrxV/5FP6uybEfPOdeileX68skO3tfOdeQ/sHNiR9yHIID/z9QAWh
   g==;
X-CSE-ConnectionGUID: EKd8Fo8gS6GGXiHzpyzyDg==
X-CSE-MsgGUID: 1eahi+BXQ6qXCRDOCfrG8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6525481"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6525481"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:15:23 -0800
X-CSE-ConnectionGUID: Jjnd22qjROu3sK0wIvA8OA==
X-CSE-MsgGUID: HPD2Ns/wR3qQIrrx35ALpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="19148589"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 15:15:20 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdbjq-000000003Rh-3MaS;
	Tue, 15 Dec 2026 23:15:18 +0000
Date: Wed, 16 Dec 2026 00:14:22 +0100
From: kernel test robot <lkp@intel.com>
To: Marc Zyngier <maz@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
Subject: [arm-platforms:kvm-arm64/simplify-wfi 5/5]
 arch/arm64/kvm/arm.c:1302:4: warning: label at end of compound statement is a
 C2x extension
Message-ID: <20261216000948.iv4RbxIr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/maz/arm-platforms.git kvm-arm64/simplify-wfi
head:   20c032bb84da40c393d5859c9254f61d78276ee5
commit: 20c032bb84da40c393d5859c9254f61d78276ee5 [5/5] KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request
config: arm64-randconfig-2003-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216000948.iv4RbxIr-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216000948.iv4RbxIr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216000948.iv4RbxIr-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kvm/arm.c:1302:4: warning: label at end of compound statement is a C2x extension [-Wc2x-extensions]
    1302 |                         }
         |                         ^
   1 warning generated.


vim +1302 arch/arm64/kvm/arm.c

  1254	
  1255	/**
  1256	 * check_vcpu_requests - check and handle pending vCPU requests
  1257	 * @vcpu:	the VCPU pointer
  1258	 *
  1259	 * Return: 1 if we should enter the guest
  1260	 *	   0 if we should exit to userspace
  1261	 *	   < 0 if we should exit to userspace, where the return value indicates
  1262	 *	   an error
  1263	 */
  1264	static int check_vcpu_requests(struct kvm_vcpu *vcpu)
  1265	{
  1266		if (kvm_request_pending(vcpu)) {
  1267			if (kvm_test_request(KVM_REQ_VM_DEAD, vcpu))
  1268				return -EIO;
  1269	
  1270			if (kvm_check_request(KVM_REQ_SLEEP, vcpu))
  1271				kvm_vcpu_sleep(vcpu);
  1272	
  1273			if (kvm_check_request(KVM_REQ_VCPU_RESET, vcpu))
  1274				kvm_reset_vcpu(vcpu);
  1275	
  1276			/*
  1277			 * Clear IRQ_PENDING requests that were made to guarantee
  1278			 * that a VCPU sees new virtual interrupts.
  1279			 */
  1280			kvm_check_request(KVM_REQ_IRQ_PENDING, vcpu);
  1281	
  1282			/* Process interrupts deactivated through a trap */
  1283			if (kvm_check_request(KVM_REQ_VGIC_PROCESS_UPDATE, vcpu))
  1284				kvm_vgic_process_async_update(vcpu);
  1285	
  1286			if (kvm_check_request(KVM_REQ_RECORD_STEAL, vcpu))
  1287				kvm_update_stolen_time(vcpu);
  1288	
  1289			if (kvm_check_request(KVM_REQ_RELOAD_GIC, vcpu)) {
  1290				/* The distributor/IRS enable bits were changed */
  1291				preempt_disable();
  1292				switch (vcpu->kvm->arch.vgic.vgic_model) {
  1293				case KVM_DEV_TYPE_ARM_VGIC_V3:
  1294					vgic_v4_put(vcpu);
  1295					vgic_v4_load(vcpu);
  1296					break;
  1297				case KVM_DEV_TYPE_ARM_VGIC_V5:
  1298					vgic_v5_put(vcpu);
  1299					vgic_v5_load(vcpu);
  1300					break;
  1301				default:
> 1302				}
  1303				preempt_enable();
  1304			}
  1305	
  1306			if (kvm_check_request(KVM_REQ_RELOAD_PMU, vcpu))
  1307				kvm_vcpu_reload_pmu(vcpu);
  1308	
  1309			if (kvm_check_request(KVM_REQ_RESYNC_PMU_EL0, vcpu))
  1310				kvm_vcpu_pmu_restore_guest(vcpu);
  1311	
  1312			if (kvm_check_request(KVM_REQ_SUSPEND, vcpu))
  1313				return kvm_vcpu_suspend(vcpu);
  1314	
  1315			if (kvm_dirty_ring_check_request(vcpu))
  1316				return 0;
  1317	
  1318			check_nested_vcpu_requests(vcpu);
  1319		}
  1320	
  1321		return 1;
  1322	}
  1323	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
