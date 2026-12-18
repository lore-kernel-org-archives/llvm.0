Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616204;
	b=A3a199Srkm20s/ucy38cs9LBbshNwmevMrRtMhgkVx0aVQwol/D50siaZpE0WRuy9UL2
	 az874THNWozLE8sgNYbdhLyy0Bf56w0uCDFI16RvajGX7a4q/ssvjef+SBa2a4uNd3p5K
	 BvXSPI0L6dqNbQDebebe6Utpkql6raJH6R9s59dtoh+J1yVUzb7df/H3GhKMezEx3ilTS
	 ApHVH5++curxQO29SPEnuKRE05UTFcWSlLGYg9oHP0u9EjDB2DwjZZRu4BqC0ylfyGyyF
	 I5+2j1UGug3/1jOgOaxuphSNKJkbIF1gGgEJCojMTKfg/1NqXN7G2q7Dsaw0LEF50mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
	b=swo5AQeeR9Dh6+6i+qB5uTemJJAtv32xgmnHhFp2KW/jpBMlraj+ltgJO7snEuroZalv
	 iW5HXN78PKWIFmVEYZxFkZX9WE82a5wF3qvw3ATlpV+Cy7SV0YIjvInXa59+3SFcTjPV+
	 te7IffzIyzVDfHYbLqzquxWm9TcBd9kRuRT3XHpb9RY3iau4xINwaP+uVgBhowond8hNc
	 4740DsUNjOPrYCtqhtrm73onHqzuoC3kidhLOQuoP7rWD9jxokPqVtQ3acr03tJULkkWu
	 0RsZaTmFwRaC6ZZn5Lr2U8riSeiQYwg5C+4P9P+ND6ZZ8kN6uUFBc38vISUqdd66MIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="nWHX1/i9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7590606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 17:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7590606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nWHX1/i9
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so677119f8f.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 09:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616202; cv=none;
        d=google.com; s=arc-20260327;
        b=hYDjMqYhVVP0dAL/P/lSfXoX+mxf8PB9bTrHcbnAFelIuV9m2ixBLO2rckKQ3flWnn
         N3A90TAs0Vr1/N9/NIoC8g+1ebLHzirRsP+cujXLCBzDcp4O6niz738IkoMbJFWUO8Lt
         1GU3lvrJbpepttosFEuO0V2q9hYPMf6eOSrSBoT6e/tzn2W19KAB8Ipb+yR/GcyKsIbd
         JK2ebvdC7qh9aFEz4Ziti5LZ1HhBH2y63oZTOB1u067AJppwY+D3n4qi16UocBkEmxMW
         mTr1uOoIT8dJmIO4nuDcowBo8qA9WaFI+Mx1Y0MYYTxcwBHSXeYhh2eo3OOIGPi07WXd
         mwhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        fh=sgQ9ou62nEWatRhTGNCFYQp0ze7uQuj2rr6CJyMBe+o=;
        b=KG4D3IJ1mA61/EOniQAAQNgllf4UIbNEcMp9W2z/czmRRTWX27ZGH6AB7SBp4ECOpA
         WNwRZHLe3LSLVCDnTC93tEiJ813ZRLqVR2iZ4bBBGCgejqNxZ3VTQPlAs5VsM6Tdtgd/
         KJndrfTERhP8SycWrppD0mvqoNHpWulXKl3IXL1NyW00n8yih3kqKcL/EtGjdx9hZ59y
         N4szVXwIpbfnT4hWasyJolswPMCcpdm5D8ZQkHR3Y8gnMF4biIb2A+Y5dGeJyGEyNx81
         5swVRZKRE1Ci9VtJVGuf4jRv2UlcSTWWTpfFRH+R6jNeZoOKXNM3q2PZieD6vT6LF4Ry
         eWXQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616202; x=1798221002; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        b=nWHX1/i9vHz93dzffg5MhmOe+DAOWWzTS56iyLhRqzyefGrCXU91nKgkD2TyHqcZWr
         7EPUr08jioBk5qkaAjTj4l3Z3ASUwS1tkrGRQcTE1oQUta8CI0a3wKjP9uVbLeonLNMq
         Tca2x3ZcnFN+A9RFhNGmhrIQ5qel7VdZZ65QU8xnhvgMo/8ITt4Fgv3CWMbFcDwln75j
         O6a4rtpk57CyVxgzlVyhFN3doQK8x9Ow3kIf3Hjg/2Xttf8I8nMt0k/qdoshrdjE0s0/
         pSrwGvLGJLqwOSRCwoaK5POwpkVbUm7OnXpJjtoBtz9oTtzta53mn/QtxjLks9L+PPUM
         t0KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616202; x=1798221002;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sR4JRAkoDdpjGPjipyZfS3gUFzgGbYgHaFy1MY2QsoM=;
        b=kx7/CG32hGzebWIuuKZGM66Saa8xR47d7Dhb73ITn6U15QpezefL3p9sJOiDcCZy18
         GS5m5pfeK4V3CRr6M+/CFWzalPMx7GQMVf3j7Eq8VXtThDeSb3YZyCRJ3VsZveXVrWp7
         EBDfcYlavjTkDa4jGZt9JN+EGjzZzmyYKzqhPMuQE7pRDyvPGLlqq3ZQ/KscEv4ySMtg
         +lSFZHtgeVk/ePZ0qHPBGz+R150ep9VoZDJVwqsLyEEbLRd8l8oOuQIshGQhpW8hVpFq
         a55FSGAlSJiWGDBDDY7f0m4L94S/yN8UpKQFq0KZK/35QS8GJ9ky7P/0rfAqR+gLWLuX
         ilmA==
X-Forwarded-Encrypted: i=1; AL+hErFMKgLTuig4xWcF2YfeRm/6vmIQfCMoDGPWTwztKBkjWejcWPholeBo0UJ5jsTzZiKdhd/v@lists.linux.dev
X-Gm-Message-State: AB4q+uHFxaYeHQ5pZrXIl6NcuDiRlM5sZXwP2JAZofb1SI+GTnyHXXL0
	vFf94v3ZgPNSLKITha3pMGUuub5dMlT9N/M4JhsfCMbUDKqgCN/dS6xjm3QN1TKsp53kdju2Pav
	fInOWAYJ3vvn82/EnwzUsNksE9c6zv6t6NBC/51Yg
X-Gm-Gg: AZFdTZfwhOJM6rgZmSAzZ1LrOX5jyGG5eYyGIcubrpsQxaRxBNEJVk1qXSQycThkZZo
	kTwOaZoC6rrydjcXCPZQa7oKQeRvOiQK8q6EGTf5qzSXHJHUh/xWmCwkguTshy1E6H77Lc8Pxwm
	MK8d5GcFl61/zNsCDjrFc7Z0SGaGpaix1+KuOj/uUkJghPwmp9ruCcsmpFTGrntpkROztvL5nxi
	5bLYKtGEHMuSmPe+Kqg3sWguVcMYK3oS07/U3m2P9fCnlfwXVGY5+n1n724wKQXOoweXOgmDnje
	EvXP9Fp+KtMFzfQzbBQd+NiL9TFcNi5o+1ekYbMeWGIw7oyqB9ddOamSpCihNSHTALdleMptfxL
	CvSntY85yQ154hcx2PRqcS4mUCxbDd/svm4LGyvnur+wBlbTYxRcVs1u7c5LVYaMpqwqlpA24Qw
	ebhlTqHWwFEagCymzGixzylL94MlC6FJb9l2KzjDPqCZdZjM4cJpiqbhRYyEHbwuclMK99sJlPi
	ZiN15g9JYtPwQ7e+loWeD+uCrVpX/YBcZyyfTpv1XHs5zzw+zsjz39vDn0=
X-Received: by 2002:a05:6000:40ce:b0:4ec:d2a5:a3dd with SMTP id
 ffacd0b85a97d-4ecd2a5a4dbmr8362814f8f.39.1797616201471; Fri, 18 Dec 2026
 09:50:01 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
In-Reply-To: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Fri, 18 Dec 2026 09:49:50 -0800
X-Gm-Features: Aa3M54oJD9_G_dRZ0nfJGhuYN84XWsaz47bs30LLddWCRo245rdApnxedKQrCLc
Message-ID: <CAKwvOd=gTMhwtkRB-adDSKCBq5Uzg5n+MHeeE7Jyo1dymZSSSA@mail.gmail.com>
Subject: Re: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:36=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> Clang recently added -Wunsequenced-volatile [1][2], a sub-warning of
> -Wunsequenced, to warn when accessing a volatile object multiple times
> unsequenced, which is undefined behavior per C11 5.1.2.3.p2 and 6.5.p2.
>
> The side effects in an initializer list are indeterminately sequenced
> relative to each other (C11 6.7.9p23), not unsequenced, resulting in a
> bogus warning in kernel/sched/topology.c.
>
>   In file included from kernel/sched/build_utility.c:86:
>   kernel/sched/topology.c:2008:29: error: unsequenced accesses to volatil=
e qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
>    1998 |                 .last_balance           =3D jiffies,
>         |                                           ~~~~~~~
>    1999 |                 .balance_interval       =3D sd_weight,
>    2000 |
>    2001 |                 /* 50% success rate */
>    2002 |                 .newidle_call           =3D 512,
>    2003 |                 .newidle_success        =3D 256,
>    2004 |                 .newidle_ratio          =3D 512,
>    2005 |                 .newidle_stamp          =3D now,
>    2006 |
>    2007 |                 .max_newidle_lb_cost    =3D 0,
>    2008 |                 .last_decay_max_lb_cost =3D jiffies,
>         |                                           ^
>
> There is a proposed fix on the LLVM side [3] but there is no guarantee

Ah, good to know! Subscribed. The distinction between "indeterminately
sequenced" vs "unsequenced" is something perhaps super nuanced I
haven't yet groked. In plain English those are synonyms in my book.
I'll let the WG14 folks clarify.

> it is accepted or applied in a timely manner. This warning appears in
> every clang build because build_utility.c always includes topology.c and
> is built unconditionally, breaking the build with CONFIG_WERROR=3Dy / W=
=3De
> (such as with x86_64_defconfig).
>
> Most of the other instances of -Wunsequenced-volatile found in tree
> involve jiffies, which is marked volatile merely to avoid coalescing
> loads, not because it has other side effects. Those instances were
> generally in old code, so while they may be pointing out undefined
> behavior on paper, they do not appear to be problems in practice.

Yeah, kernel seems to violate it's own rules around the usage of
volatile, but the development model makes tree wide changes difficult,
so nothing ever gets cleaned up properly. (Maybe I'm wrong about the
"ever" part...)

>
> Move -Wunsequenced-volatile to W=3D2. While it does not happen all that
> often, many developers and maintainers uses W=3D1, so they'd continue to
> see this bogus warning. If this warning is fixed not to warn like above,
> this could be re-enabled to see how frequently these warnings happen in
> new development.
>
> Cc: stable@vger.kernel.org
> Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74=
750637fc82dfcc423 [1]
> Link: https://github.com/llvm/llvm-project/commit/46512279b688d3db7fbda7e=
97420b9a398d1333 [2]
> Link: https://github.com/llvm/llvm-project/pull/248346 [3]
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>

Acked-by: Nick Desaulniers <ndesaulniers@google.com>

> ---
> I plan to pick this up via kbuild-fixes.
> ---
>  scripts/Kconfig.toolchain | 3 +++
>  scripts/Makefile.warn     | 1 +
>  2 files changed, 4 insertions(+)
>
> diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
> index 1d68075f0469..dfd76b05b6bb 100644
> --- a/scripts/Kconfig.toolchain
> +++ b/scripts/Kconfig.toolchain
> @@ -236,6 +236,9 @@ config CC_OPT_WNO_STRINGOP_TRUNCATION
>  config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
>         def_string "$(cc-option-str,-Wno-constant-logical-operand)"
>
> +config CC_OPT_WNO_UNSEQUENCED_VOLATILE
> +       def_string "$(cc-option-str,-Wno-unsequenced-volatile)"
> +
>  config CC_HAS_COUNTED_BY
>         bool
>         # clang needs to be at least 20.1.0 to avoid potential crashes
> diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
> index 03b677bdbb0a..9eb18983c7fb 100644
> --- a/scripts/Makefile.warn
> +++ b/scripts/Makefile.warn
> @@ -163,6 +163,7 @@ KBUILD_CFLAGS +=3D -Wno-shift-negative-value
>
>  ifdef CONFIG_CC_IS_CLANG
>  KBUILD_CFLAGS +=3D -Wno-enum-enum-conversion
> +KBUILD_CFLAGS +=3D $(CONFIG_CC_OPT_WNO_UNSEQUENCED_VOLATILE)
>  endif
>
>  ifdef CONFIG_CC_IS_GCC
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.=
git master
> change-id: 20261217-kbuild-unsequenced-volatile-bee8c5fa82bf
>
> Best regards,
> --
> Cheers,
> Nathan
>


--=20
Thanks,
~Nick Desaulniers
