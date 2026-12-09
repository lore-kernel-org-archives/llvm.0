Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846948;
	b=orbG0oWCAPpAX4p/sI0eCZLwjph6omwJJ6YlpJm1Q/oEMJg6GNVO8QPYLrdl16VKGAG3
	 q+ibgzKhSW4f4egOSzkPLvb8G/bGGuEueExGZ2kpTi6deyFhuaiqYZuuf8TigngzNAhkq
	 4874XUAjyeo4n1tcnGFHgUoJsCDZGnQiIwdOuqKTqbJu3arBk70kGdnnZxJLTPK8b8GAe
	 FIJOgaKQ/x1APZW9cozsbZd6trQ0Z9nD/nbjz/vQKEpe9DQYxZp8XvMyJUmndXE0dUaua
	 HJwfWRt659CPBK4NuwwAWA4LPh8do1Spi6NRxgB1eE7cbP0BY9554B3tEW4xCkfwc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846948;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EG86S03IQ+qnLy9SnPOf5bkyNnDGCrQinyNci+wWPPc=;
	b=MmkaFTufW+J4KlNL2F0G5eC66ZOFZLOHHjqaggtO9BcHd8ZQj5XSjZRqtUHLw5gctZ61
	 Qj85+KAagK1Ia/7wxa+k6f5NWkZpkzq/0Oscuuvv3T7VklgOnbfaq5/7dkW0z6AqVFMxN
	 5baequGbt2f7qvqo4BByvIbI5fExY+e66d/4+1eSHGm8M7T/q2EpKa/xOcQDLXe6kofoL
	 nWbNT3aizOAjvDXWJYTNnu4IIQ9XC8hCHCsmF4qibuopLvluend0quDwEM+AB8W2VJuR0
	 OvTHQiHh356moR0ZzW4200sbwRR38uFe6GBTR/nA/zYtgieIaGgNjRUBJOTBV7qhEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3lA3jVV;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25698606A31A;
	Wed,  9 Dec 2026 20:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25698606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3lA3jVV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796846947; x=1828382947;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RNCeosZmfaEgP9L33wbYotjdGQ3C/FzVMz+aC+DOIqY=;
  b=e3lA3jVVSqqwRQA+lrnes/892ay/e4dc0Iq9z6RB+YxSJ/o9InOtO3sm
   6AfeXzxNNJu8LiWvookY/fymBSHfAEujWEpyP1BU6xwK4OMyjdSsPxtbH
   62eM3yynona/8ttILRz+ucxPmt6//TzMmhnugRteVhtVFrpa9NaPUlMAH
   Qlq8hEFzwZAg/AizTG/jz+dcYwOTF+ZQEzBVD7D+rwRkUq1oB+aC2qwPm
   aZcaQZATPnses6x6BA38t4sRx1nyYCpUbeJIEkeuwlHGg/IQIznV3WfQP
   GzRXCMqQWbQitXT4W2pGTs83+mcDxegGnq706+CzMYlPxDiQE34XRA+qZ
   A==;
X-CSE-ConnectionGUID: 9sqFlYJzTtiyCBIcSKlr6A==
X-CSE-MsgGUID: rOt/7HE8RsiQehAGpj5NHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="85293"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="85293"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 12:09:06 -0800
X-CSE-ConnectionGUID: xW7/abz7QVqkxmDckhUi9w==
X-CSE-MsgGUID: 5AXfSVc2SHesOhHWfY5G3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17329774"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 09 Dec 2026 12:09:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbNyH-000000003rj-10bH;
	Wed, 09 Dec 2026 20:09:01 +0000
Date: Thu, 10 Dec 2026 04:08:47 +0800
From: kernel test robot <lkp@intel.com>
To: Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org, Chunsheng Luo <luffyluo@tencent.com>
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
Message-ID: <20261210040534.A54qPzvL-lkp@intel.com>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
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
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>

Hi Chunsheng,

kernel test robot noticed the following build errors:

[auto build test ERROR on mm-core/for-next]
[also build test ERROR on akpm-mm/mm-everything linus/master v7.4-rc6 next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Chunsheng-Luo/shmem-avoid-materializing-holes-in-private-shmem-mappings/20261209-161555
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
patch link:    https://lore.kernel.org/r/20261209081555.763924-1-luochunsheng%40ustc.edu
patch subject: [PATCH] shmem: avoid materializing holes in private shmem mappings
config: x86_64-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210040534.A54qPzvL-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210040534.A54qPzvL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210040534.A54qPzvL-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/shmem.c:3082:32: error: call to undeclared function 'my_zero_pfn'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                                       ^
   mm/shmem.c:3082:32: note: did you mean 'is_zero_pfn'?
   include/linux/pgtable.h:2080:19: note: 'is_zero_pfn' declared here
    2080 | static inline int is_zero_pfn(unsigned long pfn)
         |                   ^
   mm/shmem.c:3095:38: error: incompatible pointer types passing 'mm_flags_t *' to parameter of type 'const volatile unsigned long *' [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
   include/linux/bitops.h:60:50: note: expanded from macro 'test_bit'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:47:17: note: expanded from macro 'bitop'
      47 |          const##op(nr, addr) : op(nr, addr))
         |                        ^~~~
   include/linux/compiler.h:77:42: note: expanded from macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/asm-generic/bitops/generic-non-atomic.h:166:64: note: passing argument to parameter 'addr' here
     166 | const_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                                                ^
   mm/shmem.c:3095:38: error: incompatible pointer types passing 'mm_flags_t *' to parameter of type 'const volatile unsigned long *' [-Wincompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
   include/linux/bitops.h:60:50: note: expanded from macro 'test_bit'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                                              ^~~~
   include/linux/bitops.h:47:32: note: expanded from macro 'bitop'
      47 |          const##op(nr, addr) : op(nr, addr))
         |                                       ^~~~
   include/linux/compiler.h:77:42: note: expanded from macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/asm-generic/bitops/instrumented-non-atomic.h:139:59: note: passing argument to parameter 'addr' here
     139 | _test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                                           ^
   mm/shmem.c:3107:6: error: call to undeclared function 'pte_marker_uffd_wp'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3107 |             pte_marker_uffd_wp(vmf->orig_pte))
         |             ^
   mm/shmem.c:3108:11: error: call to undeclared function 'pte_mkuffd_wp'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                         ^
   mm/shmem.c:3108:11: note: did you mean 'pte_mkuffd'?
   include/asm-generic/pgtable_uffd.h:32:30: note: 'pte_mkuffd' declared here
      32 | static __always_inline pte_t pte_mkuffd(pte_t pte)
         |                              ^
>> mm/shmem.c:3108:9: error: assigning to 'pte_t' from incompatible type 'int'
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                       ^ ~~~~~~~~~~~~~~~~~~~~
   6 errors generated.


vim +3108 mm/shmem.c

  3064	
  3065	/*
  3066	 * Map the shared zero page read-only for a private read fault on a hole.
  3067	 * This mirrors the zero-page path in do_anonymous_page(): a hole in a
  3068	 * private mapping is logically all-zeroes and must not be materialized
  3069	 * into the page cache.
  3070	 */
  3071	static vm_fault_t shmem_fault_zeropage(struct vm_fault *vmf)
  3072	{
  3073		struct vm_area_struct *vma = vmf->vma;
  3074		struct mm_struct *mm = vma->vm_mm;
  3075		unsigned long addr = vmf->address;
  3076		pte_t entry;
  3077		vm_fault_t ret = 0;
  3078	
  3079		if (pte_alloc(mm, vmf->pmd))
  3080			return VM_FAULT_OOM;
  3081	
  3082		entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
  3083	
  3084		vmf->pte = pte_offset_map_lock(mm, vmf->pmd, addr, &vmf->ptl);
  3085		if (!vmf->pte)
  3086			return VM_FAULT_NOPAGE;
  3087	
  3088		if ((vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) ?
  3089		    !pte_same(ptep_get(vmf->pte), vmf->orig_pte) :
  3090		    !pte_none(ptep_get(vmf->pte))) {
  3091			update_mmu_tlb(vma, addr, vmf->pte);
  3092			goto unlock;
  3093		}
  3094	
  3095		if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
  3096			ret = VM_FAULT_SIGBUS;
  3097		if (ret)
  3098			goto unlock;
  3099	
  3100		if (userfaultfd_missing(vma)) {
  3101			pte_unmap_unlock(vmf->pte, vmf->ptl);
  3102			return handle_userfault(vmf, VM_UFFD_MISSING);
  3103		}
  3104	
  3105		if (userfaultfd_wp(vma) &&
  3106		    (vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) &&
  3107		    pte_marker_uffd_wp(vmf->orig_pte))
> 3108			entry = pte_mkuffd_wp(entry);
  3109	
  3110		set_ptes(mm, addr, vmf->pte, entry, 1);
  3111		update_mmu_cache_range(vmf, vma, addr, vmf->pte, 1);
  3112		ret = VM_FAULT_NOPAGE;
  3113	unlock:
  3114		pte_unmap_unlock(vmf->pte, vmf->ptl);
  3115		return ret;
  3116	}
  3117	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
