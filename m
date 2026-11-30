Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064921;
	b=UKsEuxQ5qEfpXFpfq25tMZ5jKQKWc6PrHcvcEH7jWyEbwDKwnABG7rvzhtd/VMvUyuzy
	 wOD+SKABwLeriyaJIYWXPr0jPmHc4QIHe6RdYVHLBrYOodf26lZNmrsF7cET7L4KoSpy3
	 l8zxi6dX4JTETPfpgeTcn7PezZYwEhAs6X1g2qjiYYfqfPZ23YhWViaVjNDJ4srzb8UzX
	 DHlBNv7HGSWd+9cRHkVC91YMRZOY5Vnlb7wkqzvc1klwfU2xSCzSphYFPLN8B9WO3KU/o
	 gQ5HjOXfdmd3hm8OnI1+kNi3/HyAXikp/hp2uNEE0NQ+Rfkp5zuDU2qBydqUsFxTuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064921;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=G0Dx124Od/JIPV8WJauAVYZA+N00gESO0lj8THPeVxA=;
	b=cLKayUHIv7WMDb7m82zQnxIrL3R5L59y8n6Bfn0oViyg+lEZZVKi4S5UGlaVc/cEK3a3
	 ANOyice9h3Bcb5V/GcwYzV7WkJIdOKqZ3P9+7ieNCLkCpOzVYvOWn002u1nipcusEpiFW
	 EiPuojAbs0+bUnQWLhtKK2zDm9w8kSGq+tuqK6VViiwXcgVfbOHG5r5L/AT3Ce48DeRqF
	 7+JJOD7E/uYOf7DxSG4AgpzDTuJOIcL1EbOsvlzztTr2qMQdPVyqzlnoA0sDyZyTv5noR
	 yv0ptCoG9yc5mEKwduvk96Ye5+xD3lYnW/Z3owkoUdqmisSYwa/9QG7i8V+L+nhIDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmVFh4ft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B74E606A31C;
	Mon, 30 Nov 2026 18:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmVFh4ft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7222B1F0089B;
	Mon, 30 Nov 2026 18:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064920;
	bh=G0Dx124Od/JIPV8WJauAVYZA+N00gESO0lj8THPeVxA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DmVFh4ft2SVSzE13k322jgiUwX8Ddhh2mJ7XDcl6SQlhMc4cV6IHZSbuhLX6WjQFg
	 VQBzBNybC+Yyjaa+i151hFi1hOuP+/0T6bY7uPwsnnFPlE1X0ewxULrXJPSdTmHvRH
	 ClO0R07Hfi1RVTSv7/aCrcJOTHITdtcBra/HWUSV5QHKnm4slKUShJ1kQ3yEPh1RsT
	 48z6Oxd7ICUfEIBo9i9TfDqIiv95lmnc63+xpKtn90NW/KkU6sXDNC6O3syigBXceJ
	 RhB5ebif/O12xqPeZdxWsdEwidInBshpkpTJTHTTuZZCgA1B/oTLz2dnvrADrbS/gk
	 jC5vi6uZY9a4g==
Message-ID: <20ce451a-6dbe-4b49-a553-7cceca56f94f@kernel.org>
Date: Mon, 30 Nov 2026 19:55:06 +0100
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
Subject: Re: [PATCH 2/3] powerpc: Implement 128-bit cmpxchg fallback
To: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Yeoreum Yun <yeoreum.yun@arm.com>, SJ Park <sj@kernel.org>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif <usama.arif@linux.dev>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-3-nysal@linux.ibm.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261125174035.1412724-3-nysal@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 25/11/2026 à 18:40, Nysal Jan K.A. a écrit :
> Compilers that lack support for the PTI mode attribute (such as Clang
> and older GCC versions) cannot dynamically allocate consecutive even/odd
> register pairs for inline assembly operands. Implement a fallback path
> for 128-bit cmpxchg using hard register constraints:
>    - r14/r15: pair for lqarx target (old value read from memory)
>    - r16/r17: pair for stqcx. source (new value to store)
> 
> With this fallback in place, remove the compiler dependency for
> selecting HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE on
> supported CPUs.
> 
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> ---
>   arch/powerpc/Kconfig               |  4 +--
>   arch/powerpc/include/asm/cmpxchg.h | 42 +++++++++++++++++++++++++++++-
>   2 files changed, 43 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index 79cda056dfc4..0b9071b16b21 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -217,7 +217,7 @@ config PPC
>   	select GENERIC_PCI_IOMAP		if PCI
>   	select GENERIC_SMP_IDLE_THREAD
>   	select HAS_IOPORT			if PCI
> -	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
> +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN
>   	select HAVE_ARCH_AUDITSYSCALL
>   	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
>   	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> @@ -238,7 +238,7 @@ config PPC
>   	select HAVE_ARCH_SECCOMP_FILTER
>   	select HAVE_ARCH_TRACEHOOK
>   	select HAVE_ASM_MODVERSIONS
> -	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN
>   	select HAVE_CONTEXT_TRACKING_USER
>   	select HAVE_C_RECORDMCOUNT
>   	select HAVE_DEBUG_KMEMLEAK
> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
> index b3164c3c0b81..efd7261a4a53 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -619,13 +619,20 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
>   #endif
>   
>   #ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> +#ifdef CONFIG_CC_HAS_PTI_MODE_VAR_ATTR
> +#define __PPC_PTI_MODE __mode(PTI)
> +#else
> +#define __PPC_PTI_MODE
> +#endif
> +
>   union __u128_halves {
> -	u128 full __mode(PTI);
> +	u128 full __PPC_PTI_MODE;
>   	struct {
>   		u64 low, high;
>   	};
>   };
>   
> +#ifdef CONFIG_CC_HAS_PTI_MODE_VAR_ATTR
>   #define __CMPXCHG128(name, entry_mb, exit_mb)			\
>   static __always_inline u128					\
>   __cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> @@ -656,6 +663,39 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
>   								\
>   	return r.full;						\
>   }
> +#else
> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\
> +	union __u128_halves tmp, r, o = { .full = (old) },	\
> +				    n = { .full = (new) };	\
> +								\
> +	__asm__ __volatile__ (					\
> +	entry_mb						\
> +"1:     lqarx   14,0,%[ptr]\n"					\
> +"       xor     %[tl],15,%[ol]\n"				\
> +"       xor     %[th],14,%[oh]\n"				\
> +"       or.     %[th],%[th],%[tl]\n"				\
> +"       bne-    2f\n"						\
> +"       mr      17,%[nl]\n"					\
> +"       mr      16,%[nh]\n"					\
> +"       stqcx.  16,0,%[ptr]\n"					\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:     mr      %[rh],14\n"					\
> +"       mr      %[rl],15\n"					\
> +	: [rl] "=&r" (r.low), [rh] "=&r" (r.high),		\
> +	  [tl] "=&r" (tmp.low), [th] "=&r" (tmp.high),		\
> +	  "+m" (*p)						\
> +	: [ptr] "r" (p),					\
> +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> +	  [nl] "r" (n.low), [nh] "r" (n.high)			\
> +	: "r14", "r15", "r16", "r17", "cc", "memory");		\

Would probably be better to declare some local variable as asm("r14") 
and asm("r15") instead of using clobber, something like:

   register u64 pair_hi asm("r14");
   register u64 pair_lo asm("r15");

Also, why using non-volatile registers, forcing GCC to save them and 
restore them ? Why not use r10/r11 instead which are volatile ?

And do we really need r16/r17 at all ? Can't we reuse the same pair as 
lqarx ?

> +								\
> +	return r.full;						\
> +}
> +#endif
>   
>   __CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
>   __CMPXCHG128(_local, ,)

