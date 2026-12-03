Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310352;
	b=m8wBP8zC51Ugo7excCHBWYgu50T1v2UpYPA3Hrw+/d+fA8olHwHJslTTEbA9xty/EtlM
	 7/Vlprr9kguGHPdHn5sncpzhU8ut6tdBTjsK1YdYgMET5BnjoKkbF+ERERd2pc09M6NFG
	 5WSgs5qMFWFoxV5tdSK7ZkJFGwnjnkxPMvxSFFqqe8UQByahvDJd+Dwc+ifPxfpDV/SE+
	 /CclREYnuqvkBsdgwKI6XAEG3kX46w6UF8rclf8UKbIHiExJyoFdFugTOLClotxsfbwM1
	 3xhpkDLPuUCyr0Dsdt8o5nKDjYuoy7GZopcvAll1sVpiMoMX6X5acuXuPj1oBsw7gpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310352;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=S0ghRSHtcJcgEWHRKlR3l0lm8i/+lMymn27BBFGaDLU=;
	b=OLt7mHAkopow9nZCWttdY3tPmnl77N5m2S7jyyZuiNm4XpGwWUnBusXrvQLVJXOV/0Pj
	 c9V/nBqFhWBMb3zQdbEp/PYfGwjpK5qN+2dhf4Jdt0uOl8Tovf0X6NPhZKSxndHFYzxtX
	 e+C4SUh4gOD8zqq8EqA0TY/Br5gewVwcH/JUw/25RSxoQ66Ng8k5kylZ5fvjmM6FWL2rK
	 VdMvuDcC8M3c3gqI6cKR+fOC3f+CpofVO6ofRsOLCiiVn9uiROwO4GfuZ8e5Y7YiUWuJ9
	 yqdDdxsNe+zqfzT4r/GiPBAduwE6zzkz6JDoT5wSF9cHmp4QnQFylzCgGwenFDYXk6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ip9bLNY0;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA00606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 15:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA00606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ip9bLNY0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796310360; x=1827846360;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=J0QVzZFGGxuT6e+Di3htab7DBZ7vMTIe5oCs018iVgM=;
  b=Ip9bLNY0iGmJSBzJ0Hom0UPovVffxbfSd+nNmXYozZnjrmESAEC1OfMX
   KAMda8+j1p3IzSbVv4Ay6auPLxhWLX/Ow5sxMLC6VCGgJSzWnOux7Nn+k
   TTgqpC1wbkjJ0kEunGPN43uPWB7ZHtQtnnz36x1hQJMkr+jNUze47X2i4
   FJBj3aM2NpWQsT6U0C+kMASlAqbG4vTkTyRSQy3AephJaieFGz0k12e5E
   91FxnP+GkBfIHWrO50PNfKjYDSQqWUKGJFUuKkF5cY69b6JvDM0Unty1E
   qBGw+dApWEzRGq0jQ16M50uXr1wLZf57ysEhSkwnz0gvivZICzlVqB9Fu
   g==;
X-CSE-ConnectionGUID: aQz01xlTRnewyFiXwOmibA==
X-CSE-MsgGUID: u65kE7Y4TpKBf6N2m+EF7A==
X-IronPort-AV: E=Sophos;i="6.29,248,1794898800"; 
   d="scan'208";a="234433924"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:05:58 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 08:05:50 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 08:05:47 -0700
Date: Thu, 3 Dec 2026 16:05:46 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Ian Rogers <irogers@google.com>
CC: Horatiu Vultur <horatiu.vultur@microchip.com>,
	<UNGLinuxDriver@microchip.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<llvm@lists.linux.dev>, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH net v2] net: lan966x: Free skb when PTP TX timestamp
 request fails in xmit
Message-ID: <20261203150546.rhaq55k3igtbdbd4@DEN-DL-M70577.microsemi.net>
References: <20261201174325.1434854-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261201174325.1434854-1-irogers@google.com>

> When all LAN966X_MAX_PTP_ID timestamp slots are in flight,
> lan966x_ptp_txtstamp_request() returns -EBUSY without queuing or freeing
> skb, and lan966x_port_xmit() returns that negative errno directly from
> .ndo_start_xmit. Because dev_xmit_complete() treats negative return
> values (< NET_XMIT_MASK) as packets already consumed by the driver, skb
> is never freed or requeued, leaking the sk_buff and its socket
> sk_wmem_alloc accounting (which can eventually stall the sending PTP
> socket once its send buffer fills).
> 
> Free skb with dev_kfree_skb_any(), account the drop with
> dev_core_stats_tx_dropped_inc(dev), and return NETDEV_TX_OK on failure.
> Using dev_core_stats_tx_dropped_inc() ensures the software drop is
> included by dev_get_stats() alongside lan966x_stats_get(), which reads
> hardware counters only and ignores dev->stats.
> 
> Discovered by compiling an x86_64 allyesconfig kernel with Clang's
> -Wimplicit-int-enum-cast and verified by code inspection of
> lan966x_ptp_txtstamp_request(), lan966x_port_xmit(), and
> dev_xmit_complete(); Gemini assisted with auditing the warning and
> drafting the patch and commit message. The issue was not triggered at
> runtime and the fix is compile-tested only (LLVM=1 W=1 -Werror) because
> Microchip LAN966x hardware is not available.
> 
> Fixes: 77eecf25bd9d ("net: lan966x: Update extraction/injection for timestamping")
> Signed-off-by: Ian Rogers <irogers@google.com>

The v2 looks good.

Thanks!

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
