Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841701;
	b=0zq855v13nuel1FtsqAD4h8HKO4lkLuO/shLmT5VXuRVUm8kN8upj7w+v11QBVd8bKI8
	 Qqb7dXDF97derilqN4OKU85np9aBBSRVqBpA7Odt/WzMqCAXpu9ye0Es/S/ts+lzoqsYo
	 yxdjwb+Mp3osNfFOnWycpEIuZyH6aLJrfRwlsvidvxOQAkLYLVytyn8Qhymt9YR9A6S7E
	 L1WXz0g96GFf1m+TK81/KjQtULbef3qmPBpJBxFY0OVFmXeVHJA2dsEAvcc3v1VED9/nk
	 9KEgNw765Fnv4Nmgc4B7D7KXMK3zVlQfPMdwQ1GD6I3EypVzcXGQI6i4wYNCjm5QjSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841701;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2bzdRrTiEEW1jAdPvkD1FPTGMDzXzF7PxBIC0WCwTpY=;
	b=WveK/7aMk+su4ml2vsLmyGLbXuYGSO3iuWSAiXPz8rgYMkhwFDGyCE9kPLaFbxhbWvjB
	 Qi8ySTEKiWpMRABnuxa8LMfTKW5SylVhatViv7T7dqSoELf1e+aiTxwMSrdM4gRZ6e0ct
	 VWNE/IxxhB2ZZxBNZU0AwYWvCUzYpzPODs9AzUfyi4w/X5UOkE//0QxldzVCA3RCBDo3R
	 TBbnsMI3/4596HhMP10H6hI7b9q6KZ/Z88AEnYcXGF9pD0PGby8HoyCAZRIIIzAgCNPhT
	 dw3lQDnQ6gdmqaZKwmcqrc7NErN+jcplOetK3Bn+uJEBO44xaqePSazyaqx+5aCwT8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tl4WFICN;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE3C4606A31A
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 18:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tl4WFICN
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF2861476;
	Wed,  9 Dec 2026 10:41:35 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F190C3F871;
	Wed,  9 Dec 2026 10:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796841698; bh=N6H5rLjMW9OoQlGOMGG1KOfI2R0eyxbw+myl/zMy5pQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tl4WFICNWcq9r4L6oaF/3/C/eaDLXu7mGD7WHjAkKDRr9lEkBIb11GD14ZUCcRSzl
	 IhYZke4h6dp79dt1ct48KjtcAjz3N1ylA9G5CelQyGPN+SDsahGpgSPynGP6n97+OE
	 uFT0mF1bKXk6HPmYWAdS2CaRiFvK+xOt8v8iq1KU=
Date: Wed, 9 Dec 2026 18:41:34 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
Message-ID: <axmg3oYcGYkp9Z0w@arm.com>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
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
In-Reply-To: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>

On Wed, Dec 09, 2026 at 09:00:04AM -0800, Linus Torvalds wrote:
> On Wed, 9 Dec 2026 at 01:27, Fuad Tabba <fuad.tabba@linux.dev> wrote:
> >
> > Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> > __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> > that take operands with the "rZ" constraint. The compat vDSO includes
> > that header and is built as AArch32 code, for which clang rejects the
> > constraint:
> 
> Oh, interesting. I just copied the array_index_mask_nospec() case, but
> obviously with the zero register case.

We got lucky I guess with this function as it didn't reach gas in the
compat vDSO build.

> So I get the feeling that pretty much *everything* in that header
> should be protected by that
> 
>   #ifdef __aarch64__
> 
> Or maybe this should all be written as macros? I do note that almost
> everything else in that file is macros, but the new __ternary_nospec
> stuff copied the array_index_mask_nospec() case which isn't...
> 
> IOW, I'd like this to be a bit more consistent and logical - because
> the bug happened simply due to copying existing practice.

Not a strong preference but I think a guard would be easier, covering
array_index_mask_nospec(). Even if we turn those into macros, they don't
make sense for arm32 vDSO.

There was a time when we had vdso/compat_barrier.h. It's still around
but I don't think it has any effect as we ended up including
asm/barrier.h directly and its macros get expanded before the compat
one.

I think we should limit how much we include in the vdso, or at least the
compat one. Something like below (claude helped crafting it and
testing). Not a fan of the guard in asm/barrier.h but we could introduce
a generic vdso/barrier.h and include that instead of asm/barrier.h in
the vdso code. Anyway, the quick hack, without dedicated vdso/barrier.h:

-------------8<-------------------------
diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/barrier.h
index a81bcdcf12bf..052ee1b35263 100644
--- a/arch/arm64/include/asm/barrier.h
+++ b/arch/arm64/include/asm/barrier.h
@@ -9,6 +9,14 @@
 
 #ifndef __ASSEMBLER__
 
+#ifndef __aarch64__
+/*
+ * The compat vDSO is built as AArch32 code and includes this header via
+ * vdso/helpers.h. Only give it the AArch32 barriers.
+ */
+#include <asm/vdso/compat_barrier.h>
+#else /* __aarch64__ */
+
 #include <linux/kasan-checks.h>
 
 #include <asm/alternative-macros.h>
@@ -255,6 +263,8 @@ do {									\
 	(typeof(*ptr))VAL;						\
 })
 
+#endif /* __aarch64__ */
+
 #include <asm-generic/barrier.h>
 
 #endif	/* __ASSEMBLER__ */
diff --git a/arch/arm64/include/asm/vdso/compat_barrier.h b/arch/arm64/include/asm/vdso/compat_barrier.h
index d7ebe7ceefa0..eb8d001f4261 100644
--- a/arch/arm64/include/asm/vdso/compat_barrier.h
+++ b/arch/arm64/include/asm/vdso/compat_barrier.h
@@ -7,29 +7,19 @@
 
 #ifndef __ASSEMBLER__
 /*
- * Warning: This code is meant to be used from the compat vDSO only.
+ * Warning: This code is meant to be used from the compat vDSO only, via
+ * asm/barrier.h.
  */
-#ifdef __arch64__
+#ifdef __aarch64__
 #error This header is meant to be used with from the compat vDSO only
 #endif
 
-#ifdef dmb
-#undef dmb
-#endif
+#define isb()		asm volatile("isb" : : : "memory")
+#define dmb(opt)	asm volatile("dmb " #opt : : : "memory")
 
-#define dmb(option) __asm__ __volatile__ ("dmb " #option : : : "memory")
-
-#define aarch32_smp_mb()	dmb(ish)
-#define aarch32_smp_rmb()	dmb(ishld)
-#define aarch32_smp_wmb()	dmb(ishst)
-
-#undef smp_mb
-#undef smp_rmb
-#undef smp_wmb
-
-#define smp_mb()	aarch32_smp_mb()
-#define smp_rmb()	aarch32_smp_rmb()
-#define smp_wmb()	aarch32_smp_wmb()
+#define __smp_mb()	dmb(ish)
+#define __smp_rmb()	dmb(ishld)
+#define __smp_wmb()	dmb(ishst)
 
 #endif /* !__ASSEMBLER__ */
 
diff --git a/arch/arm64/include/asm/vdso/compat_gettimeofday.h b/arch/arm64/include/asm/vdso/compat_gettimeofday.h
index a03e34b572f1..9ff3f4e074ae 100644
--- a/arch/arm64/include/asm/vdso/compat_gettimeofday.h
+++ b/arch/arm64/include/asm/vdso/compat_gettimeofday.h
@@ -14,8 +14,6 @@
 #include <asm/unistd_compat_32.h>
 #include <asm/errno.h>
 
-#include <asm/vdso/compat_barrier.h>
-
 #define VDSO_HAS_CLOCK_GETRES		1
 
 #define BUILD_VDSO32			1
-------------8<-------------------------

-- 
Catalin
