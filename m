Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434129;
	b=umWha/C/0x6nqq2ssFesSX3ODjkZdtyzy5VnKlNZbg0e0yqxz77OEb7R/Lw3fhNiBQHj
	 J0+Fs06ZwjxQDTN15pPX7LL+7c+/nSZ6Y9caA1u/SoPJC85dcK+qi6D4VVdKCJc9sg1l/
	 WTinlEX4V2B9OBpq/qaPsJCbCl2c++hzIXDgPcGq7V/EjHXV3jq79wJS59BikbiVr2Z0Z
	 38UfJ0NHxOLfJiW15DvxTjymiWjm8PjTZF1kiT1nIEWtMRRQWxWMtOinDCDGRbTRcey8U
	 rv/rs2yaL9V07naWVKVOyGxxlCkzse4uW3KiAnMU7R3QcPe2kMStj/0KLpJPp9C0Jxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434129;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=C7DlXr410j4NWoyfn/+HGYLGvRbfHRlZdQn4bliWigk=;
	b=I6rxHSFEWg61R5Ue2h8xnrvD7qesbM5FRae1eIS2fTBQ2BPiAI6yUirZLOXVOfNVpw0W
	 59gckKnNkB3nzb4Yg8+px7o8/XJTQzIP6fC6M0WoHo2vbqndQmVzsSYH0nmqBaNipntll
	 WR91r9EfgU1wnBAFsENCHBXzSRG8MMBXmjBAHUtNvpGbgbuC9cSY4UvxNOc8zN+j9cZpp
	 hLmsH/gz21j+A/LtJVJGyJ4yuIcGBAgP5tnkrhrmxnXgxyjFZRaYWuCWzCBwSG2lne6zi
	 VWthyHDHAxOKLu6DZ4qT+FOtk4dRdYUdEefIQZtgiK0B02rccVXjYY/9wnErpX61F9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C0dYrfn9;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70492606A322;
	Wed, 16 Dec 2026 15:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70492606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C0dYrfn9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797434129; x=1828970129;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=C7DlXr410j4NWoyfn/+HGYLGvRbfHRlZdQn4bliWigk=;
  b=C0dYrfn9O7StZeWO/oq56PCzTuA2Ziqy9VxxUz/tY3XnkZ55o5bfV3cN
   OfRjqOZ252on1kIHud6j1ViZrGzJ5rbGfUVAxeWhuuMel3S53eMjv6eRw
   9CT9du/siWM8QW+PS8VK/dugNMQhbSKoP+C9H7s+ReakfBON2GOP0rAy8
   CVrBRZ8SylvtwHJ65y0/9AslsZRBC7+hPXheRk/lEq8fAFioWXGVLbEaC
   GytldDbRvPPuYFwVgGFPqI3qo5OOaG3PczadBbz9aoMYP/cvyIYONe/0H
   LewocS29NCmLP5VqdlifR+ZeIhkPJ9b8OawGxRR7iuBVd8aj8OlUrcA1Z
   g==;
X-CSE-ConnectionGUID: NyV81WrqTNysbVXFF5jhvQ==
X-CSE-MsgGUID: Azyh4qlsQ6Kc900TPys+xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6528160"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6528160"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 07:15:28 -0800
X-CSE-ConnectionGUID: R2ADQuXvRb6cOrKI9PBBLg==
X-CSE-MsgGUID: pnuYnHHVS92yTek8oy2CGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17602725"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 07:15:22 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdqit-00000000LMp-0YUQ;
	Wed, 16 Dec 2026 15:15:19 +0000
Date: Wed, 16 Dec 2026 23:14:38 +0800
From: kernel test robot <lkp@intel.com>
To: John Ousterhout <ouster@cs.stanford.edu>, netdev@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, pabeni@redhat.com,
	edumazet@google.com, horms@kernel.org, kuba@kernel.org,
	skhan@linuxfoundation.org, bagasdotme@gmail.com,
	linux-doc@vger.kernel.org, corbet@lwn.net,
	John Ousterhout <ouster@cs.stanford.edu>
Subject: Re: [PATCH net-next v21 15/15] net: homa: create Makefile and Kconfig
Message-ID: <20261216230126.9amvz78Y-lkp@intel.com>
References: <20261215214635.67984-16-ouster@cs.stanford.edu>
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
In-Reply-To: <20261215214635.67984-16-ouster@cs.stanford.edu>

Hi John,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/John-Ousterhout/net-homa-define-user-visible-API-for-Homa/20261215-134621
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261215214635.67984-16-ouster%40cs.stanford.edu
patch subject: [PATCH net-next v21 15/15] net: homa: create Makefile and Kconfig
config: riscv-allyesconfig (https://download.01.org/0day-ci/archive/20261216/20261216230126.9amvz78Y-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216230126.9amvz78Y-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216230126.9amvz78Y-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> net/homa/homa_sock.c:259:3: warning: variable 'abort_count' is uninitialized when used here [-Wuninitialized]
     259 |                 abort_count--;
         |                 ^~~~~~~~~~~
   net/homa/homa_sock.c:182:17: note: initialize the variable 'abort_count' to silence this warning
     182 |         int abort_count;
         |                        ^
         |                         = 0
   1 warning generated.


vim +/abort_count +259 net/homa/homa_sock.c

d670615b2bded02 John Ousterhout 2026-12-15  166  
d670615b2bded02 John Ousterhout 2026-12-15  167  /**
d670615b2bded02 John Ousterhout 2026-12-15  168   * homa_sock_init() - Constructor for homa_sock objects. This function
d670615b2bded02 John Ousterhout 2026-12-15  169   * handles Homa-specific initialization.
d670615b2bded02 John Ousterhout 2026-12-15  170   * @hsk:    Object to initialize. The Homa-specific parts must have been
d670615b2bded02 John Ousterhout 2026-12-15  171   *          initialized to zeroes by the caller.
d670615b2bded02 John Ousterhout 2026-12-15  172   *
d670615b2bded02 John Ousterhout 2026-12-15  173   * Return:  0 for success, otherwise a negative errno.
d670615b2bded02 John Ousterhout 2026-12-15  174   */
d670615b2bded02 John Ousterhout 2026-12-15  175  int homa_sock_init(struct homa_sock *hsk)
d670615b2bded02 John Ousterhout 2026-12-15  176  {
d670615b2bded02 John Ousterhout 2026-12-15  177  	struct homa_pool *buffer_pool;
d670615b2bded02 John Ousterhout 2026-12-15  178  	struct homa_socktab *socktab;
d670615b2bded02 John Ousterhout 2026-12-15  179  	struct homa_sock *other;
d670615b2bded02 John Ousterhout 2026-12-15  180  	struct homa_net *hnet;
d670615b2bded02 John Ousterhout 2026-12-15  181  	struct homa *homa;
d670615b2bded02 John Ousterhout 2026-12-15  182  	int abort_count;
d670615b2bded02 John Ousterhout 2026-12-15  183  	int result = 0;
d670615b2bded02 John Ousterhout 2026-12-15  184  	u16 port;
d670615b2bded02 John Ousterhout 2026-12-15  185  	int i;
d670615b2bded02 John Ousterhout 2026-12-15  186  
d670615b2bded02 John Ousterhout 2026-12-15  187  	hnet = (struct homa_net *)net_generic(sock_net(&hsk->sock),
d670615b2bded02 John Ousterhout 2026-12-15  188  					      homa_net_id);
d670615b2bded02 John Ousterhout 2026-12-15  189  	homa = hnet->homa;
d670615b2bded02 John Ousterhout 2026-12-15  190  	socktab = homa->socktab;
d670615b2bded02 John Ousterhout 2026-12-15  191  
d670615b2bded02 John Ousterhout 2026-12-15  192  	/* Do things requiring memory allocation before locking the socket,
d670615b2bded02 John Ousterhout 2026-12-15  193  	 * so that GFP_ATOMIC is not needed.
d670615b2bded02 John Ousterhout 2026-12-15  194  	 */
d670615b2bded02 John Ousterhout 2026-12-15  195  	buffer_pool = homa_pool_alloc(hsk);
d670615b2bded02 John Ousterhout 2026-12-15  196  	if (IS_ERR(buffer_pool))
d670615b2bded02 John Ousterhout 2026-12-15  197  		return PTR_ERR(buffer_pool);
d670615b2bded02 John Ousterhout 2026-12-15  198  
d670615b2bded02 John Ousterhout 2026-12-15  199  	/* Initialize the fields private to Homa. We can initialize
d670615b2bded02 John Ousterhout 2026-12-15  200  	 * everything except the port and hash table links without acquiring
d670615b2bded02 John Ousterhout 2026-12-15  201  	 * the socket table lock.
d670615b2bded02 John Ousterhout 2026-12-15  202  	 */
d670615b2bded02 John Ousterhout 2026-12-15  203  	hsk->homa = homa;
d670615b2bded02 John Ousterhout 2026-12-15  204  	hsk->hnet = hnet;
d670615b2bded02 John Ousterhout 2026-12-15  205  	hsk->buffer_pool = buffer_pool;
d670615b2bded02 John Ousterhout 2026-12-15  206  
d670615b2bded02 John Ousterhout 2026-12-15  207  	hsk->is_server = false;
d670615b2bded02 John Ousterhout 2026-12-15  208  	hsk->shutdown = false;
d670615b2bded02 John Ousterhout 2026-12-15  209  	hsk->ip_header_length = (hsk->inet.sk.sk_family == AF_INET) ?
d670615b2bded02 John Ousterhout 2026-12-15  210  				sizeof(struct iphdr) : sizeof(struct ipv6hdr);
d670615b2bded02 John Ousterhout 2026-12-15  211  	homa_sock_set_msg(hsk, "no error");
d670615b2bded02 John Ousterhout 2026-12-15  212  	spin_lock_init(&hsk->main_lock);
d670615b2bded02 John Ousterhout 2026-12-15  213  	atomic_set(&hsk->protect_count, 0);
d670615b2bded02 John Ousterhout 2026-12-15  214  	INIT_LIST_HEAD(&hsk->active_rpcs);
d670615b2bded02 John Ousterhout 2026-12-15  215  	INIT_LIST_HEAD(&hsk->dead_rpcs);
d670615b2bded02 John Ousterhout 2026-12-15  216  	spin_lock_init(&hsk->recv_lock);
d670615b2bded02 John Ousterhout 2026-12-15  217  	INIT_LIST_HEAD(&hsk->ready_rpcs);
d670615b2bded02 John Ousterhout 2026-12-15  218  	INIT_LIST_HEAD(&hsk->interests);
d670615b2bded02 John Ousterhout 2026-12-15  219  	for (i = 0; i < HOMA_CLIENT_RPC_BUCKETS; i++) {
d670615b2bded02 John Ousterhout 2026-12-15  220  		struct homa_rpc_bucket *bucket = &hsk->client_rpc_buckets[i];
d670615b2bded02 John Ousterhout 2026-12-15  221  
d670615b2bded02 John Ousterhout 2026-12-15  222  		spin_lock_init(&bucket->lock);
d670615b2bded02 John Ousterhout 2026-12-15  223  		bucket->id = i;
d670615b2bded02 John Ousterhout 2026-12-15  224  		INIT_HLIST_HEAD(&bucket->rpcs);
d670615b2bded02 John Ousterhout 2026-12-15  225  	}
d670615b2bded02 John Ousterhout 2026-12-15  226  	for (i = 0; i < HOMA_SERVER_RPC_BUCKETS; i++) {
d670615b2bded02 John Ousterhout 2026-12-15  227  		struct homa_rpc_bucket *bucket = &hsk->server_rpc_buckets[i];
d670615b2bded02 John Ousterhout 2026-12-15  228  
d670615b2bded02 John Ousterhout 2026-12-15  229  		spin_lock_init(&bucket->lock);
d670615b2bded02 John Ousterhout 2026-12-15  230  		bucket->id = i + 1000000;
d670615b2bded02 John Ousterhout 2026-12-15  231  		INIT_HLIST_HEAD(&bucket->rpcs);
d670615b2bded02 John Ousterhout 2026-12-15  232  	}
d670615b2bded02 John Ousterhout 2026-12-15  233  
d670615b2bded02 John Ousterhout 2026-12-15  234  	/* Initialize fields outside the Homa part. */
d670615b2bded02 John Ousterhout 2026-12-15  235  	hsk->sock.sk_sndbuf = homa->wmem_max;
d670615b2bded02 John Ousterhout 2026-12-15  236  	sock_set_flag(&hsk->inet.sk, SOCK_RCU_FREE);
d670615b2bded02 John Ousterhout 2026-12-15  237  	hsk->sock.sk_write_space = homa_sock_write_space;
d670615b2bded02 John Ousterhout 2026-12-15  238  
d670615b2bded02 John Ousterhout 2026-12-15  239  	/* This is needed to prevent blocking when allocating memory in
d670615b2bded02 John Ousterhout 2026-12-15  240  	 * functions like ip_route_output_flow, which could be invoked
d670615b2bded02 John Ousterhout 2026-12-15  241  	 * while atomic.
d670615b2bded02 John Ousterhout 2026-12-15  242  	 */
d670615b2bded02 John Ousterhout 2026-12-15  243  	hsk->sock.sk_allocation = GFP_ATOMIC;
d670615b2bded02 John Ousterhout 2026-12-15  244  
d670615b2bded02 John Ousterhout 2026-12-15  245  	/* Pick a default port. Must keep the socktab locked from now
d670615b2bded02 John Ousterhout 2026-12-15  246  	 * until the new socket is added to the socktab, to ensure that
d670615b2bded02 John Ousterhout 2026-12-15  247  	 * no other socket chooses the same port.
d670615b2bded02 John Ousterhout 2026-12-15  248  	 */
d670615b2bded02 John Ousterhout 2026-12-15  249  	spin_lock_bh(&socktab->write_lock);
d670615b2bded02 John Ousterhout 2026-12-15  250  	port = hnet->prev_default_port;
d670615b2bded02 John Ousterhout 2026-12-15  251  	while (1) {
d670615b2bded02 John Ousterhout 2026-12-15  252  		port++;
d670615b2bded02 John Ousterhout 2026-12-15  253  		if (port < HOMA_MIN_DEFAULT_PORT)
d670615b2bded02 John Ousterhout 2026-12-15  254  			port = HOMA_MIN_DEFAULT_PORT;
d670615b2bded02 John Ousterhout 2026-12-15  255  		other = homa_sock_find(hnet, port);
d670615b2bded02 John Ousterhout 2026-12-15  256  		if (!other)
d670615b2bded02 John Ousterhout 2026-12-15  257  			break;
d670615b2bded02 John Ousterhout 2026-12-15  258  		sock_put(&other->sock);
d670615b2bded02 John Ousterhout 2026-12-15 @259  		abort_count--;
d670615b2bded02 John Ousterhout 2026-12-15  260  		if (abort_count <= 0) {
d670615b2bded02 John Ousterhout 2026-12-15  261  			spin_unlock_bh(&socktab->write_lock);
d670615b2bded02 John Ousterhout 2026-12-15  262  			result = -EADDRNOTAVAIL;
d670615b2bded02 John Ousterhout 2026-12-15  263  			goto error;
d670615b2bded02 John Ousterhout 2026-12-15  264  		}
d670615b2bded02 John Ousterhout 2026-12-15  265  		spin_unlock_bh(&socktab->write_lock);
d670615b2bded02 John Ousterhout 2026-12-15  266  		cond_resched();
d670615b2bded02 John Ousterhout 2026-12-15  267  		spin_lock_bh(&socktab->write_lock);
d670615b2bded02 John Ousterhout 2026-12-15  268  	}
d670615b2bded02 John Ousterhout 2026-12-15  269  	result = homa_sock_link(hsk, port);
d670615b2bded02 John Ousterhout 2026-12-15  270  	hnet->prev_default_port = port;
d670615b2bded02 John Ousterhout 2026-12-15  271  	spin_unlock_bh(&socktab->write_lock);
d670615b2bded02 John Ousterhout 2026-12-15  272  	if (result == 0) {
d670615b2bded02 John Ousterhout 2026-12-15  273  		hsk->saved_destruct = hsk->sock.sk_destruct;
d670615b2bded02 John Ousterhout 2026-12-15  274  		hsk->sock.sk_destruct = homa_sock_destruct;
d670615b2bded02 John Ousterhout 2026-12-15  275  		return result;
d670615b2bded02 John Ousterhout 2026-12-15  276  	}
d670615b2bded02 John Ousterhout 2026-12-15  277  
d670615b2bded02 John Ousterhout 2026-12-15  278  error:
d670615b2bded02 John Ousterhout 2026-12-15  279  	hsk->shutdown = true;
d670615b2bded02 John Ousterhout 2026-12-15  280  	hsk->homa = NULL;
d670615b2bded02 John Ousterhout 2026-12-15  281  	homa_pool_free(buffer_pool);
d670615b2bded02 John Ousterhout 2026-12-15  282  	return result;
d670615b2bded02 John Ousterhout 2026-12-15  283  }
d670615b2bded02 John Ousterhout 2026-12-15  284  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
