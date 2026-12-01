Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796161425;
	b=y0yWmYgxNNRvkTicaYx5tqWKz2PK5/u4MKu2C7zP6fmJx18osDGUUG8VONqm+BBach9+
	 cFHSngr7YR0ByqAqaPXVSzkHoF9h3houFgu/CILdqjY5tPh6hEGqJM2D2n3etOwSyhxJ5
	 Aotd+/nhtMnOYES2CHyJv+6gO4bbxvGDmiB4DYGUHsjILqwJdiylyEPC3g9gtulwDjb6I
	 J0apJEWPJtsVr0ATLMm5WVTAG+uVdL67pSQy1Su5F8ngwxT12quypTwjOAtwRWbxjFS7X
	 RqjN/rgSxjf/6JVek62En93SegSfcgmYenJcKv/C7n62r6LVVVHWHFhDyutWfJO6LdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
	b=bpV4HQ1byv+hSHouci07fe68d+lnwpMRb0r+HP1s8fxslJyU4lOSEEl+kb9x2U8LQOF5
	 HbwaW8KGrNvwpkVICa2TaSh1j/xL1ko/ynkxGRMwQKMkuGnmCkgHetEmKtlQynxoLP8Ac
	 E090cNc92ZAknAGhTEEKIyEARUA+rs5g2IugTHrF0HJx+WJfI8p/JMvB3mFHhiqjnn7/t
	 JWKXvov4mjIW/V5Hyt5B++kLEeKaH+qe2lgbAxV0Fd/KDA7lRQt5Vd0x61FKpSSyaeGX7
	 p7XSQBYg1Adh20TLzm9r8J/e/dDeesCj+hzpQH/Vsfw41yULtadVCW/tLqAaxLULrdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MxRJrgWF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895A0606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 21:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MxRJrgWF
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so61349495e9.2
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 13:43:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796161422; cv=none;
        d=google.com; s=arc-20260327;
        b=QxY2UmDpHcj1S0c81TDYqtdrblFNkUqf90pPeX3qlNqtZy+8DWvdBuVVVq5/o6gKfP
         VWPJO/XhJg3iSkHkGCLPw2hhi2hOj2sC/bnWv9mBXhTBEpQI6O6tr1Q9rntfQ/P4pA3w
         5712vXmWa4aQiUV5YFA06x9jQwlLUWw/Tm68/3VaUAI6ZcFGV9OOJ01q4a8/Zp8e69RV
         cphOxux1qs+dcFL8dgVq4Yl8Yzp1JgduxTNJrws4TH5BP7USbDKMKVL8wZK1HqsYAECX
         Odlz+k32VM9znHxgT5IS/boEhbqc2Gm/EZ50ffW76erQjMFWZrbh3UVgielpnMGDEBUn
         CwVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        fh=LA5ybMh2vvooRprZJhxKnTo8OVRO8r/kRRFzcPaprIY=;
        b=V5aH5vo++m3Qubt4YlOXXsJBJUxgufRVnmUVTd37o8btboNU3scHmTsUXYZN3zoS8h
         aWoHoyaISoRAaYC9dQQA/7GRLyBHyseOIVRHZh9L6u3iWpcKaMICBA9Hs/fEu/e6Z+X6
         KKU2m265EnMwk0mzXlxRnQbtaFOf90woSjG0eoGKa0QO1G4DPIo727VrUSBumactcoUU
         fBHNMTeTK/ogFS8erGl5KoVU/jKSFB/uSOMi8zoLcjCGVM6ilLrBfhKSewgGBZwcn2nX
         JeFDLzESwWMNeEkDHFOskwMk+h2o8ehuuk0jXyYTaWVEe4PM01yUmdJUfeL2Su7QChmL
         f3Jg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796161422; x=1796766222; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        b=MxRJrgWF1OG+0qT77x8pMZ3+ilDvxLi4zMRaVVv5j0SzzTllqSkX4fLq1uGexKyp/d
         zXGvAuWV9MGC0939fXJzF4hBWgR8hKy4QGFW3Nltpb/6drRX2FyvFzLgg+v1P+e4Xqo1
         VzgMgrnmJXzzpHsUy5EenHSdtxbR48W7vnNbMGTGQv/LqLfxBUnoKS5iFL3/eRGut1Ft
         0Dki9lbnoNAJDEurhlbYaIyYLrU5HTgjnY2XYDx43V50JgNJYMs65Wd9I+i9QPkDbEg8
         phR+3HY/Mov9sC8vLQtGIA0LhYzlOrFjgEZ5qHk3lF0VAjhH24ipIz2ybuRPMQW7ZeQ5
         fYBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161422; x=1796766222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KuG+BP83L/93Udx335IPqDB4YiY7ckbLqFUbJS1rueY=;
        b=0sVGPiP6XLdNgIF8+LK7DtWCpF5/rnrYxD/rHfi4Re+jhKuN75KBi0kI3HL5onOR0G
         3L0B1hT23CsT0nOYImHVwBo0AWFtITceVJzpQZPjwOVH8toaMKF8XV4sniKgFXA1huBU
         l4DxboRrgvs5wr+Av26EYJElFVogkQcm0kqfvsvSlcgZymDYhbQb5yxOWE7YDJwjsiQl
         7whLPOQH1YUW/Wmc9bCbON29SEGVyB8zpDXg8txh0R5Avls7sYLDp68QiEMwIXeTl00a
         hMX+tF5wm6Rv9k/wOxasiusTN78y5cIDep4Phj+gmMmCjp7ZEwjEsFnu25HKwGQqtf4d
         1gJQ==
X-Forwarded-Encrypted: i=1; AL+hErHYDkk5CvMTya8RK3Vp5vhsdYVJdMHATzQ7sFQ+pAks4yN/gmrxzkbYSEetoTbuleVx95W/@lists.linux.dev
X-Gm-Message-State: APuU4Z9cYusA34effSbQ5Q7TecUcg4KJrXyjZVZDTplkdZZfS3btyUAG
	OYd1LusE2co0Cs+0eYFliJIkvlmpcxUXqqFH+xMt0L/BN/I+bAfthFB0EQ0yNDx5zBQqVtO7YB2
	ETAM8vSJiTFwcUZzuYNBqyF+IaiMkjtiT3Gs65x76
X-Gm-Gg: AZFdTZf/TRJM5nl4fSMJnW6pEaReEHBycUerUeRE82Aqr3rLxATYS8g5XYm1PDHLP54
	YcDbEpmXKyaJ3asBjcCrrJS3EacLQ5Ckr9obYnAYnrT0FhpeLmJ9YovWj151FXJ7tjp2ohUjW0B
	OwMPOSjIBlRgXDhg7vd9aI7JJ74VY+mVBOG/71mE0zruI+4pj5m10eTYegecS8b4OZhucr6yEBi
	JHadTV/y1RxiCqFrQae7+jup7b9qQpVZa5BOrqkGE7bf4G40lrAAkxfg8CriAvI3HAQaE409wyV
	SEQJGJPyNZFizeTC8kFKmbqg+ozbBrFua7tC+Sgulr/ovlON+S5kBOLxwND47YTpc5MwEYXvhZP
	HO2PRGtFGzjU2N9whKMgzVNuN3+SOrmXIOK47BQX/QZmD1btr7qElB20h+idb7kHoBUxlJL1hMb
	mJfuzLhAOiitl0n8PVo6LK3zwcV/oU37x3bRTKbQ7x2MUQPpKLd/trcZluYbQEjRyh1cYnRrOlS
	YtsvVoe+8j4FK0R9oWSNDpTWNh7JFDqBVK/xw==
X-Received: by 2002:a05:600c:c0c6:b0:4bb:b0d8:333c with SMTP id
 5b1f17b1804b1-4bbb0d8335emr251595075e9.31.1796161421279; Tue, 01 Dec 2026
 13:43:41 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130232454.176395-1-weihsu@google.com>
In-Reply-To: <20261130232454.176395-1-weihsu@google.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 1 Dec 2026 13:43:30 -0800
X-Gm-Features: Aa3M54o3sxJxAFEwQlhC3aymaA1HxtvAUgLRZn48zT_WN4Z8-BlBkPT4IShABaM
Message-ID: <CAKwvOdmTr2ySKyoXorwQeObcjw_35w12tXy69XYz3ZxrY4eriA@mail.gmail.com>
Subject: Re: [PATCH] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, ptsm@linux.microsoft.com, 
	Ard Biesheuvel <ardb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:25=E2=80=AFPM Wei-chung Hsu <weihsu@google.com> w=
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
> Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) and tighten the
> Clang upper bound to fp > high - 8 so both *(fp) and *(fp + 4) stay
> strictly within [low, high).
>
> Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kerne=
ls")

One of these days we'll get all these unwinders right.

Until then this needs

Cc: stable@vger.kernel.org

I assume you're also familiar with https://www.arm.linux.org.uk/developer/ =
?

> Signed-off-by: Wei-chung Hsu <weihsu@google.com>
> ---
>  arch/arm/kernel/stacktrace.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
> index 620aa82e3bdd..3cbab5286f10 100644
> --- a/arch/arm/kernel/stacktrace.c
> +++ b/arch/arm/kernel/stacktrace.c
> @@ -64,8 +64,10 @@ static int frame_pointer_check(struct stackframe *fram=
e)
>         high =3D ALIGN(low, THREAD_SIZE);
>
>         /* check current frame pointer is within bounds */
> +       if (!IS_ALIGNED(fp, 4))
> +               return -EINVAL;

It's probably worthwhile to add this check, but I think you should do
so BEFORE the comparison of `pc` above for a few reasons:
1. the comment above (L66) is more about the bounds check than
alignment; you didn't update the comment.
2. the caller of frame_pointer_check, unwind_frame, will end up
dereferencing pc if frame_pointer_check fails the pc bounds check; it
probably should not if the fp is not 4B aligned. Having
frame_pointer_check return -EINVAL BEFORE the pc bounds check I think
would help avoid that.

>  #ifdef CONFIG_CC_IS_CLANG
> -       if (fp < low + 4 || fp > high - 4)
> +       if (fp < low + 4 || fp > high - 8)
>                 return -EINVAL;
>  #else
>         if (fp < low + 12 || fp > high - 4)
> --
> 2.56.1.839.g22a8290db9-goog
>


--=20
Thanks,
~Nick Desaulniers
