Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012202;
	b=QoRFBTnF2+iTal/plGfQ9Nmwb6feVUHAOlFrumGM+wD8dQtQhO6y7NcyamAw62avqqnI
	 pFB5KLTpzDAwNOwu9xS26s7Z6HXHxUUtTkhx4ELFG+pBNW4NUBzq+g9bEcp1bKoynyykF
	 sIcx/YWKnGHHTX24EC5822O0Sk9E4G8eTU+jFX/ZDZHa778F7czTvDSAgOO3dSaOuNQLy
	 E0ggt6yJbfHxCiKLvZd4OrepePyOK0EXrBvMIHpruiSCKA5jIwN9J3ueH0SefWhEfcRnI
	 gQvsedO1AP14ZB7gSxtSPJw7Z5252gY5IG1bOZ1vEUpU0xh1+vlGLPsIoxhxN+G5sgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
	b=nfOnT1eO0Jdt5+sOLdDPehVi9ok/YKlbkHxF+WJ3DoObwgJUiwH39mm81HB2ZZP0Oe8b
	 t1zbhzNBOUWH40LAd0zRsROSacnK/JYGYNoJ3m3hBj4JI7Vg+oSzcgqhrviDi2CiuMP02
	 R5iAQjEeDqhBBd3xmsgZqzAcNNrsZJNoWBrI/WGaKO6/iNV1CmFYXQS7EWTWVnnxXy5eM
	 vWAt252tVnQm0HmLSaqWaRHDc3uKggjm1VeY8isyfQjz0PFbw7w+BS1Zn5Bns9vgN2W3+
	 codSgol+uolyz+CCA/oe9NfszPPjyQlWc0TMwQ/aS/vOb1RgAi8ToIfF04AC4Qao1kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgnJD7Wz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C9C606A327
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 18:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C9C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgnJD7Wz
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso8559285e9.0
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 10:03:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012200; cv=none;
        d=google.com; s=arc-20260327;
        b=RCCOzAq6/QeMF1PU3KnPwYtNUc05ICa28VLdte53TQ9Sz9TPSe62b24k4f7JJzp54N
         9ECHSFo1LZFNK4/VVxFoEJCOuJn3tnD8slBrUx03WP/qSK5J2Vbq7yXGqYh0SNcZL9u1
         bDeeb19NpRg4HoGHIfM3KYNVWUtMSMuGDykmE9f97FokuMCrphM/Uz1ibIugpszqytZW
         fCPruxC+p8wJ6tV5Mjxy5KL4xox2tQi3XQZjoBw47xhZ/SqqYVpMurNIAzUi2QaWpGrc
         mUvHX4iF+lGwrKZ5DT5cXA1gJFlsgZCXdlnPyRdem6ouQpmp7Db0D+axDXUJ9qH8Xk0L
         LJwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        fh=+msTAjKlHWwnpBrbu5Ey983/QFAsqt4prsOUnMJ2xgw=;
        b=V1Kj9vHmsprjCam9HcwimMEN6qJXyMrBtI1vS/DXJyouGC6ZrVRSaHLImuBm7e75fE
         dHZE/ls60vzC8VbAuY9U/rztJ1TYEIjZcD26V3lRaru4wmoImzhhksjaoLh65a0wKbPi
         P0KOvZkc57RL44kA0q9otCqYEe9NQ8tbh0PYB2BxoSDn/ArxGJoc4gZ+TbEhDHIZdeGs
         XREIx69yxgytLfXbqFcoBiqQPpCxsaaKJWn3cdkBJXGaLe+Ic16nhJn08qIhiIvbQ1Ia
         BspD5ZJBWcIPztFV7elSqSalk48jM1MXsjFz2NLWlli/YbvBzudB7+WoojESAmPlJbnV
         Zcpw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012200; x=1797617000; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=pgnJD7WzjM0rrF96d3M5dQgjNDedQqJqhhBApQTc3uBuoO//TYWls8UEGqap6Kl5X0
         f8XEBjy6sahXh35NWwojEkcT83PRkKClKgSBu7mi5nmvG+hUHG00yswSx1Ph8TJnBJSt
         C9AAa6713mhhrK9wgpy/RBSzEKy7P8tCZ0D4CgujqpASZK8antKJJsUmZBPc8gHAs3ov
         cbArwLr8RY4sHYmO3Pe8YFIVdYWy+bvk0vrW/WNc8XPyDHf66Kt6C3o2aHJ2oSNfI/99
         HUX287axTnLrad+s9XJh3CUFPUnaPW75QAPW9nGDV4ACWgddq0l6tA+rKzDY3JG6SSFw
         Bi3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012200; x=1797617000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=Ths20wahKitY2naLsMbI1ptu4SgIjGRaUb5HLOTEGL8DcYQQo/J8hkc1lvUXzEB79j
         HiDMF6n/6Ur1ZmRhiXwmwOVUpIr855M0WC8WQ7m/lbLEwoxvquHVJGBMX0TwAmW987x8
         WnvLDMNRvG76Okk7TGz2j73Cs8kKfS2HEra+mgpFAFSPsWjtzD3EXv5Q4VDUMtLUMEF/
         GgXuB/yYY9uF40j/jMahYL0S7/sOW9U22QwxMaAEVLTVzyqBMSsp2StWOV/cGJWrdMVv
         JyiwMTGSkHreWTMkzHDw1YYzr7FlSiaQylX7EdxqE4x+aSMjGmLQ1N2tB8k/269P34IT
         7a2g==
X-Forwarded-Encrypted: i=1; AL+hErF7Vhu3dtrhSflHfjh7P3HwM4avTNn+D8fD4Bh9A2ucjp6J+TDOVc/F5bPyX7dqGVM03YCw@lists.linux.dev
X-Gm-Message-State: APuU4Z/hQb8zUmUCDZInDvejIYDcdRQ2Hy/DAcmNRA2ATqnb5AyR1ioU
	6i3XKoVVndbXhi2TCA5efRrKOXkEa13betWrf4S4o//D3QrlU5hIGlWbtcwpMO8rXGhjBNAkL5C
	qAKI3P0uM+Yo5IUioo9+p3vHhy0ZBIZM=
X-Gm-Gg: AZFdTZdT9hyKfy7TEibhvx+rkL5GEx4V+VnE6Mj01ICJRnqaycJq63K4PCeYit2q7kw
	Az06qGu6GxD+g/oflsT8xZu31TNFBMfTYd4Vn6iQnXGQZnfvZamJZILPGh5JpIcp3LoXQ/t14Ku
	u4paWb6YZd6r5PieXB/eDleu8ci+WzcCjWF2ub9DgOPq/q70U0yuTK3udVzgqusC6KlL1CPADeU
	2A6LBcrCxmz+QBgk+tLQ6KfUG2CVidGlZIlE6TRcTwcpBwwKn4xBjVXeCqHohJTDf7I/eL5qwnD
	48UBC3JOBy2lhLUiJN5YblawKuel9rFrQwDu4v5h5ZBdSM5IvhWYZ2iu7bfztlZFnAwE9k1ITAl
	ro0cVFmaXWBfixvCQu/rKEqKgbiiWUqOOHjPzidKIgD1UMEAiroHzmj8NMYSg1VKJLgAGjFw=
X-Received: by 2002:a05:600c:614:b0:4bb:60b3:7ea9 with SMTP id
 5b1f17b1804b1-4bc31841591mr3984765e9.0.1797012200194; Fri, 11 Dec 2026
 10:03:20 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
 <2026121152-glamour-hunger-82ae@gregkh> <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
 <2026121102-deserve-employer-210f@gregkh>
In-Reply-To: <2026121102-deserve-employer-210f@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Sat, 12 Dec 2026 02:03:08 +0800
X-Gm-Features: Aa3M54oabI74gExVFkwI6KsVVAXFiyv_k-d1uoNH0-FkccIiNDyL2nBVHSLSNiA
Message-ID: <CAGdLfDc72F3YbxM+MNtncfw6zO8JNaHKX42Q7z=b_r3hpUcijw@mail.gmail.com>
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

> Please take the time to read our documentation and get some experience
> submitting "simple" patches before attempting to do real stuff with lots
> of different commits.

Understood. I'll first organize and submit the smaller changes from
this batch and get more familiar with the submission process before
working on the more complex parts.

thanks,
ShengQiang "StupidQ" Zeng
