Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637544;
	b=vQ0NgNzhIWRjRSRh5iD46XiRvUsXWzthgeZLZ30AENQDnTf+16PQXybxZOIVCMIr9OhY
	 G4/a19iHHA1xrvxCH2Ih2WWwmNGORE7pJq9CjLiaam+ixhKtymFPU1zNiCWzED8ZKnEHX
	 g2sx3Xv8cYkyyeRjxo4dxIz5zEXBY9nwYf2EvIyuRwjkCBFMkfjDcspavrOJ+C4y08qrN
	 /9EZqSfyE2rwtgwU8j2X4VEGesJI024CiRbA0cfXPuWD2bVLoQggpBESsqKkYnLt9PVH9
	 mmla7xbbZ6MICXvzMLN2ulI5fcSUyxcj/au44th5hKhnAZG9AI38I7/HXpy6icqXI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637544;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KGxnp5MSRc4n07B98fZzCZX/qSsYkvilDdTa/y6vIqw=;
	b=IcWVfRuJ40+FKc3H1JcD9kqMwOmjczTl3QL5jTWHO0xsnyWR4SeAMi9pQqWxHB0fhafE
	 2RLR4Bn+bp4hL13kpm2TffM0o7qoMPM2qdMhpKLuMgvJUebuo9FRn/NUaO9VnC2hPiL+5
	 kud3GQ4SoDrLBxAcsoGD2Mg2kmYum8zALnu03ANW0oBdW2uaIB9EPJsv8H0r9IoUBaE9Q
	 DpN34lvKcGiAiKBfImJ+1YyRAJPa2emSa+7GdfR1WAVb/Ixp/hntHcthqSpsZ9GnkuqAQ
	 18tSQykiAcw+lzIynCJ2trCYUXZqJx7fMJXGawozaHLoVh3a2TOLKGH/QbEUX2YnWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ockl7MIU;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA12606A31F;
	Wed, 30 Dec 2026 13:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ockl7MIU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798637543; x=1830173543;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KGxnp5MSRc4n07B98fZzCZX/qSsYkvilDdTa/y6vIqw=;
  b=Ockl7MIUOdaYqmJfiQAGH0+jPOrmz2sI2pAy3w5HRm59tHQTKXpQh27v
   dOXLQOh/q/GPG8oqdk4dtEdKIq2dRSUrlJ8OozC29TFH1W+g8h+BALCku
   0GJLlhRac7LbBcq8pTX3yeRqsthYzY5xf11xu2J5srfzMjJqvMC0lehBd
   N1jh+6PM0fqFXoJBB3o48QP9cOn9TWUJT5DA1OhD+zB61dd9uU9S42ZN8
   Cze76TFi/xZ391FXrMOnF20bBfitY1ZaGlGXiYOV5+T2HxTUUQ9Z8dSW8
   7KTjPxroSilIhdpYuaGWg8JdvsB/C8iQDXoqF6/rmR37lUO4QewQaFGzB
   A==;
X-CSE-ConnectionGUID: 6zpXPrShSQCrVtb4cdbx6w==
X-CSE-MsgGUID: WO49QHsSQ2yGEk5NnJO3rA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7500037"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7500037"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:32:23 -0800
X-CSE-ConnectionGUID: qiVSCfSMTbKOjT+JHRJnew==
X-CSE-MsgGUID: S1BooykBQ/uanE/Ral9rAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20984650"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 30 Dec 2026 05:32:21 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xitmt-00000000K0s-0X22;
	Wed, 30 Dec 2026 13:32:19 +0000
Date: Wed, 30 Dec 2026 21:31:52 +0800
From: kernel test robot <lkp@intel.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum
 alone under CHECKSUM_PARTIAL
Message-ID: <20261230212904.SqTxr3Tn-lkp@intel.com>
References: <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>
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
In-Reply-To: <20261228024749.1312869-4-lvjunyu@cmss.chinamobile.com>

Hi lvjunyu,

[This is a private test report for your RFC patch.]
kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/lvjunyu/net-update-complete-checksums-in-inet_proto_csum_replace/20261222-172046
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261228024749.1312869-4-lvjunyu%40cmss.chinamobile.com
patch subject: [PATCH RFC net-next v2 3/5] net: leave a disabled UDP checksum alone under CHECKSUM_PARTIAL
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261230/20261230212904.SqTxr3Tn-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230212904.SqTxr3Tn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230212904.SqTxr3Tn-lkp@intel.com/

All errors (new ones prefixed by >>):

>> net/netfilter/nf_flow_table_core.c:647:21: error: call to undeclared function 'skb_csum_is_seed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     647 |         if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
         |                            ^
   net/netfilter/nf_flow_table_core.c:647:21: note: did you mean 'skb_csum_is_sctp'?
   include/linux/skbuff.h:5466:20: note: 'skb_csum_is_sctp' declared here
    5466 | static inline bool skb_csum_is_sctp(struct sk_buff *skb)
         |                    ^
   1 error generated.
--
>> net/netfilter/nf_flow_table_ip.c:61:21: error: call to undeclared function 'skb_csum_is_seed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      61 |         if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
         |                            ^
   net/netfilter/nf_flow_table_ip.c:61:21: note: did you mean 'skb_csum_is_sctp'?
   include/linux/skbuff.h:5466:20: note: 'skb_csum_is_sctp' declared here
    5466 | static inline bool skb_csum_is_sctp(struct sk_buff *skb)
         |                    ^
   net/netfilter/nf_flow_table_ip.c:949:21: error: call to undeclared function 'skb_csum_is_seed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     949 |         if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
         |                            ^
   2 errors generated.
--
>> net/openvswitch/actions.c:340:21: error: call to undeclared function 'skb_csum_is_seed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     340 |                         if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
         |                                          ^
   net/openvswitch/actions.c:340:21: note: did you mean 'skb_csum_is_sctp'?
   include/linux/skbuff.h:5466:20: note: 'skb_csum_is_sctp' declared here
    5466 | static inline bool skb_csum_is_sctp(struct sk_buff *skb)
         |                    ^
   net/openvswitch/actions.c:383:21: error: call to undeclared function 'skb_csum_is_seed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     383 |                         if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
         |                                          ^
   2 errors generated.
--
>> net/sched/act_nat.c:201:22: error: call to undeclared function 'skb_csum_is_seed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     201 |                 if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
         |                                    ^
   net/sched/act_nat.c:201:22: note: did you mean 'skb_csum_is_sctp'?
   include/linux/skbuff.h:5466:20: note: 'skb_csum_is_sctp' declared here
    5466 | static inline bool skb_csum_is_sctp(struct sk_buff *skb)
         |                    ^
   1 error generated.
--
>> net/ipv6/ila/ila_common.c:99:21: error: call to undeclared function 'skb_csum_is_seed'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      99 |                         if (uh->check || skb_csum_is_seed(&uh->check, skb)) {
         |                                          ^
   net/ipv6/ila/ila_common.c:99:21: note: did you mean 'skb_csum_is_sctp'?
   include/linux/skbuff.h:5466:20: note: 'skb_csum_is_sctp' declared here
    5466 | static inline bool skb_csum_is_sctp(struct sk_buff *skb)
         |                    ^
   1 error generated.


vim +/skb_csum_is_seed +647 net/netfilter/nf_flow_table_core.c

   640	
   641	static void nf_flow_nat_port_udp(struct sk_buff *skb, unsigned int thoff,
   642					 __be16 port, __be16 new_port)
   643	{
   644		struct udphdr *udph;
   645	
   646		udph = (void *)(skb_network_header(skb) + thoff);
 > 647		if (udph->check || skb_csum_is_seed(&udph->check, skb)) {
   648			inet_proto_csum_replace2(&udph->check, skb, port,
   649						 new_port, false);
   650			if (!udph->check)
   651				udph->check = CSUM_MANGLED_0;
   652		}
   653	}
   654	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
