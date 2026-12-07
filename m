Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674438;
	b=mrolepaIWkY1EHmRL+A17lKE11d5ghtMbsaG1akbMVRdzCaIHC+LfjUJPjjuX8oflF0a
	 ZpG7raKanoqYtymCluekL9TyDpqcoRYzBSjoFCXfsNmsaO6Fyid+JX6sdGbYsvKGYjPrm
	 q7seGxzN8exdiK+GpkY+NdIRTkJbE12NR0aaKHsnoKrU7I3hpI5ic+rEL1rlu7pFBpjql
	 wvPITcbWDHBJPZZ6nrnsH4QN7rU57l/UCNkvpciYY2pxPbnWOeisQFglRwZcQeSQZBlba
	 YoMv8dCRRj5LgBeXJCCubEyoFYILRGNgu1DsVaGfgxWHf2F3c8d1Cg6X/nCMH2Caljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674438;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Qg+K8BIJI5U42QO3atU7Jp/pufA3CQ32S2VDpnsjC8A=;
	b=lICKCOIJRI4XxOpE5Qm4Bo3TUSTk5HLarw1gF984mTrDDE63W5e5LZyqGfyEVaJlADdy
	 4TBnZAOKanWL+AWwFtMww2+4fjv8e9Tt8pH0zkuAIogzWzWIh6WohKDf7GboGYwhp5pEH
	 6oSUyuW6nU/GIcpLkJZApoDFYm4G1UNbBJ9FzJlPdwvWnhhKiv9KJDX7bFg8lUxYeqnJJ
	 KrHqOI6JD2ZX4Tl/T4WpytBtFPjC8ko0JkvV/3m85drrIQ5qko/pBrdqRB8JCmUKXN9GJ
	 XaoZ+prBGpY3bwRI63me6x0REzW4tC98NLfjKH+SONYK5ATaLjkTnuRVadbSdhTz0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=it9GKTYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB105606A31C
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 20:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=it9GKTYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5E41F00A04;
	Mon,  7 Dec 2026 20:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674438;
	bh=Qg+K8BIJI5U42QO3atU7Jp/pufA3CQ32S2VDpnsjC8A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=it9GKTYD3lBPu9JbkNah9hLk/b5sdyq59UWrBj3LUVEj1myBEgObiouSlq91kMoRh
	 /FGLym6TnOasv1ijDhYC5qk18Q2DVTznU2X3G56f1do8yc7eiVQhU9UZo+mrjJpaQb
	 kVWf7W73PfJduVj1pl9vgthQj/J8PaC+np3zABeb+1T/NQvbihBLheBqMHTaCcYZ6b
	 tSDsuCa+oxOb8V5tOOg83hzrcKkmg2SzHiPmxeQhtZ2Q9+2QHUASm7+N9aVzQwyCT5
	 b5Q9voAkQilIELeV/+NduyzQkMHXjIamTKJCzjHFc17PlofrXcKl++1HcmquZku5bW
	 TFHo0NIUnucfA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Mon, 07 Dec 2026 20:13:33 +0000
Subject: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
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
Message-Id: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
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
 llvm@lists.linux.dev, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4831; i=ljs@kernel.org;
 h=from:subject:message-id; bh=ZnNobEo5aV/7CcobmTcoKYwsCI/NsEeWKcCZ8Nq1X+E=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLLFheuMpxcZi3jKH3m5l2XRD1YjN3dGqX1xkRrm00JzS
 zkeXT3fUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgIlUfWNkeN2xUuHBebv1LxVS
 J9yUCMpwS4i2+FMn/VK/6vChTz1WOxh+MS9rYDB12jDlea40j3ZG0G7Wa257tgYKR2+XC8rx6F3
 DCgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

The intent of the new VMA flags helpers is that they are equivalent to the
legacy VMA flags interface, i.e. when establishing a constant flag mask,
that the compiler generate a constant value in the assembly.

This, however, is unfortunately broken in some versions of GCC where
arch___set_bit() does a memory clobber which can result in generated
instructions.

Additionally, GCC does not reliably unroll the loop in __mk_vma_flags(),
which prevents constant-folding regardless of architecture.

clang is also affected, though to a lesser degree, primarily when
CONFIG_CC_OPTIMIZE_FOR_SIZE is set.

Force both the loop unrolling in __mk_vma_flags() and the use of the
generic bit setting API in vma_flags_set_flag() to ensure GCC does the
right thing under these circumstances.

After this patch:

            | Folds         | Full build  |      | Boot +
            | -O2  -Os  DBG | def  allmod | Size | tests
============+===============+=============+======+========
x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  -     -    |  -   |    -
loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y     -    |  -   |    -

Y = mk_vma_flags()/append_vma_flags() of constant bits folds / builds
    clean / tests pass with every compiler tested (GCC >= 11 and clang 23)
- = not tested
a = build error in myri10ge only (GCC 16.2, the only compiler tried),
    the same build error occurs without this patch

bloat-o-meter on defconfig vmlinux:

  x86-64, GCC 11.5  -8254 bytes
  x86-64, GCC 15.3  -4986 bytes
  x86-64, GCC 16.2  -5106 bytes
  x86-64, clang 23   -454 bytes
  arm64, GCC 16.2    +104 bytes
  arm64, clang 23     +29 bytes

Also update the userland VMA tests to reflect the change.

Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/
Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 include/linux/mm.h                | 6 +++++-
 tools/testing/vma/include/dup.h   | 5 ++++-
 tools/testing/vma/include/stubs.h | 3 +++
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc5..d0b304e69bc3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -39,6 +39,7 @@
 #include <linux/iommu-debug-pagealloc.h>
 #include <linux/kcsan-checks.h>
 #include <linux/vmemmap-optimization.h>
+#include <linux/unroll.h>
 
 struct mempolicy;
 struct anon_vma;
@@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
 {
 	unsigned long *bitmap = flags->__vma_flags;
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
@@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
index dc4927d26296..6d850a79f03a 100644
--- a/tools/testing/vma/include/dup.h
+++ b/tools/testing/vma/include/dup.h
@@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
 {
 	unsigned long *bitmap = ACCESS_PRIVATE(flags, __vma_flags);
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
@@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
index ce5df2ede891..c56501e6e8e1 100644
--- a/tools/testing/vma/include/stubs.h
+++ b/tools/testing/vma/include/stubs.h
@@ -31,6 +31,9 @@ struct unmap_desc;
 
 #define data_race(expr) expr
 
+#define unrolled_full
+#define generic___set_bit ___set_bit
+
 #define ASSERT_EXCLUSIVE_WRITER(x)
 
 struct vm_userfaultfd_ctx {};

-- 
2.56.1

