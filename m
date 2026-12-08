Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722957;
	b=HPEtwYUTGas3bvtZqPGT7TNHlZHcs6QcORwGi18bkN1X2aKFkJMkxSiVDLIoW+BA1avG
	 q6idzEIxczIUwCBA9dlLkKsGBxds3g2KmbfZG1CcTJc3dZg2FvVw4REi4OD41mcVG0HKq
	 SClN5v+HGye4Pi4pBOaRxIFWbZHcE/gF9LiJ2E8xY+R5ERhsWJ6DNO7z4gXRMcDAjrmDF
	 l70QIvxWJ45/tCQp2OhobURiQbJEVeEm6gqzxdM8kA1Bl5vgNseLIFJjXTcpLIzUNiW5s
	 PWlwFQbQttkEUH48zVSK7d071mQOdvPWdDWgZiTl0t5b1XaIy5PHxrpWhrL4mvPGNng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722957;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qaMXVJF5L4QSdmHICzu+N5aoYomGNbNyGxYSVuQkJWc=;
	b=pETVwjOrYowxFUbrVhxPYZEOXr6LZCxlrYrexdfV1WhiQHQPzj8N+rNtxC1AyFw9HRJ/
	 +REvjGwlaSD52Nue5SBdiQA4XNrBy3iexH3Pn6WJH4wx6PcETc4G1ppn7XYdILIYdqgzo
	 G99qQQvkk+t+owcp9gMmUHuyVtTm41upRiVOl0JIzFcAoZnFwbXlEKUZNBIx5yljxEgVz
	 Z3Fu+bYrRDm9p0dv2cfAwP/vS1WNCjVtY05hArgwzOGDbHNGdve+8effQBgX2QxdJC4qc
	 Ypwh/3HFnb7/q9aC8J5HJPePyMGDLw6wXpvaag2M/onhS5rgsRawIhUkDa37Qxe4mNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpAzVSqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42848606A680
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 09:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpAzVSqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505B91F00A06;
	Tue,  8 Dec 2026 09:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722956;
	bh=qaMXVJF5L4QSdmHICzu+N5aoYomGNbNyGxYSVuQkJWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EpAzVSqRHRi/KA9UrvnIlG7v0Xu9+yRduCgxWHoEH7Kc/H6P8iVNBxCMNI3Q5UNhh
	 YH6eossIV1zUSBe9HViqcrtUygAQB/PUJZg3rNBa3WoO76IGda9A5c+uhrw1ab/WKW
	 sBCXvVGybfsfaDRyDLWC/nDfex8MbaWuFPPJBQAnOw6WxlaUi5+29dbRG0voIxE9tt
	 qtTwWUmBUdvLcJgsjFXMh7/OmLtPLhIxO2TAStDIfJ6mEc+3jfROkTmRo7sSrXuBpg
	 t/R/GRGalnWB2V+tJHMWI7LYg6RwKdkRsA4kgPRwa93YsGfzTopf47rdW9XPDa0VFG
	 LIHFHBECLwPrA==
Date: Tue, 8 Dec 2026 09:42:28 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <axfPeEoRWCmwMRpN@gremlin>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
 <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>

On Mon, Dec 07, 2026 at 01:42:18PM -0800, Nick Desaulniers wrote:
> On Mon, Dec 7, 2026 at 12:14 PM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index 3826e51b1bc5..d0b304e69bc3 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -39,6 +39,7 @@
> >  #include <linux/iommu-debug-pagealloc.h>
> >  #include <linux/kcsan-checks.h>
> >  #include <linux/vmemmap-optimization.h>
> > +#include <linux/unroll.h>
> >
> >  struct mempolicy;
> >  struct anon_vma;
> > @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
> >  {
> >         unsigned long *bitmap = flags->__vma_flags;
> >
> > -       __set_bit((__force int)bit, bitmap);
> > +       /* x86 arch___set_bit() is inline asm, preventing constant-folding. */
>
> ^ it's perhaps worth fixing that. We've had issues in the past where
> kernel devs thought "I need to go fast, inline asm is the right tool!"
> then pessimized constant folding at compile time (LOL).  We've had
> fixes for that in the past (they usually involve __builtin_constant_p.
> Something like
>
> void foo (int bar):
>   if __builtin_constant_p(bar):
>     // straightforward c code
>   else:
>     // inline asm

This does fix that, and I don't think it's really worth adding additional
complexity here just to optimise an unusual runtime edge case.

What we actually care about is constant-folding, and using generic__set_bit()
resolves the issue.

--
Cheers, Lorenzo
