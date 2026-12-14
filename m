Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289572;
	b=hZW3TLWteyIJrLQSSpe51aHwSrQkzfmzI7v+a4mBQatdJAEPqIH5KkU/VwnNjA90/dq9
	 RpVi/5IBL4/XVLmSqB27yDU68jQasX2SwPAonrKUU+KjSfEEyOQbpq2L70oS+rCjd6/E9
	 T2bPtPfm0pUPvDrK54CagWp72YaPsXkfbIuBXJFCh4884fpiukcebCxSWCYkaTxvRo1m3
	 6ROKrZB8Q1DfhduSH+PIms/8+z4vmMXnFvamzruKSxzhaKe1DnuIpGq90M4MVYMKAdHX5
	 cLkhzs7PNNb5B3a7sMT6B026/2YGf9kjYo0kZjjsSz4o6DoHO2GhJTN9ra4NiNgquzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Uq02kOquAOycfqIVscARqM081WFflsuSw0ASKz2tDkU=;
	b=Nhqs7imHfCQ51T3uzNFFFkGQdSD8+9xWSMyDSrzZo0WiZS9t8E/CeTGzoa9F0IJuI4RS
	 Cfw5EQ5R+DnoZG4k01YBx7ox/r6z+VT4JhX9CdsjylW5BLoN5E2WGQTXXSupwghhU0hal
	 R+iuGbjWjfoy19J0sC7vGFNpxDO5H6lv2D7w5dqdtc9meygZma5gaTL4ttxuec7xnxMX9
	 5R1pmXWictF97knVq8AAOE8IX2a8U77M1FssGxLqBFk3EdqKibNaeg9iQQ3UgN9OPxNOD
	 IeP30HZFH+eLjqMayUuFenWCwC/WzqAjKppwRcUQTN88+7brEdoib0M5YBbiKr5dmLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpLMuy1m;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533DE606A31D;
	Mon, 14 Dec 2026 23:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpLMuy1m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797289571; x=1828825571;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Uq02kOquAOycfqIVscARqM081WFflsuSw0ASKz2tDkU=;
  b=PpLMuy1mg3jCZN12N0T6te0sXkWPYyOGK1ucmcoV9xH6dIIwhZJaAei1
   8jBJ0caZ99861YCL7V+52LkqSu3PNG7gW9YNp3xpUSUMLDoFF0JqV34RL
   X0kU4fVZwXiWodDZVEguQK44oGa2QC/spI2TRE9+Ar6zj8UzSgk+oDjJY
   BxoN6lQG0GRaLx6uxofMG2QHYDN4yWjDdM5/DMMT3StRscw/7xjT+nIXR
   6ADZ6u6vdQzeHmrBmkvm3cTiVeh3BtuMtyhy0CLvM5G+D96EJIYUZlv4m
   00H1YjnBaacnv7fKPqBYwbAsA1VLoZwXJ8M0uWUMZZkgbP6+L23P0kEOf
   g==;
X-CSE-ConnectionGUID: +Vzud5rsQsWKKgCrxtO/Gg==
X-CSE-MsgGUID: iSC9Ad61SWeOOqeXK/3Miw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6185881"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6185881"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:06:10 -0800
X-CSE-ConnectionGUID: /IfmPWUUQLqhhj2VlOXisg==
X-CSE-MsgGUID: s6M4mEhKSv+iP6/20WhLrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16988930"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 14 Dec 2026 15:06:08 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdF7M-00000000Hup-3fcj;
	Mon, 14 Dec 2026 23:06:04 +0000
Date: Tue, 15 Dec 2026 07:05:24 +0800
From: kernel test robot <lkp@intel.com>
To: carina.deaconu@ens-lyon.fr, netdev@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	thomas.begin@ens-lyon.fr, jhs@mojatatu.com, jiri@resnulli.us,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net-next v2] net/sched: fq_codel: choose random fat flow
 to drop from, if multiple are equal
Message-ID: <20261215070049.GGMUTIC4-lkp@intel.com>
References: <20261211181054.3255-1-carina.deaconu@ens-lyon.fr>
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
In-Reply-To: <20261211181054.3255-1-carina.deaconu@ens-lyon.fr>

Hi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/carina-deaconu-ens-lyon-fr/net-sched-fq_codel-choose-random-fat-flow-to-drop-from-if-multiple-are-equal/20261211-191054
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261211181054.3255-1-carina.deaconu%40ens-lyon.fr
patch subject: [PATCH net-next v2] net/sched: fq_codel: choose random fat flow to drop from, if multiple are equal
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215070049.GGMUTIC4-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215070049.GGMUTIC4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215070049.GGMUTIC4-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> net/sched/sch_fq_codel.c:169:23: warning: variable 'drop_idx' is used uninitialized whenever 'for' loop exits because its condition is false [-Wsometimes-uninitialized]
     169 |                 for (i = first_idx; i < q->flows_cnt; i++) {
         |                                     ^~~~~~~~~~~~~~~~
   net/sched/sch_fq_codel.c:183:19: note: uninitialized use occurs here
     183 |         flow = &q->flows[drop_idx];
         |                          ^~~~~~~~
   net/sched/sch_fq_codel.c:169:23: note: remove the condition if it is always true
     169 |                 for (i = first_idx; i < q->flows_cnt; i++) {
         |                                     ^~~~~~~~~~~~~~~~
   net/sched/sch_fq_codel.c:145:29: note: initialize the variable 'drop_idx' to silence this warning
     145 |         unsigned int pick, drop_idx, i, threshold, len;
         |                                    ^
         |                                     = 0
   1 warning generated.


vim +169 net/sched/sch_fq_codel.c

   137	
   138	static unsigned int fq_codel_drop(struct Qdisc *sch, unsigned int max_packets,
   139					  struct sk_buff **to_free)
   140	{
   141		struct fq_codel_sched_data *q = qdisc_priv(sch);
   142		struct sk_buff *skb;
   143		struct fq_codel_flow *flow;
   144		unsigned int maxbacklog = 0, first_idx = 0, ties = 0, pos = 0;
   145		unsigned int pick, drop_idx, i, threshold, len;
   146		unsigned int mem = 0;
   147	
   148		/* Queue is full! Find the fat flow and drop packet(s) from it.
   149		 * This might sound expensive, but with 1024 flows, we scan
   150		 * 4KB of memory, and we dont need to handle a complex tree
   151		 * in fast path (packet queue/enqueue) with many cache misses.
   152		 * In stress mode, we'll try to drop 64 packets from the flow,
   153		 * amortizing this linear lookup to one cache line per drop.
   154		 */
   155		for (i = 0; i < q->flows_cnt; i++) {
   156			if (q->backlogs[i] > maxbacklog) {
   157				maxbacklog = q->backlogs[i];
   158				first_idx = i;
   159				ties = 1;
   160			} else if (maxbacklog > 0 && q->backlogs[i] == maxbacklog) {
   161				ties++;
   162			}
   163		}
   164	
   165		if (ties <= 1) {
   166			drop_idx = first_idx;
   167		} else {
   168			pick = get_random_u32_below(ties);
 > 169			for (i = first_idx; i < q->flows_cnt; i++) {
   170				if (q->backlogs[i] == maxbacklog) {
   171					if (pos == pick) {
   172						drop_idx = i;
   173						break;
   174					}
   175					pos++;
   176				}
   177			}
   178		}
   179	
   180		/* Our goal is to drop half of this fat flow backlog */
   181		threshold = maxbacklog >> 1;
   182	
   183		flow = &q->flows[drop_idx];
   184		len = 0;
   185		i = 0;
   186		do {
   187			skb = dequeue_head(flow);
   188			len += qdisc_pkt_len(skb);
   189			mem += get_codel_cb(skb)->mem_usage;
   190			tcf_set_qdisc_drop_reason(skb, QDISC_DROP_OVERLIMIT);
   191			__qdisc_drop(skb, to_free);
   192		} while (++i < max_packets && len < threshold);
   193	
   194		/* Tell codel to increase its signal strength also */
   195		WRITE_ONCE(flow->cvars.count, flow->cvars.count + i);
   196		WRITE_ONCE(q->backlogs[drop_idx], q->backlogs[drop_idx] - len);
   197		q->memory_usage -= mem;
   198		__qdisc_qstats_drop(sch, i);
   199		qstats_backlog_sub(sch, len);
   200		WRITE_ONCE(sch->q.qlen, sch->q.qlen - i);
   201		return drop_idx;
   202	}
   203	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
