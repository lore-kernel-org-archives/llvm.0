Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409866;
	b=nA9ukIpKyIWCJYSexKTTOXdixuMtABXJ70C7qDQpIx143zEApd1EBXXTKE8l/hj2R/8j
	 ItVweBr45yq4hZzdqMlg1U458xtwWoWGAs9kc6jUr4V3eOqztutuXawku6AfiONf1Fpnn
	 z+UKI3V5ozIx84BBNZi45m25zytEl3RvnXgdHfJ1Y+eVNzCf8dMQH5Z5nSUm4JdulL8K9
	 hqYhLhWVYA5vWqKXPVBGkKMCmLn0Z3pbD5G72a+EpgjR1kVC683gkmGyXrJc/lyR7i1f2
	 dW8euuys2813SGrRmk9YjKUjRhqYaibnHivjcGE5T6ONrcQbcteHgP9Cw3bJLcLx9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409866;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Jjk4plu0/Z8Xm6+uY7FP+yoUXUpVT3+YplvJgt+0AaA=;
	b=M05Nw+z6dk8g5OnlH6jFHF9Nsw/TriwPpyE/em8gl+w26YsTxrsguE3ddHiVM+6Medzr
	 RvTd3ivkZc+9oE+fnJzwd5W5w+0a832H7uOkJjYnuHqDuejfLrJP5MmjD+QmV6QRxm11A
	 snofCmMjFlOALQnW20JUa+Qxz3WpyRgVHiNKMJEYikitveRqp8HbMRYHBaMC2/jDhMUFu
	 ZulPxysOLF7/fNT5IGAzdL/BQK98mp+z6cZnRyFFjWmIcn5XlAEgkH7QtWINzYP/m3rTx
	 4NV5UBYca3XoaseAaor30RRS2aTZx50RAdmLkUCupWtyk9JTKf9tVqU9mgsM7HwjWyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BEsDGbJo;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E45D606A335
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 18:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E45D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BEsDGbJo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409867; x=1827945867;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=SoxaeLv8HzcnQjsLLtCqvYj0wFktkFhf2kERq1W0wYs=;
  b=BEsDGbJoT8l0F6xqo4AROK8s9Of14Waefc3INajsiE2s7/k5cZ6C42Gz
   DNMm9OzfiJQZ/Bq3KCR2+Q+btjGpIPfC7NBr1FcGvUprjy/vB6UFplP/q
   RGBKfg7HxU34SRHlvgzlBFBXxU+ajRkeNE+DtIzZFCX+uD5oo1+Y6CLtn
   6Bm1SZlCHpjHl9nKT7CXf6FnwB1yEDcDPQcAyrbIP5pBUzYuiwwg2V7ks
   7OTvTMQUq9EaPeEDP8pKH934JfwXLzb+jd46sdCcyEVUd68pk48YeLQGl
   v9Yv8s1DwMAEvj7yPNhjaaop+lbT8+f17j4LgsBiw19zdgzWOv1e88oTU
   Q==;
X-CSE-ConnectionGUID: apZ8uar3Qb6Eo5RQPfaXfQ==
X-CSE-MsgGUID: HUcS2Hu+Roy/9F5bnuOEig==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="19866"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="19866"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:26 -0800
X-CSE-ConnectionGUID: l0aXt3eTRZOZzCNRd3gYGA==
X-CSE-MsgGUID: 0SI2ZwOXReq2CHBHxdzhjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14011260"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:23 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, 
 Xi Pardee <xi.pardee@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
 Ian Rogers <irogers@google.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
In-Reply-To: <20261119171033.1535923-1-irogers@google.com>
References: <20261119171033.1535923-1-irogers@google.com>
Subject: Re: [PATCH] platform/x86/intel/pmc: Fix mode check in
 pmc_core_lpm_latch_mode_write()
Message-Id: <179640985753.24655.13985389687649388632.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:17 +0200
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 19 Nov 2026 09:10:33 -0800, Ian Rogers wrote:

> In pmc_core_lpm_latch_mode_write(), when pmc->num_lpm_modes is 0 (all
> S0ix substates disabled), pmc_for_each_mode(m, pmc) terminates without
> assigning m. The subsequent 'if (mode != m || mode < 0)' check then
> reads uninitialized stack memory for m; under zero stack
> initialization (m == 0), writing "S0i2.0" (mode == 0) evaluates
> '0 != 0' as false and latches a disabled substate.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86/intel/pmc: Fix mode check in pmc_core_lpm_latch_mode_write()
      commit: 6af355b5a0125871f0ede905c303b80bfae34d7e

--
 i.

