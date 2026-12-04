Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356042;
	b=dIECe2pzK0Xb/yQlv/I13TAHlQEOlOKU6RHe0xwED3xrGIxeCfb3Squ0md/L3uyohcPn
	 OOrwcainQ1zDOpL7Y8dBtXzk+DQwM1yxXj3MPv/kQUuRMm9yBNHGAVp8CtNx96y747Ift
	 +42bxPramM5q2AXEqMHdNx94EcGVsRYMZgLT7TNjn4ceahIj3k3qU00Q6heHcE9ZN1xe9
	 dmNbrz3dLn1VI+P0/TuWYKjePUE5I2/PL9gPs/cmEOVCIsBgWAAfKbgJAbLeB4Uyyiv+K
	 Kc8ndiW8CXLOqYVHWv38tidDJmgad8yqzzJeXlstwXr3yv0MduQ9wS+3xzb6fn2lr/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FVQvswNufgqA4zdjK4MUQOhuTQhNt6VMjJA1hQUmZjY=;
	b=F41n6G/B6AtYCT8Y33U1WsEHDjK+Dan9W1SsOCV4RZD8WiLQXPrpSvhpIJbmexZKiUQs
	 nFEF0jpBJbg5K6q2WarwitSrM153F2TZ45RrL2iODzP7jtY0nyw4IT3TvLMpjFI3mabCx
	 d1Sx7dEW7nezTaLcf0nKFOzOZwNcojIH+7Ofr684nuS4Dq/YlgFKV1aZY0kpy4cIw7Az0
	 tQlndXjc6t2h34t967aF0VSEmpS/h9v8MJ4k67D/3hWTSQj0MrbK8NLuf1Wf3ITJSedaE
	 utXILzuGOzWi36OpVpdjrYIPsbn9UKsyiqvQCUkYjz9QVMpxyixUogU/YCHeYc71TiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jhj7P95o;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C4E606A322;
	Fri,  4 Dec 2026 03:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C4E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jhj7P95o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796356042; x=1827892042;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FVQvswNufgqA4zdjK4MUQOhuTQhNt6VMjJA1hQUmZjY=;
  b=Jhj7P95oGqPI3n2Hp0v/AJBjzqh7k6kiWt4j10gU4770X1YVhfFyBgTC
   zsghkYxJunWA5OjETcha3bYD0IFM+5wc21gvuFaY3h1Zh5ss9vtpSwT8Q
   4oWrC0mZHNqim/qaBY9sG51GAmFCFVXNOF2prUW1rQDWGIRTiBKoXF5Hr
   mE+IWIdis/Pn3Lmgwbra9o4YY1HjGyFVR9zZWVfrSMvRbqDvMiml0/63m
   2J5wbXDQ8aNs6/UID2Ym2oejoi2OQa0jjxMj2+PyCwDYNVuw7byX5Kl33
   CIafAq3TBYvQZRIH4PIGeWPKpqlqGXEeGzUcNoPG7J8jUyliSGMN2ulqd
   g==;
X-CSE-ConnectionGUID: 3oPsD0+CTXqZ6m1rbWvhqA==
X-CSE-MsgGUID: ZpLYFt/3QaW/Sk49TtlAFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5232343"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5232343"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 19:47:21 -0800
X-CSE-ConnectionGUID: hYCjS001T0qRciulYKQJ2A==
X-CSE-MsgGUID: Wlc4ioVXREueERcXi8LFaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14045642"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 03 Dec 2026 19:47:17 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZKGP-00000001j03-28BJ;
	Fri, 04 Dec 2026 03:47:13 +0000
Date: Fri, 4 Dec 2026 11:46:40 +0800
From: kernel test robot <lkp@intel.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
	tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
	netdev@vger.kernel.org, linux-s390@vger.kernel.org,
	linux-rdma@vger.kernel.org, stable@vger.kernel.org,
	Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: Re: [PATCH net] net/smc: unmap the sg table when a DMA map coalesces
 entries
Message-ID: <20261204113916.iaJ6lBor-lkp@intel.com>
References: <20261203125008.2061833-1-mjambigi@linux.ibm.com>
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
In-Reply-To: <20261203125008.2061833-1-mjambigi@linux.ibm.com>

Hi Mahanta,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Mahanta-Jambigi/net-smc-unmap-the-sg-table-when-a-DMA-map-coalesces-entries/20261203-135008
base:   net/main
patch link:    https://lore.kernel.org/r/20261203125008.2061833-1-mjambigi%40linux.ibm.com
patch subject: [PATCH net] net/smc: unmap the sg table when a DMA map coalesces entries
config: s390-defconfig (https://download.01.org/0day-ci/archive/20261204/20261204113916.iaJ6lBor-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204113916.iaJ6lBor-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204113916.iaJ6lBor-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> net/smc/smc_core.c:2254:1: warning: unused label 'free_table' [-Wunused-label]
    2254 | free_table:
         | ^~~~~~~~~~~
   1 warning generated.


vim +/free_table +2254 net/smc/smc_core.c

952310ccf2d8619 Ursula Braun    2017-01-09  2183  
b8d199451c99b37 Wen Gu          2022-07-14  2184  /* map an buf to a link */
b9247544c1bccfe Karsten Graul   2020-04-29  2185  static int smcr_buf_map_link(struct smc_buf_desc *buf_desc, bool is_rmb,
b9247544c1bccfe Karsten Graul   2020-04-29  2186  			     struct smc_link *lnk)
cd6851f30386e5e Ursula Braun    2017-01-09  2187  {
b8d199451c99b37 Wen Gu          2022-07-14  2188  	int rc, i, nents, offset, buf_size, size, access_flags;
b8d199451c99b37 Wen Gu          2022-07-14  2189  	struct scatterlist *sg;
b8d199451c99b37 Wen Gu          2022-07-14  2190  	void *buf;
cd6851f30386e5e Ursula Braun    2017-01-09  2191  
b9247544c1bccfe Karsten Graul   2020-04-29  2192  	if (buf_desc->is_map_ib[lnk->link_idx])
b9247544c1bccfe Karsten Graul   2020-04-29  2193  		return 0;
a3fe3d01bd0d7cd Ursula Braun    2017-07-28  2194  
b8d199451c99b37 Wen Gu          2022-07-14  2195  	if (buf_desc->is_vm) {
b8d199451c99b37 Wen Gu          2022-07-14  2196  		buf = buf_desc->cpu_addr;
b8d199451c99b37 Wen Gu          2022-07-14  2197  		buf_size = buf_desc->len;
b8d199451c99b37 Wen Gu          2022-07-14  2198  		offset = offset_in_page(buf_desc->cpu_addr);
b8d199451c99b37 Wen Gu          2022-07-14  2199  		nents = PAGE_ALIGN(buf_size + offset) / PAGE_SIZE;
b8d199451c99b37 Wen Gu          2022-07-14  2200  	} else {
b8d199451c99b37 Wen Gu          2022-07-14  2201  		nents = 1;
b8d199451c99b37 Wen Gu          2022-07-14  2202  	}
b8d199451c99b37 Wen Gu          2022-07-14  2203  
b8d199451c99b37 Wen Gu          2022-07-14  2204  	rc = sg_alloc_table(&buf_desc->sgt[lnk->link_idx], nents, GFP_KERNEL);
b9247544c1bccfe Karsten Graul   2020-04-29  2205  	if (rc)
b9247544c1bccfe Karsten Graul   2020-04-29  2206  		return rc;
b8d199451c99b37 Wen Gu          2022-07-14  2207  
b8d199451c99b37 Wen Gu          2022-07-14  2208  	if (buf_desc->is_vm) {
b8d199451c99b37 Wen Gu          2022-07-14  2209  		/* virtually contiguous buffer */
b8d199451c99b37 Wen Gu          2022-07-14  2210  		for_each_sg(buf_desc->sgt[lnk->link_idx].sgl, sg, nents, i) {
b8d199451c99b37 Wen Gu          2022-07-14  2211  			size = min_t(int, PAGE_SIZE - offset, buf_size);
b8d199451c99b37 Wen Gu          2022-07-14  2212  			sg_set_page(sg, vmalloc_to_page(buf), size, offset);
10bc9761d12e440 Dan Carpenter   2025-01-08  2213  			buf += size;
b8d199451c99b37 Wen Gu          2022-07-14  2214  			buf_size -= size;
b8d199451c99b37 Wen Gu          2022-07-14  2215  			offset = 0;
b8d199451c99b37 Wen Gu          2022-07-14  2216  		}
b8d199451c99b37 Wen Gu          2022-07-14  2217  	} else {
b8d199451c99b37 Wen Gu          2022-07-14  2218  		/* physically contiguous buffer */
387707fdf48697c Karsten Graul   2020-04-29  2219  		sg_set_buf(buf_desc->sgt[lnk->link_idx].sgl,
b9247544c1bccfe Karsten Graul   2020-04-29  2220  			   buf_desc->cpu_addr, buf_desc->len);
b8d199451c99b37 Wen Gu          2022-07-14  2221  	}
a3fe3d01bd0d7cd Ursula Braun    2017-07-28  2222  
3e034725c0d8143 Ursula Braun    2017-07-28  2223  	/* map sg table to DMA address */
387707fdf48697c Karsten Graul   2020-04-29  2224  	rc = smc_ib_buf_map_sg(lnk, buf_desc,
b33982c3a6838d1 Ursula Braun    2017-07-28  2225  			       is_rmb ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
3e034725c0d8143 Ursula Braun    2017-07-28  2226  	/* SMC protocol depends on mapping to one DMA address only */
b8d199451c99b37 Wen Gu          2022-07-14  2227  	if (rc != nents) {
b9247544c1bccfe Karsten Graul   2020-04-29  2228  		rc = -EAGAIN;
489cce6c25f0fab Mahanta Jambigi 2026-12-03  2229  		goto buf_unmap;
cd6851f30386e5e Ursula Braun    2017-01-09  2230  	}
3e034725c0d8143 Ursula Braun    2017-07-28  2231  
0ef69e788411cba Guangguan Wang  2022-07-14  2232  	buf_desc->is_dma_need_sync |=
0ef69e788411cba Guangguan Wang  2022-07-14  2233  		smc_ib_is_sg_need_sync(lnk, buf_desc) << lnk->link_idx;
0ef69e788411cba Guangguan Wang  2022-07-14  2234  
b8d199451c99b37 Wen Gu          2022-07-14  2235  	if (is_rmb || buf_desc->is_vm) {
b8d199451c99b37 Wen Gu          2022-07-14  2236  		/* create a new memory region for the RMB or vzalloced sndbuf */
b8d199451c99b37 Wen Gu          2022-07-14  2237  		access_flags = is_rmb ?
b8d199451c99b37 Wen Gu          2022-07-14  2238  			       IB_ACCESS_REMOTE_WRITE | IB_ACCESS_LOCAL_WRITE :
b8d199451c99b37 Wen Gu          2022-07-14  2239  			       IB_ACCESS_LOCAL_WRITE;
b8d199451c99b37 Wen Gu          2022-07-14  2240  
b8d199451c99b37 Wen Gu          2022-07-14  2241  		rc = smc_ib_get_memory_region(lnk->roce_pd, access_flags,
387707fdf48697c Karsten Graul   2020-04-29  2242  					      buf_desc, lnk->link_idx);
b9247544c1bccfe Karsten Graul   2020-04-29  2243  		if (rc)
b9247544c1bccfe Karsten Graul   2020-04-29  2244  			goto buf_unmap;
b8d199451c99b37 Wen Gu          2022-07-14  2245  		smc_ib_sync_sg_for_device(lnk, buf_desc,
b8d199451c99b37 Wen Gu          2022-07-14  2246  					  is_rmb ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
b33982c3a6838d1 Ursula Braun    2017-07-28  2247  	}
b9247544c1bccfe Karsten Graul   2020-04-29  2248  	buf_desc->is_map_ib[lnk->link_idx] = true;
b9247544c1bccfe Karsten Graul   2020-04-29  2249  	return 0;
b9247544c1bccfe Karsten Graul   2020-04-29  2250  
b9247544c1bccfe Karsten Graul   2020-04-29  2251  buf_unmap:
b9247544c1bccfe Karsten Graul   2020-04-29  2252  	smc_ib_buf_unmap_sg(lnk, buf_desc,
b9247544c1bccfe Karsten Graul   2020-04-29  2253  			    is_rmb ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
b9247544c1bccfe Karsten Graul   2020-04-29 @2254  free_table:
b9247544c1bccfe Karsten Graul   2020-04-29  2255  	sg_free_table(&buf_desc->sgt[lnk->link_idx]);
b9247544c1bccfe Karsten Graul   2020-04-29  2256  	return rc;
897e1c245773d93 Ursula Braun    2017-07-28  2257  }
b33982c3a6838d1 Ursula Braun    2017-07-28  2258  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
