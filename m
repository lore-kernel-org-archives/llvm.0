Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275825;
	b=Zm0WmbrD0ZyCAtKu4U73QVmn6xSRnidcMyV99FmcHbPdj6ApmmyBTyQTS2LnIKBEeJs1
	 UCmSrr60/btCDI4WErPes/ToCOKhF8V0i+Xtgnfp7NMS2cBXIOQg4/6lKeZGR58xuPGag
	 jVH13DWn5oL8uMyCMsbgl//XTDGZG20iih5PQX1wZkZWbCLZccxSnq9BoK5u9y7mPv25a
	 Gv5O7nfCKUN+Zv3yAqNcOQxOYjf2/RWxNQo3aRu+s7tq/MVlJqyKTCjRjby97lg7s6g8q
	 5oMBsCI6Jq6n6WuopnUnZGzIQ6Xwbr0UmkQ3MRTtl5lhqt7ZuoktlXmzTGAebFPh46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275825;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yE50FfFNPjEr0deB2snTTkePQaL7oiuuQHSr3o6vdq4=;
	b=W0AJU5gZchti3VWg8insXe6SiyK6AMLnT20uPM9oU00QSJMQWlAC65Cxj17d+SGPDvLN
	 vpi57yRj0BbHMOo8+bG+V0bLVkaY9BBmZDQd90j9CSJ85CF/kQCpTYQ7Zbwr8cQ0B7l/s
	 SYH8H9Nt6Uai5yxDpcUGV99radStNVP5kSUUa/hyvmSQLMK8aSGjDg8lKFM/dY4Vj4t4I
	 wx0H9jig8hdKaKnI8uCqQqhy6IUcFAE+L66iufQ8+xm9siPPkzT/IGTfzOM4wJkSnS3Gs
	 iGooI1LmRrbPJtnuqIFMs2gB1D3c8+1ez9+JcDsFxwG6j6HFvGOpjNRK33W1HrD0FDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFcNAjdj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E06606A31D;
	Mon, 14 Dec 2026 19:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFcNAjdj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA79A1F00936;
	Mon, 14 Dec 2026 19:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275825;
	bh=yE50FfFNPjEr0deB2snTTkePQaL7oiuuQHSr3o6vdq4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MFcNAjdjA1FLn9XZKH5YvcEEVP6/BVzs9iVndcOFMFUEYgYS7IYegvkj+EmWfn11o
	 onY275OAMGzrYaQiGz7VZPxQJuKzgBm/e8B9CydCsXrxq50Ae213Re9/irpr7n7LaK
	 YkStWv2252tng1fT3z9Z1MrJcxdsTyNmmCqndowoD8Fy8jg2K+Z0cFLj/yNgFrAv6n
	 OjUuaaBI+TyiFC7GOADquTVSp1KlBNtR7mmIDMnMDZa0+O5nfu6PwV7JXSYt+2pmAs
	 BypRjSr7v2ZTQPvuFFM85qGGJdoXUuuufVU8LhVIAeHfXRMraebbaVo46ZaD2zBv3/
	 4pm7/tjWkAHHw==
Date: Mon, 14 Dec 2026 12:16:59 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Martin Leitner-Ankerl <martin.ankerl@gmail.com>, x86@kernel.org,
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, ak@linux.intel.com,
	ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
	joe@dama.to, youling.tang@linux.dev, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <20261214191659.GA3736858@ax162>
References: <20261213065042.1586041-1-martin.ankerl@gmail.com>
 <20261214042528.GA5430@ax162>
 <20261214110353.GO2668804@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261214110353.GO2668804@noisy.programming.kicks-ass.net>

On Mon, Dec 14, 2026 at 12:03:53PM +0100, Peter Zijlstra wrote:
> On Sun, Dec 13, 2026 at 09:25:28PM -0700, Nathan Chancellor wrote:
> 
> > It might looks cleaner to combine these if blocks.
> > 
> >   #define ARCH_HAS_PREFETCH
> >   #define ARCH_HAS_PREFETCHW
> > 
> >   #ifdef CONFIG_X86_64
> >   # define BASE_PREFETCH       "prefetcht0 %1"
> > 
> >   #if defined(CONFIG_CC_IS_CLANG) && CONFIG_CLANG_VERSION < 240000
> >   /*
> >    * The kernel builds with -mno-sse, and clang before 24 then drops
> >    * __builtin_prefetch() without a warning. Every x86-64 CPU has prefetcht0.
> >    */
> >   static inline void prefetch(const void *x)
> >   {
> >     asm("prefetcht0 %0" : : "m" (*(const char *)x));
> >   }
> >   #else
> >   # define prefetch(x) __builtin_prefetch(x)
> >   #endif
> 
> At this point, why bother with __builtin_prefetch()? Just
> unconditionally do the asm thing.

It was mostly to avoid disturbing the status quo and to avoid concerns
around code generation being worse with asm vs. compiler builtins, which
came up in the v1 review.

However, if doing the asm unconditionally is acceptable/preferred, then
we could just go back to v1 (with a sufficiently trimmed commit message
like I suggested in my review to address Dave's NAK).

  https://lore.kernel.org/20261103060658.696994-1-martin.ankerl@gmail.com/

-- 
Cheers,
Nathan
