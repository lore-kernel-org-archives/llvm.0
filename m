Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283215;
	b=DD9G51kr/nFtEOeqjiD99XdD/dZP1nyiJiw9YKxOjC8nlxWTfVNJQllw8i7sUoGhDe3j
	 pr+7WcLZBXQAL30PB9Rs9iYHhFMjTsoXtPKxP0qJb7ydT+6/3wEAiSbm7pr3mmSPWDKgD
	 VBYmFT8XNxu3p8Jt+7vhFiAqn+JeS1L3lZ+CFesU8ZphaWsD/AK8PHlrjYyT5FYDXFN0r
	 tQRNc2De/dDAxTYVefDWsKKq+r4sSBAW8TiPRWrhF9X5mQtwmkUjRvAEia1/pgG3u8C67
	 VGRoHNvzS8/FV2HaJcV+YQRD3tuxD6N75LSu4meRE9kyc/oPJNHduSE3JIo0QMzaUPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283215;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JDJAATiba63hgHOm82vm/nkqLEKv8dhO3g+cpbp4dXI=;
	b=pgWEvZzcOsod+pzOszwfhYk4w21WwiXcteLC6Hm5maDYUu1qql9+Y1inGpt1XJBRReQ3
	 CjevynHWMYRAhmJ5LdhPztgY94ezn0bs6CcuyulueikgfNcxy+jej6djt4AVaUQsLtrbO
	 ypReyN9LhUA5bV7JyqOYP+MizTbPWLpzQpkc6JhoMwzF09Is5CFLfFAbZVgNCDcRob7C9
	 PRoRTTvicc1oL0iyoAmnlKVX2kwlD5XWji0ht3/qMdhOVeAnG7IbyjzSeGoDeM/T3xtdm
	 owStxo2zW1cxpl/nL2UfIu6fORhexX995yfD8HTwKZze3NAWnvNtqpLvDwjFqr0mHJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=daU+0pU4;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FA7606A31D;
	Mon, 14 Dec 2026 21:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77FA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=daU+0pU4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797283214; x=1828819214;
  h=date:from:to:cc:subject:message-id;
  bh=JDJAATiba63hgHOm82vm/nkqLEKv8dhO3g+cpbp4dXI=;
  b=daU+0pU4vzUEs5NVrkdzVeW0GpBOzf5wLTqQlnxzBAOWk6peYtSNqy1S
   a300F3Q9GkkgoCy40gnOiTg5+10UUgO1Mw0dgqzbJ7XcQX4U6XELbfzXs
   PoVcJoG98t8nqiotTQEt87FdoSpUyh3TGg6JhrdHM9Ui7to/pgtue3jA7
   U6SeZzNBAyZSB6CW+IxUpRw4etgZ4+ZnI0YjDrsIImgY1KX7KvVHDd+82
   R4XSiri234suXpx6Ec3ARRW2vGe6W9NRzNFNUBKDnw1BSLricpB++ORcM
   GubQgOnQex8p/cf4nKHpE3eFmPf9u16BYCpdTmxhV5FgokxHzCkzdG2Vo
   A==;
X-CSE-ConnectionGUID: d5roq2+zRuWDSIscRQAxPQ==
X-CSE-MsgGUID: mnLQEFHyQTWWPnwPE098kA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6292268"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6292268"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:20:14 -0800
X-CSE-ConnectionGUID: kiH3obroRfim9EvNqBRC6w==
X-CSE-MsgGUID: ZmhX/gNpQH2COv38ObnmoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16548163"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 13:20:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdDSr-000000002xd-3uop;
	Mon, 14 Dec 2026 21:20:09 +0000
Date: Mon, 14 Dec 2026 22:19:58 +0100
From: kernel test robot <lkp@intel.com>
To: Christian Brauner <brauner@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Christian Brauner <christianvanbrauner@gmail.com>
Subject: [brauner-vfs:work.lockdep.nofault 9/10]
 lib/locking-selftest.c:2657:2: error: call to undeclared function
 'lockdep_reset_lock'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261214221323.sDMoQNUY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git work.lockdep.nofault
head:   0afa9c6b41c394eac84eb1211bf48fa8468d37c9
commit: dfec591cf830727b93acfba29317ee3d03ba4bc7 [9/10] lockdep/selftests: test the page fault wait type
config: mips-randconfig-2001-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214221323.sDMoQNUY-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214221323.sDMoQNUY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214221323.sDMoQNUY-lkp@intel.com/

All errors (new ones prefixed by >>):

>> lib/locking-selftest.c:2657:2: error: call to undeclared function 'lockdep_reset_lock'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2657 |         lockdep_reset_lock(&nofault_mutex.dep_map);
         |         ^
   lib/locking-selftest.c:2657:2: note: did you mean 'lockdep_free_task'?
   include/linux/lockdep.h:460:20: note: 'lockdep_free_task' declared here
     460 | static inline void lockdep_free_task(struct task_struct *task) {}
         |                    ^
>> lib/locking-selftest.c:2657:36: error: no member named 'dep_map' in 'struct mutex'
    2657 |         lockdep_reset_lock(&nofault_mutex.dep_map);
         |                             ~~~~~~~~~~~~~ ^
   lib/locking-selftest.c:2658:34: error: no member named 'dep_map' in 'struct mutex'
    2658 |         lockdep_reset_lock(&plain_mutex.dep_map);
         |                             ~~~~~~~~~~~ ^
>> lib/locking-selftest.c:2659:34: error: no member named 'dep_map' in 'struct rw_semaphore'
    2659 |         lockdep_reset_lock(&fault_rwsem.dep_map);
         |                             ~~~~~~~~~~~ ^
   4 errors generated.


vim +/lockdep_reset_lock +2657 lib/locking-selftest.c

  2653	
  2654	static void nofault_locks_init(void)
  2655	{
  2656		/* Forget what earlier tests taught lockdep about these classes. */
> 2657		lockdep_reset_lock(&nofault_mutex.dep_map);
  2658		lockdep_reset_lock(&plain_mutex.dep_map);
> 2659		lockdep_reset_lock(&fault_rwsem.dep_map);
  2660	
  2661		mutex_init(&nofault_mutex);
  2662		lockdep_set_nofault(&nofault_mutex);
  2663		mutex_init(&plain_mutex);
  2664		init_rwsem(&fault_rwsem);
  2665		lockdep_set_wait_type(&fault_rwsem, LD_WAIT_FAULT);
  2666	}
  2667	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
