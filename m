Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797544744;
	b=Aw9ZbnuGGJMANum76IsbLvlxo4L9C1kiqtZc8Y50FWZ2JTq4Ti7FQce6kMdBMyAT+miL
	 PEe9E4WUPEvBM/8ADRPtFRCMFAcSpm6OitY923jfNyODXSk+SXyKciTBlRYSBpUycRP7t
	 0WMcAw+nReoHotnrcOxpWjrGyShYI5AQdWsjRSRF9L7RkS10cCRiHQCrmCLT8rv+vRJPr
	 JlCnIfPv6lfyPerGV1jNUORdSmHjfQ94RRhes0CQAbK2bt4bUy5V/DLLxbTiAivZw/Qmk
	 +TvZNyaeWRyeuULKBn2f8AyuwNmJN7GZpyXG/0NhQgYeLfj2I4oWCfsQUZWIyZNCaDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
	b=PwSgkiLkXWYGRnuaNR3FPLz+PmOylXQKcClDAc1D65AoghYBzZK1DwYC7nbxMouu3bUO
	 XWs5GCXIHHEw86f470giPED0qCVxOYt6GHWwAmkEUIOIYohcHLLCGIhPc2T8HtzHyC8EC
	 SxwQlDaxf5E+YboCmEV/LliQa/Nhh2dOpl7jOjE0GZ3Ipa+iQqm9PflXve2yMy18SOS0s
	 0nzWQ9ISUPRbvICyxfmttQgwOQkquVlT6k78GWfykK4HzkB9Obg3KqK5+YS74JaNVs5Al
	 AW3hqOJf2jJqHc4+OrVmtrvCQkhogE76J7X4h8/CUixyC6njIrccKETALLhmXODJamA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTJJ4MSr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC575606A323
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 21:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC575606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTJJ4MSr
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c50f9f5082so58740e87.0
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 13:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797544742; cv=none;
        d=google.com; s=arc-20260327;
        b=PZ2xwewRDIEfjTsaYPDkIxcSVtgTa2NVUX/jQailoouEA/PrX19ytYzApJ+ytijqh3
         K8HzXNH5xbL3f/m0O1Kwy8Hi5kJFyOH3W5q/U4yWUR/CxXxSi2lE9ATXgGaXLaAj2KG4
         7A+7/p7rLNmEneetpXUZTZYbtu6vT99kviNb+cX5FTmkWrkyREoV4GEi76/lKg7nFmXH
         7jUM0BB4ReLqHM6Hiil1Z3Q4cDG+9cXs3Lj1+g0qsKxIkyvWXN32zvK5NMC/RjQr4prT
         7m3Pqj9wZhtI3hNyuHVKvcGTdGo/K8QOM2bz9/jjMmrBRCVuT517BZoPbNyP3wp1/4Nb
         AExQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
        fh=+osfa/ezuuSfuuZMXmgz8ac8SZN09C5wygH0v9KJtT4=;
        b=Ej5q+g+pyPLwZrdFO00lYXEbqJEfwSn9D2bP4OIpa37IPh7sJTPNKrEdoef6Wa6uqB
         6XDq6Fsfhx0D9Y9s2e6yhPAPnQ61HkJfiZo6PdQjY5qHiW1zzV/EQ6v4IkCVOEYCsq6q
         DqtobvpaCslM5e57cyNHm6fCaPQ8MAstlpuLCfXo+DSOTesa+b1F9rCjIovZ+NSTINbB
         MBFb4SmVrOqI4nWQAM3t7XHt04D2hHydyFfbv87VqEwSJC2HFFqridwG6cjj9Lm6P6i9
         FTiqPZJqR+jXK6CNXjhfQoslj0qL/FbLxMOP/tbx6XIohQWkrxhXqXWvVISacNt/WZxK
         uRag==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797544742; x=1798149542; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
        b=VTJJ4MSrj+KD16F8HIOySGJghLfY/iJqJdqz2bDZ1wAUrZojRpvWFUmaKT0EgHIrNp
         WyDKjgZjxv/sigsWFrepr/eKcDhiAfcVrasZxgp/Fg1yS6ugrfEIi4v/YEa00Ozfd1a3
         rlenJ94cH7wbwta+XtaJr0DKFtW4+P9oMf2FH/Y81wV3XJKd6ofhPiHVKvTDCJSdkEwd
         oPV5bPwPe6U10hPgj2eSGGvI0ItlJKih45jMTK2QHtsRWgtct2wN+QClNGqGJcrvDuX8
         i1ZsLs2av69lHL/XOkhv4PkOFm4y7Vs7Kj0FCSOE2yTVoUT3nmbgomfoFBEFVc6GmYNC
         mi6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797544742; x=1798149542;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yc0XhdZ59fs5A96BsmxaAW4zD7TEBbHvq61yCulqETk=;
        b=ukfW2RsvM8OCK02BHGoXORhwCo37RIkjy84+6UolD31X7m6shNnw2mF2YqwsWGrqp/
         V9/IndkkdWy7ENxHb/k2B3K6uyYBiH3bOMPF4dEJ3LD12WvV4nBWKRho/emeECNYemaC
         HZRhOWaCfBCHP6yMkfeYglfZcQXmyxvGR6elvKaAUldZiu/gn+x+UXkXH9P19LJsakQS
         ZW6uzWKZjO0Gl0LR1nmnRlNEl4HB7WS8Rj/Q2b0Mu9FO57mobqvKSeds7RfyYKfzcefr
         4Z2gPu3zjyRtx2sSGr22cx19Wv3i3JvNgrUGui3cUhr+SugZjabgZ/c4JWI9IoISc9KX
         ZytA==
X-Gm-Message-State: AB4q+uFqdbTo+0xpU2pKGVMX0ZVgjWyKxTtBKgKDzQTmuBFGeZm3hAsE
	QHYKMoLmnHxLjPajhT4/+A+FV+7XmoLxKFV/ten84i4HlGWM8IH4fJztAMQHHJT3suMEhBX4H/H
	oRa7tzsU5dOZccEIj+jI1VHDeaVdZJ1w=
X-Gm-Gg: AZFdTZesggo6vCpdNI4klKLs58MEwXA+DQHC98nsvKrlJm054O8doMXsLA0GaME8kBL
	RxX9fFaur5NILnXBEd/ln43igapz3ky5cbr8fogEehTsXuGeA5tl2JfsC5VhmRvkeDeSyg2GeGA
	PQ2fQqh++nEgzshvSH5C/taWPYTtAOJmdo0H6Sab+L1zrJ9IYNkTzaWwyVAduCuMICDtyVYdrfq
	szpcGG3IUrWHsdObaADd1a7ejM+AmMU9KBRTj2WnDRfmPEK8wbWWZZS3jskHzrmUzFJSEF7moEN
	8VPc/tlCMEJCxBTsgcAjJNWtNyGVNHxIpl5InDuQNNZr8zjzLFlj8VnzRrS1YYz8Jx2L6lMzxdr
	m9QyjH9po3RPm8ZnnJ5G82SVsgzaLJCRu8hOxhm5xadhVCan53Swm02YVKVNLp0q9iuGOPsE2Aw
	+v8xYg4bgmnQyoEb5xvNsFz+NKPWCzDYmFvEROT+IjjIiMj//r/MZe3U6Mkl/yck7wghBiDtzJk
	BdPOFmCcteRaNewiH8Fb65C+38sidHDcDKSfLCyM2If/H/Woxt4M7LuKOYmLSZMNYUiJEx6cpXZ
	m/6l7sQxheG654+aFeB0ZlqJhEf3FUfGTQGiSw9m
X-Received: by 2002:a05:6512:3d19:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c55aee656dmr917960e87.3.1797544741871; Thu, 17 Dec 2026
 13:59:01 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216184558.GA311815@ax162>
In-Reply-To: <20261216184558.GA311815@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 17 Dec 2026 22:58:50 +0100
X-Gm-Features: Aa3M54qvryUkGIsBam1pXFzPy0mfycQpvrEZQOo-jXWXhUj_4hlreVbqImhpmmA
Message-ID: <CANiq72myz1xnCgZ4=NgmrexhWx3=8Yq8hCNck3nm92tRYE8n-A@mail.gmail.com>
Subject: Re: Prebuilt LLVM 23.1.8 uploaded
To: Nathan Chancellor <nathan@kernel.org>
Cc: llvm@lists.linux.dev, linux-kernel@vger.kernel.org, ojeda@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:46=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> I have built and uploaded LLVM 23.1.8 to
> https://mirrors.edge.kernel.org/pub/tools/llvm/.
>
> If there are any issues found, please let us know via email or
> https://github.com/ClangBuiltLinux/linux/issues/new, so that we have an
> opportunity to get them fixed in main and backported before the 23.x
> series is no longer supported.

Tested with Rust (including combined and standalone), works well as
usual, thanks!

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
