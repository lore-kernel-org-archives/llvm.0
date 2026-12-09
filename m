Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838123;
	b=mXi/aIBnc6aQMlqvCJoTcbfaVRHtua6afQdTFtvTzgryfaV9/J8hq4G5HwYneungiztF
	 bO3cAVfTIiJEce07u/qL4foJbbT3qJpwh9kECX7eXNQlGu8j9KAU3spMOLZKIaL9u0M+3
	 QY0vQEwHPVbFEvcy2SeiJDj3IbexW1xdQvSoGahyX3XRHSqLDpI2DOG7WzNpYAEcS4jh1
	 6eEqxH+yIt7HXR9NMZrklmC0z32ekfKu21lI7kVrvlv8+jlCgYyaBZYvHKo/4BJaP9VvJ
	 7f69CVP7IamYg7+/Bb8O/ICTOqYKKjqa0sMAxJlsg/J60cNE+ymwEjE7gabnPGrf7UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
	b=fkmVB9jfB6l23jL6kH6p7bMWVXe3/K7t/QYo2hRxgemoqxN2jBsKBV7fb1MTDsj7iJN9
	 tAgxtULGfTn/AdVK3v777581qtuLW+3kgAZrbRwfG4u1zhvIUyN7LwcnLc3WFLydMbpdv
	 rR4LTrCbNzuHGWjkUwli4XrGuRXjJiOk4SV0tq2CwF9uqTR3pv2fCRNeW/YGRzJks5p2S
	 nTx1cteMX2wyeQgO+e4fnkRFBGx2rFYfaXmfjutVkkRG0zakEqRssWKnq6rm4a4+MeN0A
	 zgmHw9Has2UVR0qsKF8bk88E62V2grpo++zsYNjVV55/hpBeWHiYRFGZ2oY9BTjJE0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GCJBvTW7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EF1606A31D
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 17:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GCJBvTW7
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so735645f8f.2
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 09:42:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838121; cv=none;
        d=google.com; s=arc-20260327;
        b=bca/4LLFd1jBRjAXjYOVwEUJP6PjMrlzIJLeGjy6X/8I7vpb3Gt0Ii2+wJUECEvqa5
         PFYmTzZT5uZCzJQ4L8t3uX0fU6+HBvLXW8c8uCMuBNWnzi4RK6tDXFnplZIVVvvd4TF4
         xopou7QFu1llswxwdKVTHzZHh6GQqbl14BYq2XpxuKm3Td0xq/x8PsHFTwifzOiLY19T
         U538PmLEQZtcTFK+Oiq8tLXhdYNXFuEp6uovMKzIVCA++pDFus9yVCAr7/o4xTkqmixa
         6YFLGWYKob6O4XIUa8HUJPy01BoeMqVxskNouRhPqylqjhhrZha7qVGU+QZRGNa1kblR
         cOmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        fh=nLAZbPlXuwHNhw09c3Wf2QeDC5oPUGhBLIe55DozQxE=;
        b=iA3d13dBlgFg82UJ1a258eK5bs0IWOK3djSg3Os+7gY1TZ/EZbKSl0hjk9ByC7ZGfy
         Jjo+ilQ4io73rSysIlCOiPNYmmTU9OM/x24XDbCznNe4Vi3L8fmF/2sSf1Uu+ZgMCsmh
         V7FL9H/yGZANluKJuazEh1bzVWWuM9EPAYEa0j7oXR0VhZFVWi16YoUJ49j5VcXFolAx
         S+eYYpZd/CNqrglf/P86PpIItAkNGiJ8JmgXVA3fGeesT1PHW7RD11wwcDcV/p13IpqY
         +TMZcKYK1HrO7aogmwG3CuZWtBWVybSbqF56umb7mmdSh+Wav16EjxAECzW3PmubBxtG
         2kow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838121; x=1797442921; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        b=GCJBvTW7Q6aLAv/8sifr1PYY+iNVcc/UNESMALyEYWWvTQEdVLxuE+VKTBAlsNvb5a
         Blqf/JJvFFTRaEUdzylKqW21DmdwPPZF1LzWMf26DMim27LAmctTHV7gPateCgUgPyvK
         HZ/sVSrse0zX9ly1KUNiEG9MJ+CbnZANplkwA8Cf+BU1r5MMduFQxBgB6jjwFyPT60YJ
         IRvyrkwAB0PLSJF9geGbenXX7GnJhXajaY95YinDza0eRFyqpsfsWG0RJXczvssrvJbn
         3JNHaDCrnvuAoL0qYO3kEdxCseWbpkTD+uLP3xvTciWmx8r+kKkF3gfaPuvdU2HIsZ7A
         XMog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838121; x=1797442921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        b=hDWYHoXBeP4RkSUKkOzQwCCm2LkjbI7sbDvnjVUsAR4aoANwGw1Z23fmH5p5+fF6zw
         3VEJYTtx98mQW5Nohb/uCUGjRXsjq4RlpqTFjaHKFpcMir/yHSLp5UonmLVW2/FF5g1x
         oEtWJMRS0eZGHu24KHMiRm3O9SOqsILDEoCypBF2rSfVpfZjW1640c/OkwmiwQwk7aDN
         mHlBFMqDy+sq55GOHVj7YVKldMuQTeqxuJy57DHA+VT4vRbGUEaqhrMgZ59wywxrIz6G
         ECEXJ7Sr+5lQ2GiBty5J749M5oJ7FPXaxAdq90Izo28Qo6nq8V4Dfczus3njvWlwsAPq
         1HjQ==
X-Forwarded-Encrypted: i=1; AL+hErH1Gn/W0dgaLZ1OOmarciTwVJrKNpjHAZ/+km0XKf/fU1Ig4sGqbltxAkFpCL8oMUb2y79v@lists.linux.dev
X-Gm-Message-State: AB4q+uGvj44IQj8DovdJfYeKZrpf1+cWOaivFzUsBCRUxWySaH89LU87
	sAgjWcnKwcN1sFlnpaYYoMLzjFYcig3GjU23igROWXgbn3mzzL/3Ntue0H9bXs1LjLqy8ENK2L7
	3hvimze0Sm9yokDsUkIavkY5mfNmKlCYiUjLKIlEw
X-Gm-Gg: AZFdTZc45zpu9eGXZzMVd4Elrv/qCq0BIP27a1o6W6/l5oCFcBOxXb9RM8XWC3IjgZx
	f5wQgHrnZKMoOMo0DG3kxzAhe44xcQh+WM9j/xlObXFSXZx2fsMrMjqK1DI8GAuGKuDrR67wKOY
	jJpwjKF7G92Rh+/NIyNJEmx23G09JUI9XBUQp7xUV7geRLZjgTJjt8DECanOZEBwZYc8eLeJTZJ
	/uQXUwaYZy4Dxex5PwdjUPeD1StTsUX/0cPPQFEvVqOE9rdLIkH8EZcpHYg/Bv8ZobfcPh1eyfa
	/LhM3EIrdj53R344U1l+4d6J4QYIS6cxXO+GbVk4nkvximXVqIHRNJ/zk2YPrcyz/gSLzXe39LL
	HJOD9wEItoxoq/bGbS0ZvX1O9cJcAnyYRDAfVEqFkre59KvF12m+/A1fTgmIst1fQyauEblVGaO
	KaY4VELPK1HoCa8u9fAAZj7PjHosM0JCb1+vRPNiTEhLp+rH1T/jI8C0CPNKxavFbGdMLmqDKRF
	Ao8Oi8jocMF56VvER1ZeJmfmnczjlAhQl31fEcF8XlLjiuwiG8YtL8ADJFWW8O4KFI79mCREWdt
	IFZO+cIr
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4645298f8f.18.1796838120936; Wed, 09 Dec 2026
 09:42:00 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
In-Reply-To: <20261209092740.1055831-1-fuad.tabba@linux.dev>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:41:49 -0800
X-Gm-Features: Aa3M54oRYoAGNvQrV-JWZk00_6pQWKhE6FQBM87VtBxF7qjoopDovLmIxf5yaYE
Message-ID: <CAKwvOdnfxExr5EAuy6Hc7hoodUBY30w3SyYKJ8oJd==ZiEB9wg@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 1:27=E2=80=AFAM Fuad Tabba <fuad.tabba@linux.dev> wr=
ote:
>
> Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> that take operands with the "rZ" constraint. The compat vDSO includes
> that header and is built as AArch32 code, for which clang rejects the
> constraint:
>
>   ./arch/arm64/include/asm/barrier.h:118:16: error: invalid input constra=
int 'rZ' in asm

Ack, Mark _did_ report this to us. Would be helpful to have this in
the commit message.

Link: https://github.com/ClangBuiltLinux/linux/issues/2127
Link: https://github.com/llvm/llvm-project/issues/162567

It looks like someone sent a patch for this in LLVM, but it never
crossed my desk and the author never responded to feedback in code
review.  I'll follow up here.  Even if we landed support today, you'll
still want a story for clang version N minus one.

https://github.com/llvm/llvm-project/pull/166022

(Ideally, when folks hit issues like this, they take the time to file
a bug about it; even if it's a duplicate).

>
> Rather than drop the "Z", which lets GCC pass a zero operand as xzr,
> define the helpers only when building for AArch64. The compat vDSO
> doesn't use them.
>
> Fixes: 41503c80bfc1c ("arm64/nospec: implement __ternary_nospec() and __t=
ernary_nospec_eq()")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>
> Notes:
>     I hit this with clang 23.1.4.
>
>  arch/arm64/include/asm/barrier.h | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/ba=
rrier.h
> index a81bcdcf12bf1..1f7a4908dca5f 100644
> --- a/arch/arm64/include/asm/barrier.h
> +++ b/arch/arm64/include/asm/barrier.h
> @@ -104,6 +104,8 @@ static inline unsigned long array_index_mask_nospec(u=
nsigned long idx,
>         return mask;
>  }
>
> +/* The compat vDSO includes this header, and clang rejects "rZ" for AArc=
h32 */
> +#ifdef __aarch64__
>  /* See ternary_nospec() */
>  #define __ternary_nospec __ternary_nospec
>  static __always_inline unsigned long __ternary_nospec(unsigned long cond=
,
> @@ -139,6 +141,7 @@ static __always_inline unsigned long __ternary_nospec=
_eq(unsigned long x,
>         csdb();
>         return res;
>  }
> +#endif /* __aarch64__ */
>
>  /*
>   * Ensure that reads of the counter are treated the same as memory reads
>
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> --
> 2.47.3
>


--=20
Thanks,
~Nick Desaulniers
