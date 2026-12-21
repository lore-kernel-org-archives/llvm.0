Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797827462;
	b=i56D/Ukoiti7lv2IbSjHRi4cYMwthIgV0GauOWOF+4Qq9AulnCiCx/i7xV7544nUFoKy
	 FV8LnYxFEoe09KkJnotGnD+wJWk7xVt9ZEsUIuVQ455+WcdjH49q4+XQt8csISm1v8eEE
	 IS9ctXjreCSy9pl0VTom9efSdOf2XvIoarTv4fP/h8ckj1/GHdzUEuy1y4octGKlX4HDa
	 2ofKx+JSzc1j+gsXO8+pTsd9oqWz6FPCggaM0c0QP1DC3V6+eDx20xz3JHf+XnpsNKKa1
	 AED0yyGR0ed7aEGslNoNUXqBQB1DPlupk2LskDUck6IK37LXQDmZ2vfjBTiQzyl4xCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797827462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=AJHW2LzSeVThTGNNOknDQ0HmSZTD3xZjhyqbovP4yH0=;
	b=F7PXMm9vORQkAD6/4jKpBYwILSAGR1mnFTe3NrSQjuvieNU7tfBMXG2SgsPTtuGQbV9b
	 RlMWZLAFYKXH2jqIAFISWdrEHotu8acCsM6bnDsh9MQQnsl3OCbfrwWpDEwW7wkhPAkMn
	 FCh91+LlBQgMnihYvf61KEa2rV4HAeFIGVJPiNZmpXUpBY98H2hPQFrATWtmr1udZgbGn
	 zLRUTOQeRxVACpdGVBqgZKOz52HoUC4fvwo+smZd7UbSJ3HeoggrpN7rUcOMFwrwJAHhb
	 4NZ3B8ZKQAQOCsoYKjXXQghRb4aMT6tYh/Y/Hk//2+3td10J/nvv4Ajfc/iPCgCoaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFcAQXjB;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD47606A31A;
	Mon, 21 Dec 2026 04:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFcAQXjB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797827461; x=1829363461;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=AJHW2LzSeVThTGNNOknDQ0HmSZTD3xZjhyqbovP4yH0=;
  b=SFcAQXjB9d20hFCMipBMCfMHQie/5SUgcwRuacLZASxLPhZasIA16ogm
   3XAuGRZ+FCPPClvsBLDMZt8Tdvj+uYghBycD/vfR9lGZhidmPnkMJVYnb
   mUDUuYQ9zTb0NAu/ooRMRlHvCBQDm2K6l3SJMKt6UWyIUrIFNNBN7k/ZL
   g4iptZw2OhKtv1G7oVN+kmboYcm8Z28nCqV9OTY41Cw2HKBYRwiBYZTS9
   QkJpeT32ZolQtFar+KSSBc2v9mdCGG/Vw+VwyzearxcVDmyyFbFsG9ywY
   R62wEKLphYW5VKbPc9Cwhzd7i9yg3XZ/ui7kLhNz0C4o5QLN3/1C/GAH7
   g==;
X-CSE-ConnectionGUID: TfmP4mm1QCe/X2aDJCa6Xw==
X-CSE-MsgGUID: K0qEy/QARLKo8NlXVa7byA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6765477"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6765477"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 20:31:00 -0800
X-CSE-ConnectionGUID: ByeW8wyST9Oevsykg0ZrMQ==
X-CSE-MsgGUID: WW6BANsyQ0iqGDnq8TMyvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18641165"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 20 Dec 2026 20:30:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfV2z-000000000Jn-3zwN;
	Mon, 21 Dec 2026 04:30:53 +0000
Date: Mon, 21 Dec 2026 05:30:37 +0100
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Anup Patel <anup@brainfault.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	=?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: Re: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
Message-ID: <20261221052721.8BQgEnNE-lkp@intel.com>
References: <20261220140727.1258131-7-clement.leger@linux.dev>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220140727.1258131-7-clement.leger@linux.dev>

Hi Clément,

kernel test robot noticed the following build errors:

[auto build test ERROR on kvm/next]
[also build test ERROR on linus/master v7.4 next-20261218]
[cannot apply to kvm-riscv/riscv_kvm_next kvm/queue mst-vhost/linux-next kvm/linux-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Cl-ment-L-ger/RISCV-KVM-run-vcpu-reset-in-sleepable-process-context/20261220-150719
base:   https://git.kernel.org/pub/scm/virt/kvm/kvm.git next
patch link:    https://lore.kernel.org/r/20261220140727.1258131-7-clement.leger%40linux.dev
patch subject: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
config: riscv-nommu_k210_defconfig (https://download.01.org/0day-ci/archive/20261221/20261221052721.8BQgEnNE-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221052721.8BQgEnNE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221052721.8BQgEnNE-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/riscv/kernel/asm-offsets.c:11:
   In file included from include/linux/ftrace.h:10:
   In file included from include/linux/trace_recursion.h:5:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from ./arch/riscv/include/generated/asm/hardirq.h:1:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/riscv/include/asm/io.h:148:
   include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + port;
         |                                                   ~~~~~~~~~~ ^
   In file included from arch/riscv/kernel/asm-offsets.c:13:
   In file included from arch/riscv/include/asm/kvm_host.h:26:
>> arch/riscv/include/asm/kvm_vcpu_sbi_sse.h:55:9: error: use of undeclared identifier 'SBI_ERR_NOT_SUPPORTED'; did you mean 'DEV_DMA_NOT_SUPPORTED'?
      55 |         return SBI_ERR_NOT_SUPPORTED;
         |                ^~~~~~~~~~~~~~~~~~~~~
         |                DEV_DMA_NOT_SUPPORTED
   include/linux/fwnode.h:24:2: note: 'DEV_DMA_NOT_SUPPORTED' declared here
      24 |         DEV_DMA_NOT_SUPPORTED,
         |         ^
   1 warning and 1 error generated.
   make[3]: *** [scripts/Makefile.build:185: arch/riscv/kernel/asm-offsets.s] Error 1
   make[3]: Target 'prepare' not remade because of errors.
   make[2]: *** [Makefile:1417: prepare0] Error 2
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2
   make: Target 'prepare' not remade because of errors.


vim +55 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h

    52	
    53	static inline int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u32 event_id)
    54	{
  > 55		return SBI_ERR_NOT_SUPPORTED;
    56	}
    57	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
