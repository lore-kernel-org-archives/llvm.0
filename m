Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416970;
	b=hoUli+0ibkZdlsNMUnqTEQ5qQy0H4ozI7No1mCJ2uhtuAOHSVV+x01cV1ZwLafG5zIb1
	 3Naw4Y508+YQD1Ca3LLORcC8qiZhM0rDNVSOy3JXIVglFzMAgyc+AHcBrBLCHry7c0H5G
	 7Tq7SgbE0WImKin2aE6Yxov0DPcvGTdmKUQqPTGsgBWsPunaNctv0AXRN1nDi0XY47SNA
	 nJs8CO1yNnK0g6NEeoP9mJ2GennYqnpTo8hyMaKhNTpO5LfnUBDPxf/cZ0GDCk9MfsRwk
	 bt76eLcbFDMXiAeiY4HbTFDc9QRo1ocmjRbAeFQA6KQn+7GzT2p7wxazGV8lCx8ghAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
	b=5HVCv/CKRoiz7mSb2LARiH46etCs18JE27ZnhHB1O5aV0OiPfYWH/BxRRhV/CVHUB5Vl
	 4GaahK+eU3a5MKyL1gC90NxjYme8k0yXtZfSa2kT5qffAW4f6/YzZx9f2j1rxbouBnX4K
	 N4jABcG4V58/ljbMMsc8vHAB7vFhZnKdVD6ubVAGl300ldxUub/HCvu7ncKkuhdGFJN6q
	 NdKReqqActE3/9SGM2WEDaiahxPzs2yoa+764KivVVA9m8AqrRd48YrEp3D95c80sySRK
	 Qw4ABapvEs87AA2LCBADh1K5QU9zM8Vb/biLQu/pFgNiQx76qGt3XcG7fAuG/wF6cfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLW0bkae;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8C4606A326
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 10:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8C4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLW0bkae
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so15096955e9.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 02:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416968; x=1798021768; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
        b=ZLW0bkaekXG4GVbLacbPk5SXq/6QKr4TVu+h1auRsatlu6lvlerm/gx31cNWAuOjso
         dG0LsBB+trffyvzCQgoJ8sD7HnnQI617sZ79RzoBYWtcZX3kqm8xRoMArq5ZLDKj0ygJ
         G1RRtxuIMSZ6iMMYgf/01Izm2AA1mesgaSlqbnJD4tyGZSP6C5V8hArH0xs2gSMvr/G4
         6FBcOTNSYy7lfxW9Sj657nwM6S3GoXAKKyALzHxF7aJ6YhxiZ6JRFiH7USgMkNUtUI10
         ZU4tNmOtjOZxyUDPmqsm7OPNz8B0DP37JRm4XPuPDFDdw7s62p3NcAo+Y51qs7RdxFLQ
         5AmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416968; x=1798021768;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
        b=cWdNRvQBSl4edbS7mf3ztOFV0be3G7TZ4e5f8b6RHr0oaCdKFAICmXDrLvppH/WRMI
         ieaJW6gIW8RAwoNWgOFDTepJDtPQY9yc2L2ALf4hRvzc+8lIXuDJPwic0iU+EFZaxiti
         fK+g/fvokv9y5jLAg6YVfmjKFcV+ifBaA+vys1oo+j22UCST/C05lD9RBWPrcz+AG50i
         829t+jObucSWOStrmaOYiXq4xWr487Xv5/PDxa57XtrNzCqECdsA6bmsSyQ5DcCIbkia
         ZTZpLhBnNCvt5OLq+xGr6ybiaw29pih1oRC45IikFTCbYu+CboWaQfFboDV9Hxvs++qA
         MZyQ==
X-Forwarded-Encrypted: i=1; AL+hErFhWYozE/uNS+Rme6MlCzj0Xy1RPoz/Qf53p6z7q8t5r7A8Tv3t6LWook8aNcFEwMnmj77g@lists.linux.dev
X-Gm-Message-State: AB4q+uFCMUIUvY7sJQXd2I+ekqblOvytZu8gg1fPa50Vd+tLyxnx26XH
	mbCME+YScxHhq8uQulSsRuwkaJmA/DwhX5kLTH+TVfKzQVkSRVQWMSDg
X-Gm-Gg: AZFdTZf+gUIDMq88/FF7d2BgqPor3V/O/dSCWTtcF+qTio7HIfWzUp8dYp5dS7zb3Nk
	EfUwSBbqCpTG/evS22ikBa5S4cY3uglpQLNJU1EGbIrh2A8yP6mYgvHJOgLvKrDgxzCepiu4EuF
	jIdkATGq9EPCKdDrg3N6TGbn1xDVcC4WoO98TGagQCrNcToAqebmzI7+D+NK1hQwZyTc2nWtxdQ
	Z4OYYKnWWCdvIf9ki3IKa/k+88runsj+TOCS5eWssGTYWzlV1AvhQNtgG+Rcd7VTXhlQbPxhORL
	ONRlbLPjybeLop0ZXhHwo0dL75ypOU8MxlAdyYGNtGXWoFk5To29fJzUATtzCcFnfVeLj4K7/Rt
	XBLE7geEDuApJzp7jPv+n/IkB/D4Mabaj67v5bJpN2TmYCf+qtrp00H2vBrX5/0GRk3MbFQZjNy
	MxFQMqaX9ES6NrlDPxPVWdNjsAm6aeBeapg/GRGTOZhBliQS95XodtTjgRQvaL9bFGJmmEJBv9Y
	wayygdPPGObn6z7X2xTenUhoBrpOm4q4qpGRRI88mCNuwM4Se2mONCsaOpgI6+b0mcbtUcAQPj1
	fFJ2gYfio+LJ6vfiSEGOsfU7pnYq5Kbb6s8Jj8dm5skaXzxOs0TTyAQgRDei8XwNtbsWnkmAsaR
	imL+mHiW6zXa+nbDg886zYArdiSptBVNI
X-Received: by 2002:a05:600c:6384:b0:4bd:910d:f003 with SMTP id 5b1f17b1804b1-4bd936bdf7cmr33930145e9.5.1797416967815;
        Wed, 16 Dec 2026 02:29:27 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm144981775e9.11.2026.12.16.02.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:29:27 -0800 (PST)
Date: Wed, 16 Dec 2026 10:29:26 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
 linux-mm@kvack.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261216102926.7ba25896@pumpkin>
In-Reply-To: <20261210134202.1595683-2-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 19:11:47 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> instructions.
> 
> This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
> __update_freelist_fast() path and provides kmalloc_nolock() required by
> BPF task-local storage and arena allocations.
> 
> Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> page as required by quadword load/store instructions.
> 
> The lqarx and stqcx. instructions require a consecutive even/odd
> register pair, with the most significant 64 bits in the even register
> and the least significant 64 bits in the odd register. Leverage GCC's
> PTI mode variable attribute to allow the compiler to allocate suitable
> register pairs. On little-endian, the halves are swapped to match the
> memory layout.
> 
> Link: https://github.com/linuxppc/issues/issues/463
> Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
> Link: https://github.com/llvm/llvm-project/issues/246292
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> ---
>  arch/powerpc/Kconfig                   | 11 ++++
>  arch/powerpc/include/asm/cmpxchg.h     | 78 ++++++++++++++++++++++++++
>  arch/powerpc/platforms/Kconfig.cputype |  4 ++
>  3 files changed, 93 insertions(+)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..fc6350c733d2 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -15,6 +15,12 @@ config CC_HAS_PCREL
>  	# do pcrel yet.
>  	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=power10 -mpcrel)
>  
> +config CC_HAS_PTI_MODE_VAR_ATTR
> +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __attribute__((__mode__(PTI))); }' | $(CC) $(CLANG_FLAGS) -x c - -c -o /dev/null)
> +	# gcc: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895 - first fixed in
> +	# 17.0.0, backported in 16.2.0, 15.4.0, and 14.5.0
> +	# clang: not supported - https://github.com/llvm/llvm-project/issues/246292
> +
>  config 32BIT
>  	bool
>  	default y if PPC32
> @@ -214,6 +220,7 @@ config PPC
>  	select GENERIC_PCI_IOMAP		if PCI
>  	select GENERIC_SMP_IDLE_THREAD
>  	select HAS_IOPORT			if PCI
> +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_ARCH_AUDITSYSCALL
>  	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
>  	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> @@ -234,6 +241,7 @@ config PPC
>  	select HAVE_ARCH_SECCOMP_FILTER
>  	select HAVE_ARCH_TRACEHOOK
>  	select HAVE_ASM_MODVERSIONS
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_CONTEXT_TRACKING_USER
>  	select HAVE_C_RECORDMCOUNT
>  	select HAVE_DEBUG_KMEMLEAK
> @@ -341,6 +349,9 @@ config PPC_BARRIER_NOSPEC
>  config PPC_HAS_LBARX_LHARX
>  	bool
>  
> +config PPC_HAS_LQARX
> +	bool
> +
>  config EARLY_PRINTK
>  	bool
>  	default y
> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
> index dbb50c06f0bf..f57478ccdfff 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -6,6 +6,7 @@
>  #include <linux/compiler.h>
>  #include <asm/synch.h>
>  #include <linux/bug.h>
> +#include <linux/types.h>
>  
>  #ifdef __BIG_ENDIAN
>  #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_BYTE)
> @@ -617,6 +618,83 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
>  }
>  #endif
>  
> +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> +
> +union __u128_halves {
> +	u128 full;
> +	struct {
> +		u64 low, high;
> +	};
> +};
> +
> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\
> +	/*							\
> +	 * lqarx/stqcx. require a consecutive even/odd register \
> +	 * pair for the operand, where the most and least	\
> +	 * significant 64-bits are in the even and odd		\
> +	 * registers respectively (Big-endian register layout). \
> +	 * PTI mode attribute gets us a register pair that	\
> +	 * meets these conditions. The field names in the below	\
> +	 * union refer to the register pair view, not memory	\
> +	 * order.						\
> +	 */							\
> +	union {							\
> +		u128 full __mode(PTI);				\
> +		struct {					\
> +			u64 high, low;				\
> +		};						\
> +	} tmp, ret;						\
> +								\
> +	__asm__ __volatile__ (					\
> +	entry_mb						\
> +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> +"       xor     %[tmp],%[ret],%L[old]\n"			\
> +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> +"       bne-    2f\n"						\
> +"       mr      %L[tmp],%[new]\n"				\
> +"       mr      %[tmp],%L[new]\n"				\
> +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:\n"								\
> +	: [ret] "=&r" (ret.full),                               \
> +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \

What is the "+m" (*p) expected to achieve?
If it did what you thought it meant is would need to be "=m"
otherwise the compiler might discard a write to *p before statement.
However I've seen gcc spill the value of a parameter to stack
for an "m" input parameter. If it did that for an output parameter
it would copy the uninitialised stack back over *p.
(I failed to get it to spill an output parameter.)

In any case the "memory" clobber ensures everything is fine
and is unlikely to generate extra register spills.

David

> +	: [ptr] "r" (p),					\
> +	  [old] "r" (old),					\
> +	  [new] "r" (new)					\
> +	: "cc", "memory");					\
> +								\
> +	union __u128_halves retval = {				\
> +		.low  = ret.low,				\
> +		.high = ret.high				\
> +	};							\
> +	return retval.full;					\
> +}
> +
> +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> +__CMPXCHG128(_local, ,)
> +
> +#undef __CMPXCHG128
> +
> +#define system_has_cmpxchg128() 1
> +
> +#define arch_cmpxchg128(ptr, o, n)				\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128((ptr), (o), (n));			\
> +})
> +
> +#define arch_cmpxchg128_local(ptr, o, n)			\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128_local((ptr), (o), (n));			\
> +})
> +#endif
> +
>  static __always_inline unsigned long
>  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
>  	  unsigned int size)
> diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> index f0adbf7ecb7f..f9b5e22dba36 100644
> --- a/arch/powerpc/platforms/Kconfig.cputype
> +++ b/arch/powerpc/platforms/Kconfig.cputype
> @@ -129,6 +129,7 @@ config POWERPC64_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
>  
>  config POWERPC_CPU
>  	bool "Generic 32 bits powerpc"
> @@ -163,12 +164,14 @@ config POWER8_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER9_CPU
>  	bool "POWER9"
>  	depends on PPC_BOOK3S_64
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER10_CPU
>  	bool "POWER10"
> @@ -176,6 +179,7 @@ config POWER10_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAVE_PREFIXED_SUPPORT
>  	select PPC_HAVE_PCREL_SUPPORT
> +	select PPC_HAS_LQARX
>  
>  config E5500_CPU
>  	bool "Freescale e5500"

