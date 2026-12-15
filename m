Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.77.167.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353969;
	b=eBwgMYxqIjGG7N+qnedjVckpewBAJOafiNMvGmd+xsekFEWM9CtiyLDBrXgd3m53K9vn
	 9KnQo9r2MizuBq5dd2AT2FCKl6RZ0HSt+a7ZyR2iOk+9QyzQmJWtdlcqr1Oz/RBKS0wX+
	 nItMdvxtmjl8VfvE6kG1k8ySrUipkhSFoIFOvPaP2NsWKww8LBeefsDzJQgv2gYnnAdG4
	 o1IyxJXZcsyS2upb/MQTeNgB3jxqsyMDh9//tN3n4xZA/tmEZDkW25/0vn3JbMKC8Wnjn
	 3M3jTqUWLx72Tky3d59SNsPjV2cXNOloR3Jkc+CkhmivvuQWGdwqSSOdLm2asIutlLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353969;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:X-Sender:User-Agent:Content-Type:
	 Content-Transfer-Encoding;
	bh=GW6WlL46+fzTVJAUg+wEwnvCicBi6AfSqKgiV6bhDMs=;
	b=gTiehcNzYBQKqE7l8emDeD9LKHxxP9A988HoJ+Dg6mUe/d2giTfNOKM5q+MIn02a9NoE
	 nbmsgwLjnzeJakX31hvmjJjasSAWVqtkEEka6Yy65NJaeDvawaYg3ISN6PCAFnZFoBALI
	 pUpihagd0DuTjqzZ1OyRPsubUb1GbfByPGDhIg5vmBc5ihPP7t/yzJvt7xJtMSvrjWge9
	 bwq9Lm/QhOxUdnyPPyWUGdo3R6WdUl4fqP+pAJktULGgkqWVthCvJKbWrwB7JhpHwNDEV
	 +ID7EOaZS8Zk2rAbAg1C432yAw+VqqRx2ucjJehwza/a7HWLDC3h40jV8zAjtu/RKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ens-lyon.fr;
	spf=pass smtp.mailfrom=ens-lyon.fr;
	dkim=pass header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=EUUaFBjv;
	arc=none smtp.remote-ip=140.77.167.80
Received: from lxc-smtp1.ens-lyon.fr (lxc-smtp1.ens-lyon.fr [140.77.167.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49858606A31D;
	Tue, 15 Dec 2026 16:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49858606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ens-lyon.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ens-lyon.fr header.i=@ens-lyon.fr header.a=rsa-sha256 header.s=2024 header.b=EUUaFBjv
Received: from localhost (localhost [127.0.0.1])
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTP id 73F21221649;
	Tue, 15 Dec 2026 17:59:27 +0100 (CET)
X-Virus-Scanned: by amavis-2.13.0 (20230106) (Debian) at ens-lyon.fr
Received: from lxc-smtp1.ens-lyon.fr ([127.0.0.1])
 by localhost (lxc-smtp1.ens-lyon.fr [127.0.0.1]) (amavis, port 10024)
 with ESMTP id 2wevpifMuil9; Tue, 15 Dec 2026 17:59:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ens-lyon.fr; s=2024;
	t=1797353967; bh=GW6WlL46+fzTVJAUg+wEwnvCicBi6AfSqKgiV6bhDMs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=EUUaFBjvVEcOGT+v5TMkP21meqKU8SXUSVIQCF2nvHv7h0rjuvgIxCUaa8Vsy9t+Z
	 kyWE/X+1baVuTlM4nf7vIB6ZqbpnOSf1+TApmGhJv2mKvsyX6qOydtogJByKXZ19Hn
	 Tsfo5tygXFEgz0+v/gp982J0Piu6pTBsnD45V1s5aUIdJCkAZmIYJ8TY5PrePPXPf3
	 1f9Ic9m1e4VSAQxxSq96Qw/tTkEVftQkGeDX9aqR8Khc8ZD4vhHGL/rGe5j69swC78
	 wNx0kw3+Dpjrm1UAydQB/FZ2DpS4iLwtkBLjlZ/FNlpxge/DzJVOSQTSB4yd7LzvIG
	 EiF2yuX0+3jwQ==
Received: from webmail.ens-lyon.fr (lxc-m2-webmail1.ens-lyon.fr [140.77.167.52])
	by lxc-smtp1.ens-lyon.fr (Postfix) with ESMTP id 222E7220C3A;
	Tue, 15 Dec 2026 17:59:27 +0100 (CET)
Received: from butineur (par  []) by  [140.77.167.50]
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:59:27 +0100
From: Andreea-Carina Deaconu <carina.deaconu@ens-lyon.fr>
To: kernel test robot <lkp@intel.com>
Cc: netdev@vger.kernel.org, llvm@lists.linux.dev,
 oe-kbuild-all@lists.linux.dev, thomas.begin@ens-lyon.fr, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
Subject: Re: [PATCH net-next v2] net/sched: fq_codel: choose random fat flow
 to drop from, if multiple are equal
In-Reply-To: <20261215070049.GGMUTIC4-lkp@intel.com>
References: <20261211181054.3255-1-carina.deaconu@ens-lyon.fr>
 <20261215070049.GGMUTIC4-lkp@intel.com>
Message-ID: <a411e94d160b53809ad232807b8619df@ens-lyon.fr>
X-Sender: carina.deaconu@ens-lyon.fr
User-Agent: Roundcube Webmail/1.3.17
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

I have submitted v3 as a fix.

Regards

On 2026-12-15 00:05, kernel test robot wrote:

> Hi,
> 
> kernel test robot noticed the following build warnings:
> 
> [auto build test WARNING on net-next/main]
> 
> url:    
> https://github.com/intel-lab-lkp/linux/commits/carina-deaconu-ens-lyon-fr/net-sched-fq_codel-choose-random-fat-flow-to-drop-from-if-multiple-are-equal/20261211-191054
> base:   net-next/main
> patch link:    
> https://lore.kernel.org/r/20261211181054.3255-1-carina.deaconu%40ens-lyon.fr
> patch subject: [PATCH net-next v2] net/sched: fq_codel: choose random 
> fat flow to drop from, if multiple are equal
> config: loongarch-allmodconfig 
> (https://download.01.org/0day-ci/archive/20261215/20261215070049.GGMUTIC4-lkp@intel.com/config)
> compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 
> 432a0c601f9dbe23e4409593f687fb4d472f7c53)
> reproduce (this is a W=1 build): 
> (https://download.01.org/0day-ci/archive/20261215/20261215070049.GGMUTIC4-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new 
> version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: 
> https://lore.kernel.org/oe-kbuild-all/20261215070049.GGMUTIC4-lkp@intel.com/
> 
> All warnings (new ones prefixed by >>):
> 
> net/sched/sch_fq_codel.c:169:23: warning: variable 'drop_idx' is used 
> uninitialized whenever 'for' loop exits because its condition is false 
> [-Wsometimes-uninitialized]
       169 |                 for (i = first_idx; i < q->flows_cnt; i++) {
          |                                     ^~~~~~~~~~~~~~~~
    net/sched/sch_fq_codel.c:183:19: note: uninitialized use occurs here
      183 |         flow = &q->flows[drop_idx];
          |                          ^~~~~~~~
    net/sched/sch_fq_codel.c:169:23: note: remove the condition if it is 
always true
      169 |                 for (i = first_idx; i < q->flows_cnt; i++) {
          |                                     ^~~~~~~~~~~~~~~~
    net/sched/sch_fq_codel.c:145:29: note: initialize the variable 
'drop_idx' to silence this warning
      145 |         unsigned int pick, drop_idx, i, threshold, len;
          |                                    ^
          |                                     = 0
    1 warning generated.

vim +169 net/sched/sch_fq_codel.c

    137
    138    static unsigned int fq_codel_drop(struct Qdisc *sch, unsigned 
int max_packets,
    139                      struct sk_buff **to_free)
    140    {
    141        struct fq_codel_sched_data *q = qdisc_priv(sch);
    142        struct sk_buff *skb;
    143        struct fq_codel_flow *flow;
    144        unsigned int maxbacklog = 0, first_idx = 0, ties = 0, pos 
= 0;
    145        unsigned int pick, drop_idx, i, threshold, len;
    146        unsigned int mem = 0;
    147
    148        /* Queue is full! Find the fat flow and drop packet(s) 
from it.
    149         * This might sound expensive, but with 1024 flows, we 
scan
    150         * 4KB of memory, and we dont need to handle a complex 
tree
    151         * in fast path (packet queue/enqueue) with many cache 
misses.
    152         * In stress mode, we'll try to drop 64 packets from the 
flow,
    153         * amortizing this linear lookup to one cache line per 
drop.
    154         */
    155        for (i = 0; i < q->flows_cnt; i++) {
    156            if (q->backlogs[i] > maxbacklog) {
    157                maxbacklog = q->backlogs[i];
    158                first_idx = i;
    159                ties = 1;
    160            } else if (maxbacklog > 0 && q->backlogs[i] == 
maxbacklog) {
    161                ties++;
    162            }
    163        }
    164
    165        if (ties <= 1) {
    166            drop_idx = first_idx;
    167        } else {
    168            pick = get_random_u32_below(ties);
  > 169            for (i = first_idx; i < q->flows_cnt; i++) {
    170                if (q->backlogs[i] == maxbacklog) {
    171                    if (pos == pick) {
    172                        drop_idx = i;
    173                        break;
    174                    }
    175                    pos++;
    176                }
    177            }
    178        }
    179
    180        /* Our goal is to drop half of this fat flow backlog */
    181        threshold = maxbacklog >> 1;
    182
    183        flow = &q->flows[drop_idx];
    184        len = 0;
    185        i = 0;
    186        do {
    187            skb = dequeue_head(flow);
    188            len += qdisc_pkt_len(skb);
    189            mem += get_codel_cb(skb)->mem_usage;
    190            tcf_set_qdisc_drop_reason(skb, QDISC_DROP_OVERLIMIT);
    191            __qdisc_drop(skb, to_free);
    192        } while (++i < max_packets && len < threshold);
    193
    194        /* Tell codel to increase its signal strength also */
    195        WRITE_ONCE(flow->cvars.count, flow->cvars.count + i);
    196        WRITE_ONCE(q->backlogs[drop_idx], q->backlogs[drop_idx] - 
len);
    197        q->memory_usage -= mem;
    198        __qdisc_qstats_drop(sch, i);
    199        qstats_backlog_sub(sch, len);
    200        WRITE_ONCE(sch->q.qlen, sch->q.qlen - i);
    201        return drop_idx;
    202    }
    203
