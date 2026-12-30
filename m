Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798598245;
	b=Ss0Pzqku//hB783sZfRr9uRVPvFUDYQA+6mdHGjB7UL8EJrk0JzlWt5aAmx+HkbBCxCf
	 tiiHdvezAm2JVaAfXOQp+BJFDeZE103hXGtWg1uH0ad3iKiHb5lNQyKFXfq3BDriClcxA
	 mRtwHvqYIFPnvS/ekk0+6G2S8Qk7u/qYksHCwDHvfLnFas6ld5zKFwd00kWlsrEIWrzH6
	 IbwRu6QAgGtvZ+ZyGZJN6rxSnMSdC5oD/Htj5QygVS4yq8DCAglMzpLY6A35Iufv4aBSj
	 C8MAoUkswwpRZnmVponFz+49UWL+yXuBLimqgMgIES3bw0YfrSzmgsAmntR3PpFWLDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
	b=SK7KtXVrxLSy+7GlOS8yfJFgBxhQTUVT1Y/Wa3+Shtg256GdjVfq1dBQJHpEOnRFZl86
	 ttFJGhrEfKmh664AzDXKqh86FXJN0Wqn40jHk0bvsohh0g56fN6I8k5VIPT9sMgyzOyvN
	 3ZeJc5zuDjDWjFNi3IMsPLVwy6yQYVSZuGSwc7LYx/7jhjxm4rDwbCAp2qGbf9gESsCPv
	 g5dp4L7x7DlWFxJVVedmIBjBLRofRJx7V8KqJhDV4RO6/93M4hAmncD74iETqCQSnEGFx
	 lnQ9Phl3zsgSA4g+/GJiJf84Ko4U+pfCS/J/YlHFMoBPrbr9/PQsCQol/7R2GsoqTLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKLQ6MTi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6128606A31F
	for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 02:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6128606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dKLQ6MTi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3268745f8f.2
        for <llvm@lists.linux.dev>; Tue, 29 Dec 2026 18:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798598243; cv=none;
        d=google.com; s=arc-20260327;
        b=Im3GGQ8l1L5jCtcalE3rcgwg/UvSGGzLXfNgpNRmaZhcxsMctYky+g+9RnHdtlfoOz
         41PYg3fJ7v5BNuI5L5i7VP+FN2ik/W+lsqbRghEKPH5TimvR4D9bDzGD7Y7Kg76P88TI
         VEZyO35OFAayXxW0I57qYqPgbwIEyc+k9PR7i+DefLDa6AReITP9tI/6N/xe2bAliXRK
         zcI0nI6BcRYjFf4+9XJ5rzhc/iXak3KW1CkAvWIBCr7nQJK/i/j4v0JM3NfD/dexXKYr
         GInXOC8YndiYvOwPpz9VeYcOuWZPt+zDffEz8xYZcQ1oQVIWz+j/S5swqyr4RtDugCAi
         RsRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        fh=TPeU1h3NOcQom9zshZNepT7oPZbSHaU4/shViZZEwtU=;
        b=h49s+7Ae5QWm1S+OG9jBBSu6iGpjbvJTLGCbc1CwynI9GFD/gQMx862UB6YMKX2aVY
         0HHXXV93N5FqBDoDQ9aUZEMZdJmbTFrTQIFxtraUG8ewLqogzD/5WWLz2vS2YaUFjQFJ
         Trs7UPQzCfzc7pxz9I1liltMcx/aIo0khQgRV4r1GK8chCkIKcUWe8qUdC3oZH0MUStV
         y7BjtGkIJ8p0Gu0Wi/0uSV9FDjvVRDSWWNJWMF0jUW0CEM50HImUs+FLnihvuSJAWb0D
         KUZMXaNsKzcTb3rtQzH+x4jVuxCCCjeyY65wgDopSECRjaIC/5nRjuIzbHQezwkX+gZK
         dDQw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598243; x=1799203043; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=dKLQ6MTiK4Z4XUWEUb0kPAGLW+XNQikovLN1t7TQzStX9dq6Yo2AfsEayOh8IYSAiD
         WJnuyouaoSU203IC/7wQJ7rwLijSj/t+7HlgTwgPvu/Hr/mYxom5eqrR1Y02krbFkw5z
         6PcPpSL10/6qM1Kg8WTIEhUMrR1xCRFGg68NuLX8wPT09M3PLcZ6RMzSlyrYaz5tUtNV
         4Yf3goN+SvIihQ2o5IRoWMVVIhB52BGC0FwhGUF6Z93WyLsZYtvpEVfifjT8fzG8GBiN
         iWCwF1W0fRwF5zw+3L1FUHz/gbFtLVIMdZlFbNI9NRVTp79Z2hdTfR2Y/8TEuqeLLKAx
         /Abg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598243; x=1799203043;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=fpT65f8RYV+79zdC7rEPM6F1eUBDmrQ/afz49aVGv1yOdP8VXt9S87gNvCQXYNmk2T
         xC6WCLg98aazK2PjVzHmvVeKAGN1hrsqjEjFoQlLtAzVzExCQzTR6UAio0k+MlgANF1i
         XO8qwPFy3c2m8pCsRNu8U3iana5Gy9/v+ZnhHAz/8iTtzwG6v9p0L5B1uyj33oKfq+ZM
         ghhgAQ1X1bPFTfRbxp/KfCxpS5r814K7Z/qvNNrnBmkRyC+imPVbe6pxR+CQoLKu1S5B
         20g+h8yM5WA7ZN6iEq46Ek7qpqs1TLu+/pEZfLYMUxDZnK4mR7Dm0hKyvcQwtioHZx1I
         HvWw==
X-Forwarded-Encrypted: i=1; AL+hErHEDR/kUtb1FklTuidcgVquMS26LK1MEhO85GJ7a9UutToDrD1MGhMtOjA6VMqoowq1F9iN@lists.linux.dev
X-Gm-Message-State: AB4q+uHZIrrNxKXO4Kqj27DFx+W+uW/QPjFEusu/u64+VLveMJrmI8RQ
	UI8Y5MkM3YhzPJSd6Tt8+NQPf5CAKcBpcZQl4lflcLBG7g1qMETHzFvd8IRWZScJa6sq/tA2xCx
	Ox8B7jHqqru9GChnzPU/fXLro+8p6egg=
X-Gm-Gg: AZFdTZfP9VyYb71k8ecZgMjmu11tlCvOapTj1u4LQgFar0PfWf7vpaAHb+TwJxlMQCs
	Wso05XEuWtasVYRKIq5WPjNUGXNnAN7Z6tSzE4q8e+oACVKgnIkkv+8XV9I0IUODxb5ZohWTgML
	bVhVzs8cxdSszf1gfVHiAIFvcrE5R3lsJSpALzd9PdpT+wTwRcLT8pkHdUfyeduabrA9OoQURAm
	yVJcAr8u8o9wOaPlWbG5z+EawR5jF4NKR0oZhBdXK9x/0yAXCprr4tiTHhC2R4ehthQTq2i3/8n
	tTy0/I6uXS2slgqJcWjqkQX0hxpQqeABeyec87DZ/DXVGlRJ+YTxp/KFCdLGWTsvak9i8iwIORs
	eB9NUqlwijtwz9TSjLCD3aIksBNi3+WNYXtOFGYRSsxa4cGqsDSZUKYVsp8/xbdb/TkMTXFO3g5
	lAQMdHOxNPGFQbdgYQ+9w=
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id
 ffacd0b85a97d-4effe7bd73cmr37883684f8f.28.1798598242894; Tue, 29 Dec 2026
 18:37:22 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com> <20261228165453.1e4c3a61@kernel.org>
In-Reply-To: <20261228165453.1e4c3a61@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Wed, 30 Dec 2026 10:37:10 +0800
X-Gm-Features: Aa3M54q1Aa9Dg8CW20NQiOWM_FTOSX2xsLxl97PvKL13_KGnepw_BaEPaqrQZPw
Message-ID: <CAGdLfDc0LkayUpfe33QyCfzL2eGb-z7EOMWshXH4hQNxiL8BzA@mail.gmail.com>
Subject: Re: [PATCH] net: phy: qt2025: request firmware before starting the MCU
To: Jakub Kicinski <kuba@kernel.org>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross <tmgross@umich.edu>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jakub,

> Presumably it was running (boot code) already before we started
> try to load the prod FW. Entirely unclear to me what you are fixing
> exactly.

My concern is that the MCU is explicitly released from reset
during probe(), but is not put back into reset if the firmware
request fails.

For example, when the firmware is missing:

    phy_probe()
      -> qt2025::probe()
        -> Assert MCU reset
        -> Configure registers
        -> Release MCU reset
        -> Request firmware (-ENOENT)
      -> phy_device_reset(phydev, 1)
        -> mdio_device_reset()
          -> No reset GPIO or reset controller
          -> Return without resetting the PHY

The TN40xx driver does not appear to provide either reset
resource for the QT2025. Therefore, the PHY core's error path
does not appear to reset the MCU in this configuration.

Moving the firmware request before the first register write
avoids this situation regardless of the initial MCU state.

> and you even CC stable so you apparently think this is a major
> user-impacting bug? Please explain in the commit message.

I haven't verified whether leaving the MCU in this state causes
any user-visible issues. I shouldn't have included the stable
tag without confirming that.

Thanks for your feedback.

Best regards,
Shengqiang
