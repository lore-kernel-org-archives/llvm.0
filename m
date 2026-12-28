Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490616;
	b=OWItgGTeWpx2lULa5hij/7v5+OTmr8qOasV+DbAjbUXhv5EaAhkb7gvsSrnR5hEZGXVv
	 hdqD27nvxYtJAiclvEM3Epxwpm00P4s6RPnLwGxDZOwt9Cbi5HH23x630ZoBNUQn8Ae3k
	 /LfwT+N6qTZLTxYhFOEZ39ge4/T1/I7hMfOBo5ZVxTuIA5lqdPikADYAJg8Q7ZIPvHOOe
	 NBX1J7HEvPU0Bu5LZuhUPnYytGbSgs+nK34MJL1fiVqPbOHA6B84rWH3Lps3pT7BgQNNA
	 W5OKFkA90E60fVZioBRFyEuLJ10dx0WH1s5R+0sEN9HthS3nOqyCrKkojV7rO8QvGFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490616;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l6aNMcis7ut1idc4imKw/nrtm7TkFVvyAdmrltJ8WVo=;
	b=Sd8U0XvAq/woXBPBwV2+QVA8dag45ezUw224JtGmYsQ6TwEJw0uA56OsAcKnanQi0ite
	 nKlM3PC+N+bTdLJWO/RKHSe7dPYsWtqM08J0INOLfXKzyBuzSxUFWrr/7qqHQAZA8DT31
	 WK81dZXH3N3GVdV12ILaH6CHD6XIKHPkyNePykOovLvEji9RCDlMwilS2EcwCnmvgZXJ8
	 U85MFJag4+QaWFClW/ifdL58ljOvyqSV/oGywbTEe3UtSiLv6O7qn23MmWfYL/+KrV/p2
	 WtRaBP98oFDIyD16rQtfs/hbflZjGKIzngQFgWfboeVSrJcis7WaceyWXbTtNlXG2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QE8qvUyY;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FC3606A31F;
	Mon, 28 Dec 2026 20:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QE8qvUyY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490615; x=1830026615;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=l6aNMcis7ut1idc4imKw/nrtm7TkFVvyAdmrltJ8WVo=;
  b=QE8qvUyY1mdEmdJT4r6EMXZrV1HF+DQkvxprxZXuOBwfPVVclgaXLzUu
   KNibaXA+LQls5mrf31qs4U4tpfw1+Dl0Dw6sLyMQWjmamV8WoSNxqM0Fw
   f74k75JNBsGZ0cqCyyUfCF0OpW8boUyEBmPJQrkmu+ckJLzxTFd9kQeto
   x8+LjUopZon4NA54SVKoURD7cbgOBZop/ti0PWkiFEWggSY0kuW/6OQAi
   rPoIkbnVNtEUVVS+X+QArhzVrVGqQYJM/ogkgpX6be9J50wHLdG60Ayit
   MyaGnkdw0LX2V3RK49Ys7jtbxJt9z3yHRnV+dZhk5BYD6ws1KVCWmOwwX
   Q==;
X-CSE-ConnectionGUID: Uogl8iBNTFayNRa3RV6Zug==
X-CSE-MsgGUID: DkHn+WJHQM2C52gGKDNuMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7327219"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7327219"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:43:35 -0800
X-CSE-ConnectionGUID: 0kzGOV/TT/KNfptL7BH4Ww==
X-CSE-MsgGUID: HQVBlrViS2G+pinWD9UR4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22263431"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 28 Dec 2026 12:43:33 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiHZ4-000000003sh-26ZZ;
	Mon, 28 Dec 2026 20:43:30 +0000
Date: Mon, 28 Dec 2026 21:43:19 +0100
From: kernel test robot <lkp@intel.com>
To: Mingyu Liu <Edwardliu0214@outlook.com>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Mingyu Liu <Edwardliu0214@outlook.com>, keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v3 2/2] keys: Add KUnit coverage for KEYCTL_MOVE keep
 guard
Message-ID: <20261228214139.C4DGTnQY-lkp@intel.com>
References: <ME0P300MB06184CE17E7E9692D2042757AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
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
In-Reply-To: <ME0P300MB06184CE17E7E9692D2042757AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>

Hi Mingyu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on a79543c10b2022bbe6bc557a4c2f945f3b959e9e]

url:    https://github.com/intel-lab-lkp/linux/commits/Mingyu-Liu/keys-Enforce-keep-guard-when-moving-keys/20261228-043903
base:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
patch link:    https://lore.kernel.org/r/ME0P300MB06184CE17E7E9692D2042757AA22A%40ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
patch subject: [PATCH v3 2/2] keys: Add KUnit coverage for KEYCTL_MOVE keep guard
config: arm-randconfig-2006-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228214139.C4DGTnQY-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228214139.C4DGTnQY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228214139.C4DGTnQY-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: security/keys/keyring_test.ko: missing MODULE_DESCRIPTION()

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
