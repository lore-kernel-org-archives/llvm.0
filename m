Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796337210;
	b=zdurOeFYwMteeMuTI5g3m6v2odAIRLUrp1+Ptcz/uwYVGRXYTWfv2gOmfM3dW7kfx9Z2
	 2m+Z54lxQd/KMn3fpI5qou30Y1wDC7yi5ACSeLQgPR9Fmzsn/XcYQ4/O3z//YlI7uulfQ
	 089Ah90nSyziGiiStJXFfKN/Md6e4+S+dPKAynDAAtROKwohIBxAC79yXQzX9t9Fj0WQC
	 xSW3bBXGpdL7+s9xpdb7g0lxbnhEIHaDiP1EGwphEwAP/4NucgediK/Al0ZmBlaZYZzcH
	 8otAiAJDTo7dnwCz6+3Wlj1gGwZ4E3Wv8LH2Jq23iLd0DefJ8kf0llGkh2HbIccQzwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=;
	b=pWdb5CJzwL55nSzkkzteEsAcT6M13/Hru5ufctbSig+FB7iPiE0eXR9nQRzuZojZU41k
	 TndTjTvgO+WBaPKXRBqYXX0XHB0KON5d32jrInOYtFpOTO9t9QywNQXZPzMkwmzGbBqCP
	 aiyWPMrnafwqzTeXB0WLm4O4ZRLtA20bqFXJ2XCHgDIK9xzhZ6izZqO4e0EBy82KWXEwD
	 7Ac0nzKIyFrMoyUy2FYuoTOzigLIrS629DmSd/HsMMmOZesNnshX1ro4gkuduvMByrKNu
	 zmdcpMGLrhew/x3rHiI+qYzJX7lewsWEV5k+9ClrcX/Vw08f4jez16shnwAL7+aCkyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NYd9RUU8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46122606A322
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46122606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NYd9RUU8
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f12565so29505c88.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 14:33:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796337209; cv=none;
        d=google.com; s=arc-20260327;
        b=JWvUb9vBvRad7i2Vpv8ZGgwql7cHx4VV0oe/m1JRImDTZtmC5rPNVDQhLguvJrwPE7
         H//8JHMnBdoFZMkfwF/OMC8BcJdBGCLGAecM1vym8rydM2GQgqCKpkQiMDZbICp5nw4A
         AkiERWdEpmQUOmKyzbMdRjmQ2bXulBakjh2e3WQk75uWZtKAgOatRJ6lL1wbGQS0Wp90
         TtK2TSKiuPRGFCi2SLOx52EPOrQCq9hEJCTVMWFt/t1l1rV+PQcb8xPhj2tbfN0CHHxh
         MlLlmd+ziFwDcLhPht6jcAtaOJ4rAZYz+6gSGL5vp7TvnPfYTeoHZMjhTB5FwIzpLtuL
         PyuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=;
        fh=p17EJSEHuPPMSVtUMviGN9MVWA4Hx/k0mskvpra8K2c=;
        b=GMLjY3IhAMnDYNNckm+DPiuKunb7DJzwXi1UJxMHkYhIiCiywxGG4jxFaACMUmJOh8
         uGyjmJw/qLVNuj7WCqAWKtrMMRFhoI2zF46A3XIMSZdsSBlFJ/s6ROal83F85Jj2tp94
         7fluQiII4svGQH2NA2BEKb0TKy2n0KLPCcSpMIFsNYmLx1mIoWILBdFgqf+HOOSxJiHv
         XXcAJUs3ELFkR4HPye2GucbyXBi1//KIKZHz29co6MAlcAv5EaOqar0Z3wXDVKJ8s3uE
         5GTNROLGSiI/607uGdgjmAlkYiuVM7cp+VWkJS7LUAaOVfnp9VGI8xthAdPPm5nKuJ1M
         96pQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796337209; x=1796942009; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=;
        b=NYd9RUU8DxyHK016sVC1rJyYwp4XawuD4NSUvu6jRln+GlKyJPUWfccs8SaYZIQoLd
         NoW/vy6/cagDDnOU6QMhoxtRrZ+ABqgBliy1L+UpAcNCH3eSgqgU4FSh5H7UZ6Pc3a2v
         kOpTV8X7Mla/0jbUEkpsL73Dr1bnv5yiCRdUE+Z1Foy2rQVEZJvbQ6fNAb8J8iu9XCxW
         36T6Mq/0FKcq6/G0KD4KVvRYxB88WSkuI6TxLh4W5DtVQ0gWRemXilvTTXVZhYJ+XoHp
         FlKJFyQHGHQ3hur9kt6kAKwMfEgcrT9mpqUfrAC3Fvy6X7CvXbx+mBb57SEtHdEjN7pH
         a0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796337209; x=1796942009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NPa7pMeJAcJzH0Iha9p8V92+q06xMqPqvrv6roUfEQ8=;
        b=O4LyLmdMtcgW2aUbTiO+PRJQReKbJcCpZOTSi25nwj4bvCtZkYJglc9hNwHOfDpLfg
         8ZkwB/aMM0YRZBHxT1NyqA5ub4F+5vYhERTbgtdSocckV5kbcfPS8+8aV5084gpxphY+
         WlL7aR+1S4B/MjODnXGW8YfHzIrmdW7nZbJIxXvjqhC8Y27Y0+Qi6UBIWkWv2IVexW70
         iojNrxg4z1ppZrxxglSIDXN6//7DV9buo1fXc715gm/u6YgkiX3yPnJVTne4AS33P+wI
         O5fuU4dU+phtkZpYYoIRHOQrE+Q7AhOUWbCdzg4cGBioarIj0EEhvol056wYnkjrEP8X
         B7/w==
X-Forwarded-Encrypted: i=1; AL+hErEdGYTJsRR85q09OwXWgBwT2A9m9JMWKEoYcREnLhur1p25vMceTmLYTu9yRpNdtyLCMtR5@lists.linux.dev
X-Gm-Message-State: APuU4Z+e/U6cQEL5XwkL9putN9qnfNVIWZQ2FakgmFnJO5FsP9Hv9xUv
	nXQjx/5Ufg7LS/6NErXyNtRjXOdGVItmz4Ij52sL2jp9Wg5D0RykLl2BW43ulp+2YMxRRT0UNib
	F3Lhyf+wyITdyfiMqAEUzI3EjJ2E/sYyCoSTq5JYl
X-Gm-Gg: AZFdTZcaIrCy5qoJL9BrQuEblHNGfkU9sRciRTtzp479qbny0GirtEMBmnm5s10drEz
	+3qTsAIGA0yO69ODVim+SrShl+Dk4r6juELQyfKTk1NmiP2PPyTozF5G7ulVIUcieqrM0YGBtN2
	YpMwNgeUJV9xyCYToWJhy4Uvjdls7D+gYp1McfBG7YErwzSIMJJvigtNRm+m28NI7eifdgwblRt
	+ZlmwentqGf3ddzd0x03eSCII7pNuw+QwPoP/MXjMUTKwdOz4MjBI/yYhWOciNWpz+mF8pLSp6w
	RdNWQSditr9AEYQlfpKDe8CH2cAafEsdAs8tOekoh2UuF++LUIU29wUNzxmYAT+SuCC+SEZJWXK
	D3awwgSmvvd3gVArwwMCfHdzkQiGyXOdBAJ8FCPEqQ4+w14EXSN3uUmJUr5krg223VhkUDoP02z
	DY6p9J5Ke4vXRwu9UpHVqt4s7uzqR9BqRBkevzxop2dXJeNeMdqUFEyBD3kubyrsM5rZiApOiMi
	1GwNfEH/Z1/Qs48brX/XvwQkwAMIIhA20lfgA==
X-Received: by 2002:a05:7022:4189:b0:1b2:529c:5b6c with SMTP id
 a92af1059eb24-1b5d71132ebmr402881c88.14.1796337208470; Thu, 03 Dec 2026
 14:33:28 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201090907.718820-1-arnd@kernel.org>
In-Reply-To: <20261201090907.718820-1-arnd@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 3 Dec 2026 14:33:12 -0800
X-Gm-Features: Aa3M54presTPZnOD3-wlxWXpumbXXbnQvt29AhaWiNckC792hVLFDLMvxqX4Kko
Message-ID: <CAKwvOdmryn156ps9+kES_DrASVEdNcLJrCSBVRM6yTYjzBXcfA@mail.gmail.com>
Subject: Re: [PATCH] arm64: signal: reduce stack usage in rt_sigreturn
To: Arnd Bergmann <arnd@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Mark Rutland <mark.rutland@arm.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Mark Brown <broonie@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:09=E2=80=AFAM Arnd Bergmann <arnd@kernel.org> wrot=
e:
>
> From: Arnd Bergmann <arnd@arndb.de>
>
> The floating point register state is rather large, and clang may end up
> putting both the fpsimd and sve version on the same stack, which ends
> up larger than most functions:
>
> arch/arm64/kernel/signal.c:1112:1: error: stack frame size (1376) exceeds=
 limit (1280) in '__arm64_sys_rt_sigreturn' [-Werror,-Wframe-larger-than]
>  1112 | SYSCALL_DEFINE0(rt_sigreturn)
>       | ^
>
> Since only ever one of the two functions is called here, mark them
> both noinline to ensure that the stack usage stays as low as possible.
> There is no risk of actually overflowing the kernel stack here, but
> addressing the warning helps find real bugs elsewhere if we can reduce
> the warning limit.
>
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Ah! I've been poking at kernel stack usage issues in clang recently
(old white whale I can't let go of), and I literally hit this exact
case.  `__arm64_sys_rt_sigreturn` is the largest delta between GCC and
clang for stack usage for ARCH=3Darm64.

i.e. a `struct user_fpsimd_state` (528B) in `restore_fpsimd_context`
which can be inlined into `restore_sve_fpsimd_context` which has it's
own additional `struct user_fpsimd_state` .

This -Wdeclaration-after-statement style of gnu89 C programming is
problematic IMO from a "I also claim to care about minimizing stack
usage" perspective.  We ripped that out of the kernel when you moved
us to C11, IIRC?

Moving struct user_fpsimd_state fpsimd; in restore_sve_fpsimd_context
below the if (fpsimd_only) return would let those two 528 B slots
share stack space even when inlined.

$ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
$ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
arch/arm64/kernel/signal.o | grep sub | grep sp
      20: d11303ff     sub sp, sp, #0x4c0

```
diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 6a06a4e352b1..916a8aa8bb64 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -431,7 +431,6 @@ static int restore_sve_fpsimd_context(struct
user_ctxs *user)
 {
        int err =3D 0;
        unsigned int vl, vq;
-       struct user_fpsimd_state fpsimd;
        u16 user_vl, flags;
        bool fpsimd_only;
        bool sm;
@@ -516,6 +515,7 @@ static int restore_sve_fpsimd_context(struct
user_ctxs *user)
        if (err)
                return -EFAULT;

+       struct user_fpsimd_state fpsimd;
        err =3D read_fpsimd_context(&fpsimd, user);
        if (err)
                return err;
```
$ make LLVM=3D1 ARCH=3Darm64 defconfig arch/arm64/kernel/signal.o
$ llvm-objdump -dr --disassemble-symbols=3D__arm64_sys_rt_sigreturn
arch/arm64/kernel/signal.o | grep sub | grep sp
      20: d10ac3ff     sub sp, sp, #0x2b0

(scripts/checkstack.pl is _so broken_ at this point, I honestly think
we should delete it. It is totally useless for looking at actual stack
usage. It's also written in perl...)

> ---
>  arch/arm64/kernel/signal.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
> index 80398ac83c3b..38774fcd0033 100644
> --- a/arch/arm64/kernel/signal.c
> +++ b/arch/arm64/kernel/signal.c
> @@ -313,7 +313,7 @@ static int read_fpsimd_context(struct user_fpsimd_sta=
te *fpsimd,
>         return err ? -EFAULT : 0;
>  }
>
> -static int restore_fpsimd_context(struct user_ctxs *user)
> +static noinline_for_stack int restore_fpsimd_context(struct user_ctxs *u=
ser)
>  {
>         struct user_fpsimd_state fpsimd;
>         int err;
> @@ -427,7 +427,7 @@ static int preserve_sve_context(struct sve_context __=
user *ctx)
>         return err ? -EFAULT : 0;
>  }
>
> -static int restore_sve_fpsimd_context(struct user_ctxs *user)
> +static noinline_for_stack int restore_sve_fpsimd_context(struct user_ctx=
s *user)
>  {
>         int err =3D 0;
>         unsigned int vl, vq;
> --
> 2.53.0
>


--=20
Thanks,
~Nick Desaulniers
