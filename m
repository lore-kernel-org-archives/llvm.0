Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726002;
	b=ENgPDGw0qvFVx3Vm/3ZR/lIDysisTYHBHliuIbUxyg8Xl/LiLXua9EI3bvvZSuiTqQNL
	 Uae4/fJHnVxTOAtPa30LiPv7L0seM8nWjeRufT1l1IW+5L6gwMmaMs1PN5IED1klDh/LU
	 PAUq+aoh0cPWszdLnX1Hc6ZH2ffyYc+3vw+6QkEUg22tb/Eege1/tqDqmTr/qux8Bv0nR
	 3wF7i+oo3d/W+hqZi5ZekBlYmEBmFpm7IQnxNkoCc1USy6L1WjB43ElKZnaO0+ojoSZwg
	 to0+i4Ym+admGovEtr0Vq8viscYq1vS1wooUDPDyhlRjW9sWxVZHAxCu+WcB5HJlBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726002;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V+tE/AYnt0gPIo9w4oe+i/zC/IsNBhmQaiZfe78FOiA=;
	b=YHuB6Z5M56RhZHouOg1KV8hV+5ybCm/InRvTmmG97Sfvxib3JtuT3TUkZKKXrMJG6bGJ
	 qSg8kTywFgvZwjheIfHz2HJGXGLXap8akfa/a+w30nV2XqC7/+Xpn+SBpJEj0GZovGisr
	 pAY3Ja7pFdk6BZnsvOlsmD9rXMhEbVrdDSEDXYymw5DiZ9HZohAFLvWryWAh218+9bwS3
	 ibWAO3BTWbE7avQNAwjNj+dGUx6DkfDi/aU8m/6b3GVh35E4R4Q3BgV2JR51l6dX4qQ8H
	 hV0QBbzK67sWt3FZQAlUKMVeBl+WieaDCyBkEl2cyQUKdqD6w02QR9avqx6+t3og41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QfF6mNF4;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2615606A338;
	Tue,  8 Dec 2026 10:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2615606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QfF6mNF4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796726002; x=1828262002;
  h=date:from:to:cc:subject:message-id;
  bh=V+tE/AYnt0gPIo9w4oe+i/zC/IsNBhmQaiZfe78FOiA=;
  b=QfF6mNF45sHTVQUrCN+YNkjagTmbnGJHgwd8Bj/nVFcyYSNvR2WHN6WE
   /99zdfMKb7S57P92kZwjzpkoTLQX4QnZgynpO1lxNv4UhBihIQdxORUv/
   NF5ESirh+lngu1wcy3Fxe3g83JxHkN8Tv3YwIcTOIpaxJL3KCr5VCpbme
   cSKx6eb3AGc+OU96urYw1cY+e3s3VG/naVo6FoI+5oeyOQr9PYUPelHuK
   GeuwSfKfls9ORCfiLA7gxIMZFYGqrl1IhzoVQIZdATgIMM+HhL7RnzW3f
   Z2hsN9uWG05wwSh9kSf79B71HooAmIv203taDW456O7jspy5UlFYuXuMj
   A==;
X-CSE-ConnectionGUID: nF7fvp5ITQiAmAn8GHrMRg==
X-CSE-MsgGUID: yXl6HejnTVueWvPEvtJVog==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5552156"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5552156"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 02:33:21 -0800
X-CSE-ConnectionGUID: G/5aSg7ORLC7lFfgwVvxqA==
X-CSE-MsgGUID: jrA5W+liROOLh91mLRU4SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15070146"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 08 Dec 2026 02:33:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xasVZ-000000005rE-3H4F;
	Tue, 08 Dec 2026 10:33:17 +0000
Date: Tue, 08 Dec 2026 11:33:12 +0100
From: kernel test robot <lkp@intel.com>
To: Dinh Nguyen <dinguyen@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [dinguyen:agilex5_edac_v5 2/3]
 drivers/edac/altera_edac.h:423:1: error: version control conflict marker in
 file
Message-ID: <20261208112405.H4ULEULQ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git agilex5_edac_v5
head:   7b0e8d2ca20a5c8b5a4130661d3aabfa9cfde2f5
commit: 7042edd390d4a135825104749745da8decff8027 [2/3] EDAC/altera: Add support for Agilex5 ECC manager
config: arm64-randconfig-2004-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208112405.H4ULEULQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project ab706b50e254becdbaeecc3eda55d472ebc7bf39)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208112405.H4ULEULQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208112405.H4ULEULQ-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/edac/altera_edac.c:30:
>> drivers/edac/altera_edac.h:423:1: error: version control conflict marker in file
     423 | <<<<<<< HEAD
         | ^
>> drivers/edac/altera_edac.c:2141:9: error: no member named 'agilex5_irqs' in 'struct altr_arria10_edac'
    2141 |                 edac->agilex5_irqs[i] = irq;
         |                 ~~~~  ^
>> drivers/edac/altera_edac.c:2188:12: error: no member named 'flag' in 'struct altr_arria10_edac'
    2188 |         if (edac->flag == SOCFPGA_AGILEX5) {
         |             ~~~~  ^
>> drivers/edac/altera_edac.c:2188:20: error: use of undeclared identifier 'SOCFPGA_AGILEX5'
    2188 |         if (edac->flag == SOCFPGA_AGILEX5) {
         |                           ^~~~~~~~~~~~~~~
   drivers/edac/altera_edac.c:2195:24: error: no member named 'agilex5_irqs' in 'struct altr_arria10_edac'
    2195 |                 edac->sb_irq = edac->agilex5_irqs[ALTR_AGILEX5_IRQ_GLOBAL_SBE];
         |                                ~~~~  ^
   drivers/edac/altera_edac.c:2236:19: error: no member named 'flag' in 'struct altr_arria10_edac'
    2236 |         } else if (edac->flag == SOCFPGA_A10) {
         |                    ~~~~  ^
   drivers/edac/altera_edac.c:2243:19: error: no member named 'flag' in 'struct altr_arria10_edac'
    2243 |         } else if (edac->flag == SOCFPGA_AGILEX5) {
         |                    ~~~~  ^
   drivers/edac/altera_edac.c:2243:27: error: use of undeclared identifier 'SOCFPGA_AGILEX5'
    2243 |         } else if (edac->flag == SOCFPGA_AGILEX5) {
         |                                  ^~~~~~~~~~~~~~~
   drivers/edac/altera_edac.c:2244:24: error: no member named 'agilex5_irqs' in 'struct altr_arria10_edac'
    2244 |                 edac->db_irq = edac->agilex5_irqs[ALTR_AGILEX5_IRQ_GLOBAL_DBE];
         |                                ~~~~  ^
   drivers/edac/altera_edac.c:2274:20: error: use of undeclared identifier 'SOCFPGA_AGILEX5'
    2274 |           .data = (void *)SOCFPGA_AGILEX5 },
         |                           ^~~~~~~~~~~~~~~
>> drivers/edac/altera_edac.c:2277:1: error: definition of variable with array type needs an explicit size or an initializer
    2277 | MODULE_DEVICE_TABLE(of, altr_edac_a10_of_match);
         | ^
   include/linux/module.h:256:21: note: expanded from macro 'MODULE_DEVICE_TABLE'
     256 | static typeof(name) __mod_device_table(type, name)                      \
         |                     ^
   include/linux/module.h:247:2: note: expanded from macro '__mod_device_table'
     247 |         __PASTE(__mod_device_table__,   \
         |         ^
   include/linux/compiler_types.h:16:23: note: expanded from macro '__PASTE'
      16 | #define __PASTE(a, b) ___PASTE(a, b)
         |                       ^
   include/linux/compiler_types.h:15:24: note: expanded from macro '___PASTE'
      15 | #define ___PASTE(a, b) a##b
         |                        ^
   <scratch space>:210:1: note: expanded from here
     210 | __mod_device_table__kmod_altera_edac__of__altr_edac_a10_of_match
         | ^
   11 errors generated.


vim +423 drivers/edac/altera_edac.h

   413	
   414	struct altr_arria10_edac {
   415		struct device		*dev;
   416		struct regmap		*ecc_mgr_map;
   417		int sb_irq;
   418		int db_irq;
   419		struct irq_domain	*domain;
   420		struct irq_chip		irq_chip;
   421		struct list_head	a10_ecc_devices;
   422		struct notifier_block	panic_notifier;
 > 423	<<<<<<< HEAD
   424	
   425		enum altr_platform	platform;
   426	=======
   427		unsigned long		flag;
   428	
   429		/*
   430		 * Agilex5 ECC manager supports up to 7 named interrupts. Entries
   431		 * are indexed by the altr_agilex5_irq_idx enum and hold the virtual
   432		 * IRQ number.
   433		 */
   434		u32			agilex5_irqs[ALTR_AGILEX5_NUM_IRQS];
   435	>>>>>>> fa60d8e393d02 (EDAC/altera: Add support for Agilex5 ECC manager)
   436	};
   437	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
