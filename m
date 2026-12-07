Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679752;
	b=WhZu4ukZYllub82/EFayq3BjRQ0L57lRnPESKgkbEq0sJ4r3xv/jc4g07+RcNlYx6+tZ
	 LmkMEyQ6UZ0nYa7ErGVogmXF65KTyQc4SxuirPBsS8vrlhzLiK89gdkkHtTJ9KWfxua/L
	 tWd+TWUazNJRGU3PbFAefJ05bionBfYH+8rKap+QQahD8//iX3IpAowqHmk1iiP/JbnBj
	 yrZBH5ecTszqVhxE8HbaQENI2q0EEasxmzeWxloJBNSAmjSeP2mMvfvHAoxaEsjAWwNjT
	 sNLr+WyLPpcofh+a3AalvXB7LIhxchpRgDSsX9qNqJTEiLpjaOrk/kOym1FlJcXxHmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
	b=t5edBdklLc9LFt+drMyE2VdIbTdYYkgGIzJw17zrD1hhGwcZWKl21mz8BZdukmlAnKug
	 gNzkZ3MUHCVkNIPvpGhEavgoxNGJHmSfWfcvBb47TwMBVX5lzFhfryDnemiJq2SCzi6pP
	 Mq6LLwcvYFolRBmlpVao6k7gOR1GeCvg9mbsESA9RUOXKo8siYqXlAfdO551KXYG9+7/H
	 hGO9UEtUcWOD5mIsY1UTyyoVL2z5ZQK17m1CktZSXlmooMYz5rCTv7TVgjEHjqdqS0PZl
	 D6uA2Pn2v/0byX84BiWy5nVkZif4NlganSpH/pzTtzM7OwSMrZ3zOEeM8Wpho15ePlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EM8bxpOG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA76606A335
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 21:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA76606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EM8bxpOG
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so3986633f8f.3
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 13:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679750; cv=none;
        d=google.com; s=arc-20260327;
        b=bJC63KCbAjFnEqobWmmD+B0hQhZgv1cofwDv1qmXA99opT3Dh8fv3glL668g2TRZAN
         TFk9i6w4e23o4mr7WwpCjJ0Q+6QccSxrUHGVM6lSm/oe0LwGpeTL+Yoyl/sY0bwpZiqN
         58/ksBCLYjKcYAwVfii/WHRNcCwMhJ/lWURcuGusYFvZtxJ1PQMRqLwa5i8wJQ6ZBziI
         s21YsNNnRt+JVTvWhZ/vPqdMDDp4p3j+s6DlrYWG6db4jFFXDRJdIWIMXIQ1eUvg2XNp
         beD2AB27lwhnjDxbDovspRmzbaLWTOsKpzJDZubWlJ0sKP2q0z1EXL2OyhaVM791Mlor
         Jb8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        fh=qQ021yOXqVECwqT7TG6ivO3km53lB+VpPV0y48tjPqU=;
        b=C+8q7B4orAtKHCdgwk5yvq8gCTLGCe3LMACf2GtjFtJzFyeHCLEkr3qYOd0HyAWPBn
         0diijZgTQIxbRFdAUHm4SidTmNztDgLMN8kMxiaiZWlmQMUGj9oFDK52w41jCTbirSbd
         B8Nxl/ZIAJdfPaZSxB4k2xz/hT2yguz3JeoxK3a1fpyJZDK6zsV1W2KlL0EpvnKRO7Dk
         u28V4N0ochIpzyAZ/XCFekJxw8ssHf+1xA6FrsWqKGHaGDXf4OyYDuvXXehXO6YWhWlh
         S2hacsUX5w10zlzqFUZF8U3PqLiDfbEENmNC0vpjATWTUE0Z4rnPnFa4FovgxCCqaauC
         MRpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796679750; x=1797284550; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        b=EM8bxpOGzoDP075f/B7Oa1AkuewDigEtmQ4WPjE73cfgQV3jOmW8GUUgcf814N0Kqe
         flUWAqJkUc9uYW02/TBPzT16UldXeeOtNli24s5HhcqUHzNvfuw6eraPOfN/zO7E0mGK
         u26k/zNwPKdSnlNmMiW9GgHrb4nTrjD+354I/P6ZJnm3CwB92yhBeNzL/PXO542igOP7
         mxOZXyS80mDmP6isd4tw73XF1bRHkrP68uoqrYeIN0pvtj0dZOovDas6pNK7Q6Af17hk
         ZEaABhwQJKtjn4ToSyY79zRXljSPwQQkf96COtWs1mbDMr4DkmTVMrb+qDysdWQa1wZR
         apcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679750; x=1797284550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EzJ2I83j2EO6JvCLWnH+VewTc1RORkIQ3YBk5Q7m5Bo=;
        b=i9UgXk4st/zEKUevQSqadImQgGBPndYo/ymsAYLsutkxprp7h9J8I6Nf9eAvwY7Eg0
         4YMzHEamy5nqax36SkWxeQ8odtZpFwsOTbIttHNshqcXc8uwDSXLpMcGM4yskfbFmHBb
         RvP6BxUN1Esk8vH5AsQJgU0KMPlCmV6bczCiqClVLaRbWFMAbIfNvlQWoD2ICbFHF5qA
         AgA+8rIZhNcMR9fVEbYA396TQQZqWoy2x24IWxy9hgstpsQETCDV7UGJ9FRqkwASKNb5
         z5AG0mZUbXkf58JJN5pj6pebIxXIujB4rN7FcYYUlGomf00uIG6pUF/WJKNp0EkXeXi0
         oEMA==
X-Forwarded-Encrypted: i=1; AL+hErGiLWaeDgdaKQjl33VHm0jB78yKeDLrdCMgL/sjhhTPHynUYiMG9W3A29LGa435mLkPXIpe@lists.linux.dev
X-Gm-Message-State: AB4q+uGGu+kc2EniOUHVuSd3vY0508yA47ZrkQSlKRL2LYfCpUuOhfsf
	FiLMVzawY8YMHLRVv2lANRFOwQvqIwA1MF4cXF49LWwRYu5juewB2RIbT9AXaU/W14A37QauuYx
	8636Obo+/zME37jE6YYGroTPu/fA8O82a7t/I9r9P
X-Gm-Gg: AZFdTZddHTBu9wqeBWH/J/L3ypF5iDy0xmH4Krp/fP/6IvcB0TKQZ3pnmB9RuF+Hm1P
	b3mCPAZ0LQqiyLyhVys+YBqYQnzCoJS11bbMQ9dIYH26PjVeXi5BUJXa9mi8WeqSyRzPjMf80Ky
	D9I6P80pUnjzbqYElXmvwqHa3Y470btf53D3aTBxiT/BkS4mYjeiOFweRaq8pKJGWNhj2XyRb/m
	gssMm5wevkzjWf2Q+7Y8YDR7zytGFW0i+iVprfh5EP8OiUY5b5tTPCRCmKZNE8XqLmgaIlg0XpZ
	sQEGDtjg/1q96OpRUC3w6V8/ll75EIsCdFcNcv6YSPgtkUWxknZJdhs5zSUgqSFQonQGuwyETfV
	jiTYsuBySOmp3pc7xx1jeMxHCANVBvXfRsEpePwjtMNJYnXJ7rWU8M57f9aHlLDANO+iB9hvILo
	jSlccj7ecq/Fzuz+YewC4pgCM5/rg3kV9FB5YpPPv/dqsH/VOoiUeZMk/su6qeD+FtVi7Zfi4+E
	MCMcFzvzBP43z/BnJvP0kwRf7lg7N2GdcfNzx9D
X-Received: by 2002:a05:6000:3c8:b0:48c:67d6:a87a with SMTP id
 ffacd0b85a97d-4d1ea4b3ae8mr23119278f8f.32.1796679749650; Mon, 07 Dec 2026
 13:42:29 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org> <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Mon, 7 Dec 2026 13:42:18 -0800
X-Gm-Features: Aa3M54og720sjKQL7Ap7Qs2FDOb5bNsZyIWbR4a6yDjb_qQQY1dj_MKjkBOsFRI
Message-ID: <CAKwvOd=4jkM46z+=xG2g8XRjq+au3eUuyX-__2hvRsqBOK5bXw@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:14=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> The intent of the new VMA flags helpers is that they are equivalent to th=
e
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
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D+=3D=3D=
=3D=3D=3D=3D=3D=3D
> x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
> arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
> riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
> ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
> s390x       |  Y    Y    Y  |  -     -    |  -   |    -
> loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
> i386        |  Y    -    -  |  Y     -    |  -   |    -
>
> Y =3D mk_vma_flags()/append_vma_flags() of constant bits folds / builds
>     clean / tests pass with every compiler tested (GCC >=3D 11 and clang =
23)
> - =3D not tested
> a =3D build error in myri10ge only (GCC 16.2, the only compiler tried),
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
> Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=3DcB1Oqy06hiw7n=
F5L72VA0fh_HUjHQ@mail.gmail.com/
> Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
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
> @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_=
flags_t *flags,
>  {
>         unsigned long *bitmap =3D flags->__vma_flags;
>
> -       __set_bit((__force int)bit, bitmap);
> +       /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */

^ it's perhaps worth fixing that. We've had issues in the past where
kernel devs thought "I need to go fast, inline asm is the right tool!"
then pessimized constant folding at compile time (LOL).  We've had
fixes for that in the past (they usually involve __builtin_constant_p.
Something like

void foo (int bar):
  if __builtin_constant_p(bar):
    // straightforward c code
  else:
    // inline asm

> +       generic___set_bit((__force int)bit, bitmap);
>  }
>
>  static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
> @@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags(v=
ma_flags_t flags,
>  {
>         int i;
>
> +       /* Unroll so the compiler can constant-fold. */
> +       unrolled_full
>         for (i =3D 0; i < count; i++)
>                 vma_flags_set_flag(&flags, bits[i]);
>         return flags;
> diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/=
dup.h
> index dc4927d26296..6d850a79f03a 100644
> --- a/tools/testing/vma/include/dup.h
> +++ b/tools/testing/vma/include/dup.h
> @@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_fl=
ags_t *flags,
>  {
>         unsigned long *bitmap =3D ACCESS_PRIVATE(flags, __vma_flags);
>
> -       __set_bit((__force int)bit, bitmap);
> +       /* x86 arch___set_bit() is inline asm, preventing constant-foldin=
g. */
> +       generic___set_bit((__force int)bit, bitmap);
>  }
>
>  /* Use when VMA is not part of the VMA tree and needs no locking */
> @@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma=
_flags_t flags,
>  {
>         int i;
>
> +       /* Unroll so the compiler can constant-fold. */
> +       unrolled_full
>         for (i =3D 0; i < count; i++)
>                 vma_flags_set_flag(&flags, bits[i]);
>         return flags;
> diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/includ=
e/stubs.h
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


--=20
Thanks,
~Nick Desaulniers
