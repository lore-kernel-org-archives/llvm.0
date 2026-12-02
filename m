Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247324;
	b=CnGMmIA6X+IiQPFxpOoCU5vG3+/xcoPOOW2HL5XdrTXmoAcNp5q2nHqLvJKPUoTQnoNb
	 42OVCCtuxdgsBsImP1kSO7e4rWUQ8tIUySMrKTrDdSFAErEKwVHIl6f7EAFGZ8Y7IncRM
	 wDEPzcbzmPYP8I9Cp2Tmv92QxaWR4IKhIQj7O9qikiXQQbYK9R35fjIyLhfE+YE9bBG9b
	 OvUUTNP+h3761Bn4bwJOALVBYqRlzsJbIs+icvvWfd5mzSLG9aM/spmZI+ChS+x+017O1
	 V5OhDSuHImXKlpGLBQCPCFjVN4qj7BwSWUNaGwC69rZW/m6k3iJFCs3ERvNqY/2BOYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247324;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cHgZFHk495IcmommaH1S2egEUgvQ0Gm4lu6uVzm3rn8=;
	b=Fwtu0v52x+ccYRox+kKEaXFJhfDXgUONVqhjHYH9lOaEzE9MiGnIUjp9M9Pw2OczUyTX
	 YF5m5ptqJMG6Y9DMlLXvvCZCzzdRABJE6jDtAD5ezEUx/Vi2NFzbzsZrpRJc9n/4OoD1E
	 54w8i+OfzbMOFxWCU6ieg3izm9lCE1VegGyvbr6vxabUZTY5oVg1sBm71yim/bQRziZKy
	 98F3NPc/3Jbm0HZhxw/lQ9nEQ5FnmZc2jzKkqtqQ1HtlX6nqhOQACNeYR4Fszjpu+eP8C
	 X837ts4aYKVR41tSZwlxxM8R5FIftRXGa5Ae/0JlOlKywkTFXClBkJB/O3fycQGBXPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YT1baBv5;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEE7606A322;
	Wed,  2 Dec 2026 21:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YT1baBv5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796247324; x=1827783324;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cHgZFHk495IcmommaH1S2egEUgvQ0Gm4lu6uVzm3rn8=;
  b=YT1baBv5CaIYZiCdlmSvaRbrgM85RjysA2cxTCkGGdGYYlIEUvqU7091
   6ZRBaRa8RsCSFUj2MI5UG+FKsiNlbdVFK54S4IZlpCkdbiu6opMB+5ii7
   2tarSedjd0N7qG00l9MF0UsRIPi8OttwmiSA8TvB4YWlc/K1lqohDfS28
   RmdbB0XLgvK1bGY0/4clJsy9VubXReGt2dnAyCBTSKwCXrb8Pb5MeDNI4
   xPLkEcRgwXm4ioxRT+1chJ8wIeg9mQY/oX/ITwHnvr6PhrIq0oZbtw7Tl
   HShUhvE160xPzo8AUnXp4v+G5Zp2UXl6oVZKMXoQSR4OD13KTvppEP2UE
   Q==;
X-CSE-ConnectionGUID: vqjeSfpuTJ6zi6T0aeia+Q==
X-CSE-MsgGUID: lOV3rpSPRZO8yKLMHgMKCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5033054"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5033054"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 13:35:23 -0800
X-CSE-ConnectionGUID: Ms/kfVWHTx+rJ5XT/c8gqA==
X-CSE-MsgGUID: lSy6camMSdOlSpXp1UmUXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5109123"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 02 Dec 2026 13:35:15 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYryq-00000001gKN-09tJ;
	Wed, 02 Dec 2026 21:35:12 +0000
Date: Thu, 3 Dec 2026 05:34:51 +0800
From: kernel test robot <lkp@intel.com>
To: Philipp Stanner <phasta@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v3 8/9] rust: drm: Add JobQueue
Message-ID: <20261203052130.RXwdRSi2-lkp@intel.com>
References: <20261202113914.1660411-10-phasta@kernel.org>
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
In-Reply-To: <20261202113914.1660411-10-phasta@kernel.org>

Hi Philipp,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on rust/rust-next drm/drm-next linus/master v7.4-rc5 next-20261130]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Philipp-Stanner/rust-rcu-Add-RcuState/20261202-123907
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261202113914.1660411-10-phasta%40kernel.org
patch subject: [PATCH v3 8/9] rust: drm: Add JobQueue
config: x86_64-buildonly-randconfig-1004-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203052130.RXwdRSi2-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203052130.RXwdRSi2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203052130.RXwdRSi2-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error[E0432]: unresolved imports `kernel::workqueue::new_scoped_work`, `kernel::workqueue::OwnedQueue`, `kernel::workqueue::ScopedWork`, `kernel::workqueue::ScopedWorkItem`
   --> rust/kernel/drm/job_queue.rs:106:9
   |
   106 |         new_scoped_work,
   |         ^^^^^^^^^^^^^^^ no `new_scoped_work` in `workqueue`
   107 |         OwnedQueue,
   |         ^^^^^^^^^^ no `OwnedQueue` in `workqueue`
   108 |         Queue,
   109 |         ScopedWork,
   |         ^^^^^^^^^^ no `ScopedWork` in `workqueue`
   110 |         ScopedWorkItem, //
   |         ^^^^^^^^^^^^^^ no `ScopedWorkItem` in `workqueue`
   |
   help: a similar name exists in the module
   |
   106 -         new_scoped_work,
   106 +         new_delayed_work,
   |
--
>> error[E0599]: no associated function or constant named `new_unbound` found for struct `Queue` in the current scope
   --> rust/kernel/drm/job_queue.rs:673:31
   |
   673 |             run_queue: Queue::new_unbound().mem_reclaim().build(c"JobQueueRunQueue")?,
   |                               ^^^^^^^^^^^ associated function or constant not found in `Queue`
   |
   ::: rust/kernel/workqueue.rs:248:1
   |
   248 | pub struct Queue(Opaque<bindings::workqueue_struct>);
   | ---------------- associated function or constant `new_unbound` not found for this struct
--
>> error[E0599]: no associated function or constant named `new_unbound` found for struct `Queue` in the current scope
   --> rust/kernel/drm/job_queue.rs:681:32
   |
   681 |             drop_queue: Queue::new_unbound().build(c"JobQueueDropQueue")?,
   |                                ^^^^^^^^^^^ associated function or constant not found in `Queue`
   |
   ::: rust/kernel/workqueue.rs:248:1
   |
   248 | pub struct Queue(Opaque<bindings::workqueue_struct>);
   | ---------------- associated function or constant `new_unbound` not found for this struct

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
