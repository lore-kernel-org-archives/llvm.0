Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076091;
	b=GskKdFHMuCibsVmFRaXm/gy5VxWwh5L2i+HQMmjjgxaYE51f/+RzZQMIZhetBK52q22g
	 WH6tniO/z7nbOOxce7qgZjEDhWid0zfC2uDQAze+YYzX7UzOoa4Xmu8feQObu56A61n8h
	 c9pjB8Gs5R7sWCITdyXfopEGvll9wPnxA2ZM3WMgyNRYKjaExh44O/BzKIMU2RP7V4plA
	 8JGJcRFhZFGk9yiV7VdUM9zrA2q2xW23bbrKhGIgb4Gb/hIbkchpj6pIv6kgJxAmxItJM
	 TK95Cx507UU+C5gPkv9W+nPHVRaAjrYvCB7FZjX1Fe3odzwU37X5+zH5f6u6F4hOciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pty4eB3p/OJmEByQhW69YBZOv+f3Kna44RyhpRVyf8I=;
	b=p66aW4cptv4qFMWw7rVALQCI3lnCJQ9K9EudPrSr6MDdXMRKM416DEJrEGqe5Cpw62D2
	 MnycE67vEZbNiryKtvaQhm70Plen6S9eNbo6pI2bWrKOOBnCHaBq5LicimwYpvP4Dn6ag
	 SY4nK4w1QqCA7AwJAu7DAENrAOQMz0QLcdnvkPhtot2DKV4nJGzv8Vpv8kQvjDS8sTsC+
	 jFoVgTDo4Re3WIpkxkHgi+pEcoGa0uJN9Wq3ZVQpK67NAGMI1sB5yZwDFb6KTEwkdn80f
	 Hhy8PYrxQ8cWqlCyQQUy1/IldtdWvwIMNSR+IAQZQZPKqQw5fasZragykELrY6Mbo4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmGDMj8N;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A381606A325
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A381606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmGDMj8N
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so50877975e9.2
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076090; x=1796680890; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pty4eB3p/OJmEByQhW69YBZOv+f3Kna44RyhpRVyf8I=;
        b=fmGDMj8NGzM61WFr6fKOPEbxQS5o0xuRi7UTeQHLE8l9INFOJEz1FGAgmBu/3mr399
         bmPVuOWL9HKTLVdTlbIGoJE6zEUaZtQQ3ErDcAdgyX5DgGo1+ENVMbJcWcmadCupcG8U
         KzzMMQMxkO/fAKm8oFpOTnaLbiUbjPdT4VrUyXyj4SQ7Fmvo4dBzcLfyxMG5NUQjjCqg
         WoJ4dHM0OitmfDuin53XDwIvisF+z+lgWY4Ve5KrVyDSEM4+GfVYthW35SrqsLlkQivC
         18bLME2gxmrbZ8+Vv3PzPa3Ss+X0PdekyfdWGUJH07fJtHR4296Xv2K9q8UvCjP0Fpel
         MBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076090; x=1796680890;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pty4eB3p/OJmEByQhW69YBZOv+f3Kna44RyhpRVyf8I=;
        b=cZo5nUnUUbiTg7wP9KqlZZuc05Bx1qnD13e3DPFRVUN6TI62ReZWvytl/GKh968oUS
         qWOUy2JpsuKpPPv42YEQJb/UJ2N+eFBjp0pbCMkV8E3C4HeXMDZ7dMq0cvpTdhc9OiUu
         PQs09EyMbFbKoGOTKt7Y+EqQJX6tM1XyXeQXSquivj3NNcTgRtAZ5X/+NRknTySwzoHH
         3iO/veBoBR6sO0Ay72Ns9Qn+igvUQiIO/3JaLqt4eB58Svoohf+fl1XkTgaEmJ314hLG
         X5d3w6Z60roQVY9xKqNPetDsqGECTFct7Dw3EC26b7qGpjgbykOWCwBXcfLZ7Zd1gxqe
         fWfA==
X-Forwarded-Encrypted: i=1; AL+hErGFUm+SylfwlZBVDXLyKH4CjRee+7BRJKnjF+QeNjByj/luhwHPLgfsTP5yAqPJctPEL2jL@lists.linux.dev
X-Gm-Message-State: APuU4Z8/IMaAlkXTHxqw7C4w/6PZTDO/xeSsGJ2iWA3p5uTkKzP3UP/O
	lYIjztTZvLOJ+r/iwHhqJ0GaSF8SKQjsdnMWBsb2fEgs+isaZbaNw/CT
X-Gm-Gg: AZFdTZd+XeCq4zq/nwIb/e6Ck+GncHDTdqzGCc6gv97PSK4mNxLM5w+okVwQf1/a8Ev
	sOy5hgDUGKIdEu5A5CMW1pK3DGOEC27VNALHTY0rgGAwC/+eRdOY+ftGUKWW+2MAITwjrHNn4xR
	nX/q6gA5b9SZ1EJBpG8QQA+CtEOMwb3oFsroqMNuJDEfaVNq2Db1AoTt/LUkcNE1y2GoNXH3xcH
	Tr1e7SRfCC9DZfdedIIKKs3ad4m4aOzHbIwiw11uT8YqZSizkbFGxlztq+VoVl5gHjxkC5xgLZy
	4MJMHlrnHfQ4FG6r4ho3nTSmdApZG/GiyL9hcYAuRV+ZS2yEIYCXchCJOQ2KMrv98snYIgQl1St
	32Cb5RNDTcmVbFOlvM1SDvd2vEPEIDymCkOOi3t6xtq1tR4DkyngdjhoipbJKOT4Cjt9ntO55QF
	aEmtAajLl8QKLQyqn705x8Tlw+UFsRNtj6qhumdmFNGGTlm6oK5RSOl1AGZdwOTMH8B0imz6RoP
	Oh3a4JhkA9i3mmxm/UL0Z/TLn50/wCWFO5spz9KScjoI3qUyvyRZzACDlQQaOZsYThI7AwCP3uz
	gFhMP96aMaG1sPvmnEw+GWuWVV5oC7wIVLHtC5EtBFTKEUZvxVmBAE7r33X/7y/3Fg==
X-Received: by 2002:a05:600c:a08b:b0:4a5:87b3:ddc1 with SMTP id 5b1f17b1804b1-4bb88922c52mr649440175e9.13.1796076089477;
        Mon, 30 Nov 2026 14:01:29 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1016757685e9.14.2026.11.30.14.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:01:29 -0800 (PST)
Date: Mon, 30 Nov 2026 22:01:23 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261130220123.1cb380db@pumpkin>
In-Reply-To: <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 18:58:11 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 25/11/2026 =C3=A0 18:40, Nysal Jan K.A. a =C3=A9crit=C2=A0:
> > Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> > little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> > instructions.
> >=20
> > This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
> > __update_freelist_fast() path and provides kmalloc_nolock() required by
> > BPF task-local storage and arena allocations.
> > Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> > page as required by quadword load/store instructions.
> >=20
> > The lqarx and stqcx. instructions require a consecutive even/odd
> > register pair, with the most significant 64 bits in the even register
> > and the least significant 64 bits in the odd register. Leverage GCC's
> > PTI mode variable attribute to allow the compiler to allocate suitable
> > register pairs. On little-endian, the halves are swapped to match the
> > memory layout.
> >=20
> > Link: https://github.com/linuxppc/issues/issues/463
> > Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D106895
> > Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> > ---
> >   arch/powerpc/Kconfig                   |  8 ++++
> >   arch/powerpc/include/asm/cmpxchg.h     | 60 ++++++++++++++++++++++++++
> >   arch/powerpc/platforms/Kconfig.cputype |  3 ++
> >   3 files changed, 71 insertions(+)
> >=20
> > diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> > index c3b6cd655606..79cda056dfc4 100644
> > --- a/arch/powerpc/Kconfig
> > +++ b/arch/powerpc/Kconfig
> > @@ -15,6 +15,9 @@ config CC_HAS_PCREL
> >   	# do pcrel yet.
> >   	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=3Dpower10 -mpcrel)
> >  =20
> > +config CC_HAS_PTI_MODE_VAR_ATTR
> > +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __at=
tribute__((__mode__(PTI))); }' | $(CC) -x c - -c -o /dev/null)
> > +
> >   config 32BIT
> >   	bool
> >   	default y if PPC32
> > @@ -214,6 +217,7 @@ config PPC
> >   	select GENERIC_PCI_IOMAP		if PCI
> >   	select GENERIC_SMP_IDLE_THREAD
> >   	select HAS_IOPORT			if PCI
> > +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIA=
N && CC_HAS_PTI_MODE_VAR_ATTR
> >   	select HAVE_ARCH_AUDITSYSCALL
> >   	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
> >   	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> > @@ -234,6 +238,7 @@ config PPC
> >   	select HAVE_ARCH_SECCOMP_FILTER
> >   	select HAVE_ARCH_TRACEHOOK
> >   	select HAVE_ASM_MODVERSIONS
> > +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && =
CC_HAS_PTI_MODE_VAR_ATTR
> >   	select HAVE_CONTEXT_TRACKING_USER
> >   	select HAVE_C_RECORDMCOUNT
> >   	select HAVE_DEBUG_KMEMLEAK
> > @@ -341,6 +346,9 @@ config PPC_BARRIER_NOSPEC
> >   config PPC_HAS_LBARX_LHARX
> >   	bool
> >  =20
> > +config PPC_HAS_LQARX
> > +	bool
> > +
> >   config EARLY_PRINTK
> >   	bool
> >   	default y
> > diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/=
asm/cmpxchg.h
> > index dbb50c06f0bf..b3164c3c0b81 100644
> > --- a/arch/powerpc/include/asm/cmpxchg.h
> > +++ b/arch/powerpc/include/asm/cmpxchg.h
> > @@ -6,6 +6,7 @@
> >   #include <linux/compiler.h>
> >   #include <asm/synch.h>
> >   #include <linux/bug.h>
> > +#include <linux/types.h>
> >  =20
> >   #ifdef __BIG_ENDIAN
> >   #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_=
BYTE)
> > @@ -617,6 +618,65 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, u=
nsigned long new)
> >   }
> >   #endif
> >  =20
> > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > +union __u128_halves {
> > +	u128 full __mode(PTI);
> > +	struct {
> > +		u64 low, high;
> > +	};
> > +};
> > +
> > +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> > +static __always_inline u128					\
> > +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> > +{								\
> > +	union __u128_halves tmp, r, o =3D { .full =3D (old) };	\
> > +								\
> > +	__asm__ __volatile__ (					\
> > +	entry_mb						\
> > +"1:     lqarx   %[r],0,%[ptr]\n"				\
> > +"       xor     %L[t],%L[r],%[ol]\n"				\
> > +"       xor     %[t],%[r],%[oh]\n"				\
> > +"       or.     %[t],%[t],%L[t]\n"				\
> > +"       bne-    2f\n"						\
> > +"       mr      %L[t],%[n]\n"					\
> > +"       mr      %[t],%L[n]\n"					\
> > +"       stqcx.  %[t],0,%[ptr]\n"				\
> > +"       bne-    1b\n"						\
> > +	exit_mb							\
> > +"2:     mr      %[t],%[r]\n"					\
> > +"       mr      %[r],%L[r]\n"					\
> > +"       mr      %L[r],%[t]\n"					\
> > +	: [r] "=3D&r" (r.full),					\
> > +	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> > +	: [ptr] "r" (p),					\
> > +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> > +	  [n] "r" (new)						\
> > +	: "cc", "memory");					\ =20
>=20
> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no=20
> direct hidden memory modification in the sequence.
>=20
> > +								\
> > +	return r.full;						\
> > +} =20
>=20
> You get much better code if you leave the last three 'mr' to the=20
> compiler, something like the following IIUC:
>=20
> diff --git a/arch/powerpc/include/asm/cmpxchg.h=20
> b/arch/powerpc/include/asm/cmpxchg.h
> index efd7261a4a53..1770d48a11b9 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -651,9 +651,7 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> u128 new)	\
>   "       stqcx.  %[t],0,%[ptr]\n"				\
>   "       bne-    1b\n"						\
>   	exit_mb							\
> -"2:     mr      %[t],%[r]\n"					\
> -"       mr      %[r],%L[r]\n"					\
> -"       mr      %L[r],%[t]\n"					\
> +"2:\n"								\
>   	: [r] "=3D&r" (r.full),					\
>   	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
>   	: [ptr] "r" (p),					\
> @@ -661,6 +659,10 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> u128 new)	\
>   	  [n] "r" (new)						\
>   	: "cc", "memory");					\
>   								\
> +	tmp.low =3D r.low;					\
> +	r.low =3D r.high;						\
> +	r.high =3D tmp.low;					\
> +								\
>   	return r.full;						\

Or even just:
	return (u128)r.low << 64 | r.high;

I missed it earlier, but you don't need the instructions to
word-swap [n] (aka new) either.
Just get the compiler to allocate them the correct way around (aka swapped).

It does look as though your struct/union naming is wrong.
I think the first u64 is the low numbered register and the high 64 bits
(so doesn't really match a u128 for LE).
So you need to do o =3D { .low =3D old, .high =3D old >> 64 }

This is also a real function: u128 f(void *p, u128 old, u128 new).
It looks like that uses r3 for p, r4 for old.lo, r5 for old.hi and r6/r7 fo=
r new.
That doesn't help code generation, I think you need new.hi in an even numbe=
red
register.
Actually is using _PTI here even worth the effort at all.
Since it is a real function you know where the values start and which
registers can be used - so just use asm to define register numbers that
minimise the number of register-register moves and sort out an order
for the arguments that makes life easy.
It might mean you need a C wrapper that swaps things around.
Something like:
u128 _cmpxchg(u64 o_hi, u64 o_lo, u64 n_hi, u64 n_lo, u128 *p);
#define cmpxchg128(p, old, new) ({ \
	u128 _old =3D old, _new =3D new; \
	_cmpxchg(old >> 64, old, new >> 64, new, p);})

But maybe that isn't quite right.


David

>   }
>   #else
>=20
>=20
> > +
> > +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> > +__CMPXCHG128(_local, ,)
> > +
> > +#undef __CMPXCHG128
> > +
> > +#define system_has_cmpxchg128() 1
> > +
> > +#define arch_cmpxchg128(ptr, o, n)				\
> > +({								\
> > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > +	__cmpxchg_u128((ptr), (o), (n));			\
> > +})
> > +
> > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > +({								\
> > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > +})
> > +#endif
> > +
> >   static __always_inline unsigned long
> >   __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> >   	  unsigned int size)
> > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/plat=
forms/Kconfig.cputype
> > index f0adbf7ecb7f..a42fd4c64159 100644
> > --- a/arch/powerpc/platforms/Kconfig.cputype
> > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > @@ -163,12 +163,14 @@ config POWER8_CPU
> >   	select ARCH_HAS_FAST_MULTIPLIER
> >   	select PPC_64S_HASH_MMU
> >   	select PPC_HAS_LBARX_LHARX
> > +	select PPC_HAS_LQARX
> >  =20
> >   config POWER9_CPU
> >   	bool "POWER9"
> >   	depends on PPC_BOOK3S_64
> >   	select ARCH_HAS_FAST_MULTIPLIER
> >   	select PPC_HAS_LBARX_LHARX
> > +	select PPC_HAS_LQARX
> >  =20
> >   config POWER10_CPU
> >   	bool "POWER10"
> > @@ -176,6 +178,7 @@ config POWER10_CPU
> >   	select ARCH_HAS_FAST_MULTIPLIER
> >   	select PPC_HAVE_PREFIXED_SUPPORT
> >   	select PPC_HAVE_PCREL_SUPPORT
> > +	select PPC_HAS_LQARX
> >  =20
> >   config E5500_CPU
> >   	bool "Freescale e5500" =20
>=20
>=20

