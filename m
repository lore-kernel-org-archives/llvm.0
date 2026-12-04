Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396174;
	b=B9dfjvAvlG9L43R1JOP/E2ILqZ56aHi+Dn843FlTh1J9e0lQRgRlwfPPKaftOYGitT9A
	 AGDbEKPrWtnme6jFp/XtclE86UjqHu435qTDWjF16SmQMw5p3iLBa4nFhrACoWIGOcw7j
	 gLrgsLXafVPzQFlFu0dcsZomt/wIJLkOtlLHPmeNj+qPBg4PRAbkiogOEe7JpK4s+l/KL
	 7R2jdsIoTdBoIpczgkAY/oyevQwh4SpAmrtEcTU5G9Sbyjpn6QoPSoQxkguOqqKvCe+5N
	 6e3unY+aKWxvUZnIl8Ro9x5XDn8iLyral1vJxME34a7IuNcP0b6Eo+g9+KwR21P4DgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
	b=0P0RElRSxbGe6jf6+tlj4zRY2ucZwCiPH8mvKaA/rsq9IkuK+N2xY6pN02ow0JcDDKNw
	 +eJWIEm4PS2nR9s8HE75GXSUZGLDEZ6ZACr/+HeIquXUS441b9OZJM8/rhSjuXBr93WIH
	 hRiq8gqs0t7CZdx0en1KyZRUvJtdzDCL/uQ1JDV6mDZlDKxcE4E0xWRNXMrNlrTXQpUvs
	 Q68e5XgaP8sAO7ZER4kI/VLvaG938jlyrBN0w8H6ttY6Qmxq7FNQcid248uEkeHblim1Q
	 UeMG2C+pL+ti3ukir6fGMtipmEY/kW96U57b7JNB71XlWDEydivbSCkbtZ4f97nUL2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Q1FJJJNz;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA05606A6A9
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA05606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Q1FJJJNz
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so9279405e9.3
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 06:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796396171; x=1797000971; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=Q1FJJJNzg+92Vl5BN6F4V2v79vYL4P/BWmjkvKKeIG7rHNa+NwoWLQNUoIzTJxAMDA
         6++a+R3Y0jdlshREIV13RR8vctD/QHeW4/HvOf5J1aMjo8VnrXSUdMAOsoId2ALSncYl
         7Kry5s0urJcJ8pNWbVdTQQyGW1PB0alqzOOhWJpOkoMac+Glw41DW19cmmuwGlWRtCiv
         jtT9AZJDLQDub9KWXfhfbiAG/yOMQRjz7Y45c27CEHKmTNNO+htpz1Y8bSrnphPjuGfR
         rfY1mOHkcmVHETaK1/tsTRs5FJ9avqbfanzZ6RkSzJBdkEvCcC5BgTTxIv0yNfLgrhbA
         2BIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396171; x=1797000971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=kXiY7cBoMbzl92A2FxSJl1rjBtXNZ677moS71IdUwSrIefByIF6xBnPWuiWxCngnEG
         i4OityYNRICM9yMlzyfw2PSMNNAoxP648zzf+8HU6FIFW3h2VrtcFy8o0ItXxfyFDPGY
         76K2Od/o/I775Eg7U+k8iHcteTaDHtsL4IgakLcJObK1LyHR+tE5Crro50FVAvmTuR1/
         gHRv6v+WRCyeS0JLDwGGVdcVdWb7RkHK02wfwZ9Ud2x3AA4WAJxHAl56fHDFIVi4vXqd
         6q3k2AYXifaWctsw51zjVLsRrhZ1WCjNU4JQF5FtRPa5ZZQm8V9kZTdtiej35YI5rAU7
         KzWQ==
X-Forwarded-Encrypted: i=1; AL+hErHJXcAW3NSxQvwEVlxQIlwuedAc0NKGSsPZvNgIi0PQ0lNK1nfanrPn7942LIGjo+fYcxzc@lists.linux.dev
X-Gm-Message-State: APuU4Z/6SNgXh7I6e8cPgGU2EBHEFrv+ewQSHd4a3FpLpuI01vcTGKYf
	o8eSyowYQBsq9yCx3NzcqSIVfRRnKlKkL3Peil8hIcp2ggag4uRTBQ6gEMO+MKtoxYs=
X-Gm-Gg: AZFdTZeueKPRBJtbFzD/2+XNiF7hR0/1XQ/ftGVW18l3sWtvnqnP2jYdQTmmsNFZnTV
	4w3VHIuHpNTcz3Q9LI7Ob5YvH7DtRmvlNPUrYjlerPNt9okH8cyeUTVET/T8/uT4mwVG/5TqKRB
	RneM0NccRfrTkGCaNyotiYQ6Q5mtuuqFAAFw4FlLeQqew8oz0owpb1Pkr4vlTguV2Pxah4kfbpx
	/ujCrcGruL3mRf8atzdAqLzlPQwG2kcQJaEXvVlQS/nNEGZu7cVIqUovJOgaTps81+88+3pTFvh
	KG8hcMIHPkBAVxDz5aYfh4cUYBAaSzKId1al+2rhtyq5/0tGeXXMm9qIK5Ohgq1vvPPSdKdh0wL
	AjTeTKUzDWoxsCro/CLU+eSxEw+xw7PzurxQORRyeWF0Us1c7Ips7jf0IJiDd/DGcbYSut0Neqp
	K9B0Q17n4nsCqz7fxLNQWNQQxe4R5fNKm73oYS1wTlnFjiNzf1WRSu3shuVEZEYs4KAlu9iiHcC
	4FIZtuMSLHyw9CwvZQyPm08Yvm+C322T6aki5lSu+2GrSsPkxs76xg1U3PhJ/S9sSZNREpcC4ut
	KjDEd6gnIUvMoqrIjHx70Imd5r8WOLgBYlCrGZ/xyyj5c3GAL8PeOp94/F2AJSfw8URP3AfP3P+
	JhBc19hqgRtz9gkeu8KjKN9UZ/BQreAozAiVV
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr46150975e9.27.1796396171586;
        Fri, 04 Dec 2026 06:56:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeeef5176sm26952705e9.0.2026.12.04.06.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:10 -0800 (PST)
Date: Fri, 4 Dec 2026 15:56:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <axLT1tUkIwtwx4W7@monoceros>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ix4uzfxd66drmf5n"
Content-Disposition: inline
In-Reply-To: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>


--ix4uzfxd66drmf5n
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
MIME-Version: 1.0

On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> A typical kernel build consists of a frustratingly large amount of time
> spent stuck in single-threaded bottlenecks.
>=20
> It turns out that there's a lot we can do about this and doing so
> significantly impacts kernel build times.
>=20
> This series makes allmodconfig builds up to 36% faster, incremental builds
> up to ~70% faster, and noop builds up to ~90% faster.

On top of next-20261130 a build test with ARCH=3Dm68k of mine experienced:

	cp vmlinux vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	gzip -9c vmlinux.tmp >vmlinux.gz
	cp vmlinux vmlinux.tmp
	gzip: vmlinux.tmp: file size changed while zipping
	rm vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] Err=
or 1

It built fine on retrying (which I guess isn't a big surprise).

I didn't try to bisect, but it seems to fit the other errors reported
here, so I just throw in my error, too.

Best regards
Uwe

--ix4uzfxd66drmf5n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsS1IQACgkQj4D7WH0S
/k4pVQf9GaknatzHtEUZLl4OcA0dZad5ZhSE0DcQGKQjU1atSYzwbnkhKNNTWYnV
QDDyHPl5FOSQO1BFWWkoscGCVJ87EvIoNisfqOXlXaZpAtl1gVNFIupPnq9NqH+I
WCosWrGBwRvZ6PN2pNppvrC1B94T8IibjcPZ0/bkFJUIybx9C/1/1Q6P16yYjxZp
yUGzTCQjauKkwdxPVfuwj/gRsTPrOF+rDS4PeVgiCDTwEaX/JVH7Zk9zA1NEVunm
DPC+J+kT8nmTSTHuizukjq4sLi+/I6MS7fYTdvJb8rQVGkjw3NZiEg5Yp8RZ1NBK
0Gs+BJa4HyMF4sdfz95cMgv314gLqw==
=BbP1
-----END PGP SIGNATURE-----

--ix4uzfxd66drmf5n--
