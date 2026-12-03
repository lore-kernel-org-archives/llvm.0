Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277122;
	b=LT/eaad1MEM99me5j3z2uHKQ5wEBT9IZAopnJxRw5nccxxeRVg8ZSce+5443PJ8Gi+0p
	 jxmnfdqaBEtvN1LIZflvUoyrvQs7I1E91OawJztaw16YmEBHtNczqSWzwQ2pFmnsWJrag
	 N67mkGz7BuQlL+zid2lDXgKp+J0yptO/iVPx9oIs4qw1ZT08vFPuW7REwLmjHxnyETcLY
	 jRhH5hvmJlQMkX0PpzjGNtXCZ+x0jFal+zuSxGh/k48ff+m5tOo6hJX+D7NsfCgAksIY8
	 0zCqPO1TttXWRDWBfwZvJHCv0ZcKfanE502/CzvibcnGVla1Zo3FkRiu3F0kKIO33xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7IBGHUpdgqxlG8Ib4SYPgG9YymN1D+dfFEnn8TwosIE=;
	b=tZoXplFfRO9Vrut6N2JATsLZ2tW/VjBV8ZbQf9iL0p6ncauMlQ1oiWV3736j/+lxjxcS
	 J75jPzDy5QuOg0lxAc+zPmSqBAko/SU8qwunUXs+QXAYZMhBc7ryRTeX4UjdTfd/Lk2sA
	 PRg04GWUfQmqwY8ms7XckOqpXTI6QfKPlMTmIjFfpMaQeF7g3UoZaq/oqhvGWvXeF77HF
	 SsAvKL+ZAG2lwN059F50ctT7j7Iwqe/75HzgSruXvivUKj8bf0+gHKwS2ggjqLjTS5pHC
	 Qxl+aZA18/i+p8hNJjKH6QvCN4G4PxZVbtqKNwRGt7WMSRZGsrepoGFO4jZZuL2C77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P3tnIBDm;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4EA606A32C;
	Thu,  3 Dec 2026 05:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P3tnIBDm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796277122; x=1827813122;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7IBGHUpdgqxlG8Ib4SYPgG9YymN1D+dfFEnn8TwosIE=;
  b=P3tnIBDmS64LpiwOsr+E1TPyyLq16qenvPNCWWdwBuGcjY7ym7H2qmep
   ajUhr7n9OqWXvJZ09+zqxqzrsx0NnLGbXhxyv3VYG90X8veCuEqNxTDas
   +1KYBX66B5kKE/7vtTvPg92S/KfoAsfO49kob6+C+QFD1+Epb/YWrXfnC
   uD46XeeFB90ozh/xKZlx4n5OQ41AICjNl4VSgQ72Kbk5HPa1D0BN4ri11
   RxuDEa5sARNbJpcZ/YAyb0sgqynM+cOg55AfIXAkqHp4QUI2LbSVMumMT
   xbklQCxUUG9036Ym6dVxJjiffYCGoyjphqw+i1FqJQ6x1PYw1FPmsGlIz
   A==;
X-CSE-ConnectionGUID: HiqucBYvTPOpq5VJ6xLsaQ==
X-CSE-MsgGUID: 2ENiNLEyTfSLQ1vKr5+8RA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5126281"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5126281"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:51:57 -0800
X-CSE-ConnectionGUID: JJ/tFzfRRayavg3o64vK1g==
X-CSE-MsgGUID: Og8FnRNITseTdAo1xT60Ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13704351"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 02 Dec 2026 21:51:53 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYzjR-00000001h0d-3LC2;
	Thu, 03 Dec 2026 05:51:49 +0000
Date: Thu, 3 Dec 2026 13:51:30 +0800
From: kernel test robot <lkp@intel.com>
To: Shivang Upadhyay <shivangu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
	ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
	joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
	mbenes@suse.cz
Subject: Re: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
Message-ID: <20261203134446.vzB3KVC8-lkp@intel.com>
References: <20261202074059.899491-11-shivangu@linux.ibm.com>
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
In-Reply-To: <20261202074059.899491-11-shivangu@linux.ibm.com>

Hi Shivang,

kernel test robot noticed the following build errors:

[auto build test ERROR on powerpc/next]
[also build test ERROR on powerpc/fixes linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shivang-Upadhyay/objtool-Make-symbol-offsets-section-relative-in-linked-objects/20261202-131048
base:   https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next
patch link:    https://lore.kernel.org/r/20261202074059.899491-11-shivangu%40linux.ibm.com
patch subject: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
config: powerpc64-randconfig-1001-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203134446.vzB3KVC8-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203134446.vzB3KVC8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203134446.vzB3KVC8-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
>> make[4]: *** [arch/powerpc/Makefile.postlink:48: vmlinux.unstripped] Error 255 shuffle=359930169
--
>> vmlinux.unstripped: error: objtool: _etext(): can't find starting instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
