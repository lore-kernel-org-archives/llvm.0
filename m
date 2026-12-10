Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898001;
	b=5mpIYqrUhOsIRrsfxEks97t0zefYtGn7kr75WAI4acj50wpo3WU/WviU2XPA1dx9vAKF
	 pAFKmTj847mt9XBAM7f56uB0l08d3GuQv3EGxYt2jXIYbxxjOY0xHaW3qiRJmvW1iwZa/
	 pOOu02Bbr/jQjMI/N/9ksJ30QRxim96+EaWk0XN1geZ+2jAftQD4+JcmT0Sag1xxzWIfJ
	 e4V5sG+o2EEcqvfGX5+DkrzuRFziTCDLj0M9Ye/NYIMdgnEX+Z9m2YbqEPw+m+ymejRUd
	 ryfrncjh8BMQh4LdNbXmDUTcbaVNIF0ZQpsMFJ3Y2YEs52Y+CSs/IExznQ1z61Qk2eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
	b=pZtvdi98diVHPv71AWFn4dh6j7agcediB4GsCwNXD+rg2eMbdyrPVwHUV2uH/LZMjLBM
	 UwLFOao3Pnm+GtTpzHhDW8405IMY0q3a/JH+3+Vrz05Vzf49fMNStzV4mrhCK9nM2givJ
	 qTP0br4W9WHWiRrhpYU3jyvvvp/5b4q1XcE63lT/HuNL1EUQpzL2KemCVaCkq+B0bZnTK
	 xsCcY3xNTU9WsS/4ABJbP1diGh10fpKKJZ5nymnoFh6PbEEHhjhD2HzcUL8uHdFZXuUaI
	 0y7SZLgn6DVc04nmfUsxkEoIuiMe+MhVlxA4xksl4YgDJHSsHRGEXA5vDZvjrG8lAuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wMqbI/e5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB307606A6AB
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB307606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMqbI/e5
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b022afe9ecso2135731fa.3
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 02:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897993; cv=none;
        d=google.com; s=arc-20260327;
        b=mHfSYWu7XuxBO3dkjl7fSBZLsAbIHABcjpFIgzLhUgBHafMnHlrW2913rIl+VY6Tim
         ste/D0NT2sf5fNuB4qRPOAUR9BLZ23NVIGA1NwfD+kD7l8woChXQkr0FUlYmlfcNYa6P
         1eN+DpIt+2Kg4R0c8+IjMGSsFi6a1JMNhQ1aoyKRsSkOVtBxNkb6D9AkeaSqOPTG8sPd
         5QaDQp4EZgTSRkpYwhi7wQXtjYr9OGK3yl5O5yyw8MC24yPX8bUJwwG2riesWmuI3NHC
         qBJBAt532JKaMX6ZlI6NW6CLo6ECt0bT/wgAs99xhdnwYqR5WcugWVAYE4KtVHZonrM7
         q2Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        fh=GPAzvJY7PyD1xUiSOHeA17IdpEzCRdnc5C+BP0m++j4=;
        b=SQLSJYkj+g3Et48Z2fD6jjSJCWekExrnQdWZunHmMwGHqrdrJBWcMR2bT4jv5KvY2T
         PIQkYigD9MM6lJ02LaQuuXXYhNx2RXlw15Nk0yCBEc/So58T/JRnCp4/3XUQ6bCAObJO
         TjeVt+nurMNH1PantBpRv8PjCjisSQWVXmUUwzPSg8ZcxRPSo/fFGulcwVgxqn6dRw7O
         GmBG8AGlnfJLJjzIz8JTqkL6RHj/v+LbhcY5/QiVq8ouaFnA/aJg9sXoVgdwdf20Y2Y7
         y3xIoQ/Vin5qha4etD4NIreyIdS+Wl05irwyk74fWPgf679cQJHQc1OW6ppqcthlDDTl
         H0Gg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897993; x=1797502793; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=wMqbI/e5Vf099xrNAIBtaHx5VcDXCP4u1WOpzzXg0JHVEZn5dD+Vq0r8cVbqG0XOD/
         wVHG6Oi36tUaK+JeoflhbVImoN7iil/xlf7pdKy3Db1KB4gE+HLd/CGMpj46UAnOm7HN
         kf045lNVX2BlPljCgB3hdNyxWNcNWtGk1zGhmjw1/+Jn0DDu89ZP5Wm3RkYPJJHZhITd
         PxoiSaDF8ZnShp11TvyfaQz0sCYWrVCAwuTKb/n4wEhXr7MPvKCL/kAIogUfIkkay0Xq
         ej+9PaVpOX65gwGZ9l09nM38mwrIDTXurlfZs7miH/EXah2eeWxTVwWm9VbLb375+pSG
         13Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897993; x=1797502793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=eX4FjvyFY8kF0gYxBmFBADNpK1UmV3b4U6DZ3dipukvuOJtymKonrfoYlgW9P5H73r
         7wfY1EVWeDhjxLo9laEvf4nYmLNo8NUwefh2HFNenxAwlG7/C6V7cuxKDm1vCXzJPbP0
         Js1TazCVLVV2A2ludIEZmiK0t1WbFfJoqRQTl2wWK1gndyWUB1WvTOpaM/EVy8uYYT2L
         9ODKx1u5nXNOf+N+q0kakO3uIfkQ9LN72YRRj+5ISSjCA2qaWPjOxyURvC4j/2VDIw4J
         7+vH/nFaiCqyhB3z9QjjM7EhAA9aX5f0EMDRNRqp8bNLYasnJ+fs0YzIbjwiAO9l6HSa
         G8GQ==
X-Forwarded-Encrypted: i=1; AL+hErGjdpU+9iaeloZUp5BANIZNWdHTN5LTDU+Vur51gtRqpkDYkpb32H8Bx8EBWsHlWAbNHhRW@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ8+DueD7QztuDHwUsk3jke35TVvCv0ZNG/oB6aOP7lw48siQA
	WBawHD5KgI5Yg6arZAKl2r9H3U2QdChb6v7aLD/9dh5fOlvMMcZnLeWbbHh+Pz9cjWvgkHcgcdS
	GfB/rhmIh4iZvnEMWXMf91UE/DmZiXHM=
X-Gm-Gg: AZFdTZeyeuBz979rAFZWNnnKbyQF8bBhTWwopcuMFzJI7QxlLZBIKmnHvY5wZtl8jmq
	4sKJje31T+JEhDN2rN6FwCM29nKRHX6xqniWD4IVYZO4I3qDg7xH13PVpZSCEKRyeTRW9cIy62u
	M9VsEeKlmWzRN9B7QL2R9gKHzXf4oLCKfH2HII+xx/degJcPmH9Q4yECPA9xoPSpur3ix1O5TfC
	0suzeVsqaWv1lhI8YxVB+FRG9LtUxCeHPBdiiW9FxBGvws+iw0Tv/PvXVJGxdImFx/wTCjfZVKK
	v4va5t8wE3y7OkOXxbJlfaI+dF8EV6i+GDYCAm1/NZBxouBOry/qvi9756MxQXP3owRrxgDF8rl
	SS+YDaxcXSmjqxUlOGX6boa1Ov4eDlG6oWE4ACsG8xR6gFKAmhhxHuXBY0FboN2xmtonc0H5IPz
	SH+6+5vZG+Y21Wg7qkz4FRX/Td2LURSrqXPitFJPnyxdKQFaH951dHZXnR7v8GBQjFdZImM9zTW
	cE8kz0wqxwKIqFvYkQkkZDDgEwXIDMVw8o5dpzvugfKRxiipN8Fmz2XdiPuXACFV+Yy7JSoly99
	nRHg0CCqIgPN9pSXtM4=
X-Received: by 2002:a05:6512:1095:b0:5c3:9e05:140 with SMTP id
 2adb3069b0e04-5c3b8577f7dmr1246676e87.3.1796897992690; Thu, 10 Dec 2026
 02:19:52 -0800 (PST)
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
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com> <20261209205805.GA795583@ax162>
In-Reply-To: <20261209205805.GA795583@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 11:19:41 +0100
X-Gm-Features: Aa3M54ofvRIwf7oVpB0H632lMSYyDEZHYqAT752kf6_hiWbaO03tBVtElcNx-h8
Message-ID: <CANiq72kotKAMxXH7bMZpDvxerZXDw=jYFJ0=QF4sDVA7ViE2xw@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:58=E2=80=AFPM Nathan Chancellor <nathan@kernel.org=
> wrote:
>
> Yeah, it seems like bindgen would need to implement the equivalent of
> '-fexperimental-late-parse-attributes' to make this work?

I see Janne tried to pass it to `bindgen` and it seems to work, so that is =
nice.

I added the entry with a couple references to our `bindgen` list:

  https://github.com/Rust-for-Linux/linux/issues/353

Cheers,
Miguel
