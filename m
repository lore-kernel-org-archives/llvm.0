Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246243;
	b=DPWdSv7sRsWS9d1z1RwIwrrkvK6VWqbNFce7IyO6uZfLa8o5VYixtk/QZHdH0j8O+21l
	 fkfHEyVpDhprpPWJVTa4g4TtnHepD2YtdE4TpcPNS0S7c5VD+g0Y/npnEbVnR76h6d1Rw
	 MjeMhhwlfhhbzi67gabBuLwQ/rX4dlwp+/PugGrLu8INKXtlWMi0tdnZv6irooOpOtnA3
	 8izmm/mBE2fmtmQSO33HM6hik12kie0+Mfu4WpQFYB9sKLnOALrunw1FTf5NFz+cj9wk1
	 KGwSegpMRipvwcHMii5AGqDMEQZWVcaBlRPeR8TpiKYrj0rDZlJXxMkeabqRvNjEPlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246243;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UuotFGwG3yxP2L+C/gvaCQy8rNRYnH4Ac/tg1rBPDcg=;
	b=LgLAMJIQnyiQLdY9AHFT/pTcDuwkmw72TiV6cmarhg6xCXLlS1CsVNT9cxntOL3XYrxR
	 OLw71QqIJX+szPIHbdIRWQABpVkd7qdlpAoQzjhlGBmdmPKM3sw0xHlkahLQ80f3nbze4
	 hlqGxcZWKINQ4GrhMthwsgMGtb5tfiAZpFaGez9V6LQXb7+AvyKwyh5yG/TSF2ToCmMjl
	 CdsGiog7H5iobZT4fu14t+q/iK/LKYjGIdgZVsvcoXIPVWGPr7YzhXKJ3cgPWU+lhJX2y
	 q708cSWKkoPsEZKTLnji5QxzSSlBaZUV05ENk4XVKIhfxwUzlsomiIO11HMq8hWyHLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=hT55s5xq;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224DD606A31D;
	Mon, 14 Dec 2026 11:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 224DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=hT55s5xq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=UuotFGwG3yxP2L+C/gvaCQy8rNRYnH4Ac/tg1rBPDcg=; b=hT55s5xqmcLswruoHsB6/xYMr0
	5+k8cp0/GFW0yTgem5gVSbhn66hp0A6YFVfrZC7kUBtRaHzCo6QARekwhr1n4bXpv6UZGbkx9T+9c
	2WbaUwdCErNEA0cpf9iDvY7mKgR1MGcrIRGbIfw189MohwzES1dvbvYJXapGoRFmGcJpHI5AeZQjV
	phHc+hvJnHjT3cmf+yjbHmz+GTyO78+/usAel1kC1gfWvda2qwLhVLPknI8wjfKVuy9875zDEaGhj
	ERr0wUotw9MhlPLKHYtyz1d5Qw49mG4rZiYE9UBJt4Z8Zn3ZX+uDX3IMwNuU15pW4FrOfvGpglA5e
	rh0Vp5EA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3qT-0000000Fo8V-3umr;
	Mon, 14 Dec 2026 11:03:54 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 12E02300454; Mon, 14 Dec 2026 12:03:53 +0100 (CET)
Date: Mon, 14 Dec 2026 12:03:53 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Martin Leitner-Ankerl <martin.ankerl@gmail.com>, x86@kernel.org,
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, ak@linux.intel.com,
	ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
	joe@dama.to, youling.tang@linux.dev, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <20261214110353.GO2668804@noisy.programming.kicks-ass.net>
References: <20261213065042.1586041-1-martin.ankerl@gmail.com>
 <20261214042528.GA5430@ax162>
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
In-Reply-To: <20261214042528.GA5430@ax162>

On Sun, Dec 13, 2026 at 09:25:28PM -0700, Nathan Chancellor wrote:

> It might looks cleaner to combine these if blocks.
> 
>   #define ARCH_HAS_PREFETCH
>   #define ARCH_HAS_PREFETCHW
> 
>   #ifdef CONFIG_X86_64
>   # define BASE_PREFETCH       "prefetcht0 %1"
> 
>   #if defined(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION < 240000
>   /*
>    * The kernel builds with -mno-sse, and clang before 24 then drops
>    * __builtin_prefetch() without a warning. Every x86-64 CPU has prefetcht0.
>    */
>   static inline void prefetch(const void *x)
>   {
>     asm("prefetcht0 %0" : : "m" (*(const char *)x));
>   }
>   #else
>   # define prefetch(x) __builtin_prefetch(x)
>   #endif

At this point, why bother with __builtin_prefetch()? Just
unconditionally do the asm thing.
