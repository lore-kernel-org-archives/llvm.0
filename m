Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143592;
	b=H9HRUu+MJrx7dIm6XFIjwF8mrJJN5R63JqJX0XxBN7lVv8qE4vdVUiRig6FO8QFHa6DF
	 +9hWOihWUmUIw4WSPll+TUUV/UyUABb9itiMM7UhUpi57gbUzBB/8uWeSz/O1zPT/vFNa
	 QvoEdvnQO9iqW06rrQWrG6i8QwBIsoC8TtLVhs+zgF7al4MpHu5+4LUOvgWTUgdzSsDz5
	 tXaALngZFQsDtiJxiCHvbAka/04nDb8ZYjthOZPgTY/cgkMWDz7pD6BahdPscFHLsAoCv
	 ZVwgxMj5XIP8gnWyTVmphqhYAwkDk9SJTQVMXqndyv/YTGdooRt58KnE5yghmEK75HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
	b=mWKTE4OTjnZf06JzkDX5O8XLbJ7gOt9/B0D7agp6oB7Mzumg/4XLAl+FaDb1JzrAb0X0
	 nDjDJn0SYwltlOYkwHZLDs2/wez00FO3Vv1yM+32ayE6M7SiWx1AG4QrQ/aHwlapBffIf
	 jdjLqvTTJaDxV3K8jqOALPalotLLSJJ5W7WX/ypRO4zFud8VbV04Gc5k6eZd+J4YeJs5d
	 cfEsLnBSFuWw9WfgcCehfr+cUp4aQv4TMiYSK1pdIp0OvrREXvEgcUrK4kio1agYhDgvX
	 steoIueGzIo9KZPXCS6XtiSa6dJMbXVDLQaSTPYaKpyHVbFFOPmgX98cfTGqzQJw3gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n+vtjEy/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE36606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 16:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE36606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+vtjEy/
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c36b5109e5so25218e87.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 08:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143591; cv=none;
        d=google.com; s=arc-20260327;
        b=eCIayh9jxdrLXRYNA1eniALMLu4cd1jvnTWzKlzfV0IK5ZYYjebOicdcLmcvRMAj9g
         dt40MoOcWupLawhRpY3t+CoJdyL8e6rktw0w6G0peJJIbiQ6D0SGSV7eKsSV8s+x0pWa
         8thtb3p4io5BTzWdRYFA0/F75Y8EmbbZ149fWya0xZjIj3iH/cXkE0tShi+E3C0FxdIp
         05p6EngQKdYd03tuNymRJ9WHhITtZ+4WuCQF93p58VNtyZMv9Ouk/qMOE/ZEQFMruTf8
         FOMyxLea7r/B0HV/JNdn5E7ZMhHJTtM4W4lp05sZ/g+aWUoW6HVqIj9ejgpyVkhRGmv4
         EVsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        fh=p4kavyIxvc76suxe91nbT92IuTDhcgxLZGT7jfwbP0Y=;
        b=eM8ApZpau9MnCsHlOhTYW3VPqcrSuIhVigIpXUxLtjqA0XxLoXyeNZJwk0bsg9X8Ny
         AcqMnLUzEU4DU1iXSf0iCYlmgVY3SW8ZrOqQ4qj+DSNQEd0krNDzBiS5jTemfKgVEXPd
         KQLvQpFSA/cZZX/GfNHCLTqYbYLR4bQU2/F1VnEbelBc3lGVpDp/GqVMK1eg5XAVdk59
         vlIlsRMocTLDzAoVPv7aDv6akKCE276BFKYRUcinfJv5Xuoql4X1uSrlXediyyGifpVo
         jAQuPgp20KQ2WZcQ5IgPsojUES68KpNXBv4c7da9npg9ruKor6tDFHDuoZoqhOc0TpSw
         tJpw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143591; x=1796748391; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=n+vtjEy/UTDJgXaSi0H1dpbrr6mjX9xCefAKk0DEtpu9m0+RIJMBEhhtIHgP4ecQ/v
         jGEQlFPLt21/+0QXlYQCRVYJdZAGhYBOl1xRPVtj/dGjyr634clmCus5NZr+6S1nSrbj
         9s+b3zqC3kzFppadMJlFAhuSUYTE/oK+ABpSpN37M9wHc9O121A69BvWfkpyjTat16Vs
         SCHAr/ZY+z48ze73V8rUv1+cOX+iEpthzF8ZDqe4DTA0EYgwXh0QF+PDbHhGWVFhI81Q
         JTjgwOtxJCVgAtW5O24hVT5zejQL8LjTaSUZrAwJAHsGt2cGfq7Vnyvcdg+KiDLKKhBc
         v0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143591; x=1796748391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3yCkJAKHqJiLL5Ncc4jZqgIG6VD1gHcB9VRGNfYkvw=;
        b=gXalba/xodz3tRq/ttjGLfMeVxhZrBzBgcNXZlwmxOWK2R0bBHi6I9LrY64KjWx/Pw
         hwEBxvanou6NdTRNnGqfyRwyKLncZX/96EICNwHMb2jAMbaenJCKMflO6twsTvp8gyKX
         i/KoFyJP9dYKoMblCJD8NaVqmNWJtl8bCKCmOacHSLA98p6MSVzMpTz1GrhNluYEpUX/
         NuFJiO7mxwdhQOKdAZ+4aEQsp9kZ6UeK6Y21vafhlqB5IFnfOJZNqlefSTTsSYn4YuIw
         tuCDxsbufwmiCE5dvzsuY3aRCGWUtTalOqvJTtHBmcST1ZviCmzy6M3+bUkEkkk5EsSb
         EM/w==
X-Forwarded-Encrypted: i=1; AL+hErFb8u7YSKHoTLGjQHm/nzLvvFa61yYrly4zJLDztBtZ+mmQh/AXEEDMRgguKjvHs+BdPyOe@lists.linux.dev
X-Gm-Message-State: APuU4Z9SaVEhkgikzJZktBNSnH1KnVC+iJMO0+nSoPY7nFk1uNE5Xoc2
	EiWpy+2bYQyOJFrZ7RMjffPmYHrPuS9hg/BY4TV0LEZUHD7p9D+QXewGcrgVu7smOoKehdgxK4i
	h1R5T4E27nBQYYLoIS4lCrwN3P8DMjC8=
X-Gm-Gg: AZFdTZdIrGzIot/ml7trs6OTIz2IQ2UwFc6jS0nNigsirrhuWMXjoYd/ocZ51YQLTQU
	y37WZDU7y8AWVNcMN6dObRrs6mjOC8vgx8ID1xkr+0WLiZn2FPemkt5fH5LBD3bDyMQ2/1W9rEk
	3wjyA0RNRe301irKV2kMLVpMlt14u/z2RK4m85bKcXPzhoRsBqJjhz6Tux747X963KTrowl+wfx
	sRE3Is1XyL6px/FJ6wmN44sBX52S547+5VHaiBgZjDEbw+5szvlMhIE1TQJG43uk1POqdt0R3UH
	/Kg7JNI8yfLw36bghgmqHUsbSh9uAZAp489+qYJJ4sVWL6b5VedzmwuA5Crvq1C60ejN1RuJ9Ex
	B0mnVTgQZXZCf3XFaXl7g6y2UeGywszROW8KdPQ4ZG7dmtkSCMfY3I91r705IaOSgwniAVI8lWn
	9sJyXjZRGvcFjUs9luMJvBC1KNxwUAsy7/LaqSv0+BV4yQgur4TB0YG2FlaxbVAlXpFYP0B3PjE
	/FU7iT+BpU1JBpfWNR++y56kZXgZsBsNAD7FVnCPO7Gh7k4lAjcwPbd9fd9uc1nKLCQybhQ9Xyf
	gz3nkzJLGCaX0KRw6Zg=
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id
 2adb3069b0e04-5c1bc80e619mr12075464e87.3.1796143590373; Tue, 01 Dec 2026
 08:46:30 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
In-Reply-To: <20261125-perf-rust-bindgen-drop-legacy-clang-v1-1-dafbf8d4d3df@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:17 +0100
X-Gm-Features: Aa3M54oqdM93e_u9KveCQpIxVOInGJpHTFQX_c67NJjO7V-8Hl9B-CvS_eK6TqY
Message-ID: <CANiq72k+XG0F=Gs443eX-zv9N9U_zXKFxh+BDBZ3uE-UAUZ5uw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: rust: drop the obsolete libclang stack-init probe
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	rust-for-linux@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 11:32=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> For Rust-enabled GCC builds with CONFIG_INIT_STACK_ALL_ZERO, the Rust
> Makefile runs bindgen to check whether libclang needs the old enabler
> for -ftrivial-auto-var-init=3Dzero. LLVM 16 made the flag usable on its o=
wn,
> and the Rust toolchain check already requires libclang 17.0.1 or newer
> (18.0.0 on LoongArch).
>
> Drop the obsolete enabler and the bindgen invocation that selects it.
> On this rust-next base, median warm make prepare time fell from 0.72 s
> to 0.49 s over ten runs per version on x86-64 with GCC 16.2.1, libclang
> 23.1.5 and bindgen 0.73.2. For both GCC and Clang, the generated kernel,
> helper and UAPI bindings matched byte for byte before and after the
> change.
>
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
