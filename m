Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419515;
	b=nbcldoNjngwflyEUCNNKUPoarbR+MFBENpQAQBr6a4FGwnqe9dNeIy8piGxuD9rQr3m3
	 yAHOwuII2HkBg2wenrh4dl4/SyTlfG1o1CPFVc6IXAmfzvaZGWyVJ7bozQ2GoV9R5VC3k
	 +VTsAcC0UJIxTlAro3G+CUjLsHObp5TL7tdP3S6RI/lUEUthh8p5R4x8Ru3oSU4LhJfqM
	 fkpzBlEsF8F6YTb6n7YvC5aQZGtg0JIaB5dvYyjazwCUTwTmIXSKRCsnpzkHQbcRBh0cS
	 pHbVhqo+id1EdVu8DWz+WxMt/EzTlgz4VUQ4xrv1fiVVq6mDxMUYF3nqtci0FeMejyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
	b=DQUsoiBWgZoTiRCWEBVvMJVoYBXtgA+gtaR1k7V9EA0VbxVsVA9HxLGvm3v7TaOgteI5
	 LX2J95zJb3XHiyKCLmLZxixgufEssRGMBWaMIJI6I2lk3atSdda6t6im/8RG7pYzhZTAV
	 YsqYoheoPb+fmvyxYUnbBZ8rU1zTYcuWQ61f31r6iQIrW7+ZG/uFA6JI8YSPGixXKKSXD
	 YwvScyCVUBgFCRztwEflVd+Degy9xUk4iJ8ul6KEmOwKoa5PDRxaLrs5tzES0USEiYw4G
	 tIXdCcLYSIG0Hu/uNCIMvVhjXyQccCY3ohnjRnLGY6CPwdb/PtokFJF6ZtXo1SGMj2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gOOlKkJO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9814606A321
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 11:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9814606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gOOlKkJO
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso1033321eaf.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 03:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797419514; cv=none;
        d=google.com; s=arc-20260327;
        b=sajqClwX6I26DL4MDOQXWFgHDtr7Q94tkTILHE58/JWsURUImHBKOnidfBo62p8cr9
         nKgGc59YBOyg+hK7jJYR6jsVrEZUdoT8PSbXkltg/TyJ3rNWzuBYkVZtzf0uKO9Nvtsu
         PfcKzw1gle7XwaMo6hHVPAkabTjcvRPosKsF23aKvH/HVVmW9g29bNhdNbp+cyFXhzzI
         x2E2baathnDxa/9g3K56aoEdu8qZsKmSl/q925E3yrY+GlJ+3RqcbYb+9uR7+zY7VP+w
         3Pi3ImSF16CE3lQUUFV/md57xm+4TuY4ZXa1V8/BkDlYmDv/0c9PAB0yTvfgZza8oSmW
         XfDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        fh=d+rrG0vak0DAHBbggk3IRTXlepIYqdYbSfgI/LUGAp8=;
        b=KX3tKwBg2toE2ofjQmFXX2StqrLhZhn4W+iCzVjpZOEvEDiZpcWsfGppWFPnzkvy28
         yYfngOYAW57NINC6U/JtuHdh2yOox0T7MFQzSu8SIafKyi32idhSVQvT5CNGuntvyVHo
         6cBfUOng1HUocZvrGxhKjMFjBOquC0iHDGIT3H0+XjybUy0XdKvmP5EVGm3w8rUZLMz5
         YsuusJefn+4+KqArPuSc70QIwfQPNwtUWf9oFUjkprQI7sraaFn3cyavTXZKLGtKV3yv
         E9bjrzm6B7UuKhT4aXIy1KniutDJHRfIiKVMO4wAP9WU/un4eP0p5jzms9OuNSp/QGS0
         ysgw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797419514; x=1798024314; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=gOOlKkJOFmdaVMtujOTD8D0qgvYMDwSMvO25jzGClPHaetigWuTdp91dGMP5Zh+Iq5
         q7fGqENZ58wqpNvr5l6jXtOm/xZ6qs9TSwLr2/dtshzDaWZcFA1p2TCNC2tPO7K4hY7K
         eYc8ifUZD5rJ6x7ZuHQF9iI0svygp8VIr2tasih5hO36j/sT8yJr8jbauJhkVlbJoaI/
         LgeVrNmuhDS11Kjfeu7EBuaSW6IiCcMgtS8wqya384OBVTOJrGotrvgI1UxWszpDnIQQ
         CrmGUwal7zHNQOL/DVwK2kCFzcv3T4TleFIzjgXediVasvxTRYTb12+pky1Z/ZccCcrP
         wjhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419514; x=1798024314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFoORtY584uKgiJurBUpkqxEGWD9t/t/e3xQlcwBrYU=;
        b=hHRyb2gjUKUofGQdDTYTJvsEIkW+LG8u0LP+aeIS5DsRZk+50atEqifLqwnp/LBjhx
         dp70EksN27UMH3F+C2TN1MfldaICsKnhjg+XTiKO/hmpFM5rOoabG/IbeXuDytsGQYMz
         uDS14YzBR3i1nN08Ia8zLcc+GQbcm2chbUoCnGB7hAisWCBHwnXkzbixzBRuCoxGoJsN
         biuerPWtjpTVv7WoozKw2y+/DgCYMoZVq9P/umtXaER8VfzhDSP/lu+2zAMC+xPTbEBL
         NjS1UjON85T3r4cwy8+RgnKAWiuLEJI0AjoO20Fql8MQ/n/HU4kdblh3l5adSvoa870+
         EAaw==
X-Forwarded-Encrypted: i=1; AL+hErFg6izj3kLwATgLTHXhfegZsuINkZucLyXfqBTuo6klDeUjKcrLTx9ilI23HPyHNqET19IJ@lists.linux.dev
X-Gm-Message-State: AB4q+uGLUPdPLWfb89u+7zg2wcGsdpI+FaxT8RF87v4QxWUAh0mKnLAf
	cbJM0X3jn+NmrO16y/2yEpaQFbd87G0tOKTPebM7M9hlIsVgVG9eSrd5hO+T8IeyF/TMV9srWbx
	ygsR/Ysl+5sWl+0YomUegOPPHnSNWCiBPXZxxYuoNqw==
X-Gm-Gg: AZFdTZcQPOzl9PCBO+AFR/+c7c5w/5p9joIV4BO3pn2m47J2KcfNJkF83ZRkE8a5cJi
	qHdMSxk8lqRdOMCTo72iq8zkznBjbb1UU0Yr9dyYt58UGRV9sPms4jWSzyFAUwc50Md7pCSPS9B
	rzXK+5pXFWla/QwZ6kHzAd9Ho0bz0PGv5RfT2MgtaEPjuHprmMeRIwXSbzTkwIpRA46JqXHVGvF
	93hCEPer3q+C7WVfmj50vTNHhcJppImmCqSrRJ0OyhXCuVd+JkYnnmm9zFwVm4BGa1Fm3jofnt0
	RWWJMsFIDnaClLOIAUdCPOjR7JI/AWV5mAfuqr/uknrQFLnjKZY/lawu+S15YYdzIjbX+YZlalN
	SoW8D8ufre+lExqEyUsOcIabJ4pNTEaloc0P4iqEqSRoaZYJR0LEqBsQ+Nk/y4R+b
X-Received: by 2002:a05:6820:a008:b0:6f5:467a:aedb with SMTP id
 006d021491bc7-71f57554d37mr1582985eaf.6.1797419513447; Wed, 16 Dec 2026
 03:11:53 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207023553.4591-9-cuiyunhui@bytedance.com>
 <20261208034923.62248-1-cuiyunhui@bytedance.com> <20261208090837.37fbdabf@pumpkin>
In-Reply-To: <20261208090837.37fbdabf@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 19:11:41 +0800
X-Gm-Features: Aa3M54qLKpMXhQ9BQ0mzv7mYQJWsrKgvVgJhUuXiNVDxFYvcWX4TP2MCs-otgPs
Message-ID: <CAEEQ3w=_5+BzuHK94doGyxK_DPgQyPbs2mXK_=eXetzJrAN3Sg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] riscv: clean up AMOCAS handling in
 this_cpu cmpxchg
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Tue, Dec 8, 2026 at 5:08=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Tue,  8 Dec 2026 11:49:23 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > The native-width and subword AMOCAS paths duplicate the per-CPU address
> > handling and operand constraints. This is a cleanup suggested in review=
,
> > with no functional change.
> >
> > Factor out the shared assembly while preserving the expected-value
> > input/output constraint and helper interfaces.
> >
> > Link: https://sashiko.dev/#/patchset/20261207023553.4591-1-cuiyunhui%40=
bytedance.com?part=3D8
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> > Please fold this cleanup into [PATCH v13 8/10] "riscv: implement
> > preemptible this_cpu cmpxchg operations".
> >
> >  arch/riscv/include/asm/percpu.h | 51 ++++++++++++++++-----------------
> >  1 file changed, 24 insertions(+), 27 deletions(-)
> >
> > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/p=
ercpu.h
> > index 275abdd1c5a76..1bb2d7e5d992d 100644
> > --- a/arch/riscv/include/asm/percpu.h
> > +++ b/arch/riscv/include/asm/percpu.h
> > @@ -290,30 +290,38 @@ __percpu_xchg_case_##sz(void __percpu *pcp, unsig=
ned long val)          \
> >  __PERCPU_8_16_XCHG_CASE(8, .b)
> >  __PERCPU_8_16_XCHG_CASE(16, .h)
> >
> > +#define __PERCPU_AMOCAS(sfx, isa, ret_arg, pcp_arg, new_arg)         \
> > +do {                                                                 \
> > +     __PCPU_OP_CONTEXT();                                            \
> > +                                                                     \
> > +     asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr,           \
> > +                                     pcpu_offset)                    \
> > +             ".option push\n"                                        \
> > +             ".option arch, +" isa "\n"                              \
> > +             "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"           \
> > +             ".option pop\n"                                         \
> > +             __PCPU_GPRS_END(gprs)                                   \
> > +             : [gprs] "=3Dm" (__ti->pcpu_gprs),                       =
 \
> > +               [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),        =
   \
> > +               [ret] "+&r" (ret_arg)                                 \
> > +             : [pcpu_offset] "m" (__ti->pcpu_offset),                \
> > +               [pcp] "r" (pcp_arg), [new] "r" (new_arg)              \
> > +             : "memory");                                            \
> > +} while (0)
> > +
>
> Don't believe everything the AI bots suggest :-)
>

Thanks for the suggestion. The duplication noted by Sashiko is real,
and you're right that the current helper hides the operand constraints
from the call sites.

> This adds back hidden arguments.
> Something like:
> #define AMOCAS(sfx, ...) \
>         ".option push\n"        \
>         ".option arch +zacas +zabha\n"  \
>         "amocas" #sfx ", " #__VA_ARGS__ "\n"    \
>         ".option pop\n"
> with the define below then having:
>         AMOCAS(sfx, %[ret], %[new], 0(%[addr]))
> would factor out most of the repeated mess.
>
> Although for grepability passing amocas_sfx through instead of
> pasting on the suffix wouldn't do any harm.
> In which case the name of the define could be more generic.
>

The helper is used only internally, defines its own context and
temporary variables, and takes explicit data arguments. Keeping the
common constraints in one place also keeps the call sites concise.
Does that sound reasonable to you?

Thanks,
Yunhui

> The ".option arch" is there to stop the assembler rejecting the opcode.
> It can't matter if all the possible extensions are always requested
> provided the same version of the assembler adds them all.
>
> David
>
> >  #define __PERCPU_CMPXCHG_CASE(sz, sfx)                                =
       \
> >  static __always_inline unsigned long                                 \
> >  __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,    \
> >                          unsigned long new)                           \
> >  {                                                                    \
> > -     __PCPU_OP_CONTEXT();                                            \
> >       u##sz ret =3D (u##sz)old;                                        =
 \
> >                                                                       \
> >       if (IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) &&                       \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas\n"                        \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas", ret, pcp, (u##sz)new);    \
> >       } else {                                                        \
> > +             __PCPU_OP_CONTEXT();                                    \
> >               const long cmp =3D (long)(s##sz)(u##sz)old;              =
 \
> >               unsigned long rc;                                       \
> >                                                                       \
> > @@ -357,20 +365,8 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, uns=
igned long old,        \
> >           IS_ENABLED(CONFIG_TOOLCHAIN_HAS_ZACAS) &&                   \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA) &&        \
> >           riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)) {        \
> > -             __PCPU_OP_CONTEXT();                                    \
> > -                                                                     \
> > -             asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcp=
u_offset)\
> > -                     ".option push\n"                                \
> > -                     ".option arch, +zacas, +zabha\n"                \
> > -                     "amocas" #sfx " %[ret], %[new], 0(%[addr])\n"   \
> > -                     ".option pop\n"                                 \
> > -                     __PCPU_GPRS_END(gprs)                           \
> > -                     : [gprs] "=3Dm" (__ti->pcpu_gprs),               =
 \
> > -                       [off] "=3D&r" (__off), [addr] "=3D&r" (__addr),=
   \
> > -                       [ret] "+&r" (ret)                             \
> > -                     : [pcpu_offset] "m" (__ti->pcpu_offset),        \
> > -                       [pcp] "r" (pcp), [new] "r" ((u##sz)new)       \
> > -                     : "memory");                                    \
> > +             __PERCPU_AMOCAS(sfx, "zacas, +zabha", ret, pcp,         \
> > +                             (u##sz)new);                            \
> >       } else {                                                        \
> >               __PCPU_8_16_LRSC_CONTEXT(sz, pcp, unsigned long);       \
> >               const unsigned long old_field =3D                        =
 \
> > @@ -532,6 +528,7 @@ __percpu_cmpxchg128_case(void __percpu *pcp, u128 o=
ld, u128 new)
> >  #undef __PERCPU_8_16_OP_CASE
> >  #undef __PERCPU_XCHG_AMO_CASE
> >  #undef __PERCPU_8_16_XCHG_CASE
> > +#undef __PERCPU_AMOCAS
> >  #undef __PERCPU_CMPXCHG_CASE
> >  #undef __PERCPU_8_16_CMPXCHG_CASE
> >  #undef __PCPU_8_16_LRSC_CONTEXT
> >
> > base-commit: 3e9715c757358569d1fadd1231c04667139d0055
>
