Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464566;
	b=yijrp8kjZoi2KfEC5tpUgNl9AYzWd3ihjSazJ7JfgTSwBebKVUV9Vh6McHYcaCSW1q+i
	 gAQTFg3BkRiTvJB+4dx1RXAiygZ9WbwwpT8TeD+fGWtzbpZ+EnW0aA2sF1/5igikBV6qY
	 VG8eW7AhL0wi5wpA4h0UvOnanmFXygQR51QLxsKekw91HW4z6iGZgFpt4NFoz42BmZdMN
	 PVkLoWRqZ+t1Ofhw3VmKPOb0gAxqJKqP66QDmHDsy++HueSkr2taA70rlcwNO3aW2ALNs
	 o638Hi1Luzfvwu+rQSC5+mIiJKhN9IxeJSOWHnQqWEzTlhQUqHyY2GVGTWGDVKVvpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ni/RN7fNobeT4ExO3QFUrRHyaLJ2yOODcOWAadB+vf4=;
	b=MfmhhdxXK6klR9RsChk4vhEI4oj2l5GRumia1SiSH6OPBwTS51S/uPPzpkUP7OXEeUXc
	 8nFTUOE/JuElAgt2yTGfTkiUEOFyKG3pU7q0F4ziM8WuoCehyhQ8bwK0iBQnXhotLLbHz
	 YzcpDET2FooM4M7Fyu6cVVrvfzVTcMm50hvBhyF2VoGuxvKKqjPMaxEjPY/8vuNCOUg7p
	 CypSpJJoTWbHD0hUiqfo7JnRRQxcyeYSjdNLsbhDcFYwNp/rg6yeb4yoGIRGR8zJ3I6N7
	 qRt6IeR130Nl2VR/w+61V2ZH7SNCDQh9RGBi5ARIFmBWxJN1n0+AYXAiRo8tZpXxIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="MN/mqRyv";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802B360A2624;
	Sat,  5 Dec 2026 09:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802B360A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MN/mqRyv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464567; x=1828000567;
  h=date:from:to:cc:subject:message-id;
  bh=ni/RN7fNobeT4ExO3QFUrRHyaLJ2yOODcOWAadB+vf4=;
  b=MN/mqRyvpsbG7Hotekxoraddirdm8UGOYp1jeKRmx8kpYRyGDap2aG7d
   T4P5JFQruGoSWacjmIxUfqG+nH/ExQWTnSVfUOAYm16fBYybmoVQEZHG8
   vdF1o2NEznXgjDRXc1YFeNJ8dzgwkT0N7QmLCPp3ZtqANwfY5rmgVZWKL
   S3Kn8caVwaKvs3egFiUM2/3PUtKLDd2clsmyHDqflvJA9hNGK4rJWJ1lI
   fIE9Bo0D3Oy/2KIpKe5cpaHtS5e5pYjFgtDggJS7shBoUEIXWwc5Hd7UF
   +cpruXto3NwFOFmZACsjImoiHXpYLcN8z30H0eG3s0rt7L0jHazdBUcmj
   w==;
X-CSE-ConnectionGUID: /lLaqZZeSdSK3I++4QbYHA==
X-CSE-MsgGUID: L57f4AD4S1yAdbPh8SszBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442089"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442089"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:02 -0800
X-CSE-ConnectionGUID: 3B1j5AFwRtmw9jAdjMJ20Q==
X-CSE-MsgGUID: te3VaZsBSjKbgIh1mzuh0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292253"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m3I-2eWf;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 05 Dec 2026 17:55:06 +0800
From: kernel test robot <lkp@intel.com>
To: Joerg Roedel <joerg.roedel@amd.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [dwmw2:vsm3z/planes-uapi 14/124]
 arch/riscv/kvm/vcpu_vector.c:102:19: error: incompatible pointer types
 initializing 'struct kvm_vcpu *' with an expression of type 'typeof_unqual
 (*(kvm_get_running_vcpus()))' (aka 'struct kvm_vcpu_common *')
Message-ID: <20261204230444.rLwm2f1l-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   git://git.infradead.org/users/dwmw2/linux vsm3z/planes-uapi
head:   c1d870e2f2c1526554e3536b8ce6a1b4ca069634
commit: 4d6d4f0dc8d8306bb28f1f05ad6cfa56d4749430 [14/124] kvm: Make kvm_running_vcpus point to struct kvm_vcpu_common
config: riscv-defconfig (https://download.01.org/0day-ci/archive/20261204/20261204230444.rLwm2f1l-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204230444.rLwm2f1l-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204230444.rLwm2f1l-lkp@intel.com/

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
