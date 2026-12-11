Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993693;
	b=NOOS01qAeNNcTNuSCThzyBT7ttKBvqTx8qe4WujYRepDYI5hoecWtWRUZs4QEYlA0MET
	 cJSisDVwUH04/5/vtqlGAKbOUM2Au8RcHGDEfq6tE0sc+d6GQZ6fxiXmnXtHXlk4aHOre
	 eF5wgoG3CoO6bKdz9UPDjGN4n4VKoqEkt3aCdWzjnb/KrQRrzy6WB3o57mxHy4PLfXd71
	 zSZipEsa4XosnO9+u9ZtezexxSO3AL669fF3s1kYiIMh0rxNW7J5PY7hfmJ8bMmGMKQen
	 XLk50gXvlz0nbuZUhrAM4/LSecx4KIrnctcoCfOGYGrFJukS1clNBjmhan9XnKwQbSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
	b=KLGr4akrgtWNx9y66FV2qIR0LuNTmAI0hbSVDJM0pjK+EEDsSEpdyOG6b8qB1jbmGZPL
	 cTUglODwwTXkij6KdvHSP/587fhmNRb//OyQ7OtBYFhb86XHoEzW99AvX5izGJcMsaRJM
	 5DUzrfVc7RfTBlA83aJwJo+piKhdx+vDRrLWyq9hiMzWieAWJsRTSCXHyylhYFqfDIjmB
	 FUWVT8WBLlXezkhhWAgCvtwzSy4OtmaRDciUHl2fwzhx9Kkr8ZjB1/QY+yYtZgRoQBgib
	 rhDTTZ8p7TD+yM5lDEUTGs8s+U1D6sPkTGFEXUGerISt40cjnrM3gdou9y+HPsqdsaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVGHimMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B994606A31D
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 12:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B994606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVGHimMq
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a0387fc6so84417e87.3
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 04:54:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993691; cv=none;
        d=google.com; s=arc-20260327;
        b=enLiukqFyvoJ4iQeQac8RMnhCaGtg3XeINgokTYvMd7OcHuCOhThZDaPfR1pwXBg4M
         dNuvaDVLhQZ+ouVxQ2OF7yn8MTFY/CHCfvuI+dYdUAvDMwllfO9YoeOucwHv9iA0DN6E
         vFVDWLhPSkesu6//1shMnOrd7tuoBahZjVGBGVvEScK7Gtkxpe616Ek9gc1IzS5RhzQc
         dkwReqquMPoq/YY/SukD8S4MvJwIODJ9wpoBJCKTntbd+o/H1ztLEe3rTHN0cCuCWCzy
         PiTEfygi8pC/eHGldKM2p9ntjoPHm3ZOLHlf/wY2bCblVgv4//unLAMznarEuNW0qFQ6
         SF+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
        fh=iKhHtJYDTtDG83AmGtRE0g0nrsccUpwAz4DtiSeG3Iw=;
        b=U4ZvirL/q8lH+4gxK4+XMFUiUWu/cZ1IPR8dzgihPwNLhsz/nMIipaWSL9ipK523L/
         ffIq6wZHkgjwieuo3lT5ZARNQI7JRNJGdXSbENzirBTItGIZDQsxFOk7nPb1rSXECcYv
         wu63MXF+qesg2dWLBuw5dCCBZ/rxpSM2VFQunEpddQWVXt0LG16j+K9NoSEa6+nRzgJd
         44PZ9hXHwgQiIfMd17H1OBT4H5ri0XHgVHAEJ4NznIzGHqE9+wmph7jjGSpsRvI/RO7Q
         TyB7qKeKynyyKUcqlOdrpniOhPbyQFEvnQ2GHRUriOk9VJZ6ArYRl2jJnSa7ISR/uPhT
         F1FQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993691; x=1797598491; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
        b=DVGHimMqlx+a7XsdW2+yzmCMfH6jM3bxC3WGbV3gFylm+TPQaSu+a4/w+31IsjfkLG
         A3V0lt7b/ByRJdQOKCOgl9kQA5Kd8ZBBnD4ZIhq69Y5FVr5z0RQNawWh5Z3UFChue9Pb
         TO9YU3E/57HWYiwmV5h7M860r15M2jI9EJkptKdRiCsku4YanTi/FsA/uZWJZWVGxJg+
         sfIBjAuNrc2eAXIMA/qMszw15t4X5RMz32bMqYv8fKTtf83tFBA6wPNLBzA9jhP73DC8
         6TDzLRInU0d9PB/o5i73OwZ0+q3Qm2vl/8GcKcQjfbEDG8clk9r6i6+toW+ay8herWrS
         VWqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993691; x=1797598491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DpRPDlicQu4IBW127iymopVf/8C2qgrbR2qsFdzA7c=;
        b=b7PCPgCP8Yy124JI3RT9zdfNDO97lsQSiOELT4A0tohg4LlKl6iXNrJV8M06uBT+gR
         pAkhSH+dKXbzOI16F4YEbvlWWeEZ54KST4HcugdbpMwe+yq7sh1Fp+y2MvHXqR+Dp/+E
         Kz5i8js7fwH8qZjxZc7MoRj+lvNIXUaUyDuCeMLioEmyQnxNInOfGWlaacv7r7F6IYxE
         sM8Uonr8Yrz/nkpOawnuUHqshZCmGSI+QkpGFMplSOQZZvGasrliWy8Cf3iPRQ8Balyy
         0urj850efvIk/jth7eC2BbCE4qDeJU1t/2nYgppW4/ZG3lWjflsILdAPGKYm7LJojXl/
         eP9Q==
X-Forwarded-Encrypted: i=1; AL+hErHcSaELunZIsKyELIG07xE8JNtXI7Wge247xJzVrX156lPwBJrDPQfNarMhqiDu2gPxKOnp@lists.linux.dev
X-Gm-Message-State: AB4q+uGsp+cJ0y5cYAvZgcAugOPblKnXlANhhOktbfgjbbRqQ+OH99+k
	r16rwevImfg1/RVki6ZIDuaVtd0Smszw7VTiXRfejYaQaL3pm34E/0oxyMFkvKCTAeuGUw40Mfq
	LNEYWhe9DvwPM3MeOid3e/XWATlKAqcs=
X-Gm-Gg: AZFdTZcq75MTJhXROlKrDz8T4WRDZA3TdLCjMl0TEOVmm3d2B3YNMdFvsDGHtwOP1ZO
	pYPuFdj9QS/3nJoy6qAJqnDefZBIZeALfIHzmej2x9jPT7BJ9tYJzMe6p+wi4whnDnIOM/W797r
	GffYDMgS+UARpqM12BXLWwtLehxPc2TAWMZONt7JDuChiAH8e/uQDiw2IP3HXdCWegjTKTBHSvt
	q7RZZDZShCNlVY+ojW8Zjr4cbSrJH6+jPY7d6m0zN40+LinouJlRMyzhSxoNg1GUlKRntZHzoGU
	mW4XbsJ/7K+/vW8xD8pQfLtzjGOGTzT9kGWwUX1hy+xDtvHhTHwJz6WuEj57yzv4yx/XwvDPPub
	WuBMOvGQQwIp9025xhnnSSnc1JERp9bNdPcvT+sOsA05kj4nR1XMhkhy5MjJxT57Zhc9NiX0PRw
	Mzeat7yJCgATWNOsDIEzGpsFCTLsDhXTBsm+9RtreUBn+FpYbrJUV3iNJmVhOC3zTuKhYCLx3FY
	dj648naq23h/q+8H5iLfM/0fULMEwaZlXs7LLz6S/EEenBwRILX8BgjvLRfVBnMZOXnvdze
X-Received: by 2002:a05:6512:340c:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c50de59d5cmr421682e87.2.1796993690509; Fri, 11 Dec 2026
 04:54:50 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261016162446.121509-1-ojeda@kernel.org>
In-Reply-To: <20261016162446.121509-1-ojeda@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:54:38 +0100
X-Gm-Features: Aa3M54o6GdPuHd8J1-hMIXtEVEpKOW3sQF8SNhGjrSmXUe_OzF9PffGGng0uPRI
Message-ID: <CANiq72m7r22K46AWHR3XbYdKP+cd0vE7RCQt40YnN8k7KP70sQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] rust: std_vendor: add `likely()`, `unlikely()` and `cold_path()`
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 16, 2026 at 6:24=E2=80=AFPM Miguel Ojeda <ojeda@kernel.org> wro=
te:
>
> `{un,}likely()` are commonly used macros on the C side -- there are
> more than 25k occurrences in the tree. Rust is likely going to provide
> functions (not macros) for the same purpose: `core::hint::{un,}likely()`.
> Currently they are unstable under `feature(likely_unlikely)` [1].
>
> For instance, given:
>
>     fn f1(a: i32) -> i32 {
>         if a < 0 {
>             return 123;
>         }
>
>         42
>     }
>
>     fn f2(a: i32) -> i32 {
>         if likely(a < 0) {
>             return 124;
>         }
>
>         42
>     }
>
>     fn f3(a: i32) -> i32 {
>         if unlikely(a < 0) {
>             return 125;
>         }
>
>         42
>     }
>
> LLVM emits code equivalent to the one it would for similar C functions:
>
>     f1:
>             test   %edi,%edi
>             mov    $0x7b,%ecx
>             mov    $0x2a,%eax
>             cmovs  %ecx,%eax
>             ret
>
>     f2:
>             mov    $0x7c,%eax
>             test   %edi,%edi
>         /-- jns    <f2+0xa>
>         |   ret
>         \-> mov    $0x2a,%eax
>             ret
>
>     f3:
>             mov    $0x2a,%eax
>             test   %edi,%edi
>         /-- js     <f3+0xa>
>         |   ret
>         \-> mov    $0x7d,%eax
>             ret
>
> Thus vendor (essentially) the `core` library code to provide the same
> API (so that we may use `core`'s directly in the future).
>
> We do so by implementing `{un,}likely()` like `core`'s `intrinsics` do
> (to save a layer) and based on calling our own `cold_path()` instead of
> using `core`'s (which is stable since 1.95.0 [2][3]).
>
> It turns out that simply using `#[cold]` to emulate `cold_path()`,
> suggested by Gary [4], works in the cases I tested across all supported
> versions so far, so we can avoid the complexity of having one more Kconfi=
g
> and conditionally enabling the feature in callers (since `cold_path()`
> was added in Rust 1.86.0 [5]).
>
> We could optionally call `cold_path()` for Rust >=3D 1.86.0 within our ow=
n
> `cold_path()`, but it seems that it is not needed, and anyway since Rust
> 1.98.0 `cold_path()` is itself `#[cold]` so that it works even if the
> MIR inliner can't inline it [6].
>
> Even if we find that it is not optimal in some cases, it can be improved,
> and meanwhile we will have the means to annotate these cases already.
>
> Apart from that, the only differences with `core`'s version are the
> usual changes (`pr_*!` calls and their `\n`, imports, attributes, lint
> cleanup), plus a fix for a polarity typo (I sent a fix upstream [7])
> and removal of unneeded code documentation.
>
> In addition, add them to the prelude (inlined, so that the documentation
> is rendered at least there, until we can use `core`'s).
>
> Link: https://github.com/rust-lang/rust/issues/151619 [1]
> Link: https://github.com/rust-lang/rust/issues/136873 [2]
> Link: https://github.com/rust-lang/rust/pull/151576 [3]
> Link: https://lore.kernel.org/rust-for-linux/DGA6GUR58QJ7.1XZZ0P4VZNW86@g=
aryguo.net/ [4]
> Link: https://github.com/rust-lang/rust/pull/133695 [5]
> Link: https://github.com/rust-lang/rust/pull/156863 [6]
> Link: https://github.com/rust-lang/rust/pull/164374 [7]
> Assisted-by: LLM
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>

Applied (both of them) to `rust-next` -- thanks everyone!

    [ The fix [7] has landed for Rust 1.101.0 (expected 2026-12-24). - Migu=
el ]

    [ Rebased on top of the `warn_on_once!` support, which means the hint
      applies to it as well. - Miguel ]

Cheers,
Miguel
