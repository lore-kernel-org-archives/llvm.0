Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399845;
	b=2+lmRvRrJP3bF14TQ2CCbIXQqIg9I9pEeB0n3hydxqE6cfcQVrYghCKGaoC4R8aIKKDx
	 ZkEBdqnezRGrL7dEqecfk5Q2n1N9nUq998kZRVbJR2qseQ5JmA1jTdQqe6ORdIL1SSqRc
	 /5TU4EJ9LEDG7UB+nBTobe6NHBIFH7o5k6KhCAXmplCnUMb4gXPoEroYGn6vsPblZi+YM
	 eSIOUkIZE6vj4B300oLQmDAkLBnzififyQENPk75G8MOjPrOWmb+0qlZ35+QbKLWVpYt0
	 h5wV8KXEH/LYHB0oc9+0+dlrZhin+QC8P07N4qwz3MiKAyAb7Y4l6UqJuLImWWLdDQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399845;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LMxDXN6TG8GaNuKHt5vzErdhIXEpFtzLE3uZxAz8pK0=;
	b=Snl0PbzpFXZdBqTpmZUXZsXeA57IwImjxGkIGQpY4Qkp53OkmpLzmqfBDitAlAfj2aus
	 A0BGN46285WIBCOuD6lOlfDb4mmYQpU13pB/qcdWlSMTC553RqOBCyj1Hn2eFOqz8TNrA
	 0fK5p6SLtbzewL0BhvDLXvRD29iL8RzfxV49AVQgc7WWa6zWE+wd0j5hguwmwl7eMYwR8
	 55jHyQXKUbB/WFZpIOj2C+Bri6/vU4PWJBS0LIjIQNud7bnwJXmB2dt5ua71NE1MyuxPy
	 cze7cBmallHpfU1i8TuO35D/13HF0ClnGBzzkzYBCXJGllelhD6NFmJFi0N+nHplZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR9sQR7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCC0606A31A;
	Sun, 27 Dec 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR9sQR7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E43E1F000D9;
	Sun, 27 Dec 2026 19:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798399844;
	bh=LMxDXN6TG8GaNuKHt5vzErdhIXEpFtzLE3uZxAz8pK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HR9sQR7D4B4021L+xw4zIxF1waRJI3fegrWbxoXiGDfD2vT8m3irOa8BExlfLJebh
	 LMkf2M/x4ubapljFMkxid8Cr62mVA5VLuR/VqOEbzA9R2OmMB4bcqg7OVIqvJ8axOP
	 H1r7ExlAAdyr9QTs+MaV9XXGU/KYLEzVH/QfHmBB1wjE2qKS4kP+6NiLO9X42vuJSd
	 0Ja5KHzsWaUlb2P9nTUp6YF9RlKqiTelceHhbSqMszEodPkhhpmAcvfBTmV/KnMhkS
	 rBVwxc90dGLmqTgbbrqudwHBOjk20bnOXFXKauxVBdS5jzN4w1w46gj50L+kyQN6hD
	 Kui53Tj/E9Xlg==
Date: Sun, 27 Dec 2026 12:30:39 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Message-ID: <20261227193039.GA885922@ax162>
References: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226182336.25194-1-pepe.schlehofer@gmail.com>

Hi Josef,

On Sat, Dec 26, 2026 at 07:23:36PM +0100, Josef Schlehofer wrote:
> Commit 28187dc8ebd9 ("ARM: 9025/1: Kconfig: CPU_BIG_ENDIAN depends on
> !LD_IS_LLD") disabled big-endian kernels with LLD, because LLD could not
> link them at that time. ixp4xx_defconfig asks for a big-endian kernel,
> but a build with LLVM=1 silently turns it into a little-endian one.
> 
> LLD supports big-endian Arm since version 17 [1], and commit
> ce3267a39a92 ("kbuild: Bump minimum version of LLVM for building the
> kernel to 17.0.1") made that version the oldest supported one. Remove
> the dependency.
> 
> ixp4xx_defconfig was only built, with LLVM 17.0.1 and 23.1.8. The boot
> test was done in QEMU with a big-endian kernel for the Versatile PB,
> which needed local changes.
> 
> Link: https://releases.llvm.org/17.0.1/tools/lld/docs/ReleaseNotes.html [1]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---
> I have no IXP4xx board and QEMU does not emulate one. Mainline does not
> allow a big-endian Versatile PB either, so I changed its Kconfig and the
> register accessors in asm/io.h for the test. That kernel boots the
> OpenWrt root filesystem for IXP4xx in QEMU 10.0, and KUnit gives the same
> results with LLVM 17.0.1, with LLVM 23.1.8 and with GCC and GNU ld.
> 
> BE8 stays behind BROKEN. When I allow it, an ARMv7 kernel linked with LLD
> 23.1.8 boots in QEMU too, with the same KUnit results as from GCC and
> GNU ld.
> 
> A test on a real board would be welcome.
> 
>  arch/arm/mm/Kconfig | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/arch/arm/mm/Kconfig b/arch/arm/mm/Kconfig
> index ae4ae680e..856c16d4c 100644
> --- a/arch/arm/mm/Kconfig
> +++ b/arch/arm/mm/Kconfig
> @@ -773,7 +773,6 @@ config CPU_LITTLE_ENDIAN
>  config CPU_BIG_ENDIAN
>  	bool "Build big-endian kernel (DEPRECATED)"
>  	depends on ARCH_MULTI_V5 || BROKEN

I don't think there is a point in taking this patch now that this symbol
is deprecated and made not selectable with the dependency on BROKEN
added by commit fe91e4e9da70 ("ARM: mark CPU_ENDIAN_BE8 as deprecated")
in 7.3.

> -	depends on !LD_IS_LLD
>  	help
>  	  Say Y if you plan on running a kernel in big-endian mode.
>  	  This works on many machines using ARMv6 or newer processors
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> -- 
> 2.54.0 (Apple Git-157)
> 
> 

-- 
Cheers,
Nathan
