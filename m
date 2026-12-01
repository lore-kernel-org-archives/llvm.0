Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121301;
	b=voUDemUq3z8TcjKvl5FR1BR2Fa+abldznTG+rISt74v0X995l7R5rkpRCvLfPX9xScUX
	 mdCHhElAAGMW9CORFzCKbW9dgzut8nRi8loiKtfRm1iKD0ODmkHDpakVaorxC7oqu8tzw
	 MaY/cdCIzSAIAPgnQHoVx+OyatCb2Lz4PKyY/qMzVKQTPP6opibMvmkagcFhCtAgi6Zul
	 zj4rR2kA6uqa7zx6IWJF6XTlqOoDMOBM2lnYdP4AriEbsXqgEZ+LC/ihudZU7g5Ht67zN
	 RXpjEPpe5cC2PwZXy/OHdO++4wo23ZOhZDepFlUoPybrCKkzuwRTrI+8XIxOKxGb66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ELk3vSt+82dHwi2Y8un4aJk8hHOKfWlmWdGmtw4G1H8=;
	b=UJ+rQZNEvwJEHre4TNQW9rU8nyunbjEzKbWVzVrFJsfDJoZK+UsrtdGAu/N2T/Qfwn9X
	 n9urqvHti+cSM4UH24/LZ07QvC4U4wHw7OjQMAIObgN7mFmAmvvAuw7k/Bws/nmEPcImb
	 GGUCHjvgo1JjknYK83RIsqFw7W5aY54ba8wTa9nx/zjozg5X1PiHy9pdT4QFZmFxead53
	 hj9DZXzzK37UJ8Y72mhGonSUqwiyqT64GrxeUkQnZUCoqFMS6BMDzL+0y19T8OGW8/X16
	 SgzjWL0nrYirv9RXZdbjTKCQNY8m41jD/Pjf6+qfY+CMnG3jPsLW6AFpOa7pQFh1zmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tth4QKZq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B069606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 10:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B069606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tth4QKZq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso116080845e9.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 02:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796121298; x=1796726098; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ELk3vSt+82dHwi2Y8un4aJk8hHOKfWlmWdGmtw4G1H8=;
        b=tth4QKZqY2PW+eFuGEOVNCsyWBBuTH2qBGQU22DmUTjlcIg7UNZK3yfY4PSuTJr3oK
         iq2rkai0vnrPkqFt+FjFUIsGPj+0a9fbaFAkwSvBTZRje2kGvIFyrXQzlbjbbX3KCMf5
         ApWPyNo+5WJt6HZhMqw5s1gL2p2xxQypAepF5i4o1uPwH3FRbKEYbKutDVvBdDET7sOR
         UxygRNb8Sf3ngiR3YKo9hECd8bb7mec2Rh5zZSjqBh+/3x2ACWjF5R+nQNlsBDTCeqHE
         AjWdmBQCkDdmgw7iMVh4W0AFR4RS/BG1vqHkso93Nj2vxdN92ljTG1UYIvoJ360+sWw3
         dKzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121298; x=1796726098;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELk3vSt+82dHwi2Y8un4aJk8hHOKfWlmWdGmtw4G1H8=;
        b=WoOu0P1BWkT2WrvJYF4zQ/D78r08KStaIxuBfcW+OICmgS9sD1W4wjjuSI+xEFa0s8
         YIA716nHPQut6Hh/+sfbu3P6m9R7Gz6Sofer3nhIk8ICmTG99jhoCUGPVO/Rw78XOlRO
         adCx/IVYuCYr7VLMlwU9hWX0nWShXRpzZJGzpTaPx3M7h1vYGFzejPuNh6IT/l8KAHJI
         l4jhdYDxs/7UR7v5KcZ7vUPQdD5rWeq3P0EEKvewjS6DeqTXcrzw1NVSoWwZdDvMcmPa
         FiyviTUdMwKp9On+ubHvbMU9pogkPZqZmgsfKv1dMLESCWNoYJ1x2SEUvUGj0dxoIN+Z
         THkQ==
X-Forwarded-Encrypted: i=1; AL+hErHPnyc+UhqQ2EllpA7rN+wDlc7Usi8+A+c33uzuuwVoASIYgZLeSkWKqynAcwvu3YnSGkeX@lists.linux.dev
X-Gm-Message-State: APuU4Z/MZgPG0lb17CrFijrp9pXvOYA1gqQJg2/uwDi/Z8imd/s22KqJ
	IeS2jdSUooxpvH/ZHMhp0z8m3QCS8rawvDQFPNAXv8xcY7iuo7RRv5cb
X-Gm-Gg: AZFdTZd1sr+sWnLD2W9eIcHN+g/rTZeGWYI9H0YkW9X94HOqQPPW8/XVO+f5wguJYHG
	J+MKaczHXzqhoKwtgvKeFudbMyhOqiKsI0RSLa/qCquvWuMfAYUUxPvL9MXGaMO9ndAjPTpf4q0
	iUFQrT9Yqxf2J9iNfGPKDppwmAvPcv3GP6gmAV191arX0tVyA3aR6LlFcxGGh6CfFAh+d6mzfSV
	W8Ln4rTp+nGhKEyiWga1mM/vy8gwGjgu16YG3/WMrICZ3SlitTTVauWJ33mFSM5GoCju6vcwonB
	9q77zG2HYCawmXd9ELq6uZTO2DIxqvukRKzw1mkEyZylmvm+rjUDYpGky6OP9LTTslsu5ovM2nI
	g4Fm+TJrZWnj4PDWKKhOh7yKteBqIK3RBRKmmkhlKqV72c4TTe/DppYqLbY75EvLScR8ye5nak/
	lOVnUFn8odUPIz1gw/aFyefCLhWl7ernxjXMEnjjOpWOgQvjYTtvsQTm7fDEFnr3um2lQ1cz+TF
	hIBQ2wGAVdjsuxW4rHS3lDmBjXrd3pis6YAOMNADsUBeMCezYQIZ73itC1PrBDfud3dtSHYmr9l
	IcKyXynDj1GdMbbjkEAMGdss+3msuPFORjE433iiGBLfw2cw1XPwR8XMSJaqAjKZ
X-Received: by 2002:a05:600c:483:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bba9f70685mr252792045e9.3.1796121298284;
        Tue, 01 Dec 2026 02:34:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm72101474f8f.16.2026.12.01.02.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:34:57 -0800 (PST)
Date: Tue, 1 Dec 2026 10:34:56 +0000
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
Message-ID: <20261201103456.57c4a5ab@pumpkin>
In-Reply-To: <20261130220123.1cb380db@pumpkin>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
	<20261130220123.1cb380db@pumpkin>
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

On Mon, 30 Nov 2026 22:01:23 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Mon, 30 Nov 2026 18:58:11 +0100
> "Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:
>=20
> > Le 25/11/2026 =C3=A0 18:40, Nysal Jan K.A. a =C3=A9crit=C2=A0: =20
> > > Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> > > little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> > > instructions.
> > >=20
> > > This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockle=
ss
> > > __update_freelist_fast() path and provides kmalloc_nolock() required =
by
> > > BPF task-local storage and arena allocations.
> > > Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> > > page as required by quadword load/store instructions.
> > >=20
> > > The lqarx and stqcx. instructions require a consecutive even/odd
> > > register pair, with the most significant 64 bits in the even register
> > > and the least significant 64 bits in the odd register. Leverage GCC's
> > > PTI mode variable attribute to allow the compiler to allocate suitable
> > > register pairs. On little-endian, the halves are swapped to match the
> > > memory layout.
> > >=20
> > > Link: https://github.com/linuxppc/issues/issues/463
> > > Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D106895
> > > Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> > > ---
> > >   arch/powerpc/Kconfig                   |  8 ++++
> > >   arch/powerpc/include/asm/cmpxchg.h     | 60 +++++++++++++++++++++++=
+++
> > >   arch/powerpc/platforms/Kconfig.cputype |  3 ++
> > >   3 files changed, 71 insertions(+)
> > >=20
> > > diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> > > index c3b6cd655606..79cda056dfc4 100644
> > > --- a/arch/powerpc/Kconfig
> > > +++ b/arch/powerpc/Kconfig
> > > @@ -15,6 +15,9 @@ config CC_HAS_PCREL
> > >   	# do pcrel yet.
> > >   	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=3Dpower10 -mpcre=
l)
> > >  =20
> > > +config CC_HAS_PTI_MODE_VAR_ATTR
> > > +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __=
attribute__((__mode__(PTI))); }' | $(CC) -x c - -c -o /dev/null)
> > > +
> > >   config 32BIT
> > >   	bool
> > >   	default y if PPC32
> > > @@ -214,6 +217,7 @@ config PPC
> > >   	select GENERIC_PCI_IOMAP		if PCI
> > >   	select GENERIC_SMP_IDLE_THREAD
> > >   	select HAS_IOPORT			if PCI
> > > +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_END=
IAN && CC_HAS_PTI_MODE_VAR_ATTR
> > >   	select HAVE_ARCH_AUDITSYSCALL
> > >   	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
> > >   	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> > > @@ -234,6 +238,7 @@ config PPC
> > >   	select HAVE_ARCH_SECCOMP_FILTER
> > >   	select HAVE_ARCH_TRACEHOOK
> > >   	select HAVE_ASM_MODVERSIONS
> > > +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN &=
& CC_HAS_PTI_MODE_VAR_ATTR
> > >   	select HAVE_CONTEXT_TRACKING_USER
> > >   	select HAVE_C_RECORDMCOUNT
> > >   	select HAVE_DEBUG_KMEMLEAK
> > > @@ -341,6 +346,9 @@ config PPC_BARRIER_NOSPEC
> > >   config PPC_HAS_LBARX_LHARX
> > >   	bool
> > >  =20
> > > +config PPC_HAS_LQARX
> > > +	bool
> > > +
> > >   config EARLY_PRINTK
> > >   	bool
> > >   	default y
> > > diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/includ=
e/asm/cmpxchg.h
> > > index dbb50c06f0bf..b3164c3c0b81 100644
> > > --- a/arch/powerpc/include/asm/cmpxchg.h
> > > +++ b/arch/powerpc/include/asm/cmpxchg.h
> > > @@ -6,6 +6,7 @@
> > >   #include <linux/compiler.h>
> > >   #include <asm/synch.h>
> > >   #include <linux/bug.h>
> > > +#include <linux/types.h>
> > >  =20
> > >   #ifdef __BIG_ENDIAN
> > >   #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PE=
R_BYTE)
> > > @@ -617,6 +618,65 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old,=
 unsigned long new)
> > >   }
> > >   #endif
> > >  =20
> > > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > > +union __u128_halves {
> > > +	u128 full __mode(PTI);
> > > +	struct {
> > > +		u64 low, high;
> > > +	};
> > > +};
> > > +
> > > +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> > > +static __always_inline u128					\
> > > +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> > > +{								\
> > > +	union __u128_halves tmp, r, o =3D { .full =3D (old) };	\
> > > +								\
> > > +	__asm__ __volatile__ (					\
> > > +	entry_mb						\
> > > +"1:     lqarx   %[r],0,%[ptr]\n"				\
> > > +"       xor     %L[t],%L[r],%[ol]\n"				\
> > > +"       xor     %[t],%[r],%[oh]\n"				\
> > > +"       or.     %[t],%[t],%L[t]\n"				\
> > > +"       bne-    2f\n"						\
> > > +"       mr      %L[t],%[n]\n"					\
> > > +"       mr      %[t],%L[n]\n"					\
> > > +"       stqcx.  %[t],0,%[ptr]\n"				\
> > > +"       bne-    1b\n"						\
> > > +	exit_mb							\
> > > +"2:     mr      %[t],%[r]\n"					\
> > > +"       mr      %[r],%L[r]\n"					\
> > > +"       mr      %L[r],%[t]\n"					\
> > > +	: [r] "=3D&r" (r.full),					\
> > > +	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> > > +	: [ptr] "r" (p),					\
> > > +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> > > +	  [n] "r" (new)						\
> > > +	: "cc", "memory");					\   =20
> >=20
> > Why a memory clobber ? Is it to get a barrier ? Otherwise I see no=20
> > direct hidden memory modification in the sequence.
> >  =20
> > > +								\
> > > +	return r.full;						\
> > > +}   =20
> >=20
> > You get much better code if you leave the last three 'mr' to the=20
> > compiler, something like the following IIUC:
> >=20
> > diff --git a/arch/powerpc/include/asm/cmpxchg.h=20
> > b/arch/powerpc/include/asm/cmpxchg.h
> > index efd7261a4a53..1770d48a11b9 100644
> > --- a/arch/powerpc/include/asm/cmpxchg.h
> > +++ b/arch/powerpc/include/asm/cmpxchg.h
> > @@ -651,9 +651,7 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> > u128 new)	\
> >   "       stqcx.  %[t],0,%[ptr]\n"				\
> >   "       bne-    1b\n"						\
> >   	exit_mb							\
> > -"2:     mr      %[t],%[r]\n"					\
> > -"       mr      %[r],%L[r]\n"					\
> > -"       mr      %L[r],%[t]\n"					\
> > +"2:\n"								\
> >   	: [r] "=3D&r" (r.full),					\
> >   	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> >   	: [ptr] "r" (p),					\
> > @@ -661,6 +659,10 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> > u128 new)	\
> >   	  [n] "r" (new)						\
> >   	: "cc", "memory");					\
> >   								\
> > +	tmp.low =3D r.low;					\
> > +	r.low =3D r.high;						\
> > +	r.high =3D tmp.low;					\
> > +								\
> >   	return r.full;						\ =20
>=20
> Or even just:
> 	return (u128)r.low << 64 | r.high;
>=20
> I missed it earlier, but you don't need the instructions to
> word-swap [n] (aka new) either.
> Just get the compiler to allocate them the correct way around (aka swappe=
d).
>=20
> It does look as though your struct/union naming is wrong.
> I think the first u64 is the low numbered register and the high 64 bits
> (so doesn't really match a u128 for LE).
> So you need to do o =3D { .low =3D old, .high =3D old >> 64 }
>=20
> This is also a real function: u128 f(void *p, u128 old, u128 new).
> It looks like that uses r3 for p, r4 for old.lo, r5 for old.hi and r6/r7 =
for new.
> That doesn't help code generation, I think you need new.hi in an even num=
bered
> register.
> Actually is using _PTI here even worth the effort at all.
> Since it is a real function you know where the values start and which
> registers can be used - so just use asm to define register numbers that
> minimise the number of register-register moves and sort out an order
> for the arguments that makes life easy.
> It might mean you need a C wrapper that swaps things around.
> Something like:
> u128 _cmpxchg(u64 o_hi, u64 o_lo, u64 n_hi, u64 n_lo, u128 *p);
> #define cmpxchg128(p, old, new) ({ \
> 	u128 _old =3D old, _new =3D new; \
> 	_cmpxchg(old >> 64, old, new >> 64, new, p);})
>=20
> But maybe that isn't quite right.

I wrote that while falling asleep last night...

Let me think some more while awake.

David

>=20
>=20
> David
>=20
> >   }
> >   #else
> >=20
> >  =20
> > > +
> > > +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> > > +__CMPXCHG128(_local, ,)
> > > +
> > > +#undef __CMPXCHG128
> > > +
> > > +#define system_has_cmpxchg128() 1
> > > +
> > > +#define arch_cmpxchg128(ptr, o, n)				\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > > +	__cmpxchg_u128((ptr), (o), (n));			\
> > > +})
> > > +
> > > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > > +})
> > > +#endif
> > > +
> > >   static __always_inline unsigned long
> > >   __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> > >   	  unsigned int size)
> > > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/pl=
atforms/Kconfig.cputype
> > > index f0adbf7ecb7f..a42fd4c64159 100644
> > > --- a/arch/powerpc/platforms/Kconfig.cputype
> > > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > > @@ -163,12 +163,14 @@ config POWER8_CPU
> > >   	select ARCH_HAS_FAST_MULTIPLIER
> > >   	select PPC_64S_HASH_MMU
> > >   	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  =20
> > >   config POWER9_CPU
> > >   	bool "POWER9"
> > >   	depends on PPC_BOOK3S_64
> > >   	select ARCH_HAS_FAST_MULTIPLIER
> > >   	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  =20
> > >   config POWER10_CPU
> > >   	bool "POWER10"
> > > @@ -176,6 +178,7 @@ config POWER10_CPU
> > >   	select ARCH_HAS_FAST_MULTIPLIER
> > >   	select PPC_HAVE_PREFIXED_SUPPORT
> > >   	select PPC_HAVE_PCREL_SUPPORT
> > > +	select PPC_HAS_LQARX
> > >  =20
> > >   config E5500_CPU
> > >   	bool "Freescale e5500"   =20
> >=20
> >  =20
>=20
>=20

