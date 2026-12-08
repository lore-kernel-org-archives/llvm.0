Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743425;
	b=Ikv2mlLFPkd8SMX9Nd58GUXCuNEoE2C+0DJ4wU95dtVI0OzQs3eIlEQe42/t9EXXmbB5
	 ioxga4PwVt/n7toQhqx2hP7OdvVupm8oZCgCkafwg9DS437oVdu23ckg/YOfCGfqTlFny
	 3fPR24ZxIG6FfJEdvO77hx28qJNEvjEml0JaHLsh/Lx+9iIIPuQDVl6USYJmf7HWsEp9R
	 JLA7sIHp9mV/aYaiZYnsh03+SuTnB6SfTLbeAVzm7/t0rL7Tw3giq/1B9VRqTdcWqWpTy
	 I2VBXdCtMwyx242kcmOR9hbCgwzBRNylQDf7M1KSI8rc1Rld3jr0Q0/m74Wi+qHVZBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743425;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mjrdoAIm560+tY2gTLoKf71ulEiYbNIksN7W/og0VRQ=;
	b=tpBiFAejxN5XlJUnzuD2n/VQ2D/27yqgz5j4K3RjouKZ+ao3tbxCFJRc4GfeF7nNMGkY
	 cT7CTwmxyp98/OH/mlvHYL/z0OlOCM9Fycy9sBoFB78ze3pwoCK1YShmqPkztWvB4lVQ0
	 U9mDKgpZ0GpEogbniqk9QNsliWX+n+GJgjbrO/pwHvtMQv+YquNU9zhTQA1/xfyRXdsfB
	 c/X0joABql0+WvL/H6jMSSlQMQPmgvo//ORRAVKfx/Haznng/E/wa1ri1q5CgTIJAjgGg
	 20SCSAhio+rYDpeV5s1NVsoCjo5eNhx2GHKFZDB1f7G0uxihoU4ZSCsH9RGRMSX0WCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2iSLQ2l;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FCE606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 15:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2iSLQ2l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mjrdoAIm560+tY2gTLoKf71ulEiYbNIksN7W/og0VRQ=; b=a2iSLQ2lKnOAPls4LKMKf7N+S9
	RdxGgEjbRTn8q8qwniQ1bFo0pSIw/hyeWGaE8QhyrMjAH5V/bCHKeG7GEHn9N74sKxW4OIW8y3kQB
	TYdfTj/EP7B1HHkjvgrzp9OUXKjNsW+CiNeDp501Os92P/rQssT9UAN5To0Pd8hq/JvaBXuDNLZZZ
	6jb+Eupih82fUfNNQYIPYsLDKYzptnUCM3Qtn8lkvVziBDegwQQzBTWYhAaehqMPyfmDFSmRS5hC3
	zJsygXEwb1bmG1Ntk975hT6IOKnTj/ONIoecqYzwe7ioaLoy9etc2l3S+cVh5Rsq5b3xi/8UYJyyP
	340lIXfg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax2T-00000009O4u-2q1W;
	Tue, 08 Dec 2026 15:23:34 +0000
Date: Tue, 8 Dec 2026 10:23:27 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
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
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>

On 26/12/07 08:13PM, Lorenzo Stoakes (ARM) wrote:
> The intent of the new VMA flags helpers is that they are equivalent to the
> legacy VMA flags interface, i.e. when establishing a constant flag mask,
> that the compiler generate a constant value in the assembly.
> 
> This, however, is unfortunately broken in some versions of GCC where
> arch___set_bit() does a memory clobber which can result in generated
> instructions.
> 
> Additionally, GCC does not reliably unroll the loop in __mk_vma_flags(),
> which prevents constant-folding regardless of architecture.
> 
> clang is also affected, though to a lesser degree, primarily when
> CONFIG_CC_OPTIMIZE_FOR_SIZE is set.
> 
> Force both the loop unrolling in __mk_vma_flags() and the use of the
> generic bit setting API in vma_flags_set_flag() to ensure GCC does the
> right thing under these circumstances.
> 
> After this patch:
> 
>             | Folds         | Full build  |      | Boot +
>             | -O2  -Os  DBG | def  allmod | Size | tests
> ============+===============+=============+======+========
> x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
> arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
> riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
> ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
> s390x       |  Y    Y    Y  |  -     -    |  -   |    -
> loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
> i386        |  Y    -    -  |  Y     -    |  -   |    -

We need more ASCII tables.

> 
> Y = mk_vma_flags()/append_vma_flags() of constant bits folds / builds
>     clean / tests pass with every compiler tested (GCC >= 11 and clang 23)
> - = not tested
> a = build error in myri10ge only (GCC 16.2, the only compiler tried),
>     the same build error occurs without this patch
> 
> bloat-o-meter on defconfig vmlinux:
> 
>   x86-64, GCC 11.5  -8254 bytes
>   x86-64, GCC 15.3  -4986 bytes
>   x86-64, GCC 16.2  -5106 bytes
>   x86-64, clang 23   -454 bytes
>   arm64, GCC 16.2    +104 bytes
>   arm64, clang 23     +29 bytes
> 
> Also update the userland VMA tests to reflect the change.
> 
> Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/
> Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  include/linux/mm.h                | 6 +++++-
>  tools/testing/vma/include/dup.h   | 5 ++++-
>  tools/testing/vma/include/stubs.h | 3 +++
>  3 files changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index 3826e51b1bc5..d0b304e69bc3 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -39,6 +39,7 @@
>  #include <linux/iommu-debug-pagealloc.h>
>  #include <linux/kcsan-checks.h>
>  #include <linux/vmemmap-optimization.h>
> +#include <linux/unroll.h>
>  
>  struct mempolicy;
>  struct anon_vma;
> @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
>  {
>  	unsigned long *bitmap = flags->__vma_flags;
>  
> -	__set_bit((__force int)bit, bitmap);
> +	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
> +	generic___set_bit((__force int)bit, bitmap);
>  }
>  
>  static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
> @@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
>  {
>  	int i;
>  
> +	/* Unroll so the compiler can constant-fold. */
> +	unrolled_full
>  	for (i = 0; i < count; i++)
>  		vma_flags_set_flag(&flags, bits[i]);
>  	return flags;
> diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
> index dc4927d26296..6d850a79f03a 100644
> --- a/tools/testing/vma/include/dup.h
> +++ b/tools/testing/vma/include/dup.h
> @@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
>  {
>  	unsigned long *bitmap = ACCESS_PRIVATE(flags, __vma_flags);
>  
> -	__set_bit((__force int)bit, bitmap);
> +	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
> +	generic___set_bit((__force int)bit, bitmap);
>  }
>  
>  /* Use when VMA is not part of the VMA tree and needs no locking */
> @@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
>  {
>  	int i;
>  
> +	/* Unroll so the compiler can constant-fold. */
> +	unrolled_full
>  	for (i = 0; i < count; i++)
>  		vma_flags_set_flag(&flags, bits[i]);
>  	return flags;
> diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
> index ce5df2ede891..c56501e6e8e1 100644
> --- a/tools/testing/vma/include/stubs.h
> +++ b/tools/testing/vma/include/stubs.h
> @@ -31,6 +31,9 @@ struct unmap_desc;
>  
>  #define data_race(expr) expr
>  
> +#define unrolled_full
> +#define generic___set_bit ___set_bit
> +
>  #define ASSERT_EXCLUSIVE_WRITER(x)
>  
>  struct vm_userfaultfd_ctx {};
> 
> -- 
> 2.56.1
> 
