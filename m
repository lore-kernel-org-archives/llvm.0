Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264116;
	b=bKlaozkGZH/S6Tw77/xaRFNktbJ4wuRz/dQOvLTsjFIUB0faIZYN5EEg9WvgB7giH56g
	 SohB5u7lL9/qAEeiU/CYvqBbe6VnZXMm+tSnhUBoCOROBFflXEii33+lFj+QgS4YZ+HV9
	 DSnoq8I3q4sVkYR9akP8SSfv6DgjUjDzx8bXxwExEd9OHbbWYNMIcpp2DzJgf4BtlHsef
	 tWJS6y2A+ts/Pdd8y0dC3Tu45ot7hk9D/BbWs5Gd/tsoFzYdlCHixKidCwP19iZrweG3+
	 kDiykJWoBsXu4nSS1yBE6/g/BwpbwhKd/nEh9bm3EiMBH69Dyx7cQ4EQKsxZZOhqs2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264116;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=0WcrV2msl0Oqxg4q9dluDbA9eXYVxKw3cNv+Yxb0V2Q=;
	b=zlNGwuMn4mOgA5ep1iiJUClWIU3nHmKx3+uSOpiF/uUKK2piSlvW/3yfXdB5RUzrtz2n
	 RhLzRPMxz3MXIkq2ZQ1yawBjtxX5DJ3N3DzWvmXAwXCWK/G4dGPIGA3/xI/ufrsOBpVbL
	 FcBZHONMjLp1/ZThQsm8lPfAfmpeusIf3bzPxk925+jmdcSZY4S1hDePhT+nYNaMi2gNs
	 gkCACLXa7gTgEXiNvkq1K9SsozUODtK21bU9rG+iOhlyppEwv6fdkAf4l0FB2HwpGfVEI
	 uQxZ4XVgUxkxOqYZv0cgHQiYD3Lt1m5OkewLpPqT6YZXMvmesz+ScoQQTEjjBQEcBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYS69LUI;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEB0606A31D;
	Mon, 14 Dec 2026 16:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYS69LUI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797264115; x=1828800115;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=0WcrV2msl0Oqxg4q9dluDbA9eXYVxKw3cNv+Yxb0V2Q=;
  b=DYS69LUI4suOhdPLmmbijyIfTgDWpphCSlOuL/xNq1eAYYFwUCR7Fyjc
   PPlNjMNUK/QDl8xbwanGQVRnMnPPP4jJFpvPNIQHc2licpd5N9XAtYkZm
   NHEQ341ILFqIm7jTrBXXu8OHStL4BTgX4ldVEQ4Iix7ogMp7Qc5PLg0Pp
   QV3OQ66IpwQnGVMTgLkCl3LtSD0ABiQ5K6IPLlPRg2SYfzWou+LXPRf9v
   RVBKGE0fES6uvKTnRdL4YpYCbi1mvEbWZHEZHKMdmwhCXsc8i6psuxOrb
   ABko6OtE0Kh5+UxfCR1zTlmf4CQDzCspAjw8ObK/uUSm6k02bpV7vdkH9
   A==;
X-CSE-ConnectionGUID: 6BqIRNWjQraVg8yT6IpCeQ==
X-CSE-MsgGUID: PTyYZMpcQcycY194ZYuDZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6306047"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6306047"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:01:44 -0800
X-CSE-ConnectionGUID: /2v4YOtnSAymBt2mZ0cosQ==
X-CSE-MsgGUID: ZvYOixmcRr2leK+ylYhSXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18333337"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 14 Dec 2026 08:01:40 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd8Ub-00000000H9T-25vS;
	Mon, 14 Dec 2026 16:01:37 +0000
Date: Tue, 15 Dec 2026 00:00:56 +0800
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?B?Suly6W15?= Jean <Jeremy.Jean@oss.cyber.gouv.fr>,
	Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	=?iso-8859-1?B?Suly6W15?= Jean <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@kernel.org
Subject: Re: [PATCH net] tipc: bind decrypted per-node packets to sender
 identity
Message-ID: <20261214234939.jpzXhLhY-lkp@intel.com>
References: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>

Hi Jérémy,

kernel test robot noticed the following build errors:

[auto build test ERROR on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/J-r-my-Jean/tipc-bind-decrypted-per-node-packets-to-sender-identity/20261213-135409
base:   net/main
patch link:    https://lore.kernel.org/r/20261213135409.3851810-2-Jeremy.Jean%40oss.cyber.gouv.fr
patch subject: [PATCH net] tipc: bind decrypted per-node packets to sender identity
config: i386-buildonly-randconfig-1003-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214234939.jpzXhLhY-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214234939.jpzXhLhY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214234939.jpzXhLhY-lkp@intel.com/

All errors (new ones prefixed by >>):

>> net/tipc/link.c:1250:33: error: no member named 'decrypted' in 'struct tipc_skb_cb'
    1250 |         if (unlikely(TIPC_SKB_CB(skb)->decrypted &&
         |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
    1251 |                      msg_prevnode(hdr) != l->addr)) {
         |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/compiler.h:77:42: note: expanded from macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   1 error generated.


vim +1250 net/tipc/link.c

  1238	
  1239	/* tipc_data_input - deliver data and name distr msgs to upper layer
  1240	 *
  1241	 * Consumes buffer if message is of right type
  1242	 * Node lock must be held
  1243	 */
  1244	static bool tipc_data_input(struct tipc_link *l, struct sk_buff *skb,
  1245				    struct sk_buff_head *inputq)
  1246	{
  1247		struct sk_buff_head *mc_inputq = l->bc_rcvlink->inputq;
  1248		struct tipc_msg *hdr = buf_msg(skb);
  1249	
> 1250		if (unlikely(TIPC_SKB_CB(skb)->decrypted &&
  1251			     msg_prevnode(hdr) != l->addr)) {
  1252			pr_warn_ratelimited("Dropping encrypted message with invalid source\n");
  1253			kfree_skb(skb);
  1254			return true;
  1255		}
  1256	
  1257		switch (msg_user(hdr)) {
  1258		case TIPC_LOW_IMPORTANCE:
  1259		case TIPC_MEDIUM_IMPORTANCE:
  1260		case TIPC_HIGH_IMPORTANCE:
  1261		case TIPC_CRITICAL_IMPORTANCE:
  1262			if (unlikely(msg_in_group(hdr) || msg_mcast(hdr))) {
  1263				skb_queue_tail(mc_inputq, skb);
  1264				return true;
  1265			}
  1266			fallthrough;
  1267		case CONN_MANAGER:
  1268			skb_queue_tail(inputq, skb);
  1269			return true;
  1270		case GROUP_PROTOCOL:
  1271			skb_queue_tail(mc_inputq, skb);
  1272			return true;
  1273		case NAME_DISTRIBUTOR:
  1274			l->bc_rcvlink->state = LINK_ESTABLISHED;
  1275			skb_queue_tail(l->namedq, skb);
  1276			return true;
  1277		case MSG_BUNDLER:
  1278		case TUNNEL_PROTOCOL:
  1279		case MSG_FRAGMENTER:
  1280		case BCAST_PROTOCOL:
  1281			return false;
  1282	#ifdef CONFIG_TIPC_CRYPTO
  1283		case MSG_CRYPTO:
  1284			if (sysctl_tipc_key_exchange_enabled &&
  1285			    TIPC_SKB_CB(skb)->decrypted) {
  1286				tipc_crypto_msg_rcv(l->net, skb);
  1287				return true;
  1288			}
  1289			fallthrough;
  1290	#endif
  1291		default:
  1292			pr_warn("Dropping received illegal msg type\n");
  1293			kfree_skb(skb);
  1294			return true;
  1295		}
  1296	}
  1297	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
