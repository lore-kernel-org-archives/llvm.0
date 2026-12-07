Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674443;
	b=jKZDrM9Mt9TSD/VACJy5roTLIy1NVuBjkmZDOVbFammXXs4CAUpHDgiEnv60wGrGvYeF
	 UaAzWJaeUW3oMeSpfxikLgnmQuW/++exRLPIgVUwZyufDAMmZotiIcaDJza8k9JOqA0dW
	 vOpCqh7lxlQbiOyAKVSUomip0kRdQAwIMDFgwYQnVlpkJCBNn3/q0UKk+4r1frCk47KRc
	 QAW38IbyyGU+GiUT9WpKvFvBGQ+Og8R6N+jsABMVatqq/ef8dYOtd6v1yeXBfGXsJNzag
	 fKBc41jjrYbP+4ajuUsgMS61ee0/06JVrWns2AnyG8fAYhxsJ6hcjTzDIvHjCMtRzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674443;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ru8b/6SnsdrEYTzXAy2F2gnVU1ds2JTduDjpTSvpr+E=;
	b=LZVm+4RLm6b7FhwESzO8EfB7Trc2y+hZ3f1iPY6RvyA/bedSZKD86UnV3qCB7zyFAsuB
	 NupB8tUhY+Pjt+oqJwTwReFZVp8iMdlis6wTwT3v4w3q++Bu4Qhnf5AipML2SlaHK4yzN
	 Xy/DQaRAuz1ASZkjgVex4Fc45lYXbBHyAoAQvxaFeNeR6a+/SYnMRJ2w53rHvv/fxoqwJ
	 QVBYiSc1/S7Qyj9ua0IyUyOEnUgKo9MEvcs8cJla2VNMbTi67QjrOpy6B7r+ZZPcClCSx
	 +urZ7XJ42EMzeFUbHfU98G7BCSSHwosafw1qwhOMc4g01USfn3u81ZVOSN33KQ6tkng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqejittI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435C9606A31C
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 20:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqejittI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018671F00936;
	Mon,  7 Dec 2026 20:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674442;
	bh=ru8b/6SnsdrEYTzXAy2F2gnVU1ds2JTduDjpTSvpr+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eqejittIMJmGzMzGAC4kGVKg4vQFG+OOM0nSHS6pGL+rNhFdYCTgtFKdRJCttbQtM
	 l5JyQ9ycIZKOGYHnIW+y2T3kIjeVoei0EP2TSCOQGSkVY2v5WOtPilHqEUfkjCaxd+
	 Vd5cT9pjGetTnFheSmrHeiWqloLv4eOyAg4INrFebhVcdA0htNDkjMfvV7pFCCBImC
	 zbKgtdnajIi7ccBjFLN9WclUsXGXvuB7XM8CaIN81LgdoT62DjI90Xpi8kB1nz5kXq
	 EOp78Mo45E8gA0ExsP5c53zMJY+DDLtg/XOZoSwOF5bdUGfBCATf9bVtG6ns8OPlxf
	 QR2XCctxji3nA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 07 Dec 2026 20:13:34 +0000
Subject: [PATCH 2/2] mm/vma: ensure constant-folding of VMA flag operations
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
 llvm@lists.linux.dev, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=29857; i=ljs@kernel.org;
 h=from:subject:message-id; bh=QdpJQeqv4EXZNV2EOqHUag7QtJ4xlZGfUoWGInUKYGg=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFhevC9LYs3cj0YR7HKQ8xxYz3Vhf9ZU7t02u8OvHHt
 cMZnHN+d5SyMIhxMciKKbI8/yK+P0gkbF7nBX83mDmsTCBDGLg4BWAiN1UY/op8m+XJpuvd6l+u
 cd78+xKm3be39vxJF/tkeTzIK4HbrICRocdqptS8wtcXPVY91v1nvffr91jrCN4csdrNVbFbqjc
 sZQEA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

The intent of the new vma_flags_t API is to try to perform constant-folding
where vm_flags_t also would have done so.

That is, if the aggregate result of VMA flags API operations ultimately
result in a compile-time available constant value, the compiler should
generate code against that constant with no runtime impact.

However it turns out that GCC has issues with doing this in many cases,
and clang in some.

So introduce a helper to perform unroll-hinted iteration of VMA flag system
words, for_each_vma_flag_word(), and utilise this in every helper that
compilation tests have demonstrated issues with.

Additionally, ensure inlining on helpers which are sensitive to this with
__always_inline.

Extensive testing was done, ensuring both correctness and constant-folding
behaviour:

            | Folds, 1 word | Folds, 2 words | Full build  |      | Boot +
            | -O2  -Os  DBG | -O2  -Os  DBG  | def  allmod | Size | tests
============+===============+================+=============+======+========
x86-64      |  Y    Y    Y  |  Y    Y    Y   |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y    Y    Y   |  Y     d    |  Y   |    -
riscv64     |  Y    Y    Y  |  b    b    b   |  e     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  Y    Y    Y   |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  c    c    c   |  -     -    |  -   |    -
loongarch64 |  a    Y    a  |  b    b    b   |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y    -    -   |  Y     -    |  -   |    -

Y = folds / builds clean / tests pass with every compiler tested
    (GCC >= 11 and clang 23)
- = not tested
a = folds, but GCC 15.3 keeps one dead stack store when returning
    __VMA_UFFD_FLAGS from a function. Other compilers fold cleanly.
b = folds when inlined into the user, but GCC adds a stack frame and
    canary to any function returning a 2 word struct by value, and
    vma_flags_clear_all()/vma_overwrite_flags() become memset()
c = folds, but GCC 13.5 leaves an unused stack frame in functions
    returning a mk_vma_flags_from_masks() result; other compilers fold
    cleanly
d = build error in myri10ge only (GCC 16.2, the only compiler tried),
    the same build error occurs without this patch
e = builds clean, but the only config built was nommu_virt_defconfig

bloat-o-meter on vmlinux, this patch against the previous one in the
series:

  x86-64 defconfig, GCC 16.2           +72 bytes
  x86-64 defconfig, GCC 11.5            -3 bytes
  x86-64 defconfig, clang 23            -4 bytes
  arm64 defconfig, GCC 16.2            +37 bytes
  arm64 defconfig, clang 23             +7 bytes
  x86-64 debug, GCC 16.2               +66 bytes
  x86-64 debug, GCC 16.2, two words -25011 bytes

Going from one word to two costs 36,874 bytes without this patch and 11,863
bytes with it (x86-64 debug, GCC 16.2).

Also update the userland VMA tests to reflect the change.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 include/linux/mm.h              | 101 +++++++++++++++++++++++++++-------------
 include/linux/mm_types.h        |  13 +++++-
 include/linux/userfaultfd_k.h   |  24 +++++-----
 mm/vma.h                        |   2 +-
 tools/testing/vma/include/dup.h |  93 +++++++++++++++++++++++++-----------
 5 files changed, 161 insertions(+), 72 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index d0b304e69bc3..52c832ad9e62 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -972,8 +972,8 @@ static inline void vma_init(struct vm_area_struct *vma, struct mm_struct *mm)
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
-static inline void vm_flags_init(struct vm_area_struct *vma,
-				 vm_flags_t flags)
+static __always_inline void vm_flags_init(struct vm_area_struct *vma,
+		vm_flags_t flags)
 {
 	VM_WARN_ON_ONCE(!pgtable_supports_soft_dirty() && (flags & VM_SOFTDIRTY));
 	vma_flags_clear_all(&vma->flags);
@@ -1012,8 +1012,8 @@ static inline void vm_flags_clear(struct vm_area_struct *vma,
  * Use only if VMA is not part of the VMA tree or has no other users and
  * therefore needs no locking.
  */
-static inline void __vm_flags_mod(struct vm_area_struct *vma,
-				  vm_flags_t set, vm_flags_t clear)
+static __always_inline void __vm_flags_mod(struct vm_area_struct *vma,
+		vm_flags_t set, vm_flags_t clear)
 {
 	vm_flags_init(vma, (vma->vm_flags | set) & ~clear);
 }
@@ -1079,7 +1079,11 @@ static __always_inline int vma_flags_count(const vma_flags_t *flags)
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
+	int i, count = 0;
+
+	for_each_vma_flag_word(i)
+		count += hweight_long(bitmap[i]);
+	return count;
 }
 
 /*
@@ -1107,7 +1111,10 @@ static __always_inline vma_flags_t vma_flags_and_mask(const vma_flags_t *flags,
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_and = to_and.__vma_flags;
 
-	bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] & bitmap_to_and[i];
 	return dst;
 }
 
@@ -1128,7 +1135,12 @@ static __always_inline bool vma_flags_test_any_mask(const vma_flags_t *flags,
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
 
-	return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i] & bitmap_to_test[i];
+	return acc;
 }
 
 /*
@@ -1146,7 +1158,12 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
 
-	return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap_to_test[i] & ~bitmap[i];
+	return !acc;
 }
 
 /*
@@ -1172,7 +1189,17 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
 static __always_inline bool vma_flags_test_single_mask(const vma_flags_t *flags,
 		vma_flags_t flagmask)
 {
-	VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
+	unsigned long seen = 0;
+	bool many = false;
+	int i;
+
+	for_each_vma_flag_word(i) {
+		const unsigned long w = flagmask.__vma_flags[i];
+
+		many |= (w & (w - 1)) || (w && seen);
+		seen |= w;
+	}
+	VM_WARN_ON_ONCE(many);
 
 	return vma_flags_test_any_mask(flags, flagmask);
 }
@@ -1184,7 +1211,10 @@ static __always_inline void vma_flags_set_mask(vma_flags_t *flags,
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_set = to_set.__vma_flags;
 
-	bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap[i] |= bitmap_to_set[i];
 }
 
 /*
@@ -1201,6 +1231,7 @@ static __always_inline vma_flags_t __mk_vma_flags_from_masks(size_t count,
 	vma_flags_t flags = EMPTY_VMA_FLAGS;
 	size_t i;
 
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_mask(&flags, masks[i]);
 	return flags;
@@ -1226,7 +1257,10 @@ static __always_inline void vma_flags_clear_mask(vma_flags_t *flags,
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_clear = to_clear.__vma_flags;
 
-	bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap[i] &= ~bitmap_to_clear[i];
 }
 
 /*
@@ -1249,7 +1283,10 @@ static __always_inline vma_flags_t vma_flags_diff_pair(const vma_flags_t *flags,
 	const unsigned long *bitmap = flags->__vma_flags;
 	unsigned long *bitmap_dst = dst.__vma_flags;
 
-	bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] ^ bitmap_other[i];
 	return dst;
 }
 
@@ -1423,7 +1460,7 @@ static __always_inline bool vma_test_atomic_flag(struct vm_area_struct *vma,
  * Overwrite the VMA's flags with new ones, preserving atomic VMA flags in the
  * process. The write is done once and once only.
  */
-static inline void vma_overwrite_flags(struct vm_area_struct *vma,
+static __always_inline void vma_overwrite_flags(struct vm_area_struct *vma,
 		vma_flags_t new_flags)
 {
 	vma_flags_t atomic;
@@ -1562,7 +1599,7 @@ static inline bool vma_is_initial_stack(const struct vm_area_struct *vma)
 		vma->vm_end >= vma->vm_mm->start_stack;
 }
 
-static inline bool vma_flags_can_grow(const vma_flags_t *flags)
+static __always_inline bool vma_flags_can_grow(const vma_flags_t *flags)
 {
 	if (vma_flags_test_single_mask(flags, VMA_GROWSUP))
 		return true;
@@ -1572,12 +1609,12 @@ static inline bool vma_flags_can_grow(const vma_flags_t *flags)
 	return false;
 }
 
-static inline bool vma_can_grow(const struct vm_area_struct *vma)
+static __always_inline bool vma_can_grow(const struct vm_area_struct *vma)
 {
 	return vma_flags_can_grow(&vma->flags);
 }
 
-static inline bool vma_is_temporary_stack(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_temporary_stack(const struct vm_area_struct *vma)
 {
 	if (!vma_can_grow(vma))
 		return false;
@@ -1605,12 +1642,12 @@ static inline bool vma_is_accessible(const struct vm_area_struct *vma)
 	return vma->vm_flags & VM_ACCESS_FLAGS;
 }
 
-static inline bool is_shared_maywrite(const vma_flags_t *flags)
+static __always_inline bool is_shared_maywrite(const vma_flags_t *flags)
 {
 	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);
 }
 
-static inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
 {
 	return is_shared_maywrite(&vma->flags);
 }
@@ -1622,7 +1659,7 @@ static inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
  *
  * Returns: true if the flags indicate a hugetlb mapping, false otherwise.
  */
-static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
 {
 	return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
 	       vma_flags_test(flags, VMA_HUGETLB_BIT);
@@ -1634,7 +1671,7 @@ static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
  *
  * Returns: true if @vma is a hugetlb mapping, false otherwise.
  */
-static inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_hugetlb(&vma->flags);
 }
@@ -1655,7 +1692,7 @@ static inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
  *
  * Returns: true if the flags indicate an mm-managed mapping.
  */
-static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
 {
 	return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT);
 }
@@ -1668,7 +1705,7 @@ static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
  *
  * Returns: true if the VMA is mm-managed.
  */
-static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_managed(&vma->flags);
 }
@@ -1684,7 +1721,7 @@ static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
  *
  * Returns: true if the flags indicate a fixed mapping.
  */
-static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
 {
 	/*
 	 * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some callers set
@@ -1702,7 +1739,7 @@ static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
  *
  * Returns: true if the VMA maps a fixed mapping.
  */
-static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_fixed_mapping(&vma->flags);
 }
@@ -1727,7 +1764,7 @@ static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
  *
  * Returns: true if the flags imply an mm-backed mapping, otherwise false.
  */
-static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
 {
 	/* hugetlb is a fixed mapping, but core mm owns it entirely. */
 	if (vma_flags_is_hugetlb(flags))
@@ -1750,7 +1787,7 @@ static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
  *
  * Returns: true if the VMA is mm-backed, otherwise false.
  */
-static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_backed(&vma->flags);
 }
@@ -1761,7 +1798,7 @@ static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
  * @flags: The VMA flags to test.
  * Returns: true if the flags permit merging, false otherwise.
  */
-static inline bool vma_flags_can_merge(const vma_flags_t *flags)
+static __always_inline bool vma_flags_can_merge(const vma_flags_t *flags)
 {
 	/*
 	 * VMA merging assumes that a VMA's flags and fields completely describe
@@ -1787,7 +1824,7 @@ static inline bool vma_flags_can_merge(const vma_flags_t *flags)
  * @vma: The VMA to test.
  * Returns: true if the flags permit merging, otherwise false.
  */
-static inline bool vma_can_merge(const struct vm_area_struct *vma)
+static __always_inline bool vma_can_merge(const struct vm_area_struct *vma)
 {
 	return vma_flags_can_merge(&vma->flags);
 }
@@ -2509,7 +2546,7 @@ void unpin_folios(struct folio **folios, unsigned long nfolios);
  *
  * Returns: true if the flags indicate a CoW mapping, otherwise false.
  */
-static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
 {
 	return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
 		!vma_flags_test(flags, VMA_SHARED_BIT);
@@ -2523,7 +2560,7 @@ static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
  *
  * Returns: true if the VMA is a CoW mapping, otherwise false.
  */
-static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_cow_mapping(&vma->flags);
 }
@@ -2537,7 +2574,7 @@ static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
  * Returns: true if the VMA descriptor describes a CoW mapping, otherwise
  * false.
  */
-static inline bool vma_desc_is_cow_mapping(struct vm_area_desc *desc)
+static __always_inline bool vma_desc_is_cow_mapping(struct vm_area_desc *desc)
 {
 	return vma_flags_is_cow_mapping(&desc->vma_flags);
 }
@@ -2556,7 +2593,7 @@ static inline bool is_nommu_shared_mapping(vm_flags_t flags)
 	return flags & (VM_MAYSHARE | VM_MAYOVERLAY);
 }
 
-static inline bool is_nommu_shared_vma_flags(const vma_flags_t *flags)
+static __always_inline bool is_nommu_shared_vma_flags(const vma_flags_t *flags)
 {
 	return vma_flags_test_any(flags, VMA_MAYSHARE_BIT, VMA_MAYOVERLAY_BIT);
 }
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 9f51a0ec6745..0d1fcd74396b 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -20,6 +20,7 @@
 #include <linux/seqlock.h>
 #include <linux/percpu_counter.h>
 #include <linux/types.h>
+#include <linux/unroll.h>
 #include <linux/futex_types.h>
 #include <linux/rseq_types.h>
 #include <linux/bitmap.h>
@@ -904,6 +905,11 @@ struct mmap_action {
  * accessed via vma_flags_xxx() helper functions.
  */
 #define NUM_VMA_FLAG_BITS BITS_PER_LONG
+#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
+/* Iterate over VMA flag system words, unrolled to permit constant-folding. */
+#define for_each_vma_flag_word(i) \
+	unrolled_full \
+	for (i = 0; i < NUM_VMA_FLAG_WORDS; i++)
 typedef struct {
 	DECLARE_BITMAP(__vma_flags, NUM_VMA_FLAG_BITS);
 } vma_flags_t;
@@ -915,7 +921,12 @@ static __always_inline bool vma_flags_empty(const vma_flags_t *flags)
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i];
+	return !acc;
 }
 
 /*
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 54850cdabf5e..6a78cc7daa4c 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -184,29 +184,29 @@ static inline bool uffd_disable_huge_pmd_share(struct vm_area_struct *vma)
  * and pollute the tracked working set, so each page must be populated by its
  * own fault.
  */
-static inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
+static __always_inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma,
 		mk_vma_flags_from_masks(VMA_UFFD_WP, VMA_UFFD_RWP,
 					VMA_UFFD_MINOR));
 }
 
-static inline bool userfaultfd_missing(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_missing(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma, VMA_UFFD_MISSING);
 }
 
-static inline bool userfaultfd_wp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma, VMA_UFFD_WP);
 }
 
-static inline bool userfaultfd_minor(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_minor(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma, VMA_UFFD_MINOR);
 }
 
-static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma)
 {
 	/*
 	 * Callers gate PAGE_NONE usage on this; PAGE_NONE is a BUILD_BUG()
@@ -258,7 +258,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
 	return userfaultfd_protected(vma) && pmd_uffd(pmd);
 }
 
-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
 }
@@ -353,22 +353,22 @@ static inline bool is_mergeable_vm_userfaultfd_ctx(struct vm_area_struct *vma,
 	return true;
 }
 
-static inline bool userfaultfd_missing(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_missing(struct vm_area_struct *vma)
 {
 	return false;
 }
 
-static inline bool userfaultfd_wp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
 {
 	return false;
 }
 
-static inline bool userfaultfd_minor(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_minor(struct vm_area_struct *vma)
 {
 	return false;
 }
 
-static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma)
 {
 	return false;
 }
@@ -414,7 +414,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
 	return false;
 }
 
-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
 {
 	return false;
 }
@@ -472,7 +472,7 @@ static inline void userfaultfd_unmap_abort(struct list_head *uf)
 {
 }
 
-static inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
+static __always_inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
 {
 	return false;
 }
diff --git a/mm/vma.h b/mm/vma.h
index 3fc3b47a954b..9287a0c58fa8 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -648,7 +648,7 @@ static inline bool is_data_mapping(vm_flags_t flags)
 	return (flags & (VM_WRITE | VM_SHARED | VM_STACK)) == VM_WRITE;
 }
 
-static inline bool is_data_mapping_vma_flags(const vma_flags_t *vma_flags)
+static __always_inline bool is_data_mapping_vma_flags(const vma_flags_t *vma_flags)
 {
 	return vma_flags_test(vma_flags, VMA_WRITE_BIT) &&
 		!vma_flags_test_any(vma_flags, VMA_SHARED_BIT, VMA_STACK_BIT);
diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index 6d850a79f03a..97874d68dbca 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -435,6 +435,12 @@ struct vma_iterator {
 #define DECLARE_BITMAP(name, bits) \
 	unsigned long name[BITS_TO_LONGS(bits)]
 
+#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
+/* Iterate over VMA flag system words, unrolled to permit constant-folding. */
+#define for_each_vma_flag_word(i) \
+	unrolled_full \
+	for (i = 0; i < NUM_VMA_FLAG_WORDS; i++)
+
 #define EMPTY_VMA_FLAGS ((vma_flags_t){ })
 
 #define MAPCOUNT_ELF_CORE_MARGIN	(5)
@@ -444,7 +450,12 @@ static __always_inline bool vma_flags_empty(const vma_flags_t *flags)
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i];
+	return !acc;
 }
 
 /* What action should be taken after an .mmap_prepare call is complete? */
@@ -880,8 +891,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
-static inline void vm_flags_init(struct vm_area_struct *vma,
-				 vm_flags_t flags)
+static __always_inline void vm_flags_init(struct vm_area_struct *vma,
+		vm_flags_t flags)
 {
 	vma_flags_clear_all(&vma->flags);
 	vma_flags_overwrite_word(&vma->flags, flags);
@@ -935,7 +946,11 @@ static __always_inline int vma_flags_count(const vma_flags_t *flags)
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
+	int i, count = 0;
+
+	for_each_vma_flag_word(i)
+		count += hweight_long(bitmap[i]);
+	return count;
 }
 
 static __always_inline bool vma_flags_test(const vma_flags_t *flags,
@@ -953,8 +968,10 @@ static __always_inline vma_flags_t vma_flags_and_mask(const vma_flags_t *flags,
 	unsigned long *bitmap_dst = dst.__vma_flags;
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_and = to_and.__vma_flags;
+	int i;
 
-	bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] & bitmap_to_and[i];
 	return dst;
 }
 
@@ -966,8 +983,12 @@ static __always_inline bool vma_flags_test_any_mask(const vma_flags_t *flags,
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
+	unsigned long acc = 0;
+	int i;
 
-	return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i] & bitmap_to_test[i];
+	return acc;
 }
 
 #define vma_flags_test_any(flags, ...) \
@@ -978,8 +999,12 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
+	unsigned long acc = 0;
+	int i;
 
-	return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		acc |= bitmap_to_test[i] & ~bitmap[i];
+	return !acc;
 }
 
 #define vma_flags_test_all(flags, ...) \
@@ -988,7 +1013,17 @@ static __always_inline bool vma_flags_test_all_mask(const vma_flags_t *flags,
 static __always_inline bool vma_flags_test_single_mask(const vma_flags_t *flags,
 						vma_flags_t flagmask)
 {
-	VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
+	unsigned long seen = 0;
+	bool many = false;
+	int i;
+
+	for_each_vma_flag_word(i) {
+		const unsigned long w = flagmask.__vma_flags[i];
+
+		many |= (w & (w - 1)) || (w && seen);
+		seen |= w;
+	}
+	VM_WARN_ON_ONCE(many);
 
 	return vma_flags_test_any_mask(flags, flagmask);
 }
@@ -997,8 +1032,10 @@ static __always_inline void vma_flags_set_mask(vma_flags_t *flags, vma_flags_t t
 {
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_set = to_set.__vma_flags;
+	int i;
 
-	bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap[i] |= bitmap_to_set[i];
 }
 
 #define vma_flags_set(flags, ...) \
@@ -1008,8 +1045,10 @@ static __always_inline void vma_flags_clear_mask(vma_flags_t *flags, vma_flags_t
 {
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_clear = to_clear.__vma_flags;
+	int i;
 
-	bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap[i] &= ~bitmap_to_clear[i];
 }
 
 #define vma_flags_clear(flags, ...) \
@@ -1022,8 +1061,10 @@ static __always_inline vma_flags_t vma_flags_diff_pair(const vma_flags_t *flags,
 	const unsigned long *bitmap_other = flags_other->__vma_flags;
 	const unsigned long *bitmap = flags->__vma_flags;
 	unsigned long *bitmap_dst = dst.__vma_flags;
+	int i;
 
-	bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] ^ bitmap_other[i];
 	return dst;
 }
 
@@ -1097,8 +1138,8 @@ static __always_inline void vma_clear_flags_mask(struct vm_area_struct *vma,
  * Overwrite the VMA's flags with new ones, preserving atomic VMA flags in the
  * process. The write is done once and once only.
  */
-static inline void vma_overwrite_flags(struct vm_area_struct *vma,
-				       vma_flags_t new_flags)
+static __always_inline void vma_overwrite_flags(struct vm_area_struct *vma,
+		vma_flags_t new_flags)
 {
 	vma_flags_t atomic;
 
@@ -1165,23 +1206,23 @@ static __always_inline void vma_desc_clear_flags_mask(struct vm_area_desc *desc,
 #define vma_desc_clear_flags(desc, ...) \
 	vma_desc_clear_flags_mask(desc, mk_vma_flags(__VA_ARGS__))
 
-static inline bool is_shared_maywrite(const vma_flags_t *flags)
+static __always_inline bool is_shared_maywrite(const vma_flags_t *flags)
 {
 	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);
 }
 
-static inline bool vma_is_shared_maywrite(struct vm_area_struct *vma)
+static __always_inline bool vma_is_shared_maywrite(struct vm_area_struct *vma)
 {
 	return is_shared_maywrite(&vma->flags);
 }
 
-static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
 {
 	return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
 		!vma_flags_test(flags, VMA_SHARED_BIT);
 }
 
-static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_cow_mapping(&vma->flags);
 }
@@ -1674,17 +1715,17 @@ static inline bool file_is_dev_zero(const struct file *file)
 	return file && file->f_op == &zero_fops;
 }
 
-static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
 {
 	return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT);
 }
 
-static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_managed(&vma->flags);
 }
 
-static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
 {
 	/*
 	 * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some callers set
@@ -1693,18 +1734,18 @@ static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
 	return vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_DONTEXPAND_BIT);
 }
 
-static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_fixed_mapping(&vma->flags);
 }
 
-static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
 {
 	return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
 	       vma_flags_test(flags, VMA_HUGETLB_BIT);
 }
 
-static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
 {
 	/* hugetlb is a fixed mapping, but core mm owns it entirely. */
 	if (vma_flags_is_hugetlb(flags))
@@ -1719,12 +1760,12 @@ static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
 	return vma_flags_is_mm_managed(flags) && !vma_flags_is_fixed_mapping(flags);
 }
 
-static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_backed(&vma->flags);
 }
 
-static inline bool vma_flags_can_merge(const vma_flags_t *flags)
+static __always_inline bool vma_flags_can_merge(const vma_flags_t *flags)
 {
 	/*
 	 * VMA merging assumes that a VMA's flags and fields completely describe
@@ -1745,7 +1786,7 @@ static inline bool vma_flags_can_merge(const vma_flags_t *flags)
 	return !vma_flags_is_hugetlb(flags);
 }
 
-static inline bool vma_can_merge(const struct vm_area_struct *vma)
+static __always_inline bool vma_can_merge(const struct vm_area_struct *vma)
 {
 	return vma_flags_can_merge(&vma->flags);
 }

-- 
2.56.1

