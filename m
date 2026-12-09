Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838912;
	b=Rrh1LiDIJOnYvNgoRfZkG8tqfI014aeR31CMhJQPvPZTf3/Dfg6S3ctkt3ZPGx3msyFG
	 tmyC2+C2QOyDLNK+afBn5NyiidwAFxC3coNhg+1YfVhVVbaO9KfzYrYPrGMYP8Z0kP0yS
	 vlJyTcRKkxbXXqRtU3SYQ35nyfvoZSRyPLXSyracnUT+mK2pmarSgj857Q3TxH2t7MVd6
	 wkGjOtPDFAKlzZvunOeCr5K9QzglKxLaY7JCYSYbikoDaAU7dG2UkDJDAi0m8soaAIoLl
	 lONAA8eBwftsibYnLLLmDx4VRn5xS/Ip0RDGdVWrm53YvGRjlX7oXdEBkU+RogVzZEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
	b=hVD64jHAww5Aq00eGTl6NMGq+T9AFaMQZOO8ezatjw/0svSUS43vk3AHRmeTK/xdEZBa
	 7+ZctIo+utjQGkxNsDPRDEN+a6sr2OewKZ8X4iZsjrlevJ8qulrVnB0axLDzZF7GgZPsT
	 WMUkEja6pCisBed1pQyNc9nHhM7QQ0ANBldYumAMLeeUr/EsCL/ePcymdU3t/+LDwjfC+
	 8fvOsdfYCelZ+WdfU4wGhIWasfEXXQCJDZt6/oBnsAH+lCmM6tlBWya6W4onJdp9NOD+O
	 MweqrMyXotsg7eFwKNBZDDjqwvCT3Tzw2FzCknaiO94gwXWHFUw5NR8abFrHYr6ZGtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="THZfR/qu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D416606A323
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 17:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D416606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THZfR/qu
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so902736f8f.0
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 09:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838910; cv=none;
        d=google.com; s=arc-20260327;
        b=a8+MWzDb7DXCf62nbne8vGDX803LbnYDAJWekcUh5+a+BZkwVXAdP2vRB63xUi0Vt2
         StODV4k4ArM8NPd0xtbsq+TC2yycqQkjGtrpaPWW9ptQOQ4EAF73lsL17YdkZ2kmXUT8
         peYq1/l0HTspfbr/JzKqTP+nqDBINNvqIgf+wf8YohtxZh4aHivrCMwX0h4x9lL9YTkp
         HO1S6dkLN5dZpFaCWo3sF9X10FUWkRC4cTRYen+FQIHp/AgcIUMfu9ZomwrHUqyrF6Nf
         DpBm9uBeAW1+NGHL3mCUTqQDLCdxrG7TUE7IS+ia1VJJoEGGeDm9GSbmUVuSmAghonRe
         +NEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        fh=VZ9UCC3ZWfWGRbuJxEs4jTNB04jmJg2dIBzZ5J5mPSQ=;
        b=dN+2+XyfaywsfLcolKIJawiiPVaED88HWqjj4r5n2jXKfoFPwnjcHiGkcGlnW93xby
         5B5MI7TkEWGzfTbx4bRALoziyZYctiQLwO6HK9VHF/v6+lysflhr+88zcT+mhWAIO0UB
         g3ztt+ZoLoMnE/cj6KzumLXSWvrrHANlIM/ys5ouMgqT3oEnltYr7drz7l5+7VpmQrnZ
         6l3dCcszw1Ig8SEG1kSXRe3m/h5QirI1bwbnqNDasOVXI8lgz27Z+nJs1+ruJuhdWu/q
         huqIg0YlIk5S7LKzIOx1UzVK7xKGanlSX+lfnGS9LmY/dgx1DnJyBomWHBq9KGr79Lt0
         Tusw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838910; x=1797443710; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=THZfR/quSVdkxrHFqcz/XkfOfD35Th+rIiFmAN/iXusLCAlShPVGi9CASMokn/JG8/
         RmCvGAuU5SdWBPFLGSIMXVl2iuzBGySM0eD4oHv9Fmrqo7n5bJ4ZqqnW+3LKscqsmTUj
         Q/3T7T+P7C1vbfVLyl9cwB0l3a7/ArQxoUSfy0QyXw4om5eG+Zx4jcE6sxhK8UVvAPoY
         G7eqYPk3Nqm2oz2XH07ADeEQXpNvxaG7qJ0GvzjEv1FRReIifIjki1ahXF5a2ledWqfY
         /xSLLSU0QSaaoYH8wbGfGLdoRdHSOrPZHdshHywOAoto3UQLy0bsbnVNzH3gF7BFSFna
         1Vgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838910; x=1797443710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ax3iugVF45oOePAVo9FqgnWvx03SUlDQRRARZoeS43o=;
        b=MaQX+DfgSyY5r+cDb3qlc2aNBa7FiZmrpHajKEQ/om/OlAXzXTjVVGsQ4QC3gEeb4s
         hzy3KjDWxMHJOucu31mVX7xi0OjEkW2smDU0nUmt6KpS513zJVWarQcHDRZwuVVhxwY/
         OjvdC6pJ2iiG9UwbilpAwWcd9C+mcOGVG+YnyB9FJFU8s29t+0T0BrV/AKoEMCJhEYwK
         hVpJNAd9OK/ObddIFHQ4NEo1HQk7MeSWkKj9ImNYIZM+n+2JWvALPWKSWnlboA8ky+BH
         v85PPpBVIFSCItDUPjUx4WZH2Vg1+mNPkcwO1BjuVoBQ7/x+8RCmSVhXtUe6vL/NZrv6
         7W0A==
X-Forwarded-Encrypted: i=1; AL+hErGS0dez4xG3cNSkobfIQzhYr6zQZVpvNdoHcJtYyqZQt9z1wvLLSk2I8CsAMQisN1ZUhxlq@lists.linux.dev
X-Gm-Message-State: AB4q+uFRKZ5hvS+pa064k0x8EDggmMoJze+/XZpQmSlsJ4t7hTbXoCDC
	iaE5JiuRO3p7F4lO4BtJ9/lumgDO6OgU2HoeNUby+eGoVRrIm9s3QLYVdMOjoqIP5AVqEl2lFEo
	u8VKJbgoj0DRbystrdtP2JllulxBQumdWjdh1K3Yz
X-Gm-Gg: AZFdTZeo6oqnDKfpH8KeHiIkEOjAuvX1s6JRPY6vg12tJ1IF5S8NOllqYHiA6vIDilj
	Xt1SpL+i1EVFE9wovlhKE3I1p7De5JA/jocBrU6UN6tSepnc9eCMTF7HlMy+l+pD1EAs0LYjBcw
	QJCvgQedoPXHP5g34YjKzBBEW63/8f5/W9iItoP1+L7CcTOJYADBpny5rL9MypyhD5sdBY2J6so
	FTh6kdsXNy4x33omM6nWGPfqQwinMWP9yvrXFHrf40vTVwgqbkCC/kjTdpBIO4XOLvj/GNGpjzJ
	EdtoBPcQZxGX36jyysOzPV/AVQD5p/A7+DukeZtx+uXPtd7upqM9hwuoKbCgDWOZ0WzpYR0J1p7
	oSkBqt1XVgnsLA04KOCYbxI0iGSg4tf0QByaWai3MnT2rNvxiWvHOlbKLATuMiUXbMGJ8uGvLn2
	V03NCmH2jiuf2vvzHvfUkckGsuzBeS9NKRbJ6Ac2yQd+kWcDN2Z7c9mRhqVSq61Olb2fsty75Y/
	cZ08GuuR5parii/BUwdfVwVc6KavUJH9HtqU6DeWoT4qit100MlXOTFZDQwzA==
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4679264f8f.18.1796838909501; Wed, 09 Dec 2026
 09:55:09 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
In-Reply-To: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:54:58 -0800
X-Gm-Features: Aa3M54o7liwidqvVlmLzTuyzQ9kqHXxlQFTdE3GvoBYtyVvGWXBJNXbXh7zKPl4
Message-ID: <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:37=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> rust-bindgen fails with "use of undeclared identifier" if the counter
> field is declared after the field annotated with "__counted_by_ptr". This
> became apparent after commit a1b818879100 ("iio: add __counted_by_ptr
> attribute to channels in struct iio_dev") added
> __counted_by_ptr(num_channels). The num_channels declaration follows
> channels and results in following error:
> ```
> include/linux/iio/iio.h:663:56: error: use of undeclared identifier 'num_=
channels'
> Unable to generate bindings: clang diagnosed error: include/linux/iio/iio=
.h:663:56:
>     error: use of undeclared identifier 'num_channels'
> ```
>
> This is not the only occurrence of __counted_by_ptr annotations followed
> by the counter field declaration in include/linux/. Work around this by
> expanding __counted_by_ptr only when __BINDGEN__ is not defined. Bindgen
> does not seem to make use the attribute.
>
> Reported as bindgen issue in [1].
>
> Link: https://github.com/rust-lang/rust-bindgen/issues/3570 [1]
> Fixes: 150a04d817d8 ("compiler_types.h: Attributes: Add __counted_by_ptr =
macro")
> Cc: stable@vger.kernel.org
> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
> This seems to be the least obtrusive workaround for the bindgen issue.
> If __counted_by_ptr had a #ifndef guard it would be possible to override
> it without source code modifications with `-D'__counted_by_ptr(x)=3D'` in
> bindgen's CFLAGS.
>
> This currently not a problem since the problematic pattern is not used
> in any of the headers bindings are generated for. There are downstream
> drivers which use bindings from linux/iio/iio.h and there have been iio
> related changes submitted to rust-for-linux recently.
> ---
>  include/linux/compiler_types.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_type=
s.h
> index c5921f139007..99c1c24e03b2 100644
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h
> @@ -388,7 +388,7 @@ struct ftrace_likely_data {
>   *   gcc: https://gcc.gnu.org/pipermail/gcc-patches/2025-April/681727.ht=
ml
>   * clang: https://clang.llvm.org/docs/AttributeReference.html#counted-by=
-counted-by-or-null-sized-by-sized-by-or-null
>   */
> -#ifdef CONFIG_CC_HAS_COUNTED_BY_PTR
> +#if defined(CONFIG_CC_HAS_COUNTED_BY_PTR) && !defined(__BINDGEN__)

Why aren't these guarded by a __has_attribute guard?  (Guessing the
kconfig check guards buggy initial implementations?)

>  #define __counted_by_ptr(member)       __attribute__((__counted_by__(mem=
ber)))
>  #else
>  #define __counted_by_ptr(member)
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261209-bindgen__counted_by_ptr_fix-12d0a13be21d
>
> Best regards,
> --
> Janne Grunau <j@jannau.net>
>


--=20
Thanks,
~Nick Desaulniers
