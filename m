Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274245;
	b=w6lhg2p51v36bxWG3S7jBkk4+BloLDw3P/hHQH7jO5KCtdDEflecE1Ve8yYNFwve2/jY
	 hKYxoD1bI7haARbvVGD5FI+vwxHqC9gZgaimZ3qUEGEtS33rWixBGeWGt4SM6P6Hzes6g
	 FLbvxEJp/iZOah3uUAdXnkW8aDDOQXFFraJ6T2X+WYKanbXMb27agTPDZrEws+V39/z46
	 0b9t9LWe76Ln74SdWivhbrPXipiKoFRADGkzcqi0paInyl3bgri4Wj9mq+Z6U/7WJfA5J
	 cNh4R1BxYmbmmgNNUsBrIYTqPnsegSxnLvwkfPYzrROjAGBg6Gxd9O7Kfi+LD9NwFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274245;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1Ih5bZBL+W1wyqvcdfGXf5OCUkGu10ZUNBaxrITFfCk=;
	b=RnLyivCQnNFpL0aeU0xRzxmd2D+YtszgTskIsqd1uMp+LWcYzBxSAMsrXigjw1QYuuVN
	 +nUdEA4pj6S7Fg0KUS7Rh2c7LNuUfWQK9cifmp48X2RzpxkINur6dTl0gNtn/eb7mcvYz
	 6S96pJWGPa5oeeqB6S2liXkye+Yzkz8p1AH0hPQMOUmJ60kG7Gywa4BVhCC5HOhWEFiur
	 TPjsOOyloAhAMIUfxytsANm9tejO7QdOWwNiLbmSaJNsz67OrbO0KEDGGme+oMy+TEPGB
	 r9E6dNz447qSigSTe06JceT55KztTYpNIB+UfzbQ7d9gUrrGqtzr7VgpEHZpSMMdeTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R3uPRTLk;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AC2606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 18:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R3uPRTLk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797274245; x=1828810245;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=1Ih5bZBL+W1wyqvcdfGXf5OCUkGu10ZUNBaxrITFfCk=;
  b=R3uPRTLkarVhBGaRmD3oSit8BEWLirXAVUEWLi7rO1kzSvPVcn+mSjDL
   7Xw8ce6kacnG+7ulXkMvQeemYDRs/z2imRC6/Ddl6TQkLFFL4cM30zvtB
   tUQiYT9GeLwxsBAo6D3zyGLkTTiKFpsqLpvoo1b9NfBKGLA3yKhxrAkDU
   Ypw1i4o4w3StvMfkXKkYQwiaNQt3wT5FKSTTn7DYx2nNvKVYgjpzFvGir
   DF72O91j30OI3F1QsONb2LmOh+uah+rwqALak5BtVjMap8fOmqs/NN8+V
   NlyM7Ag3i73poC2+zEIEK+CS8+lB6ByB+Wg0LktiS5wuIi+EddpQbHYpL
   w==;
X-CSE-ConnectionGUID: JFljlLIxTJmzP+QC7PJ8BQ==
X-CSE-MsgGUID: nhSbGzqgQQOG/xl/ircVVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6227247"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6227247"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:50:45 -0800
X-CSE-ConnectionGUID: CVY1dWXTQuqphl4MEJDZdA==
X-CSE-MsgGUID: vf3xlANdTcOH5yyjnfn5rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16534539"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.235]) ([10.125.109.235])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:50:44 -0800
Message-ID: <c4752b94-cb0c-448e-a656-4ead4228895d@intel.com>
Date: Mon, 14 Dec 2026 10:50:41 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>, x86@kernel.org,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com
Cc: hpa@zytor.com, peterz@infradead.org, ak@linux.intel.com,
 nathan@kernel.org, ndesaulniers@google.com, morbo@google.com,
 justinstitt@google.com, joe@dama.to, youling.tang@linux.dev,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Youling Tang <tangyouling@kylinos.cn>, Nikolay Borisov <nik.borisov@suse.com>
References: <20261213065042.1586041-1-martin.ankerl@gmail.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261213065042.1586041-1-martin.ankerl@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 22:50, Martin Leitner-Ankerl wrote:
> x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
> -mno-sse, and clang before 24 then drops __builtin_prefetch() without a
> warning, while gcc emits prefetcht0. An x86-64 defconfig vmlinux has 8
> prefetcht0 with clang 23.1.6, all from inline assembly, and 62 with gcc
> 16.2.1. LLVM 24 fixes this with "[X86] Use prefetcht0/1/2/nta in 64-bit
> mode without SSE" [1]. Also prefetch_range() is empty on x86-64 with any
> compiler, it needs ARCH_HAS_PREFETCH.
> 
> For clang before 24, give x86-64 its own prefetch(), a prefetcht0 in
> inline assembly, which every x86-64 CPU has. gcc and newer clang keep
> __builtin_prefetch(). Define ARCH_HAS_PREFETCH for 64-bit too. Not the
> 32-bit alternative: it becomes prefetchnta on CPUs with SSE, a
> non-temporal prefetch, which would change what gcc builds emit today.
> 
> Afterwards clang's vmlinux has 55 prefetcht0, the new ones in 32
> functions, e.g. __blk_mq_alloc_requests(), prepend_path(), __alloc_skb(),
> tcp_ack() and the receive paths of e1000, tg3, sky2, r8169 and forcedeth.
> gcc's code is the same as before, object by object. With gcc,
> prefetch_range() adds 16 prefetcht0 to hfi1's receive functions and 8 to
> scsi_debug, which a defconfig does not build. Youling Tang proposed to
> define ARCH_HAS_PREFETCH in <linux/prefetch.h> instead [2].
> 
> Joe Damato measured an mlx5 receive path with this patch on 6.16 and
> clang 21.1.7 [3]: Xeon Gold 6548N, ConnectX-7 at 200G, 24 queues, XDP_TX
> at 18 Mpps of 678 B packets. The two prefetcht0 per packet are the
> existing net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear():
> 
>                            before  after
>   cycles/packet              2423   2046  -16%
>   L3 misses/packet           2.12   0.57
>   softirq, % of 24 cores     47.3   38.4
> 
> In a KVM guest with one CPU on a Ryzen 9 7950X at a fixed 4.5 GHz,
> clang 22.1.8, 6 boots per kernel, io_uring IOPOLL reads from null_blk
> take 2.3% less time per call and getcwd() 40 directories deep 1.3%
> less.
It's a NAK from me until the AI spew is excised from this changelog.

Please make it readable for humans.
