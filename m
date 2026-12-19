Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646697;
	b=R6B65ZirJCTvHEoVIhNRDR8cYG/rSW5ruW1/M9DMl8f4K6C6wGNqLu3q8IcoIzmLEGDU
	 0pisRX5gGYkL4nmVAEkSQrkG3wQd5mb78YWHPvUF5dzWWLmlApkIgahS0BBP6XAxcNTFD
	 zY+y/KjvpNru5P5uqEh4FGmcVRvqk0E0NhaoRZYWk1/rDAF9EUMl85BWYP5WFVS0ZPcdC
	 Tq2OKPqPZ2PInBXxw1TARAMXddz7Zc4TerVe+EEkTIXc8PIEHIU9+jElv6HJfJZ+ISIF4
	 cqFZtRn3K23l30I3A2oAJd6KMW5dDz5CX4iTV5xNCHubBE0i91mcggkytzUlbgkLXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646697;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=n+hVYx6eEw5/sm7OhfzcfyRdYyEpdgznH2S5qLlUjsc=;
	b=AMLpbkJuW8tN1Mfb86y2lbsi3vtwMYwtNw3EbI/bDlucQQrjPb6ej8E7vIgSyJFU5o83
	 /vqT+j4K4Xlke5qUXnHKu5bRIyOqgRXPa6zD8J4dtGR//+Voj4YEV9DFJjmo67k8J/JIv
	 haj/DgkmtuQTgQEtZoYWHEZBT0TrXd6H4lXdAVar/u/UP5wtoltOi2RmuF7fV3XV8qgnR
	 cNROVrI+N+6wa/SEEaBm4ceWZnQr2g8QCMTXd5aL6cxv6JhzRF1lL5+Q7a4vvw/BhERm5
	 jbnLSTyAo4TTkCWACFJseYw3z0Cox4LY7sbD30BzyPBwsDqG1WfG+fkz0NdOnCcMylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrmAow7R;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EB3606A32D;
	Sat, 19 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VrmAow7R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797646697; x=1829182697;
  h=date:from:to:cc:subject:message-id;
  bh=n+hVYx6eEw5/sm7OhfzcfyRdYyEpdgznH2S5qLlUjsc=;
  b=VrmAow7R9DRPvyH9AcrGoZVSXu2FFJ5mmTsdHaMuIq4r4jzI4lL7xvug
   NSYTjyd0jxuaQY6rYKLseljtdCeW5kqwHfzr+bRQ0Ys1wN3+EcX0/wyvv
   m0UEQ8N20230ZOQeAGczfBzsDwYBFCPaQUjRdTbFMx9gWya4mkGLTYCp8
   yOfiamEXT9L9b6mp9cB4mhDVSHdG/XUune6A0kJ2KBNsbxESO4EIo2C4D
   +aHbuXcBjSEvx/VPS1fx/pQHjbtZlM8pfOZTalgAJWq61Kc9sb3EH5CHA
   QW5mBuWLo0mBud1EfQ85hrr1/Chw5aPXhe0zAzMZGKIwnZ+zNBBfPnx5t
   g==;
X-CSE-ConnectionGUID: ShXCAFlBRCOT1TP5hiZmzw==
X-CSE-MsgGUID: CgwBPQwKQo2nU6ZpEE4hTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6683485"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6683485"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:18:16 -0800
X-CSE-ConnectionGUID: yFmExcE9RKyaZmJBoMMv7g==
X-CSE-MsgGUID: 340Hf6UuRbejVUC6ly2oCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18057109"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 18 Dec 2026 18:18:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xek1T-000000004oD-2hq0;
	Sat, 19 Dec 2026 02:18:11 +0000
Date: Sat, 19 Dec 2026 03:17:14 +0100
From: kernel test robot <lkp@intel.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [axboe:io_uring-waitid-ms 2/22]
 include/linux/sched/signal.h:779:3: warning: releasing spinlock
 'wl->sig[#undefined].wait_lock' that was not held
Message-ID: <20261219031311.YFnP21II-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git io_uring-waitid-ms
head:   2d2b913dc38d0a4a346d1e3d9ad0493240c50a78
commit: 05f9cb379f5185d1390b337c7c70c0ef84c0792f [2/22] signal: add signal->wait_lock
config: arm-randconfig-2004-20261218 (https://download.01.org/0day-ci/archive/20261219/20261219031311.YFnP21II-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219031311.YFnP21II-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219031311.YFnP21II-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/scsi/sg.c:26:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
   include/linux/sched/signal.h:767:1: warning: spinlock 'sig->wait_lock' is not held on every path through here [-Wthread-safety-analysis]
     767 | }
         | ^
   include/linux/sched/signal.h:765:2: note: spinlock acquired here
     765 |         spin_lock_nested(&sig->wait_lock, wl->nr);
         |         ^
   include/linux/spinlock.h:365:35: note: expanded from macro 'spin_lock_nested'
     365 |         __release(spinlock_check(lock)); __acquire(lock);       \
         |                                          ^
   include/linux/compiler-context-analysis.h:375:23: note: expanded from macro '__acquire'
     375 | #define __acquire(x)            __acquire_ctx_lock(x)
         |                                 ^
   In file included from drivers/scsi/sg.c:26:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
>> include/linux/sched/signal.h:779:3: warning: releasing spinlock 'wl->sig[#undefined].wait_lock' that was not held [-Wthread-safety-analysis]
     779 |                 spin_unlock(&wl->sig[--wl->nr]->wait_lock);
         |                 ^
   2 warnings generated.
--
   In file included from drivers/scsi/scsi_transport_fc.c:17:
   In file included from include/linux/bsg-lib.h:12:
   In file included from include/linux/blkdev.h:9:
   In file included from include/linux/blk_types.h:10:
   In file included from include/linux/bvec.h:10:
   In file included from include/linux/highmem.h:5:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
   include/linux/sched/signal.h:767:1: warning: spinlock 'sig->wait_lock' is not held on every path through here [-Wthread-safety-analysis]
     767 | }
         | ^
   include/linux/sched/signal.h:765:2: note: spinlock acquired here
     765 |         spin_lock_nested(&sig->wait_lock, wl->nr);
         |         ^
   include/linux/spinlock.h:365:35: note: expanded from macro 'spin_lock_nested'
     365 |         __release(spinlock_check(lock)); __acquire(lock);       \
         |                                          ^
   include/linux/compiler-context-analysis.h:375:23: note: expanded from macro '__acquire'
     375 | #define __acquire(x)            __acquire_ctx_lock(x)
         |                                 ^
   In file included from drivers/scsi/scsi_transport_fc.c:17:
   In file included from include/linux/bsg-lib.h:12:
   In file included from include/linux/blkdev.h:9:
   In file included from include/linux/blk_types.h:10:
   In file included from include/linux/bvec.h:10:
   In file included from include/linux/highmem.h:5:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
>> include/linux/sched/signal.h:779:3: warning: releasing spinlock 'wl->sig[#undefined].wait_lock' that was not held [-Wthread-safety-analysis]
     779 |                 spin_unlock(&wl->sig[--wl->nr]->wait_lock);
         |                 ^
   In file included from drivers/scsi/scsi_transport_fc.c:25:
   include/uapi/scsi/scsi_bsg_fc.h:280:4: warning: field rqst_data within 'struct fc_bsg_request' is less aligned than 'union (unnamed at include/uapi/scsi/scsi_bsg_fc.h:271:2)' and is usually due to 'struct fc_bsg_request' being packed, which can lead to unaligned accesses [-Wunaligned-access]
     280 |         } rqst_data;
         |           ^
   3 warnings generated.
--
   In file included from drivers/scsi/scsi_transport_iscsi.c:13:
   In file included from include/linux/bsg-lib.h:12:
   In file included from include/linux/blkdev.h:9:
   In file included from include/linux/blk_types.h:10:
   In file included from include/linux/bvec.h:10:
   In file included from include/linux/highmem.h:5:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
   include/linux/sched/signal.h:767:1: warning: spinlock 'sig->wait_lock' is not held on every path through here [-Wthread-safety-analysis]
     767 | }
         | ^
   include/linux/sched/signal.h:765:2: note: spinlock acquired here
     765 |         spin_lock_nested(&sig->wait_lock, wl->nr);
         |         ^
   include/linux/spinlock.h:365:35: note: expanded from macro 'spin_lock_nested'
     365 |         __release(spinlock_check(lock)); __acquire(lock);       \
         |                                          ^
   include/linux/compiler-context-analysis.h:375:23: note: expanded from macro '__acquire'
     375 | #define __acquire(x)            __acquire_ctx_lock(x)
         |                                 ^
   In file included from drivers/scsi/scsi_transport_iscsi.c:13:
   In file included from include/linux/bsg-lib.h:12:
   In file included from include/linux/blkdev.h:9:
   In file included from include/linux/blk_types.h:10:
   In file included from include/linux/bvec.h:10:
   In file included from include/linux/highmem.h:5:
   In file included from include/linux/fs.h:5:
   In file included from include/linux/fs/super.h:5:
   In file included from include/linux/fs/super_types.h:13:
   In file included from include/linux/percpu-rwsem.h:7:
   In file included from include/linux/rcuwait.h:6:
>> include/linux/sched/signal.h:779:3: warning: releasing spinlock 'wl->sig[#undefined].wait_lock' that was not held [-Wthread-safety-analysis]
     779 |                 spin_unlock(&wl->sig[--wl->nr]->wait_lock);
         |                 ^
   In file included from drivers/scsi/scsi_transport_iscsi.c:23:
   include/scsi/scsi_bsg_iscsi.h:71:4: warning: field rqst_data within 'struct iscsi_bsg_request' is less aligned than 'union (unnamed at include/scsi/scsi_bsg_iscsi.h:69:2)' and is usually due to 'struct iscsi_bsg_request' being packed, which can lead to unaligned accesses [-Wunaligned-access]
      71 |         } rqst_data;
         |           ^
   3 warnings generated.


vim +779 include/linux/sched/signal.h

   774	
   775	/* drop all but the first @nr */
   776	static inline void wait_unlock_to(struct wait_locks *wl, unsigned int nr)
   777	{
   778		while (wl->nr > nr)
 > 779			spin_unlock(&wl->sig[--wl->nr]->wait_lock);
   780	}
   781	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
