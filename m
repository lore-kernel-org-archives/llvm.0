Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744172;
	b=347/AnWIaFqXNNbvq8ZReR0URKFIHjHKB0UtvoztBm5qWHF3H+lemoEdVPbPVY5S+TQ/
	 hJy8MaQteOM3Kya7/wsB4zRHA+kO0pLKj0g4g7h/IIFeLSbmh9KKi+XUFzxquvesblu1M
	 TGSB4v5Hedeb/+KFcChifLYtpUy6/G6eXPIy4e46x3hCKlncRnvDAhZp/g6R/cwLrF9dV
	 hugSV6hNLv6k3JrRMPRP70XA9sV3hbIsGks6iaqe6rGTN5QTmREzDWx5w0rUAVwjs6nbP
	 /iol25Cl7PNEKBOrv//CWbe9F8XNaxeJ9O9H6SWbDzc82evUz5CqGpZltzLLJkPTAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744172;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=aRJfdp3ZVU0XqjtusKnOEv/xfKUKgYd/w4tLvkJJ+I4=;
	b=AfEV+G3jWjlIfUwqERmARn1p1JLKSsLLbppK76EI/CA1D22FCMK6korCMnPElvEzCvg/
	 xVuEkLiAzUj1O8XVL5H1HNYrH4HaOVJxgmMJTXv9Mrl7gl6/jtxVAP19Bb7tmUlR7Tb2a
	 yMXGQ6Kw/QZVi4K41WGvhiUb0F5klhQD/hdhxSI1POLhjtQUfqBiAjlaLwyVEWO6k3Q/k
	 jhHdW4Jl2aUZMoEeXlNZHnTvgWuo6aIwzvd3gjhKNqhxkAd7I9m2afdHHdkd2GtfITW6e
	 /Uy5LWYgLx20rI7Q7v5+0q06dM8iOHZjWgT1jZUOahgZB4lflHjMO0geW7wobgybvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sl6SBiRH;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3316F606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 15:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3316F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sl6SBiRH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=aRJfdp3ZVU0XqjtusKnOEv/xfKUKgYd/w4tLvkJJ+I4=; b=Sl6SBiRHovby8smqPe7J7MCUXw
	Eh/ISuTnUT8HmoR4o5PMtsEAlBCTOxmFjraf298bVTSw7YKuLBCSPFAgLTlTEk+uvTR0apdVhcmEM
	mgoXqMFeK3AHGucixUW1m496PR5G57ZAWqXudxQcfApWyZxX13Ei8Khr3Zz6DO3z7tD9uROThiLUl
	/t58Y4ONB0NXQq7ITjbgo3YeS40/bKPyjUfCMkISU1X4MS3yB525wu3lUmR5QtmKmQB7kUEs0lc39
	xLMJ/r/QyxuVOOLQwJ4XeDOBq7tvl49bfMcm1wu8CksKqOMIA08z3QhayDSWezS+R8QWyyG5Dj/OV
	ycyRQXtg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxEb-00000009RMU-48Od;
	Tue, 08 Dec 2026 15:36:06 +0000
Date: Tue, 8 Dec 2026 10:36:03 -0500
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
	llvm@lists.linux.dev
Subject: Re: [PATCH 2/2] mm/vma: ensure constant-folding of VMA flag
 operations
Message-ID: <zzczt3phlekgz5qsgw3kc4srt7vm6obqyp3wpguty4b7b7pmvy@nc5xkijpubni>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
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
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>

On 26/12/07 08:13PM, Lorenzo Stoakes (ARM) wrote:
> The intent of the new vma_flags_t API is to try to perform constant-folding
> where vm_flags_t also would have done so.
> 
> That is, if the aggregate result of VMA flags API operations ultimately
> result in a compile-time available constant value, the compiler should
> generate code against that constant with no runtime impact.
> 
> However it turns out that GCC has issues with doing this in many cases,
> and clang in some.
> 
> So introduce a helper to perform unroll-hinted iteration of VMA flag system
> words, for_each_vma_flag_word(), and utilise this in every helper that
> compilation tests have demonstrated issues with.
> 
> Additionally, ensure inlining on helpers which are sensitive to this with
> __always_inline.
> 
> Extensive testing was done, ensuring both correctness and constant-folding
> behaviour:
> 
>             | Folds, 1 word | Folds, 2 words | Full build  |      | Boot +
>             | -O2  -Os  DBG | -O2  -Os  DBG  | def  allmod | Size | tests
> ============+===============+================+=============+======+========
> x86-64      |  Y    Y    Y  |  Y    Y    Y   |  Y     Y    |  Y   |    Y
> arm64       |  Y    Y    Y  |  Y    Y    Y   |  Y     d    |  Y   |    -
> riscv64     |  Y    Y    Y  |  b    b    b   |  e     -    |  -   |    -
> ppc64le     |  Y    Y    Y  |  Y    Y    Y   |  -     -    |  -   |    -
> s390x       |  Y    Y    Y  |  c    c    c   |  -     -    |  -   |    -
> loongarch64 |  a    Y    a  |  b    b    b   |  -     -    |  -   |    -
> i386        |  Y    -    -  |  Y    -    -   |  Y     -    |  -   |    -
> 
> Y = folds / builds clean / tests pass with every compiler tested
>     (GCC >= 11 and clang 23)
> - = not tested
> a = folds, but GCC 15.3 keeps one dead stack store when returning
>     __VMA_UFFD_FLAGS from a function. Other compilers fold cleanly.
> b = folds when inlined into the user, but GCC adds a stack frame and
>     canary to any function returning a 2 word struct by value, and
>     vma_flags_clear_all()/vma_overwrite_flags() become memset()
> c = folds, but GCC 13.5 leaves an unused stack frame in functions
>     returning a mk_vma_flags_from_masks() result; other compilers fold
>     cleanly
> d = build error in myri10ge only (GCC 16.2, the only compiler tried),
>     the same build error occurs without this patch
> e = builds clean, but the only config built was nommu_virt_defconfig

Again, love the table.

> 
> bloat-o-meter on vmlinux, this patch against the previous one in the
> series:
> 
>   x86-64 defconfig, GCC 16.2           +72 bytes
>   x86-64 defconfig, GCC 11.5            -3 bytes
>   x86-64 defconfig, clang 23            -4 bytes
>   arm64 defconfig, GCC 16.2            +37 bytes
>   arm64 defconfig, clang 23             +7 bytes
>   x86-64 debug, GCC 16.2               +66 bytes
>   x86-64 debug, GCC 16.2, two words -25011 bytes
> 
> Going from one word to two costs 36,874 bytes without this patch and 11,863
> bytes with it (x86-64 debug, GCC 16.2).
> 
> Also update the userland VMA tests to reflect the change.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  include/linux/mm.h              | 101 +++++++++++++++++++++++++++-------------
>  include/linux/mm_types.h        |  13 +++++-
>  include/linux/userfaultfd_k.h   |  24 +++++-----
>  mm/vma.h                        |   2 +-
>  tools/testing/vma/include/dup.h |  93 +++++++++++++++++++++++++-----------
>  5 files changed, 161 insertions(+), 72 deletions(-)
> 
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index d0b304e69bc3..52c832ad9e62 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -972,8 +972,8 @@ static inline void vma_init(struct vm_area_struct *vma, struct mm_struct *mm)
>  }
>  
>  /* Use when VMA is not part of the VMA tree and needs no locking */
> -static inline void vm_flags_init(struct vm_area_struct *vma,
> -				 vm_flags_t flags)
> +static __always_inline void vm_flags_init(struct vm_area_struct *vma,
> +		vm_flags_t flags)
>  {
>  	VM_WARN_ON_ONCE(!pgtable_supports_soft_dirty() && (flags & VM_SOFTDIRTY));
>  	vma_flags_clear_all(&vma->flags);
> @@ -1012,8 +1012,8 @@ static inline void vm_flags_clear(struct vm_area_struct *vma,
>   * Use only if VMA is not part of the VMA tree or has no other users and
>   * therefore needs no locking.
>   */
> -static inline void __vm_flags_mod(struct vm_area_struct *vma,
> -				  vm_flags_t set, vm_flags_t clear)
> +static __always_inline void __vm_flags_mod(struct vm_area_struct *vma,
> +		vm_flags_t set, vm_flags_t clear)
>  {
>  	vm_flags_init(vma, (vma->vm_flags | set) & ~clear);
>  }
> @@ -1079,7 +1079,11 @@ static __always_inline int vma_flags_count(const vma_flags_t *flags)
>  {
>  	const unsigned long *bitmap = flags->__vma_flags;
>  
> -	return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
> +	int i, count = 0;
> +
> +	for_each_vma_flag_word(i)
> +		count += hweight_long(bitmap[i]);
> +	return count;
>  }
>  
>  /*
> @@ -1107,7 +1111,10 @@ static __always_inline vma_flags_t vma_flags_and_mask(const vma_flags_t *flags,
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_and = to_and.__vma_flags;
>  
> -	bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		bitmap_dst[i] = bitmap[i] & bitmap_to_and[i];
>  	return dst;
>  }
>  
> @@ -1128,7 +1135,12 @@ static __always_inline bool vma_flags_test_any_mask(const vma_flags_t *flags,
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_test = to_test.__vma_flags;
>  
> -	return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
> +	unsigned long acc = 0;
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		acc |= bitmap[i] & bitmap_to_test[i];
> +	return acc;
>  }
>  
>  /*
> @@ -1146,7 +1158,12 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_test = to_test.__vma_flags;
>  
> -	return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
> +	unsigned long acc = 0;
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		acc |= bitmap_to_test[i] & ~bitmap[i];
> +	return !acc;
>  }
>  
>  /*
> @@ -1172,7 +1189,17 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
>  static __always_inline bool vma_flags_test_single_mask(const vma_flags_t *flags,
>  		vma_flags_t flagmask)
>  {
> -	VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
> +	unsigned long seen = 0;
> +	bool many = false;
> +	int i;
> +
> +	for_each_vma_flag_word(i) {
> +		const unsigned long w = flagmask.__vma_flags[i];
> +
> +		many |= (w & (w - 1)) || (w && seen);
> +		seen |= w;
> +	}
> +	VM_WARN_ON_ONCE(many);
>  
>  	return vma_flags_test_any_mask(flags, flagmask);
>  }
> @@ -1184,7 +1211,10 @@ static __always_inline void vma_flags_set_mask(vma_flags_t *flags,
>  	unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_set = to_set.__vma_flags;
>  
> -	bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		bitmap[i] |= bitmap_to_set[i];
>  }
>  
>  /*
> @@ -1201,6 +1231,7 @@ static __always_inline vma_flags_t __mk_vma_flags_from_masks(size_t count,
>  	vma_flags_t flags = EMPTY_VMA_FLAGS;
>  	size_t i;
>  
> +	unrolled_full
>  	for (i = 0; i < count; i++)
>  		vma_flags_set_mask(&flags, masks[i]);
>  	return flags;
> @@ -1226,7 +1257,10 @@ static __always_inline void vma_flags_clear_mask(vma_flags_t *flags,
>  	unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_clear = to_clear.__vma_flags;
>  
> -	bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS);
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		bitmap[i] &= ~bitmap_to_clear[i];
>  }
>  
>  /*
> @@ -1249,7 +1283,10 @@ static __always_inline vma_flags_t vma_flags_diff_pair(const vma_flags_t *flags,
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	unsigned long *bitmap_dst = dst.__vma_flags;
>  
> -	bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		bitmap_dst[i] = bitmap[i] ^ bitmap_other[i];
>  	return dst;
>  }
>  
> @@ -1423,7 +1460,7 @@ static __always_inline bool vma_test_atomic_flag(struct vm_area_struct *vma,
>   * Overwrite the VMA's flags with new ones, preserving atomic VMA flags in the
>   * process. The write is done once and once only.
>   */
> -static inline void vma_overwrite_flags(struct vm_area_struct *vma,
> +static __always_inline void vma_overwrite_flags(struct vm_area_struct *vma,
>  		vma_flags_t new_flags)
>  {
>  	vma_flags_t atomic;
> @@ -1562,7 +1599,7 @@ static inline bool vma_is_initial_stack(const struct vm_area_struct *vma)
>  		vma->vm_end >= vma->vm_mm->start_stack;
>  }
>  
> -static inline bool vma_flags_can_grow(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_can_grow(const vma_flags_t *flags)
>  {
>  	if (vma_flags_test_single_mask(flags, VMA_GROWSUP))
>  		return true;
> @@ -1572,12 +1609,12 @@ static inline bool vma_flags_can_grow(const vma_flags_t *flags)
>  	return false;
>  }
>  
> -static inline bool vma_can_grow(const struct vm_area_struct *vma)
> +static __always_inline bool vma_can_grow(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_can_grow(&vma->flags);
>  }
>  
> -static inline bool vma_is_temporary_stack(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_temporary_stack(const struct vm_area_struct *vma)
>  {
>  	if (!vma_can_grow(vma))
>  		return false;
> @@ -1605,12 +1642,12 @@ static inline bool vma_is_accessible(const struct vm_area_struct *vma)
>  	return vma->vm_flags & VM_ACCESS_FLAGS;
>  }
>  
> -static inline bool is_shared_maywrite(const vma_flags_t *flags)
> +static __always_inline bool is_shared_maywrite(const vma_flags_t *flags)
>  {
>  	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);
>  }
>  
> -static inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
>  {
>  	return is_shared_maywrite(&vma->flags);
>  }
> @@ -1622,7 +1659,7 @@ static inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
>   *
>   * Returns: true if the flags indicate a hugetlb mapping, false otherwise.
>   */
> -static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
>  {
>  	return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
>  	       vma_flags_test(flags, VMA_HUGETLB_BIT);
> @@ -1634,7 +1671,7 @@ static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
>   *
>   * Returns: true if @vma is a hugetlb mapping, false otherwise.
>   */
> -static inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_hugetlb(&vma->flags);
>  }
> @@ -1655,7 +1692,7 @@ static inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
>   *
>   * Returns: true if the flags indicate an mm-managed mapping.
>   */
> -static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
>  {
>  	return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT);
>  }
> @@ -1668,7 +1705,7 @@ static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
>   *
>   * Returns: true if the VMA is mm-managed.
>   */
> -static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_mm_managed(&vma->flags);
>  }
> @@ -1684,7 +1721,7 @@ static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
>   *
>   * Returns: true if the flags indicate a fixed mapping.
>   */
> -static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
>  {
>  	/*
>  	 * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some callers set
> @@ -1702,7 +1739,7 @@ static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
>   *
>   * Returns: true if the VMA maps a fixed mapping.
>   */
> -static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_fixed_mapping(&vma->flags);
>  }
> @@ -1727,7 +1764,7 @@ static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
>   *
>   * Returns: true if the flags imply an mm-backed mapping, otherwise false.
>   */
> -static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
>  {
>  	/* hugetlb is a fixed mapping, but core mm owns it entirely. */
>  	if (vma_flags_is_hugetlb(flags))
> @@ -1750,7 +1787,7 @@ static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
>   *
>   * Returns: true if the VMA is mm-backed, otherwise false.
>   */
> -static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_mm_backed(&vma->flags);
>  }
> @@ -1761,7 +1798,7 @@ static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
>   * @flags: The VMA flags to test.
>   * Returns: true if the flags permit merging, false otherwise.
>   */
> -static inline bool vma_flags_can_merge(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_can_merge(const vma_flags_t *flags)
>  {
>  	/*
>  	 * VMA merging assumes that a VMA's flags and fields completely describe
> @@ -1787,7 +1824,7 @@ static inline bool vma_flags_can_merge(const vma_flags_t *flags)
>   * @vma: The VMA to test.
>   * Returns: true if the flags permit merging, otherwise false.
>   */
> -static inline bool vma_can_merge(const struct vm_area_struct *vma)
> +static __always_inline bool vma_can_merge(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_can_merge(&vma->flags);
>  }
> @@ -2509,7 +2546,7 @@ void unpin_folios(struct folio **folios, unsigned long nfolios);
>   *
>   * Returns: true if the flags indicate a CoW mapping, otherwise false.
>   */
> -static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
>  {
>  	return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
>  		!vma_flags_test(flags, VMA_SHARED_BIT);
> @@ -2523,7 +2560,7 @@ static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
>   *
>   * Returns: true if the VMA is a CoW mapping, otherwise false.
>   */
> -static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_cow_mapping(&vma->flags);
>  }
> @@ -2537,7 +2574,7 @@ static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
>   * Returns: true if the VMA descriptor describes a CoW mapping, otherwise
>   * false.
>   */
> -static inline bool vma_desc_is_cow_mapping(struct vm_area_desc *desc)
> +static __always_inline bool vma_desc_is_cow_mapping(struct vm_area_desc *desc)
>  {
>  	return vma_flags_is_cow_mapping(&desc->vma_flags);
>  }
> @@ -2556,7 +2593,7 @@ static inline bool is_nommu_shared_mapping(vm_flags_t flags)
>  	return flags & (VM_MAYSHARE | VM_MAYOVERLAY);
>  }
>  
> -static inline bool is_nommu_shared_vma_flags(const vma_flags_t *flags)
> +static __always_inline bool is_nommu_shared_vma_flags(const vma_flags_t *flags)
>  {
>  	return vma_flags_test_any(flags, VMA_MAYSHARE_BIT, VMA_MAYOVERLAY_BIT);
>  }
> diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
> index 9f51a0ec6745..0d1fcd74396b 100644
> --- a/include/linux/mm_types.h
> +++ b/include/linux/mm_types.h
> @@ -20,6 +20,7 @@
>  #include <linux/seqlock.h>
>  #include <linux/percpu_counter.h>
>  #include <linux/types.h>
> +#include <linux/unroll.h>
>  #include <linux/futex_types.h>
>  #include <linux/rseq_types.h>
>  #include <linux/bitmap.h>
> @@ -904,6 +905,11 @@ struct mmap_action {
>   * accessed via vma_flags_xxx() helper functions.
>   */
>  #define NUM_VMA_FLAG_BITS BITS_PER_LONG
> +#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
> +/* Iterate over VMA flag system words, unrolled to permit constant-folding. */
> +#define for_each_vma_flag_word(i) \
> +	unrolled_full \
> +	for (i = 0; i < NUM_VMA_FLAG_WORDS; i++)
>  typedef struct {
>  	DECLARE_BITMAP(__vma_flags, NUM_VMA_FLAG_BITS);
>  } vma_flags_t;
> @@ -915,7 +921,12 @@ static __always_inline bool vma_flags_empty(const vma_flags_t *flags)
>  {
>  	const unsigned long *bitmap = flags->__vma_flags;
>  
> -	return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
> +	unsigned long acc = 0;
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		acc |= bitmap[i];
> +	return !acc;
>  }
>  
>  /*
> diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
> index 54850cdabf5e..6a78cc7daa4c 100644
> --- a/include/linux/userfaultfd_k.h
> +++ b/include/linux/userfaultfd_k.h
> @@ -184,29 +184,29 @@ static inline bool uffd_disable_huge_pmd_share(struct vm_area_struct *vma)
>   * and pollute the tracked working set, so each page must be populated by its
>   * own fault.
>   */
> -static inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
> +static __always_inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
>  {
>  	return vma_test_any_mask(vma,
>  		mk_vma_flags_from_masks(VMA_UFFD_WP, VMA_UFFD_RWP,
>  					VMA_UFFD_MINOR));
>  }
>  
> -static inline bool userfaultfd_missing(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_missing(struct vm_area_struct *vma)
>  {
>  	return vma_test_any_mask(vma, VMA_UFFD_MISSING);
>  }
>  
> -static inline bool userfaultfd_wp(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
>  {
>  	return vma_test_any_mask(vma, VMA_UFFD_WP);
>  }
>  
> -static inline bool userfaultfd_minor(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_minor(struct vm_area_struct *vma)
>  {
>  	return vma_test_any_mask(vma, VMA_UFFD_MINOR);
>  }
>  
> -static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma)
>  {
>  	/*
>  	 * Callers gate PAGE_NONE usage on this; PAGE_NONE is a BUILD_BUG()
> @@ -258,7 +258,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
>  	return userfaultfd_protected(vma) && pmd_uffd(pmd);
>  }
>  
> -static inline bool userfaultfd_armed(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
>  {
>  	return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
>  }
> @@ -353,22 +353,22 @@ static inline bool is_mergeable_vm_userfaultfd_ctx(struct vm_area_struct *vma,
>  	return true;
>  }
>  
> -static inline bool userfaultfd_missing(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_missing(struct vm_area_struct *vma)
>  {
>  	return false;
>  }
>  
> -static inline bool userfaultfd_wp(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
>  {
>  	return false;
>  }
>  
> -static inline bool userfaultfd_minor(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_minor(struct vm_area_struct *vma)
>  {
>  	return false;
>  }
>  
> -static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma)
>  {
>  	return false;
>  }
> @@ -414,7 +414,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
>  	return false;
>  }
>  
> -static inline bool userfaultfd_armed(struct vm_area_struct *vma)
> +static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
>  {
>  	return false;
>  }
> @@ -472,7 +472,7 @@ static inline void userfaultfd_unmap_abort(struct list_head *uf)
>  {
>  }
>  
> -static inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
> +static __always_inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
>  {
>  	return false;
>  }
> diff --git a/mm/vma.h b/mm/vma.h
> index 3fc3b47a954b..9287a0c58fa8 100644
> --- a/mm/vma.h
> +++ b/mm/vma.h
> @@ -648,7 +648,7 @@ static inline bool is_data_mapping(vm_flags_t flags)
>  	return (flags & (VM_WRITE | VM_SHARED | VM_STACK)) == VM_WRITE;
>  }
>  
> -static inline bool is_data_mapping_vma_flags(const vma_flags_t *vma_flags)
> +static __always_inline bool is_data_mapping_vma_flags(const vma_flags_t *vma_flags)
>  {
>  	return vma_flags_test(vma_flags, VMA_WRITE_BIT) &&
>  		!vma_flags_test_any(vma_flags, VMA_SHARED_BIT, VMA_STACK_BIT);
> diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
> index 6d850a79f03a..97874d68dbca 100644
> --- a/tools/testing/vma/include/dup.h
> +++ b/tools/testing/vma/include/dup.h
> @@ -435,6 +435,12 @@ struct vma_iterator {
>  #define DECLARE_BITMAP(name, bits) \
>  	unsigned long name[BITS_TO_LONGS(bits)]
>  
> +#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
> +/* Iterate over VMA flag system words, unrolled to permit constant-folding. */
> +#define for_each_vma_flag_word(i) \
> +	unrolled_full \
> +	for (i = 0; i < NUM_VMA_FLAG_WORDS; i++)
> +
>  #define EMPTY_VMA_FLAGS ((vma_flags_t){ })
>  
>  #define MAPCOUNT_ELF_CORE_MARGIN	(5)
> @@ -444,7 +450,12 @@ static __always_inline bool vma_flags_empty(const vma_flags_t *flags)
>  {
>  	const unsigned long *bitmap = flags->__vma_flags;
>  
> -	return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
> +	unsigned long acc = 0;
> +	int i;
> +
> +	for_each_vma_flag_word(i)
> +		acc |= bitmap[i];
> +	return !acc;
>  }
>  
>  /* What action should be taken after an .mmap_prepare call is complete? */
> @@ -880,8 +891,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
>  }
>  
>  /* Use when VMA is not part of the VMA tree and needs no locking */
> -static inline void vm_flags_init(struct vm_area_struct *vma,
> -				 vm_flags_t flags)
> +static __always_inline void vm_flags_init(struct vm_area_struct *vma,
> +		vm_flags_t flags)
>  {
>  	vma_flags_clear_all(&vma->flags);
>  	vma_flags_overwrite_word(&vma->flags, flags);
> @@ -935,7 +946,11 @@ static __always_inline int vma_flags_count(const vma_flags_t *flags)
>  {
>  	const unsigned long *bitmap = flags->__vma_flags;
>  
> -	return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
> +	int i, count = 0;
> +
> +	for_each_vma_flag_word(i)
> +		count += hweight_long(bitmap[i]);
> +	return count;
>  }
>  
>  static __always_inline bool vma_flags_test(const vma_flags_t *flags,
> @@ -953,8 +968,10 @@ static __always_inline vma_flags_t vma_flags_and_mask(const vma_flags_t *flags,
>  	unsigned long *bitmap_dst = dst.__vma_flags;
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_and = to_and.__vma_flags;
> +	int i;
>  
> -	bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
> +	for_each_vma_flag_word(i)
> +		bitmap_dst[i] = bitmap[i] & bitmap_to_and[i];
>  	return dst;
>  }
>  
> @@ -966,8 +983,12 @@ static __always_inline bool vma_flags_test_any_mask(const vma_flags_t *flags,
>  {
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_test = to_test.__vma_flags;
> +	unsigned long acc = 0;
> +	int i;
>  
> -	return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
> +	for_each_vma_flag_word(i)
> +		acc |= bitmap[i] & bitmap_to_test[i];
> +	return acc;
>  }
>  
>  #define vma_flags_test_any(flags, ...) \
> @@ -978,8 +999,12 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
>  {
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_test = to_test.__vma_flags;
> +	unsigned long acc = 0;
> +	int i;
>  
> -	return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
> +	for_each_vma_flag_word(i)
> +		acc |= bitmap_to_test[i] & ~bitmap[i];
> +	return !acc;
>  }
>  
>  #define vma_flags_test_all(flags, ...) \
> @@ -988,7 +1013,17 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
>  static __always_inline bool vma_flags_test_single_mask(const vma_flags_t *flags,
>  						vma_flags_t flagmask)
>  {
> -	VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
> +	unsigned long seen = 0;
> +	bool many = false;
> +	int i;
> +
> +	for_each_vma_flag_word(i) {
> +		const unsigned long w = flagmask.__vma_flags[i];
> +
> +		many |= (w & (w - 1)) || (w && seen);
> +		seen |= w;
> +	}
> +	VM_WARN_ON_ONCE(many);
>  
>  	return vma_flags_test_any_mask(flags, flagmask);
>  }
> @@ -997,8 +1032,10 @@ static __always_inline void vma_flags_set_mask(vma_flags_t *flags, vma_flags_t t
>  {
>  	unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_set = to_set.__vma_flags;
> +	int i;
>  
> -	bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
> +	for_each_vma_flag_word(i)
> +		bitmap[i] |= bitmap_to_set[i];
>  }
>  
>  #define vma_flags_set(flags, ...) \
> @@ -1008,8 +1045,10 @@ static __always_inline void vma_flags_clear_mask(vma_flags_t *flags, vma_flags_t
>  {
>  	unsigned long *bitmap = flags->__vma_flags;
>  	const unsigned long *bitmap_to_clear = to_clear.__vma_flags;
> +	int i;
>  
> -	bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS);
> +	for_each_vma_flag_word(i)
> +		bitmap[i] &= ~bitmap_to_clear[i];
>  }
>  
>  #define vma_flags_clear(flags, ...) \
> @@ -1022,8 +1061,10 @@ static __always_inline vma_flags_t vma_flags_diff_pair(const vma_flags_t *flags,
>  	const unsigned long *bitmap_other = flags_other->__vma_flags;
>  	const unsigned long *bitmap = flags->__vma_flags;
>  	unsigned long *bitmap_dst = dst.__vma_flags;
> +	int i;
>  
> -	bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
> +	for_each_vma_flag_word(i)
> +		bitmap_dst[i] = bitmap[i] ^ bitmap_other[i];
>  	return dst;
>  }
>  
> @@ -1097,8 +1138,8 @@ static __always_inline void vma_clear_flags_mask(struct vm_area_struct *vma,
>   * Overwrite the VMA's flags with new ones, preserving atomic VMA flags in the
>   * process. The write is done once and once only.
>   */
> -static inline void vma_overwrite_flags(struct vm_area_struct *vma,
> -				       vma_flags_t new_flags)
> +static __always_inline void vma_overwrite_flags(struct vm_area_struct *vma,
> +		vma_flags_t new_flags)
>  {
>  	vma_flags_t atomic;
>  
> @@ -1165,23 +1206,23 @@ static __always_inline void vma_desc_clear_flags_mask(struct vm_area_desc *desc,
>  #define vma_desc_clear_flags(desc, ...) \
>  	vma_desc_clear_flags_mask(desc, mk_vma_flags(__VA_ARGS__))
>  
> -static inline bool is_shared_maywrite(const vma_flags_t *flags)
> +static __always_inline bool is_shared_maywrite(const vma_flags_t *flags)
>  {
>  	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);
>  }
>  
> -static inline bool vma_is_shared_maywrite(struct vm_area_struct *vma)
> +static __always_inline bool vma_is_shared_maywrite(struct vm_area_struct *vma)
>  {
>  	return is_shared_maywrite(&vma->flags);
>  }
>  
> -static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
>  {
>  	return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
>  		!vma_flags_test(flags, VMA_SHARED_BIT);
>  }
>  
> -static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_cow_mapping(&vma->flags);
>  }
> @@ -1674,17 +1715,17 @@ static inline bool file_is_dev_zero(const struct file *file)
>  	return file && file->f_op == &zero_fops;
>  }
>  
> -static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
>  {
>  	return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT);
>  }
>  
> -static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_mm_managed(&vma->flags);
>  }
>  
> -static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
>  {
>  	/*
>  	 * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some callers set
> @@ -1693,18 +1734,18 @@ static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
>  	return vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_DONTEXPAND_BIT);
>  }
>  
> -static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_fixed_mapping(&vma->flags);
>  }
>  
> -static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
>  {
>  	return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
>  	       vma_flags_test(flags, VMA_HUGETLB_BIT);
>  }
>  
> -static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
>  {
>  	/* hugetlb is a fixed mapping, but core mm owns it entirely. */
>  	if (vma_flags_is_hugetlb(flags))
> @@ -1719,12 +1760,12 @@ static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
>  	return vma_flags_is_mm_managed(flags) && !vma_flags_is_fixed_mapping(flags);
>  }
>  
> -static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
> +static __always_inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_is_mm_backed(&vma->flags);
>  }
>  
> -static inline bool vma_flags_can_merge(const vma_flags_t *flags)
> +static __always_inline bool vma_flags_can_merge(const vma_flags_t *flags)
>  {
>  	/*
>  	 * VMA merging assumes that a VMA's flags and fields completely describe
> @@ -1745,7 +1786,7 @@ static inline bool vma_flags_can_merge(const vma_flags_t *flags)
>  	return !vma_flags_is_hugetlb(flags);
>  }
>  
> -static inline bool vma_can_merge(const struct vm_area_struct *vma)
> +static __always_inline bool vma_can_merge(const struct vm_area_struct *vma)
>  {
>  	return vma_flags_can_merge(&vma->flags);
>  }
> 
> -- 
> 2.56.1
> 
