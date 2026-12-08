Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750011;
	b=SuJKiOvrV6Wa2bTIh2Cwrr+r8NOSI45JmJMcKgws7sidgU/VPig1aOBzyGde5DudB2jS
	 lzoXL5qTMWyNB4itreBucadfdhxP+O9f/zY7iAsqjfor7uVkK63XHrIuCByuFQjWaCW6+
	 NfUQQ5bJCXDxIokvHZwnjwU/BhNF9tL6ks4ZSEnVfIuJiZ3pXiH+JOEH9LTrYd4i2jZTy
	 XTUs8n2nx5UPjfExGMgB8zOVLKPdwS0LZHmG3uG/hQrz1swHVZsumW4BnQ//rTdZKgSxs
	 6sHsIrfNMiHGgPW5ItNJwE9GVnIOZAC4nMw9iNNimHLhw2NKxlVW9sdLRkg2A8Y0XsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
	b=W63aoMZR2OHIHXy2grTnuydViQoDRb3a4VWqS4Z0DX+dcdRFZwMbsuGNGZ+GMPf9C/yX
	 jcRQqf3oLiK2fULbiiG/m4X1HkX3KPU13zAZpeV7REXdGK0L2s5VEpxXiheIG4HqrGPyg
	 tuL9ihxLdnba/ht2A/3NYWirQ6AnwlAYtz/QCX/wk+0pmQDWm0BRPjNN3CasLFCxCVMlr
	 HexiLrt1Rbnlv+JVFD/lXLX/7z3hekk00Bbxg0iXgfvFUuZhlqA9JolljJwL1fdUs/Aiw
	 ss6xxWScOc1AIj494EgTLQezEhEpNzQqSjY3mkA7hYHvCXu81pBAxiVAQQREMkQ7Eag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A9KNIUqp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A437D606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 17:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A437D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A9KNIUqp
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3649c88.0
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 09:13:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750010; cv=none;
        d=google.com; s=arc-20260327;
        b=fdk2KG7j6JfsgT9IarVw0V95RQDpEQbpyMy4L/KoA6tjEdWtZTdIZv2cgFQ7uTFqsr
         YgSQs040Q5NNecspx6YN8BV7rt7FvyuaReW4jgI4XwdTvEs63xLnpWgNVjgozjYLkD6q
         bDPp/Sh+XzQiKTWQEd8dsk4WVt4p3hhfcig9kdOJN8+hcACC83Ex7725uMidmL8cn8s4
         D7aUpCDIBMWyHqfvqpiAj1sm0TC26svHvoF9/HdZA9ovxzkH2QeXaClbuaOlLyL/dtzT
         nNosrtP/Dthrm3VphnmAsNFEjMFIhvb4nJ9xVUg8zfsdPvmL7MFEPnUKsmp4NOIc0fZp
         HUuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        fh=WTnMp+weVAe3cwO6y7IYNcGMTEf6mJWQEPKGQseAB6w=;
        b=cNiGV8ZxAjwB9EC4NUpB1OaMqvuKaEdeF9UOH24yO5B2iuph/MMVm2ud3e6TyKgtc8
         qmSeBn+F2IjDsozHXhR5MY5VdDuGVn6MU3i0Y33up7MV570G476/ZhLi9GuO9mAng08c
         4+5v+srHaYlE9Q7BhqeUs2Np3hd5NWdR4i0bxHLbd3cVzuMHPduWDmByG07kWNr+S6gp
         JjuDE1d9CiLaJCJmvXPygXspxzHp0b9ZEo6MIVcQgCYCgTho0V4cktflCOjoK2nqX0Ap
         Mlo6iiZBaAi+gulDLGpa0BoJBge8FH+cUVl6QHJ6iQIRGdMF69tvuenDj0kAFZc7jyob
         kANQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796750010; x=1797354810; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=A9KNIUqpHcs9YOO8MFp1620Z+oPeUevDkucqk77Ff/bXFHQ3H/VaMcOL1KV2CcBrzJ
         1PRSoJeHk3XC955AxK2L8QRB5GLJj1bxGLxZ8VGQi7+DynD+vK3w3FyA69npmSvJrvve
         V6732JbOtjUPnBJuzJSaxZ41/JH15bmIdGgojwbw3LZQdgimJPjbZP+DvCA2DgLdvqcF
         ig/Yt2uLwo3Nxp2s67EdVg7EaGOK0vmTtgNP6O7cjVKvjYoacQrzKcxceOj90nHo8ZwB
         ZHCSFdd1AVLWXptMUJgS8XrNCYqxwNzKb5ZQHowaqSR4TTM7QqqN8D8yb8qByXMyN9yk
         eLRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750010; x=1797354810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UMYKYYxmnG3PDVrgTVRowziHxp6X7oEE/kMNqWmRLZk=;
        b=RNBbwtPCyODXgQqXolYkIkrOYaRqCOzsGvsFyyw4jQQXRbEQcsbtKuPnoGhfUtLQHO
         z7Fievx41wETCsF9hQ6gSH6LXUN0U60deDl0acV4GRxJT/Z0Vz5BdTDUz323M2oux0un
         08QuB0IbLRM8w+uBv94yMDTshPRBe4CWt0root6N9qSs5hPYXMkf+ILpacJzqUpfXXyZ
         nyc39U52w3Wwar9gjrGPVvxQHmdjy8tikgWgVrMx11OAVQPtX027XOHqL4ViNOarK5Vj
         nCX/8x8SNR/e3pxvU25q3q8SmbmSoR1yrJ+Lw8Bthgp9p+6M3BT9Bp9K10Ry+3LxloMR
         0aNg==
X-Forwarded-Encrypted: i=1; AL+hErGTMEAOA8HCMJbqOUkDOCWpzoTkvsUfM7xw5fsVNDlNbLYI0+TrmEu9zdp6W41ZuSHlwnYi@lists.linux.dev
X-Gm-Message-State: APuU4Z9BtzHXUrxBQkRUA97U8EzZtng9kEwhpKgikPJr5yYgYBD5LWsB
	ZCn619I9fBdyN3OPxrLuCFydgdAFrsUzZ/Nlp55oRxj0STFPgmRvCsqbLGfYz850SDHs7lpaBfh
	CckdEQ53DbjR1UqNKJJmdpmktTs53M4ZIMM98bwoi
X-Gm-Gg: AZFdTZfUJgIud8jxG8G6zXR111t2vvOySHtCLL54HVan9vjL69pOavv0wQ3nCCsqagd
	BX4nZnIM+8s5Fkygj3mX0TbP+z+rTZPECyIa4tf7AQcLKpcWGVhwLuTBX8vbHHRTnaqt2xf+5cP
	sADYwrCCGrdPq1WX0Z47DVOrxd6CQRYMtRlUyOi9hKdKLJg0FSuyDGXXzNTBpxGBuIwrjkalLtc
	ol7pL94L1F6Y1OENEcayzGlzPe+8mdYUfRTzsngXlneo/yGgTI8gGNdoPUykHZYmV+U+LpLs0Q3
	XSAoG9u6V706KBX8/3qSZ+gPzFIoODnZEN0UiCs5lg9cO/A3N53S+qF4gxjAVM5qri3lgu38lwr
	GlZIeW6WwxqXVPusjYx03SP6m1ooM+O4kJH28NOozYZGMaLh/8kZrcWWrOAsWMV7FlJgQGGF1Hr
	vGzIIhFjK3YscpFOGCW+KuhcFBEsIo0I90ZVnI9jJjN5iW/G7U4jU3QzqULeNn/tmlbIQJlbk8L
	tRFHzcbFztjoA+cas6nroZWxq4vpZ5NVlsS5jNNMM2NeSLYmb1GX4a/cg==
X-Received: by 2002:a05:7022:ea4b:b0:1b5:f642:c9a8 with SMTP id
 a92af1059eb24-1b5f642cbd0mr2294081c88.24.1796750008730; Tue, 08 Dec 2026
 09:13:28 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202193116.982004-1-weihsu@google.com>
In-Reply-To: <20261202193116.982004-1-weihsu@google.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 8 Dec 2026 09:13:14 -0800
X-Gm-Features: Aa3M54rlOL6peGnAMq_12DK-34Qh3WHWg5FyyZGuzfUbuWeiuSJ_dlnVK5df-Mg
Message-ID: <CAKwvOdnmPU-gsyD88N0TQE7gSVNFtAgitSSkghRLKn5opY=vhg@mail.gmail.com>
Subject: Re: [PATCH v2] ARM: stacktrace: Fix Clang frame pointer upper bound
 and alignment check
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:31=E2=80=AFAM Wei-chung Hsu <weihsu@google.com> w=
rote:
>
> When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
> (CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
> at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
> bytes [fp, fp + 7].
>
> However, frame_pointer_check() copied the GCC upper-bound check
> (fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4)=
.
> It also does not verify 4-byte alignment of fp.
>
> With CONFIG_VMAP_STACK=3Dy, if an interrupt or lockdep trace_hardirqs_on(=
)
> unwinds through hand-written assembly that uses r11 (fp) as a scratch
> pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
> top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
> 0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
> subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
> VMAP_STACK guard page:
>
>   Unable to handle kernel paging request at virtual address f554c000
>   Internal error: Oops: 207 [#1] SMP ARM
>   PC is at walk_stackframe+0x11c/0x17c
>    walk_stackframe from return_address+0x6c/0xa8
>    return_address from trace_hardirqs_on+0x158/0x1e8
>    trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500
>
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) before the
> call_with_stack() pc check (call_with_stack() always keeps fp 4-byte
> aligned on both Clang and GCC), and tighten the Clang upper bound to
> fp > high - 8 so both *(fp) and *(fp + 4) stay strictly within
> [low, high).
>
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kerne=
ls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
> Changes in v2:
> - Move the !IS_ALIGNED(fp, 4) check before the call_with_stack() pc check
>   with its own comment (per Nick Desaulniers). Dropped Prasanna's v1
>   Reviewed-by due to the control-flow reorder.
> - Add Cc: stable@vger.kernel.org (per Nick Desaulniers).
> - Verified call_with_stack() in arch/arm/lib/call_with_stack.S maintains
>   4-byte fp alignment on both Clang and GCC.
> - Will submit to Russell King's ARM patch tracker after list review.
>
> Link to v1: https://lore.kernel.org/all/20261130232454.176395-1-weihsu@go=
ogle.com/
>
>  arch/arm/kernel/stacktrace.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3..dae8ac614 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -50,6 +50,10 @@ static int frame_pointer_check(struct stackframe *fram=
e)
>         unsigned long fp =3D frame->fp;
>         unsigned long pc =3D frame->pc;
>
> +       /* check current frame pointer is 4-byte aligned */
> +       if (!IS_ALIGNED(fp, 4))
> +               return -EINVAL;
> +
>         /*
>          * call_with_stack() is the only place we allow SP to jump from o=
ne
>          * stack to another, with FP and SP pointing to different stacks,
> @@ -65,7 +69,7 @@ static int frame_pointer_check(struct stackframe *frame=
)
>
>         /* check current frame pointer is within bounds */
>  #ifdef CONFIG_CC_IS_CLANG
> -       if (fp < low + 4 || fp > high - 4)
> +       if (fp < low + 4 || fp > high - 8)
>                 return -EINVAL;
>  #else
>         if (fp < low + 12 || fp > high - 4)
> --
> 2.56.1.915.g69d5ec7298-goog
>


--=20
Thanks,
~Nick Desaulniers
