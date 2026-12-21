Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887014;
	b=VvTlFXgKzK2Hn/vRkAiGBqhKoVI372Tjs+VXBspF8OaN/5U1Lfa0ZqiKOqn7EEZId/ZW
	 AJHwGxUQw/QEoTURU9ZhveZ0ep0nMaOJFHZcJezVP9aFQkRkjkDtytGDztLwMVC81c1+n
	 /VonUF6Znm/8bv+FiLng3pg5qyzsIElONDbkaEunxDKFh4C3gCrKA66SeEz4VSQbGC6Rx
	 ddlPBvjuLvIbgdAIM0ElK5G11nGTGj0vJqTmjTIGMyh8iG0V/+VBkkMbcA7GvyXAvoaPp
	 oyVFj8mPhD6LrwcjJb2RsgvVSiNsPWJsctgEtTpy19HljrGR/15fHawycESKGo8JrDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
	b=3Fi6CGjwwwCamhiecrkIbmdXPOX3MLcQZn6Gyljc4BXQ0zlBhMRR+ll+nQaEJ1tI/Nv4
	 j9sTGkQPKteMKF/QmWWjlP6Nm4/E/GBd8AglGI27fyRncAEEjWY97yqphvGAzjHd5224o
	 bhdkKmu4qMSaf9FmosZjULfNMFpG6TwTlQpNF8KJm1p7A9NZmFlGTHMB1D6rWjJ6P0GIB
	 LcJ1CFqx3Nqf54racYFsYfXW1aASvTnEkvyWrnQr/rQWZPsDqN/K7YF4nJd4zrmE6sXf/
	 ZmGJagrtDfkcqqjgAmIo/0XE7UBfQc2q6axbSFO22fOurxC/VQeaAtEoOBouS9VF34Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ilyJ4EEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8070606A336
	for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 21:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8070606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ilyJ4EEm
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9a19d36d2caso15043241.0
        for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 13:03:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797887013; cv=none;
        d=google.com; s=arc-20260327;
        b=PZgtKe9cZiLEU8CAyld+S+BNcDfuZBxUnamoAMr+/zny8tvV7+vxUTeSPx1dL8QqTj
         1Y4jOwkBijGL5NJgioyzPfBjkUARVMfvJrIxgeEpgdpDzFfq1ceyL6t9fxogrWNxpVg4
         N90hfFoRf54lLHhsPf9IrKk7yGgYRQ2njAEA1NYYlX6f4HE4+6G1mIcrTmKlHPCOAZIp
         CH2tPIjMTTH1G7lfEw2DTAa3U+immpYM8woh3HL+xwGaaSfzA+6yr226iXfMs2FBlU7b
         nJZn/uL/nOk/u691c1SKCj/qzqBaN7T5imD4cQVqfyJp+w1UvZ09e61Qhc5Fn9ozIMMc
         p4gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        fh=7jBos+B992Dif8J2yybaxoN0NED661ZnQJu86/4j0Dk=;
        b=Dqcx58hAx4cjxO2ADHbNXfjjwbx78+CF6+ImyyCMhqwjBxt++MJtxcO6dsCVGBd8me
         BqxfMdMLjBlPDEComieSoVoUO3rOrdKT+/QefrTUh4Zh43Davl1/gSCxeAib6luY9nlE
         kQqg55sv/x2bbD+M6EEHE0BXuq1TTxsw9hRToxFihk4aAtVC/sa7e5VwcuzJ8MkfnLkB
         wYKBoX2ufIHAEcxyFxDzoSOkPwpzvXI627UTiCnCopwnWHa/yJDoEtkGkErgnbGe3iXy
         A4X+mv8Kb+tAhzHVp7nAwDNwvxIiO6h3eta2SGin5xvv6ZpMQ+fuvZfkSYJdN+KUCEHk
         1Hpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887013; x=1798491813; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        b=ilyJ4EEmvghEH0OnYZSRfvO0nZOU1/rkzOfDh3l8GZjB1PkdCr2q8BbuxGzCtaEmvN
         WNXHSQoHZjb6XYyANyGCKoOIiJcdPIJB42yi86rq5MQnYDKa0a8SQhDqFA0Ry9HI7XHq
         p7IOA6SxDm6zWkElzlV4PdeaDB6mb8zhJb8D0vbNWMoApKsmcrml2EfF+/F72skLvMF7
         /3zPbs4cWZ+px0UJ6mfPM53UqC48TEMRkC9s08DELIxxRYtg43yTT1uy9h49OkeOPGvc
         0z5YDECCyOJtgZLKcYMOUilccgnx1UVaSOwbY2JMk48iFpu+8gycSIkTJHqoN3pzOJhe
         CEGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887013; x=1798491813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuzIRbOi17hiiXNmz52sinWAXzaI57oklMIPCW4AgRo=;
        b=xgEmqltK2r2bVGeDkjfqfXpJg1UPsQXN5f4oIlgQmZ1m9fLQN50QUKsV21zYAyeqOv
         d0BdYfxLoRas+j7emNqgiRGpQjMCcbdv4jTavF6nP2ed1YI4HWoCy0AHtE+1KGar9ggR
         c0Ds5TL5RePinNhQasUVtha1p8JBIldN5CxfpqyhWHfIYAxwmQ1cX1bF8u1xrq0YuPE/
         8ORLTS7Ymh/9NwmK/NdSUGUKpbVWr/MTrVGM9JK96ByvizJH2hNcegftGQLTXo0cH+DY
         oluThRZYxs5XT9n+ipPj5EdFyAiRqQ8FgQuutsivACCds5KLrnFJ9GVVNzEtMY5UgAVj
         RUyw==
X-Forwarded-Encrypted: i=1; AL+hErFyCLfrKRr65e9PS+7zmyhYEn84xzKrLfL5a6fMsDuupLQskTVv2nIiEZd8aTo4KXrK0VsB@lists.linux.dev
X-Gm-Message-State: AB4q+uEm4a41e6X70J57p3uzFk6Lnem4q9FHUDbj0jUhSmJ057mSgYDA
	RpPtdorDponpYlP88LaxtdiI4fdZe+0zK2h9ftT9tR49yagmfrsAnlJG9KB/Zw4BvHuYM8VdnoT
	CvjPqj4pnu56cSktmGA4wLvgT7xFcCdfFNvWpMR9n
X-Gm-Gg: AZFdTZdGPZbYGP54l37olEZLlh423QpuvdlVb3atTvMd+yhf+baNSTrf+d4kkXXla1p
	nW5pd/TmjY5ovMyJe1r95VDjzRnIRG7ycsyjQzmR+MYiHKUC4y4Amq4SRKkdCRVsXdvIewqhBuZ
	g2Q7Lb/1QGlVYrx7l1kpdp6MdlPM9T92Eb3Xa3mDbmfr0WMVZC7LQwI5U1CnP409scAKKIbUs8y
	I+bbnNxnZT0+270bacUYb/TcoWc/O8xACfIlG4GGOiHz/b6E/fAWo2tgeBaBjRpFW0IhEroXkUU
	NC2kiQlAhvuzgUrxg4GhnalmJNe0HT+pLi3J0XHIXq6g5V7RqFw6mwtMJxk193w7fhfnkraBgCR
	+kGqZIURJDXdVtFWIwO5WuCCKw/Zj13rLSJkZYagmSuzLlnmALpEZK1WZxeSToO/dappcqjp7MF
	vXtwh95woRAcZqq2fkBwz/8V6gj5tVKjoqpBOB
X-Received: by 2002:a05:6122:3d04:b0:5f1:9e8e:f117 with SMTP id
 71dfb90a1353d-5f1d89440c8mr2918676e0c.9.1797887011735; Mon, 21 Dec 2026
 13:03:31 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219013417.3965790-1-kees@kernel.org>
In-Reply-To: <20261219013417.3965790-1-kees@kernel.org>
From: Justin Stitt <justinstitt@google.com>
Date: Mon, 21 Dec 2026 13:03:20 -0800
X-Gm-Features: Aa3M54pPM5XiDXUrfAor8tTPhMYJrdI0b4LhOUSOBU2WiLVjcELhp-ymtREwMog
Message-ID: <CAFhGd8pxc0-T1_g52x+wY+B5tUkCCpEkyJ2o4kubimGJtb=fOA@mail.gmail.com>
Subject: Re: [PATCH v2] ubsan: Allow individual sanitizers to trap
To: Kees Cook <kees@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nicolas Schier <nsc@kernel.org>, 
	Marco Elver <elver@google.com>, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, 
	Mark Rutland <mark.rutland@arm.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, linux-kbuild@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 8:56=E2=80=AFPM Kees Cook <kees@kernel.org> wrote:
>
> Enabling sanitizers for a given workload tends to be a progressive
> effort across each kind of misbehavior, and have different coverage
> properties. In particular, I'd like to have bounds checks trap without
> losing the warnings about shifts, but the only choices are to trap on
> shifts too, or not to enforce neither.
>
> Add UBSAN_BOUNDS_TRAP, UBSAN_SHIFT_TRAP, UBSAN_DIV_ZERO_TRAP,
> UBSAN_BOOL_TRAP, and UBSAN_ENUM_TRAP, which each make one sanitizer trap
> while the others keep warning:
>
>         # CONFIG_UBSAN_TRAP is not set
>         CONFIG_UBSAN_BOUNDS=3Dy
>         CONFIG_UBSAN_BOUNDS_TRAP=3Dy
>         CONFIG_UBSAN_SHIFT=3Dy
>
> UBSAN_TRAP=3Dy still means that everything traps, and hides the new
> options, as WERROR hides DRM_WERROR. Like UBSAN_TRAP, they are
> unavailable with COMPILE_TEST, so allmodconfig is built as before. They
> need -fsanitize-trap=3D, which means Clang, or GCC 13 or later.
>
> The other sanitizers get no such option: UBSAN_UNREACHABLE already
> panics, UBSAN_ALIGNMENT is deliberately kept from trapping, and
> UBSAN_INTEGER_WRAP is still marked BROKEN.
>
> Have the new options and UBSAN_TRAP select a hidden UBSAN_ANY_TRAP,
> which enables the decoding of Clang's traps on x86 and arm64. Enable the
> trap-only UBSAN_LOCAL_BOUNDS with UBSAN_BOUNDS_TRAP too, teach LKDTM
> about that option, and keep debug.config from trapping.
>
> Tested in QEMU on x86_64 and arm64, with Clang 23 and GCC 16, using
> lib/test_ubsan.c, LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS, and
> a module that trips one sanitizer at a time. Each option makes only its
> own sanitizer trap. (Only Clang emitted an enum check, and
> UBSAN_DIV_ZERO needs GCC.) With UBSAN_TRAP=3Dy, vmlinux is unchanged apar=
t
> from LKDTM.
>
> Written with an LLM's help.
>
> Suggested-by: Nathan Chancellor <nathan@kernel.org>
> Link: https://lore.kernel.org/all/20261219000602.GB1622007@ax162/
> Signed-off-by: Kees Cook <kees@kernel.org>

Reviewed-by: Justin Stitt <justinstitt@google.com>

> ---
> v2:
> - Give each sanitizer an option to trap, instead of one to warn despite
>   UBSAN_TRAP (Nathan Chancellor)
> - Say who wants this (me), and why :)
> v1: https://lore.kernel.org/all/20261217110524.2799846-1-kees@kernel.org/
>
>  arch/arm64/kernel/debug-monitors.c |  2 +-
>  arch/arm64/kernel/traps.c          |  2 +-
>  arch/x86/kernel/traps.c            |  2 +-
>  drivers/misc/lkdtm/bugs.c          | 24 ++++++-----
>  include/linux/ubsan.h              |  2 +-
>  kernel/configs/debug.config        |  4 ++
>  lib/Kconfig.ubsan                  | 67 +++++++++++++++++++++++++++++-
>  lib/ubsan.c                        |  2 +-
>  scripts/Makefile.ubsan             |  7 ++++
>  9 files changed, 95 insertions(+), 17 deletions(-)
>
> diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug=
-monitors.c
> index e271fbac5f827..e6fe7ee6645ed 100644
> --- a/arch/arm64/kernel/debug-monitors.c
> +++ b/arch/arm64/kernel/debug-monitors.c
> @@ -219,7 +219,7 @@ static int call_el1_break_hook(struct pt_regs *regs, =
unsigned long esr)
>                 (esr_brk_comment(esr) & ~KASAN_BRK_MASK) =3D=3D KASAN_BRK=
_IMM)
>                 return kasan_brk_handler(regs, esr);
>
> -       if (IS_ENABLED(CONFIG_UBSAN_TRAP) && esr_is_ubsan_brk(esr))
> +       if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP) && esr_is_ubsan_brk(esr))
>                 return ubsan_brk_handler(regs, esr);
>
>         if (IS_ENABLED(CONFIG_KGDB)) {
> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index d6391ab20db38..05519f75606ee 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -1096,7 +1096,7 @@ int kasan_brk_handler(struct pt_regs *regs, unsigne=
d long esr)
>  }
>  #endif
>
> -#ifdef CONFIG_UBSAN_TRAP
> +#ifdef CONFIG_UBSAN_ANY_TRAP
>  int ubsan_brk_handler(struct pt_regs *regs, unsigned long esr)
>  {
>         die(report_ubsan_failure(esr & UBSAN_BRK_MASK), regs, esr);
> diff --git a/arch/x86/kernel/traps.c b/arch/x86/kernel/traps.c
> index 30aa8369957e9..c25e04b71bcba 100644
> --- a/arch/x86/kernel/traps.c
> +++ b/arch/x86/kernel/traps.c
> @@ -448,7 +448,7 @@ noinstr bool handle_bug(struct pt_regs *regs)
>                 break;
>
>         case BUG_UD1_UBSAN:
> -               if (IS_ENABLED(CONFIG_UBSAN_TRAP)) {
> +               if (IS_ENABLED(CONFIG_UBSAN_ANY_TRAP)) {
>                         pr_crit("%s at %pS\n",
>                                 report_ubsan_failure(ud_imm),
>                                 (void *)regs->ip);
> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..fc0d162dda1f8 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c
> @@ -414,6 +414,17 @@ static void lkdtm_OVERFLOW_UNSIGNED(void)
>         ignored =3D value;
>  }
>
> +static void pr_expected_bounds_config(void)
> +{
> +       if (!IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       else if (IS_ENABLED(CONFIG_UBSAN_TRAP) ||
> +                !IS_ENABLED(CONFIG_CC_HAS_SANITIZE_TRAP))
> +               pr_expected_config(CONFIG_UBSAN_TRAP);
> +       else
> +               pr_expected_config(CONFIG_UBSAN_BOUNDS_TRAP);
> +}
> +
>  /* Intentionally using unannotated flex array definition. */
>  struct array_bounds_flex_array {
>         int one;
> @@ -460,10 +471,7 @@ static void lkdtm_ARRAY_BOUNDS(void)
>         kfree(not_checked);
>         kfree(checked);
>         pr_err("FAIL: survived array bounds overflow!\n");
> -       if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
> -       else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +       pr_expected_bounds_config();
>  }
>
>  struct lkdtm_cb_fam {
> @@ -502,10 +510,8 @@ static void lkdtm_FAM_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY))
>                 pr_warn("This is expected since this %s was built with a =
compiler that does not support __counted_by\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  struct lkdtm_extra {
> @@ -577,10 +583,8 @@ static void lkdtm_PTR_BOUNDS(void)
>         if (!IS_ENABLED(CONFIG_CC_HAS_COUNTED_BY_PTR))
>                 pr_warn("This is expected since this %s was built with a =
compiler that does not support __counted_by_ptr\n",
>                         lkdtm_kernel_info);
> -       else if (IS_ENABLED(CONFIG_UBSAN_BOUNDS))
> -               pr_expected_config(CONFIG_UBSAN_TRAP);
>         else
> -               pr_expected_config(CONFIG_UBSAN_BOUNDS);
> +               pr_expected_bounds_config();
>  }
>
>  static void lkdtm_CORRUPT_LIST_ADD(void)
> diff --git a/include/linux/ubsan.h b/include/linux/ubsan.h
> index 3ab8d38aedb8d..e0c787b226930 100644
> --- a/include/linux/ubsan.h
> +++ b/include/linux/ubsan.h
> @@ -2,7 +2,7 @@
>  #ifndef _LINUX_UBSAN_H
>  #define _LINUX_UBSAN_H
>
> -#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
> +#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
>  const char *report_ubsan_failure(u32 check_type);
>  #else
>  static inline const char *report_ubsan_failure(u32 check_type)
> diff --git a/kernel/configs/debug.config b/kernel/configs/debug.config
> index ac878669c1936..7ec68d2cfefed 100644
> --- a/kernel/configs/debug.config
> +++ b/kernel/configs/debug.config
> @@ -27,7 +27,11 @@ CONFIG_SECTION_MISMATCH_WARN_ONLY=3Dy
>  # Generic Kernel Debugging Instruments
>  #
>  # CONFIG_UBSAN_ALIGNMENT is not set
> +# CONFIG_UBSAN_BOOL_TRAP is not set
> +# CONFIG_UBSAN_BOUNDS_TRAP is not set
>  # CONFIG_UBSAN_DIV_ZERO is not set
> +# CONFIG_UBSAN_ENUM_TRAP is not set
> +# CONFIG_UBSAN_SHIFT_TRAP is not set
>  # CONFIG_UBSAN_TRAP is not set
>  CONFIG_DEBUG_FS=3Dy
>  CONFIG_DEBUG_FS_ALLOW_ALL=3Dy
> diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
> index 1ecaae7064d2a..d20084927943e 100644
> --- a/lib/Kconfig.ubsan
> +++ b/lib/Kconfig.ubsan
> @@ -13,9 +13,16 @@ menuconfig UBSAN
>
>  if UBSAN
>
> +config UBSAN_ANY_TRAP
> +       bool
> +       help
> +         Selected by UBSAN_TRAP and by the options that make a single
> +         Sanitizer trap, to build the code that reports which one failed=
.
> +
>  config UBSAN_TRAP
>         bool "Abort on Sanitizer warnings (smaller kernel but less verbos=
e)"
>         depends on !COMPILE_TEST
> +       select UBSAN_ANY_TRAP
>         help
>           Building kernels with Sanitizer features enabled tends to grow
>           the kernel size by around 5%, due to adding all the debugging
> @@ -35,6 +42,16 @@ config UBSAN_TRAP
>           out the details of a UBSAN violation. It makes the kernel log
>           output less useful for bug reports.
>
> +         This option makes every enabled Sanitizer trap. To have only so=
me
> +         of them trap, say N here and enable their own options, such as
> +         UBSAN_BOUNDS_TRAP. Those need Clang, or GCC 13 or later.
> +
> +config CC_HAS_SANITIZE_TRAP
> +       def_bool $(cc-option,-fsanitize-trap=3Dundefined)
> +       help
> +         The -fsanitize-trap=3D option chooses which Sanitizers trap. GC=
C
> +         before version 13 can only make all of them trap, or none.
> +
>  config CC_HAS_UBSAN_BOUNDS_STRICT
>         def_bool $(cc-option,-fsanitize=3Dbounds-strict)
>         help
> @@ -78,13 +95,14 @@ config UBSAN_ARRAY_BOUNDS
>           the correct options in Makefile.ubsan.
>
>  config UBSAN_LOCAL_BOUNDS
> -       def_bool UBSAN_ARRAY_BOUNDS && UBSAN_TRAP
> +       def_bool UBSAN_ARRAY_BOUNDS && (UBSAN_TRAP || UBSAN_BOUNDS_TRAP)
>         help
>           This option enables Clang's -fsanitize=3Dlocal-bounds which tra=
ps
>           when an access through a pointer that is derived from an object
>           of a statically-known size, where an added offset (which may no=
t
>           be known statically) is out-of-bounds. Since this option is
> -         trap-only, it depends on CONFIG_UBSAN_TRAP.
> +         trap-only, it depends on CONFIG_UBSAN_TRAP or
> +         CONFIG_UBSAN_BOUNDS_TRAP.
>
>  config UBSAN_SHIFT
>         bool "Perform checking for bit-shift overflows"
> @@ -160,6 +178,51 @@ config UBSAN_ALIGNMENT
>           Enabling this option on architectures that support unaligned
>           accesses may produce a lot of false positives.
>
> +if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
> +
> +config UBSAN_BOUNDS_TRAP
> +       bool "Abort on out of bounds array indexes"
> +       depends on UBSAN_BOUNDS
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an out of bounds array index, instead of warning and th=
en
> +         performing the access. With Clang, this also enables
> +         UBSAN_LOCAL_BOUNDS. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_SHIFT_TRAP
> +       bool "Abort on bit-shift overflows"
> +       depends on UBSAN_SHIFT
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on a bit-shift overflow, instead of warning. See UBSAN_TRA=
P
> +         for the trade-offs.
> +
> +config UBSAN_DIV_ZERO_TRAP
> +       bool "Abort on integer divide-by-zero"
> +       depends on UBSAN_DIV_ZERO
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on an integer division by zero, instead of warning. See
> +         UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_BOOL_TRAP
> +       bool "Abort on non-boolean values used as boolean"
> +       depends on UBSAN_BOOL
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a boolean that is neither 0 nor 1, instead of
> +         warning. See UBSAN_TRAP for the trade-offs.
> +
> +config UBSAN_ENUM_TRAP
> +       bool "Abort on out of bounds enum values"
> +       depends on UBSAN_ENUM
> +       select UBSAN_ANY_TRAP
> +       help
> +         Trap on loading a value outside the range of its enum, instead =
of
> +         warning. See UBSAN_TRAP for the trade-offs.
> +
> +endif  # if CC_HAS_SANITIZE_TRAP && !UBSAN_TRAP && !COMPILE_TEST
> +
>  config TEST_UBSAN
>         tristate "Module for testing for undefined behavior detection"
>         depends on m
> diff --git a/lib/ubsan.c b/lib/ubsan.c
> index 456e3dd8f4ea8..05bbc0ad795dc 100644
> --- a/lib/ubsan.c
> +++ b/lib/ubsan.c
> @@ -19,7 +19,7 @@
>
>  #include "ubsan.h"
>
> -#if defined(CONFIG_UBSAN_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
> +#if defined(CONFIG_UBSAN_ANY_TRAP) || defined(CONFIG_UBSAN_KVM_EL2)
>  /*
>   * Only include matches for UBSAN checks that are actually compiled in.
>   * The mappings of struct SanitizerKind (the -fsanitize=3Dxxx args) to
> diff --git a/scripts/Makefile.ubsan b/scripts/Makefile.ubsan
> index 734a102e6b561..de8cdd69920ac 100644
> --- a/scripts/Makefile.ubsan
> +++ b/scripts/Makefile.ubsan
> @@ -15,6 +15,13 @@ ubsan-cflags-$(CONFIG_UBSAN_BOOL)            +=3D -fsa=
nitize=3Dbool
>  ubsan-cflags-$(CONFIG_UBSAN_ENUM)              +=3D -fsanitize=3Denum
>  ubsan-cflags-$(CONFIG_UBSAN_TRAP)              +=3D $(CFLAGS_UBSAN_TRAP)
>
> +# Without UBSAN_TRAP, each sanitizer can be made to trap on its own.
> +ubsan-cflags-$(CONFIG_UBSAN_BOUNDS_TRAP)       +=3D -fsanitize-trap=3Dbo=
unds
> +ubsan-cflags-$(CONFIG_UBSAN_SHIFT_TRAP)                +=3D -fsanitize-t=
rap=3Dshift
> +ubsan-cflags-$(CONFIG_UBSAN_DIV_ZERO_TRAP)     +=3D -fsanitize-trap=3Din=
teger-divide-by-zero
> +ubsan-cflags-$(CONFIG_UBSAN_BOOL_TRAP)         +=3D -fsanitize-trap=3Dbo=
ol
> +ubsan-cflags-$(CONFIG_UBSAN_ENUM_TRAP)         +=3D -fsanitize-trap=3Den=
um
> +
>  export CFLAGS_UBSAN :=3D $(ubsan-cflags-y)
>
>  ubsan-integer-wrap-cflags-$(CONFIG_UBSAN_INTEGER_WRAP)     +=3D  \
>
> base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b

Thanks
Justin
