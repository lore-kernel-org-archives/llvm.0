Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001841;
	b=EBVmDj9QJUzRoU0NpdjJOpAD52heU/qb797ICWrvHND2lBHNVuIfl/jLqqs8ssZ7L4/X
	 hhugVmfn4ZBbC1ogYDcvvypSC3RhDsd1uhuAG7WxOSqpZj4C/VNJ4Gb7Q1iI0a7wx0AUC
	 Q9oEhtaAt7zTBlAaN+g/WKYtBFJcS9WPYWmiIju88lE6qo1GIdD1YDlxnKky+hhYn8zuA
	 N7DlpyK6nJmFQ3gL2AcAM8n66BjmTYijeFmZ0p0S4lXAq3ctCJA4aU0ikT7fQCJO9btQY
	 o0pXzpn+bK+j9/1PVMitEd2mAjepjGUC/MPfm0fPXQ37paally0oqtlNgtKwrCrYanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001841;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6dOKCd1y61bifh5vFNrmo5xYpeq3r8UlM4AN3TVFDNI=;
	b=vYk/G6+vH2d61+/A/uEC8aYJs+1RbF3o4EL88+UhVqrpJN4HpEcZlcFQQZFsK9tEUNRt
	 n6O/YW0Y0ygbkKpHLuEwxEe5kA1OI9kobQg42YN7N4bH2ZBcahntda8fWD3Ab2sYTHd1I
	 zXNP/vUME8Wk8zPV2HM8x1+YWijJ+eWX/ILuJ4CUN/+QsAEhEoBRmhTPlwUUwlDJWg/sW
	 Y2UChZkvv19gIJ5/QBgfgIXxkgXq94SOI+uSo5CTt+5z5mQg8JuTWx619Mk7vpYDcdAfy
	 Mjm+x/12dHwu+4tcauyRVoRnSExthtV2w0/J7psGbc5T7QMJRFKQygoJ/mCIgveNtug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hbtklr25;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F331D606A31A;
	Wed, 23 Dec 2026 04:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F331D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hbtklr25
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798001840; x=1829537840;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6dOKCd1y61bifh5vFNrmo5xYpeq3r8UlM4AN3TVFDNI=;
  b=Hbtklr25VMoqUdDmjL6kKCHJ+Bzudc3DFvthRBa2dpc8ge7nqXvLr6D2
   Qa2lctugNkAaQuQOtvZPE+X+RCGBTIagrnLQDuHTuA31OqaEREfQAHzCq
   ZvxnQr5AJi+YVK6GE9UmHo6F7KLmrEUZMLFXTiqZ57yFhJ+0EOJXV0sLZ
   ccXL/sjGUvy3ZXRgh+Pom1FrdDJ9EkpzQs+o2YhejDU1gHtDkSIhE7aoH
   efPMFZQIEKdXueEuYZfJtF0V+nUU67LNNQEKm0WXVNeUy2jH4yby8bLtv
   bK4ElxVhpIox2qk1jcc1OMQOBzvohjNQ3CJRnXw/hoJAPCS8THX45uoL0
   A==;
X-CSE-ConnectionGUID: rQKwD4zGS0+vy/UHc+nMdw==
X-CSE-MsgGUID: QBpUfwXLRDWUSPKMfeBTUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7252033"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7252033"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 20:57:20 -0800
X-CSE-ConnectionGUID: HA10uSikRv+62mF8k1xunQ==
X-CSE-MsgGUID: Cx0RiVQLQnyJcZ/QAxe65A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19091792"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 20:57:17 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgEPZ-000000005Vn-3LYM;
	Wed, 23 Dec 2026 04:57:13 +0000
Date: Wed, 23 Dec 2026 12:56:53 +0800
From: kernel test robot <lkp@intel.com>
To: soovwv <soovwv@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	soovwv <soovwv@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid
 namespace
Message-ID: <20261223124935.E3zaZLYR-lkp@intel.com>
References: <20261222145312.54636-1-soovwv@gmail.com>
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
In-Reply-To: <20261222145312.54636-1-soovwv@gmail.com>

Hi soovwv,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Jiwoo-Kim/pidfd-restrict-pidfd_getfd-to-the-caller-s-pid-namespace/20261118-002332]

url:    https://github.com/intel-lab-lkp/linux/commits/soovwv/nsproxy-restrict-setns-via-pidfd-to-the-caller-s-pid-namespace/20261222-235312
base:   https://github.com/intel-lab-lkp/linux Jiwoo-Kim/pidfd-restrict-pidfd_getfd-to-the-caller-s-pid-namespace/20261118-002332
patch link:    https://lore.kernel.org/r/20261222145312.54636-1-soovwv%40gmail.com
patch subject: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261223/20261223124935.E3zaZLYR-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 9e962886429df8364d0ce00c206c616bfae2b24c)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223124935.E3zaZLYR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223124935.E3zaZLYR-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/nsproxy.c:413:7: error: call to undeclared function 'pid_in_current_pidns'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     413 |         if (!pid_in_current_pidns(pid))
         |              ^
   1 error generated.


vim +/pid_in_current_pidns +413 kernel/nsproxy.c

   396	
   397	/*
   398	 * This is the inverse operation to unshare().
   399	 * Ordering is equivalent to the standard ordering used everywhere else
   400	 * during unshare and process creation. The switch to the new set of
   401	 * namespaces occurs at the point of no return after installation of
   402	 * all requested namespaces was successful in commit_nsset().
   403	 */
   404	static int validate_nsset(struct nsset *nsset, struct pid *pid)
   405	{
   406		int ret = 0;
   407		unsigned flags = nsset->flags;
   408		struct user_namespace *user_ns = NULL;
   409		struct pid_namespace *pid_ns = NULL;
   410		struct nsproxy *nsp;
   411		struct task_struct *tsk;
   412	
 > 413		if (!pid_in_current_pidns(pid))
   414			return -EREMOTE;
   415	
   416		/* Take a "snapshot" of the target task's namespaces. */
   417		rcu_read_lock();
   418		tsk = pid_task(pid, PIDTYPE_PID);
   419		if (!tsk) {
   420			rcu_read_unlock();
   421			return -ESRCH;
   422		}
   423	
   424		if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
   425			rcu_read_unlock();
   426			return -EPERM;
   427		}
   428	
   429		task_lock(tsk);
   430		nsp = tsk->nsproxy;
   431		if (nsp)
   432			get_nsproxy(nsp);
   433		task_unlock(tsk);
   434		if (!nsp) {
   435			rcu_read_unlock();
   436			return -ESRCH;
   437		}
   438	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
