Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281882;
	b=h0fEtI4Cq7Ou8aGoB23So9/XZKlRPImVgiyOku7aYMwJWN3kvmE8DG3xuq6HxUdsdR3s
	 KPqzgGHBX/1SXbZctsrkNUMP39PjvYo25BqYtPo8u+bwokMv5gQS11Q6ID+o+CGe4j8KL
	 lPD4IPNsJlURgohkdIQ0/7BAtYZsvl08+xJ3w9BCaQY6DVt1sg6hUu8TJKFJWSLtflSL8
	 AUZUCr0z7GFxPzqF7MxB9Ut5GP9eoHzuow37eznECnXMMAVftMMMQR2v8/iEXAejLtB1M
	 Hj4JOU9J7coEHeVyAJtcM9uJthK+HHFAHxKZD3l4cHbmespYz2dqvBADHx4SFxjOO0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281882;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cyOgova5lXx5ZjVRHCzlUIoxIzoe7SZKzoxO2o8bnOg=;
	b=EatKJ6dr3E2JcaAm3OOofXHAB0xd8Zxb14/Oh7DkBvoIBeAG8LxrKbL6O2dWIu5odzc8
	 QJWiX4lNHawqIA672Zo4eLdu9mGpmgOuq5UL51eKwKV6wKNNWc3zMwyEaXJNGy2nHrKj2
	 QQxz1XFnv3n8oxTFA1X/UCn/ukiwsx35bdfEM9PFZeigteNLrGKPcUXi2IFDq7Y5a94Jy
	 /bD6Zjmq1vhaEQ+ZLTI5/WsArndxo8Ni0BVCMwI+Pqadnky2dNuqxQ6ScLzPXXcaCXk4+
	 WiUuDcD4OP9oQcAD9W62Jn9uZ0R7InEASkzhh7SV9GKg7oirz4m7gobY3jrfZEVOFhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErVhoSk7;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E47606A336;
	Mon, 14 Dec 2026 20:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E47606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErVhoSk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797281882; x=1828817882;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cyOgova5lXx5ZjVRHCzlUIoxIzoe7SZKzoxO2o8bnOg=;
  b=ErVhoSk7Uen+/qAyxbEqO3qgziWkFkAVntrxlUkNj5ube3znBtHxpU4H
   5q+kmOnNb+01hlSEJ90wc0CYVCOz4YSdQ3MkbSsJdY6s1SpqlDEdD6wzG
   KIo7QF8nesX2fF/6Wl+s2p2APpV8xdfy3rjAzQkxFZp9AYbHas4/T6TOm
   vdZgNlJ0Bj3H6KLxW/xFFhxlg0gE/OzO+xnE1qmrZ8ylH4YQAPn+vTbsT
   eFRQeZHRAEWuK/1warGDCUDk19YMLzKpbfXj5cGPbJIxvaESd1xsTY6Gz
   3Gdh3uzeFEWrIQQ8jGpTremtc0bxmP9pN9GRQ+2+G01ClRWoko/gweVMk
   Q==;
X-CSE-ConnectionGUID: Hq47k7DOS1KjfnTHQoFnQQ==
X-CSE-MsgGUID: EY3JNhGbQzCGH1vX0BzOsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6315999"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6315999"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:58:01 -0800
X-CSE-ConnectionGUID: MeqZSMGsQamOI5SQCFkd2A==
X-CSE-MsgGUID: a2iNTKtCQzWo55wRWDeMPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16677621"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 12:57:59 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdD7M-00000000HhD-1KLu;
	Mon, 14 Dec 2026 20:57:56 +0000
Date: Tue, 15 Dec 2026 04:56:57 +0800
From: kernel test robot <lkp@intel.com>
To: Kamal Dasu <kamal.dasu@broadcom.com>, linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 4/4] mmc: core: Add MMC pstore backend driver
Message-ID: <20261215044902.1rOSFBhY-lkp@intel.com>
References: <fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu@broadcom.com>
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
In-Reply-To: <fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu@broadcom.com>

Hi Kamal,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc7 next-20261211]
[cannot apply to ulf-hansson-mmc-mirror/next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Kamal-Dasu/mmc-core-Add-panic-context-host-operations-for-pstore-backends/20261210-180454
base:   linus/master
patch link:    https://lore.kernel.org/r/fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu%40broadcom.com
patch subject: [PATCH v6 4/4] mmc: core: Add MMC pstore backend driver
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215044902.1rOSFBhY-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215044902.1rOSFBhY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215044902.1rOSFBhY-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/mmc/core/mmcpstore.ko: symbol '__hexagon_moddi3' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
