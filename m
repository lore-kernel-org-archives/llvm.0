Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636882;
	b=CH+9yplgAs/txSACJNagWcm1OZPHtr2gT2yqjX8h3EuWLq2WsSx86U+b/RcJk1tugvtc
	 PJp4fCM4kGDuGFmN0ijX5RcckBLfs+RNO1hzSpjDqVln12CQEv9wytiYT+Iz6jnOXPp83
	 MuD7e4USJbGL3YrI2hTTZ01HRAsyqh2eKnU5qn9QMFG9UX1ITpUzUEVzVX/W5BQDPtm+l
	 sqqkR1zyKzr1C1hHknDLH7fpH8bAXMq+NurIU6PbDk2BZfeSJZfxqTIebRRANOGZ8Z7LL
	 W1UVRRe+ZEcCEgIW2IgZjPrs99xCbXJlkH/xOd42AxFRtS1W7MtdEFWJ7zleFrgomIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636882;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pyW0dgpBu4hl/1u7jffU8sRU6Tt0sEk4YgD8cSHLkHc=;
	b=H0BVFMJNPu0Mei/OuVuDLBoQCdpNqHs2+qNEmwdWImhsic33Uv/2BgqTR2oToCon9G+I
	 5ODg6D/9vkISONhKfMNa4JG0YVg4EjXxAGasutQkjUlzRMm5ge1h9cNGKjcEDxXfJzKj/
	 r5r+dl1PqZ3izQOrAf74a0VPhHQ+8IJaW0bzmhLJGP1q0/uUbTdfFAH6ljdRDMBjMF8M/
	 nnbjPS1azzegOQ+S1GAnL2W+fzrAO2hcm/usSlsuYVrcJsE6GWB8JWONYBNpKaBjEnxhP
	 riXfCZnzCFds8Wm+243E5oHyyerjZITdmy+fTy4AUslGI0TtWn/SZnAgqnCWv7n64JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBeOWgot;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB86606A31F;
	Wed, 30 Dec 2026 13:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBeOWgot
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798636882; x=1830172882;
  h=date:from:to:cc:subject:message-id;
  bh=pyW0dgpBu4hl/1u7jffU8sRU6Tt0sEk4YgD8cSHLkHc=;
  b=kBeOWgotTzIfNt+LXEPEkB8QCRMzGf8ZfdvZtELhn+syKx+Jjq5DF1R4
   lhL0XJ2jWHYGId7jiiFGjFrbDSNQySBhC66hnE9DbFtyw4ePdqB985vVA
   XS8CTF/Q3iZQIaLwzGp+ztnCVxGy6NMbTXk52WvQVIlQXG1/9mL/NN4XM
   WJ890J4NkwLl4ncTPAOxibchkFYis2X6aeaD461VRQkoMLvVLrBViDdh+
   SSTMnnxFIFpkpBAPjEL3hGWIig6f7FwdxnPeT6VlEwCvu/qG2bBaSuIYX
   f9nZJEmtfN7JyT1HkN0BuOvnX1r8X5sMh/rEmeCbugA66xANBun5+qif3
   Q==;
X-CSE-ConnectionGUID: qwBhyLSQQzmKmHlqEY0Beg==
X-CSE-MsgGUID: +p1fCs0YQpCwYi1B6HZ0bQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7478836"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7478836"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:21:21 -0800
X-CSE-ConnectionGUID: lB3OhRTBRGaNUfAwqW5E7w==
X-CSE-MsgGUID: SL36MKaVQ5u1+2Xt24cceQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22647544"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 05:21:20 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xitcD-00000000K06-1sx9;
	Wed, 30 Dec 2026 13:21:17 +0000
Date: Wed, 30 Dec 2026 21:20:32 +0800
From: kernel test robot <lkp@intel.com>
To: Chao Yu <chao@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [chao:bugfix/misc 2/6] include/trace/events/f2fs.h:2738:19:
 error: call to undeclared function 'get_pages'; ISO C99 and later do not
 support implicit function declarations
Message-ID: <20261230210959.2wQFivgR-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/chao/linux.git bugfix/misc
head:   c997a968bbbae7a736cefb029fadbb4292895578
commit: 6f981eb5e8d2005c3e6a17161f9eefb034414bb4 [2/6] f2fs: introduce trace_f2fs_enable_checkpoint()
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261230/20261230210959.2wQFivgR-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230210959.2wQFivgR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230210959.2wQFivgR-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from fs/f2fs/super.c:42:
   In file included from include/trace/events/f2fs.h:2761:
   In file included from include/trace/define_trace.h:132:
   In file included from include/trace/trace_events.h:489:
>> include/trace/events/f2fs.h:2738:19: error: call to undeclared function 'get_pages'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2738 |                 __entry->meta   = get_pages(sbi, F2FS_DIRTY_META);
         |                                   ^
   include/trace/events/f2fs.h:2738:19: note: did you mean 'get_page'?
   include/linux/mm.h:2266:20: note: 'get_page' declared here
    2266 | static inline void get_page(struct page *page)
         |                    ^
   In file included from fs/f2fs/super.c:42:
   In file included from include/trace/events/f2fs.h:2761:
   In file included from include/trace/define_trace.h:133:
   In file included from include/trace/perf.h:110:
>> include/trace/events/f2fs.h:2738:19: error: call to undeclared function 'get_pages'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    2738 |                 __entry->meta   = get_pages(sbi, F2FS_DIRTY_META);
         |                                   ^
   2 errors generated.


vim +/get_pages +2738 include/trace/events/f2fs.h

  2719	
  2720		TP_PROTO(struct f2fs_sb_info *sbi, u16 phase),
  2721	
  2722		TP_ARGS(sbi, phase),
  2723	
  2724		TP_STRUCT__entry(
  2725			__field(dev_t, dev)
  2726			__field(u16, phase)
  2727			__field(long long, meta)
  2728			__field(long long, imeta)
  2729			__field(long long, nodes)
  2730			__field(long long, data)
  2731			__field(long long, dents)
  2732			__field(long long, qdata)
  2733		),
  2734	
  2735		TP_fast_assign(
  2736			__entry->dev	= sbi->sb->s_dev;
  2737			__entry->phase	= phase;
> 2738			__entry->meta	= get_pages(sbi, F2FS_DIRTY_META);
  2739			__entry->imeta	= get_pages(sbi, F2FS_DIRTY_IMETA);
  2740			__entry->nodes	= get_pages(sbi, F2FS_DIRTY_NODES);
  2741			__entry->data	= get_pages(sbi, F2FS_DIRTY_DATA);
  2742			__entry->dents	= get_pages(sbi, F2FS_DIRTY_DENTS);
  2743			__entry->qdata	= get_pages(sbi, F2FS_DIRTY_QDATA);
  2744		),
  2745	
  2746		TP_printk("dev = (%d,%d), phase: %s, meta: %lld, imeta: %lld, "
  2747			"nodes: %lld, data: %lld, dents: %lld, qdata: %lld",
  2748			show_dev(__entry->dev),
  2749			show_enable_cp_phase(__entry->phase),
  2750			__entry->meta,
  2751			__entry->imeta,
  2752			__entry->nodes,
  2753			__entry->data,
  2754			__entry->dents,
  2755			__entry->qdata)
  2756	);
  2757	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
