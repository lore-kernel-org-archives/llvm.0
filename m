Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663483;
	b=4XHROfsKNjdDJ8qMkES2bnRkMf18el8hAbJDGDrlLHg9cUdqDDaeWHqX/6WTDTnKUQce
	 5KvJIGehp+i0PLL+GXjsXnM7lMrFMlU65FHs2dYAJa7OyF/AlgvX1GnZBs4rG4SIYzza6
	 Ov318ZsK0/V0SHOPQsoosPPpdyxEWCXPSA7sw+ol1Et9zv163jOvbk3A6fB2MruDjSCCn
	 P+ld/Je65uFNd86J8eTvw1GJmVdcx8GN5U9J5YZUUq9b/sacpK4r9ymOTUVS/yH6oTmpa
	 KSN9s/6AWcjwzLk+j6rvuhreVXs5ACbFjesB8ZXlgs8XwRdiYV/LUdI8LxyRiPLjnMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
	b=Fy0oR5GC532z2LgmsR8d8YBazXXC9pbLbAyHboJVUKC1+3q3yWDgxInY3mPynRQr+g3A
	 5Y4axgI2Y+WPqhJE+6DXQgqVVbsTRFo/70khlO3/MUIgfhLOfr9A76yK4r6EQU+/LM0Oj
	 JF4GlBLTqQ7i1lfmaHzjVPt95+k/kaePodPTjy8saaWK/op3tiuJ/0cv+waGM5GPD+gfM
	 vpntvAMD0nts3kqcGRAs98HFaKiU9+Wr8aJ41L+fKmuslguY6CMj5Z2nAaQacLvKrVehr
	 EDbkQE702rZLNfpH7agQin1OKdWI4eZQ0fzFWJDlskFJGpYc+TuQivGsF52r72Glf2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeqxS0aT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDE8606A31F
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 17:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeqxS0aT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39ccceacfso104273e87.1
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 09:11:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663481; cv=none;
        d=google.com; s=arc-20260327;
        b=dDCpm214ByIn2IleMm7Qcmn/I5h2WHdr2tv3IEgk5zV8jR/qvHo3/4Ddkoz5kb3BQ/
         a4lBdyzliMS/5wu6oc6aoltuUl/bTGt6allyMqDt8vlJ9qwo640GM/K7EI4bg6AtRtNS
         kPu13spCBRKbj7R4lTHVgztPQImjkSOlbF+f6xOpiKLgj6A9ZJwzPi1HT4mNDTa4brvC
         JySIwrpsJt6yhEP3ZlpTI4RQHSA4aM6klVI0F/8XqCNyAbHOXi/sbcIc+ccXYk1xgtsz
         tUMk1scjgNRtQYVri2Av5NNfpOsdBUBTVjKdWQ85Ni5EX+6XrdaIF/S+hB2DWQAPs8Y1
         28+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
        fh=555cXN/QJ0oLP9677W3KvLYtLsrRKIq4Xz7jTwAH+r4=;
        b=XpcRlPEb/O7Hm4320dnYm1eB74+mwsOtNRKjMQH1Zc2e9jqb0Hbmu8+rKTkQivntPy
         euH6HNBbthW0zP6/ZCHxIHyu8mzCZIKewu7HRkLa+jcNMhlhSz71jyci8c+mPFeVsVH3
         Wfsq3fxypbSEM2Ir6eo/EyRh1lldQeEY5ei03owJxJVS03dUHZ4K1w/Sg5Pbw1rxbF6N
         DeEU7tEKCMB9wY7EIge+1/0na0aOYpd0gBh2TDpxPP48YaXSZavObuyPHQ4yIhFqKf0Q
         HXvFI4zB07kA5mkGAPUX09KD8H3wDjPzgilfU31QB4iNfk76pQVj+hJhzpITVz4eokgF
         VpcQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663481; x=1797268281; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
        b=KeqxS0aTpPeYSTCSGVNOHmFzKilv6fc7cxwdpcha5OV0s+CZHkrOnB68Ol2A2olmxn
         n4glorUHLgasKmUlOMH/xV8psYEb3EXEBURm17tlUVxBCAbDk+Xd/zcjCUsZSor5i7Lm
         6bpdGXojzr6xXKfyn3uL6qbQsBFfp4zsUBrkf/ityI1Ilkw7lRc4ydA3PnNAaP8Bx8H8
         0Z4Nv7p0KkhUwZC+IXHUmaWjs0djqp7BEahp4vfPJGgBg1UPGfv04cH0r/ZQHZXYNYRE
         JbpEWR0fyGtxDdUora/kmNGOx5D6K0tJ5Oka/Vn+e8X3aFDrlhcMywUywYgtNF/bgYaI
         I1Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663481; x=1797268281;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6j7CbHjJAyUVze82n7sA6atA8LBbe0+8yfWVLZGd5M8=;
        b=uVFxKHzjRVQGI9m0fwrriOzWVXTU0mbg3WRWDJTsn/TuXPNegVumUfIwMveY6e6teB
         hzCKeRN+sanqIUADF6xXUy/mwC4hMe+FI9sCyJKKY8s7ZhkCIRLc5aOwIobuqR8f+qsE
         E3nBXobD06kxegcTVoHkXKhY1DwiTuiadPeTtOdKsrrZsahbzfrMGbXVmVliv2M/NgZN
         EX7QXnL1fS7K7Jyuh5pLucDMPS/kgkDYX8OLO6XOSx0MGexdhinJxjQEBSjJkkaKr8TG
         DEUMck0GGklUENT9LJAxdVfgDb3YWDsazlUFjGiW5b9S045UfvKiBqsh0eLJZihZ7XzE
         lqHg==
X-Forwarded-Encrypted: i=1; AL+hErG2a7X97PUU4OAVZNldOFsarAERazBNnpOjDsRDLSKwcuGPDvutZlLqOhfOA7AgvOcDp9Wz@lists.linux.dev
X-Gm-Message-State: AB4q+uGloXoocXVyobqKYuBgqPmjkhGVGAlkge9P6VZrVhfKsSfS6LIb
	WZgUV9RXgirKFoNAMPtthHCctlPhaSf3x7ZPnUQu3hT8W8JdtZkH4K7rUrUFGocDEDlpNEz/ojR
	2fFW0UGjLlGm3/y9eZvRRVWwBDHl92uA=
X-Gm-Gg: AZFdTZes0vNJHZhMETDOvMWABQ5kq6G1r8yf72EDDAMa5OJnvpbTmQwMunuE3lWqeKi
	27+E6WeSfsOnOGd+lUAM0e9fAPlSJyVHM0AtrM5Pz9awUNxJpsQQsixMmCiJc1Etdzdgt3KIwV+
	iS9jqvr1MLwxKFgPC7uUiNvldtZb7nRKueTs15QDAB5qxoJOZPkNHg7vd0xR7vX3w+TjEi3UJSQ
	jx1URPTShskdJEedbsl19aZqRw9CiuMFhz4tWok56VL+DYSzwA1TIZvKfq2vwg+kG+wYgB2kawH
	Fp6komlcgbjVs/dYkn+8q//4mv2+GpxFZFpr5o5HJbtW3vN9LD5Hq5Q1JgYzuD4Y6xahFMlkILr
	Q+4TDYfy4mwgH/hO3pDO87M1fAZ3kMrsj8DxsMstJ1xWIKd5nlOAHmZmZDCTYQoOw3rUtejudx4
	Xap9JY8kNxawfEZCagxk/FEwzzTpOeCl/InwjdkQeKtVJCw7WQQC4Tbsj3jYJKWM5IgfIYWyzQB
	9rfgJRlqAngZ3LikJUFk623F+d4DBrEF9KeEwyONb4QgC8JsRa4MfYH6l4Y5Ki62W7N8yva
X-Received: by 2002:a05:6512:3e0e:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c38ba44936mr2639553e87.2.1796663481084; Mon, 07 Dec 2026
 09:11:21 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com>
In-Reply-To: <20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 18:11:09 +0100
X-Gm-Features: Aa3M54p65v63uArtIpgbxQ5hRqT0jI8ZFlInTfjAPyxIHMQSvIHvqdnxtSAni8Q
Message-ID: <CANiq72ne-P50G6avBYjiU+q52SVhfffYcG0CNK40mPwcB+E-sQ@mail.gmail.com>
Subject: Re: [PATCH] rust: configfs: set the module owner of attributes
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev, 
	Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:47=E2=80=AFPM Shengqiang Zeng <poilandgginchi@gmai=
l.com> wrote:
>
> Fixes: 446cafc295bf ("rust: configfs: introduce rust support for configfs=
")

Should this be backported? Would it need prerequisites?

> Local patch ID: 0007

Hmm... Should this be here? (I am replying to this email mainly
because I noticed this line, which seems out of the ordinary... :)

> Reviewed the error paths, revised the code and commit messages, and
> ran local validation.
>
> Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
> CLIPPY=3D1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
> module-unload behaviour have not been tested on a running kernel.

Build-testing is of course fine, and it is always expected. But for
something that changes behavior, one should run it before/after the
patch to verify it does fix the issue (and in many cases that allows
you to e.g. copy into the commit message the errors/logs that get
triggered before the fix etc.).

(Of course, sometimes there may be reasons why that cannot be done,
which is good to mention, e.g. one doesn't have the real hardware and
there is no easy-to-setup emulation available.)

Thanks!

Cheers,
Miguel
