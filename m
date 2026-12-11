Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000311;
	b=WMoSPyjEy8kbVFScUM61AaoRbZBDkWMn29vfc2RU0MlO1xjL1Fif1Ds8fO539IV1jadF
	 I0j39rEN0zvhRY3X5DQz5jcKxvZWFfWfrzPo/Tvc5mDjxmBUM7G+8SBP4683j24jHdAly
	 AsIdVkLM3F+oEQqN3SOQ6rx0yNnZwSfV7I2l6x4FEJid5SqJ6HK0V30Kum5bW95Ul+1c9
	 Gf5IU/EiqvQeFy8Ovwt1dD935Wb9EXvFnXxKNkWAR6hRdOquCyNVDNn0J1R8gxZZY/1x3
	 ZRQyzZYbyZOpFZIstB1ZZGlvEuWIVQYaSdg8ztLg0fCCsTst21hGeb20naOVjGhSyig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
	b=oSLDhrxozh7D1zqHLqmgpubsST5Nhvt+ZdgJG7zowlJqaWZJmcvEthP1nnSukG1cBB1T
	 TZ57A+UZpWxLyjmQuxv5H8++cpllU7yPiVzsNJrPGedYC7nFuPLtTiy1ERJI6koXcFDGH
	 HU2G4yKwCeIHghw3IRlIMDDKW7He6YgzdjuDCnB89RR+Q/ianQbQ4gPnkJijWPHq0XbEp
	 UEIsU4N/ML/5uSVmIw1UeDdzmfdBjiUO+rSu0H3jmVBi+KdcVfQ7EgwqdmYpSzpm2NCSw
	 iE3ZZIDoGa4ScHjfNAn2kewEIRVL2LJg+Z/6JhfJ31iyafbLY7B4m8oFTvpEbryeZSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYNtGou8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EF7606A32D
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 14:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EF7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYNtGou8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so10128505e9.1
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 06:45:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000308; cv=none;
        d=google.com; s=arc-20260327;
        b=EJvTL/vMFq/lsV+7G5Nm5b6SlJA5TFXIan8XvIvOhxTzMPT9UwbG7qM57pDwBL9Iku
         hRbIDlhOv9tr5KT+Tm+psnC7ELCxmQRbp5r/lUc+EodDHgFUX6Tfi9Unpd1lK93q0wXc
         1dHgn5cxtHOs9YVN9msSuIwNFJPstbBPrTnC70Ax1evj7i49hIGQ24Tw8fPQPj5oR7i5
         v3scuIzQ11yMkRMyPvm60UiFp9byMO4NbKDkjF+kxNq3N7GQbQ8HbU0rAq/IYN8NeZi6
         BrtExX6KletPRARwKvxMlXs+K17lEY9qVKJqNQcA0WDavK47kW9wVBHtfTIg3FAoYmCn
         v3vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        fh=p+lbXP8tlAp8r3J8ZzGI0+wXAMQMTuMLaiB99PM1ujk=;
        b=FPuyPFTwqpJr5MTjAwikzjQXMugCb83gwYqvTF4iBTMTlo1v8j1y3KlzVEKO3wzvi6
         u1Q9NL2sXJDLnqZ6clw3j6OQksklm6gx9HqF+aPD1mgNuE6w35DmN/K7MFULNjaQiGZZ
         PkNywD8KPPFOo/DmxEkNabLJPnVDSzpiUsdEAV8ts704UMm9hH96+j6FU4THj50NTHyU
         OyDKUiLlNq8gEr/PEUyGgtOeOLpbRyCJS06rq0eodv2oVnYqI+czk8lEtYz2jcY2lrP6
         0qXVqglZEcku7sUr7Xd5in7cpH28ZS9JkyCoue+EiQsKxm0fpTZiJQCDQ6Wa/gfwrFBP
         GQfg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000308; x=1797605108; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=dYNtGou8T2zJ8eUU1oXLoO4ZHlrU2akYHsccSpmB8C1RTsHFuM7kUojRJsB5Z2BxDj
         bSvX8hZ16OYgDLuFel1sXWEf5yn+bZR27Hmrmt1a/RCo0POdFBfxnTQvhgpFSDteBMhr
         tBMzPbMAwqOYfCbhw6hNJLPJHPi6CYBz4N9IizYLn86TKpmmAGWf2NFscxsm8jwjzh0q
         T3yn5i9SADBrbfcudiCbTzhyoMGZ3Y+mzozCzl4row+wDGvNuUohabBRpMUJeO1Wv9vm
         fKlS56V/opEtX68WE1ZSx3reF9nNbULhCjk5XZqCbL9HudLOI30G8Scm5jtRO8UCppz8
         JVtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000308; x=1797605108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Os1AdrtDWJan0tZ+d6IhVyg9DKh2UORzMQsDkoP9b/w=;
        b=cB35HfnPCEqD5Ttx3Tee1a2CvLz1dS9kG5rfBGRmLt/40DfV1yPRtuhwRK79i9WjFd
         vTRqFwWm5CBp08d4syxVprqB6hBqdMFg8fEe7jpb3P0dADL7ybXnjFEreu4CA+U9aMCs
         vDG+c3HjqTPMeV5zN8mVf9dFuWXXUe3XYArRkBe/DhSQix3FLMKWk9AgUkTLMFHg121J
         EBiYw9ybxhjg8fXcZiAh1fLNtDDAcCFfRevAs+HbEHwK+S+nJJuipAvpmmbRIxSirfHU
         PfQxent93ac3jtCHmb9HTZYe0G23L4cFN1Rr6UTNYJXEAwgwCoq0Zrc8TgwjPeIwX/SY
         +XXg==
X-Forwarded-Encrypted: i=1; AL+hErGpByuW+2L3py+WDSjJLutIS2Ct8gX9hlRNM3y7WD9wdOMdC0OutnIEqDjg8nieM9kCR/ev@lists.linux.dev
X-Gm-Message-State: APuU4Z8dR74020p1FUdJBoz4RW2dDq6Jn9oDRbGllCZOw0Z9QWcjVZ4U
	lHMCrUY+2etp9ZsBlIUopWb+B8VV3tZMDsTKqUNQj83f+Au/eWXoORewGAuJJUj5dIqKPuPZkbi
	Tmg3dntVtrM5QMZa7whjBmfNP2U1gAx8=
X-Gm-Gg: AZFdTZcTTZSBcmbda00EpT269kQs40W6givU9RZ/Vpam+CbxXwt42YZeEh0Dkpb8DwE
	K5TFHgjt4jTHKduWG7sGzBUmzRrHlimbDxfRxh/tHUbgP2wTANhDVQGyV6Ncxobp75cdgvzvssl
	x1U0KCAcgWlkTp20pOv8VAREQ/M4kG0lgUyhk2TjHdJ7lNEOsBycTDbuNZ5Gfu6c/D3SQS2vox/
	dmp3vCDETItN1usB1a2/J8g6tMbBgF8HqbmzJRBdqiR5YOOzqDj4kKh3GXnieuVH+3/MWXFYxLZ
	UJ1x6KrqTfvsmSJ1vHb99KKMkX1O0vJdCOA2LslD6D5Y7FAxDAuugJ0WRuN8Bhms3Yuz0Y0/dUP
	Z8TwiLKziBYKPnmZlBTC1t/yJhmNQ9oZ2yUHWe+G+UyuH+IvcQ5fP1Zmd44Jon/1UwedsQ2U2Cw
	==
X-Received: by 2002:a05:600c:8117:b0:4bb:e751:e04d with SMTP id
 5b1f17b1804b1-4bc27a20138mr54464405e9.13.1797000308078; Fri, 11 Dec 2026
 06:45:08 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com> <2026121152-glamour-hunger-82ae@gregkh>
In-Reply-To: <2026121152-glamour-hunger-82ae@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 11 Dec 2026 22:44:56 +0800
X-Gm-Features: Aa3M54qayM6tmYNIvRg8wBOxEvdvYOTyg9zGVSllMdZvfLmfmYeCVm3Zz53WjHI
Message-ID: <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Matt Gilbride <mattgilbride@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Thank you for your feedback. We are sorry for the confusing submission
and the extra work it has caused you and the other reviewers.

We're a university research team studying Linux kernel drivers written
in Rust. Our research builds on the work that has gone into Rust for
Linux, especially the reusable kernel abstractions that make it
practical to write drivers in Rust.

Rust Binder has been particularly valuable to us. It shows how Rust's
memory-safety guarantees can benefit a driver that handles much of
Android's interprocess communication while preserving the existing
userspace interface. Thank you for helping bring the driver into
mainline and for taking the time to give us feedback.

We have limited experience contributing kernel patches, and our patch
management and submission were poorly organized. We will read the
submission guidelines and b4 documentation, organize the patches into a
single series, and resubmit as you requested.

Again, we apologize for the confusion. Thank you for your patience and
guidance.

Best regards,
Shengqiang Zeng

Greg Kroah-Hartman <gregkh@linuxfoundation.org> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8811=E6=97=A5=E5=91=A8=E4=BA=94 21:40=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, Dec 11, 2026 at 09:05:20PM +0800, Shengqiang Zeng wrote:
> > Rust Binder registers its filesystem as "binder", but sets s_magic to
> > RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> > BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> > Consequently, statfs() and fstatfs() return an unexpected f_type for a
> > Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> > recognize it.
> >
> > Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> > The source already includes linux/magic.h.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
> > Local patch ID: 0013
>
> What is that?
>
> Come on, this isn't how you do this, you know better.
>
> Look at how your patches showed up here:
>
>
>  Dec 11 Shengqiang Zeng (1.8K) [PATCH] rust_binder: report BR_FAILED_REPL=
Y when reply fd fixups fail
>  Dec 11 Shengqiang Zeng (3.3K) [PATCH] rust_binder: report EPROTO for tra=
nsaction-stack protocol errors
>  Dec 11 Shengqiang Zeng (4.4K) [PATCH] rust_binder: report oneway spam on=
ce per low-space episode
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: record extended error=
 for failures without errno
>  Dec 11 Shengqiang Zeng (2.0K) [PATCH] rust_binder: do not send a freeze-=
state notification for a dead node
>  Dec 11 Shengqiang Zeng (5.2K) [PATCH] rust_binder: check freeze notifica=
tion state before allocating
>  Dec 11 Shengqiang Zeng (1.6K) [PATCH] rust_binder: return EINVAL for ove=
rflowing transaction sizes
>  Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: report death notifica=
tion allocation failure via BR_ERROR
>  Dec 11 Shengqiang Zeng (2.5K) [PATCH] rust_binder: return EINVAL for fai=
led ioctl argument copies
>  Dec 11 Shengqiang Zeng (0.9K) [PATCH 0/2] rust_binder: use stable thread=
-group membership checks
>  Dec 11 Shengqiang Zeng (2.0K) =E2=94=9C=E2=94=80>[PATCH 2/2] rust_binder=
: use same_thread_group() for process membership checks
>  Dec 11 Shengqiang Zeng (2.1K) =E2=94=94=E2=94=80>[PATCH 1/2] rust_binder=
: use same_thread_group() in mmap authorization
>  Dec 11 Shengqiang Zeng (2.4K) [PATCH] rust_binderfs: use the UAPI BINDER=
FS_SUPER_MAGIC
>
> What order is that supposed to be applied in?  Do we guess?  Where is
> the overall explaination for what you are doing here?  Why are you doing
> it?  Where is the "root" commit you are based this on?
>
> Please start over, make this all a single patch series, and use a tool
> like 'b4' to correctly manage the whole series and then resend.
>
> I'm deleting them all from my inbox now, sorry.
>
> thanks,
>
> greg k-h
