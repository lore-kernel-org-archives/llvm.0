Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255422;
	b=bDvuwNK9ObYbmuRyYk+mrSkunvW1BK8FSklG5OmnYD1HtZfspIoL8mMM/4COAYmziAY4
	 eNYhNxnGAXwZWvOgaLIHKQt22mDBPJepkmGZHFfPFsYkHtnltPWv4SqfjBSoWJm1gdsrx
	 rBIlfbowtb2iUMeqxyPsJnU4deggGv5L5DTsP8votWmGeiP5jHs0UyyDrUeAwFScGehDG
	 pcaFftJn9meX9nMzFRhHSdx1D7XpiD/ni8pW9cf9ZEDYWnDiIAa5PI6DFv/yLoXSr4SSf
	 oX90ddecrZINwa5ATiCwoBYHcczkUgc9nVczJYZHmTJpc4ETpbAm9Zrk/ZHEKrrofPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0y8opWsuJ58vX4TqFIpzKPwq9zZE9CEzQZESpNpkAHw=;
	b=O9S+QZXWKuX5I09vI6U520oL3GSwCVs0YRVDksLT1BuKTfrNtKewYny5Y1AD6KLVBsyP
	 HmSZCZm09guGyEXJBumEXMMvxScks9vR00zyd1JjKzvBbeFiicuyOP6bj5Xv/tMfgGtR7
	 1cDdEO/7RBH7adZWncIzYlNlQR4RvXRN43zyicGZuRZ9JPQJL79+gVc5ubcecyDolti3o
	 HD6ieoB35XWQq4+oxNoEl1BKhk7U7anp+Xk7IIb06lUCT8Fv4NLTB7aULQ5QnPfkYb1ki
	 qkqWTsdoBiOKJ39ev8pvjRpxltMBslf84Cb1qOJAnf5OgGVGwHflNAMo2dL8ZnVFxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4OgbPyR;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23699606A32D;
	Mon, 14 Dec 2026 13:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23699606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4OgbPyR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797255422; x=1828791422;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0y8opWsuJ58vX4TqFIpzKPwq9zZE9CEzQZESpNpkAHw=;
  b=h4OgbPyRtrNdYRnjerJk/xz8LzQ6l9MRNKKRZvTK7RZ3XpE2xc7UrW6U
   dLWAOM0VVjcNIzzQ8Qjq4SlbswFkvEvZljE9qt5U1TR3Gl3wnuk0PQoV+
   LMPchqsBrNq65jhRQXeP35TPrOGxhXxnofJ3M04u1rboVu9pDFfSOVGG0
   W1rURdPXKlKs3mDVammI4J79D6hsxJPUsq9jdu8f7Ri5uI1ZxxAdJyr/B
   8hc+NVORiesSr3q+7+eSZ+eXpP74mFllnwky7Mk0kXEqsRrGrbfHXqJzP
   tvJ1TsBwXSB4SNO2OT4666ey6M2balP70RpmtCItL30cN/Y+NjHrZBHr+
   A==;
X-CSE-ConnectionGUID: pBlJGMm6QWOEoAyjXw19Ow==
X-CSE-MsgGUID: +lD694xDRluEjSTSICiGHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6350796"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6350796"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:36:36 -0800
X-CSE-ConnectionGUID: s1bYfN1UR8eQKaGSerKmEQ==
X-CSE-MsgGUID: Fgvy05n9SIqGqOSwNCik/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16431712"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 05:36:29 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd6E6-00000000GqR-2qjI;
	Mon, 14 Dec 2026 13:36:26 +0000
Date: Mon, 14 Dec 2026 21:36:22 +0800
From: kernel test robot <lkp@intel.com>
To: Tristram.Ha@microchip.com, Woojung Huh <woojung.huh@microchip.com>,
	Dipinder Chhabra <dipinder_chhabra@dell.com>,
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Tristram Ha <tristram.ha@microchip.com>
Subject: Re: [PATCH net-next 04/11] net: dsa: microchip: add KSZ9897 IBA
 transport
Message-ID: <20261214212622.1AjOoOZB-lkp@intel.com>
References: <20261211024928.12686-5-Tristram.Ha@microchip.com>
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
In-Reply-To: <20261211024928.12686-5-Tristram.Ha@microchip.com>

Hi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Tristram-Ha-microchip-com/dt-bindings-net-dsa-add-Microchip-KSZ-IBA-transport/20261210-184918
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261211024928.12686-5-Tristram.Ha%40microchip.com
patch subject: [PATCH net-next 04/11] net: dsa: microchip: add KSZ9897 IBA transport
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214212622.1AjOoOZB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214212622.1AjOoOZB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214212622.1AjOoOZB-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/dsa/microchip/ksz_iba.c:201:5: warning: no previous prototype for function 'ksz_iba_encode' [-Wmissing-prototypes]
     201 | u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:201:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     201 | u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:218:5: warning: no previous prototype for function 'ksz_iba_decode' [-Wmissing-prototypes]
     218 | u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:218:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     218 | u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:234:5: warning: no previous prototype for function 'ksz_iba_command' [-Wmissing-prototypes]
     234 | u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:234:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     234 | u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:242:14: warning: no previous prototype for function 'ksz_iba_attempts' [-Wmissing-prototypes]
     242 | unsigned int ksz_iba_attempts(unsigned int operation)
         |              ^
   drivers/net/dsa/microchip/ksz_iba.c:242:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     242 | unsigned int ksz_iba_attempts(unsigned int operation)
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:249:5: warning: no previous prototype for function 'ksz_iba_validate_control' [-Wmissing-prototypes]
     249 | int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
         |     ^
   drivers/net/dsa/microchip/ksz_iba.c:249:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     249 | int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:442:6: warning: no previous prototype for function 'ksz_iba_response_matches' [-Wmissing-prototypes]
     442 | bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
         |      ^
   drivers/net/dsa/microchip/ksz_iba.c:442:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     442 | bool ksz_iba_response_matches(const u8 *frame, size_t frame_len,
         | ^
         | static 
>> drivers/net/dsa/microchip/ksz_iba.c:752:6: warning: no previous prototype for function 'ksz_iba_supplier_unbinding' [-Wmissing-prototypes]
     752 | bool ksz_iba_supplier_unbinding(enum dl_dev_state state)
         |      ^
   drivers/net/dsa/microchip/ksz_iba.c:752:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     752 | bool ksz_iba_supplier_unbinding(enum dl_dev_state state)
         | ^
         | static 
   7 warnings generated.


vim +/ksz_iba_encode +201 drivers/net/dsa/microchip/ksz_iba.c

   199	
   200	VISIBLE_IF_KUNIT
 > 201	u32 ksz_iba_encode(unsigned int width, u32 reg, u32 value)
   202	{
   203		switch (width) {
   204		case 8:
   205			return (value & 0xff) << ((3 - (reg & 3)) * 8);
   206		case 16:
   207			value &= 0xffff;
   208			if (!(reg & 2))
   209				value <<= (reg & 1) ? 8 : 16;
   210			return value;
   211		default:
   212			return value;
   213		}
   214	}
   215	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_encode);
   216	
   217	VISIBLE_IF_KUNIT
 > 218	u32 ksz_iba_decode(unsigned int width, u32 reg, u32 value)
   219	{
   220		switch (width) {
   221		case 8:
   222			return (value >> ((3 - (reg & 3)) * 8)) & 0xff;
   223		case 16:
   224			if (!(reg & 2))
   225				value >>= (reg & 1) ? 8 : 16;
   226			return value & 0xffff;
   227		default:
   228			return value;
   229		}
   230	}
   231	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_decode);
   232	
   233	VISIBLE_IF_KUNIT
 > 234	u32 ksz_iba_command(unsigned int operation, unsigned int width, u32 reg)
   235	{
   236		return (operation << KSZ_IBA_CMD_SHIFT) |
   237		       ksz_iba_size(width, reg) | (reg & KSZ_IBA_ADDR_MASK);
   238	}
   239	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_command);
   240	
   241	VISIBLE_IF_KUNIT
 > 242	unsigned int ksz_iba_attempts(unsigned int operation)
   243	{
   244		return operation == KSZ_IBA_CMD_READ ? KSZ_IBA_RETRIES : 1;
   245	}
   246	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_attempts);
   247	
   248	VISIBLE_IF_KUNIT
 > 249	int ksz_iba_validate_control(u32 control, unsigned int cpu_port)
   250	{
   251		if (!(control & SW_IBA_ENABLE))
   252			return -ENODEV;
   253	
   254		if (((control >> SW_IBA_PORT_S) & SW_IBA_PORT_M) != cpu_port)
   255			return -EINVAL;
   256	
   257		return 0;
   258	}
   259	EXPORT_SYMBOL_IF_KUNIT(ksz_iba_validate_control);
   260	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
