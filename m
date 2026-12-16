Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389610;
	b=lIX+iPHXt17tCx1H1QIKhldnY+vtmFufQnTM07NOb4bnJi/5/qqjoSRPbR2Qlx8fWJ/w
	 tuTWGa6XczK90YinOmuKsEQlLx24LHxBz0/gv6qfPk8aJAJh2TVUisGxkL2fKNCyB0Ije
	 Ndmp+yOCoaA50pjfDioiBvdGACWKYXDLyMYPGx913wi+vnABX/pq70GG2dRtvGdpQHpUY
	 cuFRL45zfeAvaDgPfNLq7KnIn/TfZiti3dK7LLICCfdu/5zwcpl2cDtxTsCIbpIdkFWvi
	 9Qw+lHg6jZRZjzqVYXPMZ8e3DuS+nj7TaEUjffjZ8nNUWEwBo7oJ0wTLLVo3OMddwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389610;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FFuT/jz3Rf6hRwkUUGX9Gq/IvFoL4Tih50O2AgaolwE=;
	b=xvD5AWWScM0y+B04zI8QARV42rf8LJwwAZxYz7cQk6BAWduKSBT/UpTI0dEKtjqMN1O3
	 TQDaBpX5WiYQ8a9Ay3zWjYUN+b1gFTqbqJAs/Fobz6pHASErI5oM7AtYzrU+pXXpL69Qr
	 hpd3KQrptcmUKAxVb5XzDcQNTxglgQZQ7QE+Luq6H1UOUyU+Fl4UFqxfX89fQcEZYoOwT
	 S6MFP8c5xBhlXAXlpbZt2ZvaFHnF+LrKUC0/4PqpvFzbGDII7TPa1XhNR9UoBY28LjSH7
	 Vhe+tA9THOcspPlhgEi/lCbMB0G/CqsFFqUTHn4ibzS/aZ4I+9QtUZY9CREx0K4b4EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PKhLiEsz;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131BB606A31D;
	Wed, 16 Dec 2026 02:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PKhLiEsz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797389610; x=1828925610;
  h=date:from:to:cc:subject:message-id;
  bh=FFuT/jz3Rf6hRwkUUGX9Gq/IvFoL4Tih50O2AgaolwE=;
  b=PKhLiEszY5RhqjADu8T0Z54WAjoT38HncDnAxzWvNYWjj9k6L0PXK3o8
   6WAeiVROWc+B/71lhe/uCt7sT25UPLj6arRyV/dL9dUtS16qNuB3RrGsI
   Yiqu3dfd2DVCKyhaRsM2crhcL+fg4dO/b14hgZXm+/uaaParHl0PoEDMW
   o8bJVyPksCRhhdaVeEOwTKIpHY8ds2SFZCc2LOckEPkJvuzt/9SfzBBWJ
   gSQ27ztWluWFiucA+CXcO5v20GoZPRtjooeN20FgIOqW5KIX2lsE//uoh
   68F3Ihk5NMmw3Kp9TG6kFQacjoYea/NUKWAJAio6dE29LyyQ79wYMKgcw
   A==;
X-CSE-ConnectionGUID: SnBBJCN1RxiFj0GWaWjnJA==
X-CSE-MsgGUID: 9S/4ocT4SpiyFsf2Q+cUNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6326319"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6326319"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:53:29 -0800
X-CSE-ConnectionGUID: QQHfmgRUQ5qmXv3GcTx16w==
X-CSE-MsgGUID: AC5Filh3RZWLohcaqsfunA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17305179"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 15 Dec 2026 18:53:28 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdf8v-000000003VN-1CWS;
	Wed, 16 Dec 2026 02:53:25 +0000
Date: Wed, 16 Dec 2026 03:53:19 +0100
From: kernel test robot <lkp@intel.com>
To: Marc Zyngier <maz@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
Subject: [arm-platforms:kvm-arm64/simplify-wfi 5/5]
 arch/arm64/kvm/arm.c:1302:4: warning: label at end of compound statement is a
 C23 extension
Message-ID: <20261216034846.IMazjA6n-lkp@intel.com>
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
config: arm64-randconfig-2002-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216034846.IMazjA6n-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216034846.IMazjA6n-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216034846.IMazjA6n-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kvm/arm.c:1302:4: warning: label at end of compound statement is a C23 extension [-Wc23-extensions]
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
