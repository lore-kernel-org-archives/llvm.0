Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746615;
	b=Em+VirUiFMyJ+sl8d7FH6JWi6qbXnLwC6IjCo5c2/bsERYkINKBEthLCubGF77k4m/8h
	 o5sAMPAQvQuIUi21qSdc2Gqbs/9Z7cy4Cny2jfDc+79u8augBjPprN21E4bBEntiVFbvZ
	 jvljOTkc0u059L3bMaJSyeCCa2UFyCoRqALARMdFfAp17qSvlWJwVIB7FGqMO61njD8ZK
	 obgsSc5G4zlWwqDg2l5z8plTtviCfuCztL5ZMZk8XIsD+7XeqDJHMNdfEuEkzltZTSU9F
	 RkNZNRODXun1AaRQ59495VaOq3Jx7XW18398msALfOvHKAEWmtg3WUQqX0nQvMlieMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
	b=5W3BAPB3KXdKdwqOl7rXpBf61jxswv0nfkJPEF8UvzMflBmq50Oufn0YD7gbNdACjMua
	 7ClKsXett6lfMNMNBGnqmBfQBjD7qtauLjnJs8ePf4+tMck0+Ps14hDe2NVI8zel1VXVp
	 9GPpt/kwzHMeOIfR4D3bANMn5QEOcnvkPH0l8EOSrtKMPp13d+X3aYj6lSjqYO/eh430p
	 qmTmL3P4ExRM0/+9lz+Ix+pxhW0vHZdITV3DD9nBRSShz2vwTWu9v11kKY5wqpW7EyMnT
	 w2ZA8DxCL7NAaX7IGPGG+h6cnD408zHV7zx92WJyDZINcAhSTtJpfnPG41VjvlGjXgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KsXCXPJI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7251E606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 16:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7251E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KsXCXPJI
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55df91cf1e0so333611cf.0
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 08:16:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746614; cv=none;
        d=google.com; s=arc-20260327;
        b=CvilyqpNSjagBIGNZc689vVU7qyzRZxyXr/Q7MzKg4uAnmJmZOsaUnUc96gqhjICr5
         VgjySl4RGZM0T8cXjwI9OS2u1x6DKk9YB8f6k9iK2bKbSqKe6Nqua2B+v0eBUM4ecz+h
         mBVie91/OojDtCCyDccDw3cqR+efJ6lOYOLlBrt7KMi6GdFKZNznQMEUMpbrrG234vQK
         5nrAmFrAFJxur3Ylrzog2EtJb7JDFLRH4QFaMKdnITsyMmH+6+/bjpFYdF1AUP8OhM5j
         JkZVkMipSK/z9Q1PtNuYhRRr2bkC+yY5vL/ew3xKJN2psc1cD6v+FsU2DW5owMA5PhiP
         qjJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        fh=LLdxXit51LAVvpKpWnpZ3XOoTUMJTljkKMFn750PGhk=;
        b=NydXBh+T2y2GWAmdbrAPcy9jTB2xBcZzlsfvoFpWw9U4kJw2b2fFxMkJdjMVdbF+oZ
         17qsv9zimdV20RQHE9tqLE3mGpUa8NyuP6YIz8YMhmJ2ey4U+YEJwb6HkEfI7rD8eBgU
         TZvzOt/ZAyCTBOKHcOzkTxMNpEyaBlvzOU+4O3sAZzr3osLp4FkjkcoL18y3JlC8UhSq
         Thtk6IxTZqvC6TewEzOVGdBAHfwEjR7e2Rb/GUNptMmbTvVdxhHIwy7puIe/gye3ERJF
         Xm1GD8cvXTA7xBPRNsQIWE8yKZMDhB/78YTJqCnwGX9qhTtZtbOSNUpnUL+IfKg3KG8L
         eF1Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796746614; x=1797351414; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        b=KsXCXPJIxm9D+XGbWv32/4ZlqrawjuHo4NxA99qR3MMB/et004oMIiF1e7Eyy7LF+H
         ro2WOFmNNuvjGBBgjYZbEdOBAYCtMsaY+7me26CokWjNgiqv0KbCqjJPEVvsLPW6QFvf
         Gwu7XksdcxIxrQMsHDJzht/Ke23pPwB7YxTu7oyPoIwlfmM9K77bhPmIOqkp0FaI+94n
         +OFN1/APF19I5gjUn5jwg6FY/HS/zE7wh4OZZRBqtLdHFZe2nqqTIPuvnhSrFUV365vR
         ++t41hc2M2ta7tM+gGnUu+015jhMfunOGRPfbZCqV+dubeKRcyP/VahPQqfINnDmVEVB
         b7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746614; x=1797351414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpE/Zz+o60IT7xo6VDaxzN9hVE4W9KT3XT1VhHrl438=;
        b=TnPp38RKTy+CwNKJDhJMrka2TmoZmuK5ZHgAYlTljsGHeYx0nxcrDDmu5tNRBQ/vAa
         6Ncg5hpHIOxYM7e2kf2yuZs4+UFn/nhUfIEaBAWNiFcMyZrrhAAMNKlf0h4twozx32ez
         7FlZ1LBEPs6+CTzUgNMCSaSuZ4V1ljHH9EcKlWiOWRzkfKeWD3Y6uld10DucwU8K0TrW
         bYgCRpStwYL1P2r58rlFsr606ewKMWB8E5TAwSxkkQ9dwaAFI0QLJzDFsRFuLkofbTmG
         v2hgy/GzTNufnA0c5EOWzOhNjhih0H2bMzG2RsPb+d5C2cUMvqfsB4GvqEG/Q2UpJsxT
         2aGw==
X-Forwarded-Encrypted: i=1; AL+hErGozYSEh82KZRll36xUWg2s2+H9WUk+U+dWyQuHKSrf+7wx5AeeviuloVuR5m1H/yThLx0N@lists.linux.dev
X-Gm-Message-State: APuU4Z+HHe8wH9av0ZqJyktsWivt1pstZ8PLjSNVbvNMUlsFrHuMqjUZ
	QToM8V4DE2AyWr8JZgrTr+53SOZt8rFNMtVbZv7i/uQzml8U5ij1+t7RVUBiA+Lfycz6EhrM517
	4I/9pLEdYtFv3d+uUFKnEJguBuFSAqPjXtMySjZi2
X-Gm-Gg: AZFdTZd8Av4ZvgDAOD7VrnUXReDstY6PUixpLG7gm8poQfKKydL7cFYMEp8949sD8zc
	1es4SBz0OKh23fHtdrcbVsw0CBviTlNxjiN89y1QNAc6Uxg74LfBb2lPy6XIx/hilSyeoQS1ImG
	W0zgMChIbq9M6bwbIoYUMZi9HCUxAXD9fzY3Zx4mqFmf1s76cub0P3c995CnmIcB9TTPjFbs2oH
	UmTRegXiIC3xYlOpuxB4IobvGhW3kyVEg7h2tE1LPjF9rUc8MOQ6/95Z8Y8iJ1Ut7eDe9+umrj7
	Fqe4Fi68XvLERo6VzAE7Cm5KwE+e7/iMiVvSEKJy+Bi9eJkhNNXDZR8mcwx1mtxQPrV/DA1ccjg
	t2uJu3bIKG7rO2iZndXvD7ADl2MHRLYFiQ7touLU0UiH6tMvTnaLkpZuysegn7cAeLikkQFY9j9
	649/GAs231MXfCQnazXRLIePHbTNDeQq/gFTXXeWAuN7YkZjU=
X-Received: by 2002:a05:622a:4d06:b0:55e:36e8:b805 with SMTP id
 d75a77b69052e-55e6a098806mr9354731cf.22.1796746613500; Tue, 08 Dec 2026
 08:16:53 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org> <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
In-Reply-To: <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 08:16:42 -0800
X-Gm-Features: Aa3M54rJva1iFXsyIdcxIDMuKT94EkNg7F_brbi4d5slb5hn9v9UaWVBwbIYI-c
Message-ID: <CAJuCfpFtKQWOGpJ1WheP_G9rMmnE6k-wun=y9fOguThjSiTAcg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Liam R. Howlett" <liam@infradead.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:23=E2=80=AFAM Liam R. Howlett <liam@infradead.org>=
 wrote:
>
> On 26/12/07 08:13PM, Lorenzo Stoakes (ARM) wrote:
> > The intent of the new VMA flags helpers is that they are equivalent to =
the
> > legacy VMA flags interface, i.e. when establishing a constant flag mask=
,
> > that the compiler generate a constant value in the assembly.
> >
> > This, however, is unfortunately broken in some versions of GCC where
> > arch___set_bit() does a memory clobber which can result in generated
> > instructions.
> >
> > Additionally, GCC does not reliably unroll the loop in __mk_vma_flags()=
,
> > which prevents constant-folding regardless of architecture.
> >
> > clang is also affected, though to a lesser degree, primarily when
> > CONFIG_CC_OPTIMIZE_FOR_SIZE is set.
> >
> > Force both the loop unrolling in __mk_vma_flags() and the use of the
> > generic bit setting API in vma_flags_set_flag() to ensure GCC does the
> > right thing under these circumstances.
> >
> > After this patch:
> >
> >             | Folds         | Full build  |      | Boot +
> >             | -O2  -Os  DBG | def  allmod | Size | tests
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D+=3D=
=3D=3D=3D=3D=3D=3D=3D
> > x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
> > arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
> > riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
> > ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
> > s390x       |  Y    Y    Y  |  -     -    |  -   |    -
> > loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
> > i386        |  Y    -    -  |  Y     -    |  -   |    -
>
> We need more ASCII tables.
>
> >
> > Y =3D mk_vma_flags()/append_vma_flags() of constant bits folds / builds
> >     clean / tests pass with every compiler tested (GCC >=3D 11 and clan=
g 23)
> > - =3D not tested
> > a =3D build error in myri10ge only (GCC 16.2, the only compiler tried),
> >     the same build error occurs without this patch
> >
> > bloat-o-meter on defconfig vmlinux:
> >
> >   x86-64, GCC 11.5  -8254 bytes
> >   x86-64, GCC 15.3  -4986 bytes
> >   x86-64, GCC 16.2  -5106 bytes
> >   x86-64, clang 23   -454 bytes
> >   arm64, GCC 16.2    +104 bytes
> >   arm64, clang 23     +29 bytes
> >
> > Also update the userland VMA tests to reflect the change.
> >
> > Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> > Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> > Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=3DcB1Oqy06hiw=
7nF5L72VA0fh_HUjHQ@mail.gmail.com/
> > Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

Acked-by: Suren Baghdasaryan <surenb@google.com>

>
> > ---
> >  include/linux/mm.h                | 6 +++++-
> >  tools/testing/vma/include/dup.h   | 5 ++++-
> >  tools/testing/vma/include/stubs.h | 3 +++
> >  3 files changed, 12 insertions(+), 2 deletions(-)
> >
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
> > @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vm=
a_flags_t *flags,
> >  {
> >       unsigned long *bitmap =3D flags->__vma_flags;
> >
> > -     __set_bit((__force int)bit, bitmap);
> > +     /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */
> > +     generic___set_bit((__force int)bit, bitmap);
> >  }
> >
> >  static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
> > @@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags=
(vma_flags_t flags,
> >  {
> >       int i;
> >
> > +     /* Unroll so the compiler can constant-fold. */
> > +     unrolled_full
> >       for (i =3D 0; i < count; i++)
> >               vma_flags_set_flag(&flags, bits[i]);
> >       return flags;
> > diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/includ=
e/dup.h
> > index dc4927d26296..6d850a79f03a 100644
> > --- a/tools/testing/vma/include/dup.h
> > +++ b/tools/testing/vma/include/dup.h
> > @@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_=
flags_t *flags,
> >  {
> >       unsigned long *bitmap =3D ACCESS_PRIVATE(flags, __vma_flags);
> >
> > -     __set_bit((__force int)bit, bitmap);
> > +     /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */
> > +     generic___set_bit((__force int)bit, bitmap);
> >  }
> >
> >  /* Use when VMA is not part of the VMA tree and needs no locking */
> > @@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(v=
ma_flags_t flags,
> >  {
> >       int i;
> >
> > +     /* Unroll so the compiler can constant-fold. */
> > +     unrolled_full
> >       for (i =3D 0; i < count; i++)
> >               vma_flags_set_flag(&flags, bits[i]);
> >       return flags;
> > diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/incl=
ude/stubs.h
> > index ce5df2ede891..c56501e6e8e1 100644
> > --- a/tools/testing/vma/include/stubs.h
> > +++ b/tools/testing/vma/include/stubs.h
> > @@ -31,6 +31,9 @@ struct unmap_desc;
> >
> >  #define data_race(expr) expr
> >
> > +#define unrolled_full
> > +#define generic___set_bit ___set_bit
> > +
> >  #define ASSERT_EXCLUSIVE_WRITER(x)
> >
> >  struct vm_userfaultfd_ctx {};
> >
> > --
> > 2.56.1
> >
