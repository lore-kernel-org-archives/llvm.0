Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056629;
	b=1+uXXoxsuqaJgoyb0JQkveSviz+KxKvbFzE3TZWvNhXe/0J4vdOuipU6548vsTKXgAoY
	 lzj8MI7seUc3r4Tx+WGZU65ddX/EIAoYfjb1iX+H+fuDt4X+UiOfC62j+krqMg4HvSPKw
	 4s5n9AO6QsAZP7kFA4rRDSlPgnZgLv9GLtjDd5267l4WNCrXQ7GFha/6DBQuUZf65AUVo
	 HHjsPwv3UIpT2EV/NkMZ13KDiCwuRmhUlEIXRZkb+vQ4aqErHzCmetQ+CyVBpXVHiFWso
	 D8M2dQA+QBQnT0VSelaYH8JalTcUnK8qVq1yHbY5H12EGA1y8qARjNGc5JLCF4JD86A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056629;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v8GNbpf8sSepLJ+CVpsM5izJfYUZygaDXI62dKtCezg=;
	b=tD3K2owbFnPEL36k1joaOWXgjuymvZvu1owg8C25L6fdxn7+8Ksy16cK97x5RcfGZCEg
	 aUkvi/8Gd4B8eDG+V0GBLjYEgIpvB5LJDRDpjkzICxSjf+DorQ7Ks4ymCJYDWozhkSZZx
	 CasSOccGhOuOb3A9W9q2Uorc01vlYfVfDi9QKpsIWn/EGE4Tb1x2JxqQ7umNsWkZQye5/
	 WDICJp6kkXOvzII8DUysDC7opAzAw8+D3Oy4dJSDpMdgC7d5FLki87Tf/k2aseBcHJK4l
	 BJBr109jmifDBppvEBYXyIChlQtjzVHr6JJcmHwYWzv1IY9RBejr2SV5TFDsSMXVR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBBkXcaG;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B065606A31A;
	Sat, 12 Dec 2026 06:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B065606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBBkXcaG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797056628; x=1828592628;
  h=date:from:to:cc:subject:message-id;
  bh=v8GNbpf8sSepLJ+CVpsM5izJfYUZygaDXI62dKtCezg=;
  b=kBBkXcaGGcOhBbcH7s8Zq9M+7bDCVL91cBMr36GkaaH3AqoOIKMo+Ofl
   wNVoaB12ob/ovrMnDDQen6YmE7/Xc8Yrk7u9AD6mzUVWmkEpak6W5LH2S
   i3DWxW8AKLDG6OAo4pQoL/IyWKpoRGGywJU2FzWq3ur8XdRmX2Zo+L4Wt
   P21tHhY4kMrh80sDQcg/XfjybF8uQGn0BoH+9y1351jHdVcJXdtmoxtSC
   CQE4ZsyOmd0fzxk/x1CXVXrYRKyEKxkNz7S8KdUMACugovS7v5Pza7doL
   IE0Yn+7nt44zFUqMO1yk67z4E1kKZA2oDZcoF36nlwI2WrPRpfR17llI8
   w==;
X-CSE-ConnectionGUID: Nz8rKbCRROaMQiUCHvdFYw==
X-CSE-MsgGUID: 3K0/m70dSuy8/MRK44asow==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6023692"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6023692"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 22:23:48 -0800
X-CSE-ConnectionGUID: Rc2o751BSYelrxOBQMHg8g==
X-CSE-MsgGUID: pZ3IrIORQvWIKX/+fEKN0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="17698562"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 11 Dec 2026 22:23:46 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcGWF-00000000CEZ-1dme;
	Sat, 12 Dec 2026 06:23:43 +0000
Date: Sat, 12 Dec 2026 14:23:27 +0800
From: kernel test robot <lkp@intel.com>
To: Joerg Roedel <joerg.roedel@amd.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [dwmw2:vsm-v3 14/174] arch/riscv/kvm/vcpu_vector.c:102:19:
 error: incompatible pointer types initializing 'struct kvm_vcpu *' with an
 expression of type 'typeof_unqual (*(kvm_get_running_vcpus()))' (aka 'struct
 kvm_vcpu_common *')
Message-ID: <20261212141048.jWvbwjR5-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   git://git.infradead.org/users/dwmw2/linux vsm-v3
head:   7ddd017d82f9dea43f955b2dd2c1be423149d099
commit: f5adc6c09a4cfc6a2b1b1cd4f2597e5c9b8a6e2c [14/174] kvm: Make kvm_running_vcpus point to struct kvm_vcpu_common
config: riscv-allyesconfig (https://download.01.org/0day-ci/archive/20261212/20261212141048.jWvbwjR5-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 1058f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212141048.jWvbwjR5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212141048.jWvbwjR5-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/riscv/kvm/vcpu_vector.c:102:19: error: incompatible pointer types initializing 'struct kvm_vcpu *' with an expression of type 'typeof_unqual (*(kvm_get_running_vcpus()))' (aka 'struct kvm_vcpu_common *') [-Wincompatible-pointer-types]
     102 |         struct kvm_vcpu *vcpu = *this_cpu_ptr(kvm_get_running_vcpus());
         |                          ^      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +102 arch/riscv/kvm/vcpu_vector.c

b5060a4aa33d7d7 Andy Chiu 2026-08-03   99  
b5060a4aa33d7d7 Andy Chiu 2026-08-03  100  void kvm_riscv_vcpu_flush_vector(void)
b5060a4aa33d7d7 Andy Chiu 2026-08-03  101  {
b5060a4aa33d7d7 Andy Chiu 2026-08-03 @102  	struct kvm_vcpu *vcpu = *this_cpu_ptr(kvm_get_running_vcpus());
b5060a4aa33d7d7 Andy Chiu 2026-08-03  103  
b5060a4aa33d7d7 Andy Chiu 2026-08-03  104  	/*
b5060a4aa33d7d7 Andy Chiu 2026-08-03  105  	 * Only reached from __riscv_flush_vector_context() when RISCV_V_VCPU_CTX is set, which
b5060a4aa33d7d7 Andy Chiu 2026-08-03  106  	 * always have kvm_get_running_vcpus non-NULL.
b5060a4aa33d7d7 Andy Chiu 2026-08-03  107  	 */
b5060a4aa33d7d7 Andy Chiu 2026-08-03  108  	if (WARN_ON_ONCE(!vcpu))
b5060a4aa33d7d7 Andy Chiu 2026-08-03  109  		return;
b5060a4aa33d7d7 Andy Chiu 2026-08-03  110  
b5060a4aa33d7d7 Andy Chiu 2026-08-03  111  	kvm_riscv_vcpu_guest_vector_save(&vcpu->arch.guest_context, vcpu->arch.isa);
b5060a4aa33d7d7 Andy Chiu 2026-08-03  112  
b5060a4aa33d7d7 Andy Chiu 2026-08-03  113  	if ((vcpu->arch.guest_context.sstatus & SR_VS) != SR_VS_OFF)
b5060a4aa33d7d7 Andy Chiu 2026-08-03  114  		riscv_v_flags_set(riscv_v_flags() | RISCV_V_VCPU_NEED_RESTORE);
b5060a4aa33d7d7 Andy Chiu 2026-08-03  115  }
b5060a4aa33d7d7 Andy Chiu 2026-08-03  116  

:::::: The code at line 102 was first introduced by commit
:::::: b5060a4aa33d7d78a8c1837ab08ef0c81ea96650 RISC-V: KVM: fix vcpu vector context handling for kernel-mode vector

:::::: TO: Andy Chiu <tchiu@tenstorrent.com>
:::::: CC: Anup Patel <anup@brainfault.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
