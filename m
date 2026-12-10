Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913309;
	b=dbIzYbVhvost4s+AYo0rPL4IT79BORi/Zs/RFOXPhrkd4IoUlTAFCrFsFryqqajuTrDT
	 cV+fR39/gn9lxiWjCR+uB7q0IgPvfJOG9MYs0i+O6SBalexTYWoKK1HL2pWFHCgsBtUQT
	 ZrTgaCokfvINXysOspuRgxv0AX+/oJ651tzw5aNGDKUUb708UzYcI+IJzdeQ95FzLfN1G
	 37z1m3uOTF+KR3StreO2Y0m6S/vVMOWOPNzcJ6C8L+Xu+8Yy43ZzA722VqtOq9gyZFoBo
	 0hoLL1QwnlSntzVIvueXsLpAwVIxhLotdYKg2wWPsc8TFDsDCttkgf8F2TOBnl3EMsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
	b=vmOxp6Sa5EdMBvvNxzn+/qMLGSI2ShIx0zvskYkS/ndwZzbPHe/vRqLAEckzU4iAkKD8
	 7F6CPhtL85sP3eiXpvMs0lNSqfJcA1WSSkeUMJC6Uzhy3+0m/mRmcAMElfB/VaYv+wuUP
	 UY19ADg/eo5dvq11pnykFf8pkFlsRu43MoWgZWekRMcwhLsRT8BeoRP4WQvjePcRz5zI8
	 MEZ7w7csdkHH35qVEdrUSRazjpCG5ATLZP7lIuM3xXPtUodfEkv/W9OFduHJh9rchxsD8
	 howzhneUQi5naOhoEs7+LJfpJzvCgRwX5OqrZi9gieSYKtPhLEszSEn1qSgY/hARp4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leXpgH05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E59606A32E
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 14:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E59606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leXpgH05
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so94203e87.3
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 06:35:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913307; cv=none;
        d=google.com; s=arc-20260327;
        b=rrJ8ECCNjKuZFqSU1jj0Utrytla/UM9cHktQ86CB4ciRNDknoYaEZay+czHY/Z1q3V
         GGHE8CGWB5vzdVJA0GgerKAH50zZXtWdVfZa+9wQHeYrfQWCh7jod46icSy54C6pP6nd
         tX5NBDg8fszBkR8beAFxd6jL4eWLFaWUqYMOoBSKLMbh4uzIFm/keVhFWCoT4E2LAPsR
         R+uvG/cvYlryhGhRmIjgJdXTS6BMcWVqmStP3hhT/JWqcM0IzW9Lmy5p0+b/jWRnCUcv
         R5C+aRvSH4ofRYzQxeCDBWxX/vT1nOnklWFE/Gq2ttRE5spfK/g4fliM8UPw289q5LXs
         Ztfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        fh=MzuDFwFw4oTaSrfNLJOZEzt3686sP06XuEaCeL8Baak=;
        b=I5936N64xZ2VbxiSqiu0mb6JTORRk4TieSiTsxqIWgLGGlvnMhZu964A8Nsknw+wu4
         xQnRQC7+Hi7DUNBm1ru3Ofallor5mU7dBhk20FsULLwidm+5q7frHTQmwDFWCsz0mZ7S
         pzlroNDhWFIv1TAI43UVAeX4S9Dgq4g8TnhfE31waSn+OdvBp5Y9aiqWdPExqHqEnWoY
         RZ6m5OgPMUhdCZwgfLxCi+U6T3pJ4RR4MjIO/2OPA2kmj22OffGRXLcuwxUN5kJ2IGkY
         HZ3fTqGZkcVL1o5DtqCnCG0SvSAh5cfWoFxJ1oAXwj3LIQ62Sinkr2ql6eKrpr4AiHoA
         tGGA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913307; x=1797518107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=leXpgH05tt1RBObjYMR/sE4hzO3oUpVY6TyeAKpk0yeu/S1ZzMCIcr3fNxJ2TOrU4R
         9QnQg417FsFdNtCEWwNc2t3M+yC0bR8BVP/3d0QvtWro6antnjT9i2YsHH+y+HLWDuHR
         yiIkKnNC/iRvAAv2Gboh5b4qkVDDpgjCIY5Pf6sgESiyj8t420IePQtnmCL4e+nztOnN
         wWKhUUSxA84F9ttT2HAHTyItad39TqBVHPzwjCeirDOrVZW+HDs6C+XOvhtP9qjoEaxs
         K2r0VPvPFeGiUteQo6Xruthfas+NSuAvm3lbJDjkR0Yx+DIxsf8W6rae2pp3TQc1pT8/
         hU7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913307; x=1797518107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=pavK+j7RmuiL4VdloZ8flpTZAcDQVPLN+3BHg5oWt4U/4Z6Got5M2efAJgYrO/Flml
         eVQFN2bYOyQLdHXepr3ZkKEjq1zffk0zEGRnRyN+/Ug6nAyLc/hfUn5qWsAdmUfDyzQd
         sDs/ozzktbGBv9n0f0BFggny6So7oYMwAIaxbxvgzvnDPRhuWvnJNa6UB/zHNo7NHfs+
         WA9KFVRY4dY1lXICaT6N7PrYi81geeluBebKITkxDeYPTItOTXk9NkI/mrddoqCxo4iK
         GnsZvTDkgz9F5ey0KqpwKSzgheMfnOc3ih7SZgr7SmKT/3Eyplcz5ScXx3bexgyww1UM
         p50Q==
X-Forwarded-Encrypted: i=1; AL+hErHj6Am7ew/bMjUJx2y8PnV3GLDs7ss9wGlFaRpUdr/D43Vz7x/z5s6I7GKzsiPPhgFh8d/8@lists.linux.dev
X-Gm-Message-State: AB4q+uHrBYLWAX1lcGFwzC7mQswhBrPRxD05iIdbGHtNWTX0HobckhyF
	+r55Jf7Sme9xbuqsxSz98PMc4Cs87RjCILU2vClqLAP3QZpYDuVhe4r00H+3Un26/JVKQvcALLe
	sgNAmmY0bdiN3g8Oi4wE58Fyw9VMVi7ECoQ==
X-Gm-Gg: AZFdTZfHu1OYdyFnGjNMVi1XrZj154kl0V6PiXnAaG/9W8sUCv3D1ZK/FP8mXZd/6PT
	Vj6Mdwi9DXkFG1nhuwOkcChUm+7raY4FMWJiL93sKrMhM5YFfzHoKqPXRRczIF4qfjJeYhyQlaw
	Kgk0Hw1BGX2t5R9bjaRj90+reJC/2PzM1xHDM+DR+Xh+Vc2zSoO5K5uY15TNDhUjObMqJxTwJfU
	tznXQ9HlKda9RmxrWwu+XtbqZ/Ree0cNBdB16+MkTn5YJDmobwE2hMvgabeAZwkKUr8f3UJdQas
	lKeAszSWj6UcDpGH+gPNUUrlzMbZe+ANm+cOQtjZKSxwWtzQhJ/FzL96guDeEAxr3vtUXVdjw8i
	24leUQY0FrZbovhQDrWwa8FqvhHFpErvhvClvU1ckXMtkmidPiQNnWpPOVKhjmVu1A6QxvB132W
	4m0ZGtJicf/mtezmYISeQ6j1dG8Lo2iTmW20NpVgvQRWVSfQKs94d0YFQsPeF/PEVLdmq9qEK82
	6W+qncRYj/ZQXRG0kjKmxLEj+aaFGpsnQGs4FndngRIvSywZSfXmJf1aYG7MohBWreBjv69aw==
X-Received: by 2002:a05:6512:12c3:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3b85e9158mr1415699e87.6.1796913307189; Thu, 10 Dec 2026
 06:35:07 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 15:34:55 +0100
X-Gm-Features: Aa3M54pvPRfovM44scXWA36Dn-9cp894R5eX247cFNNPJXkjE9NvhSFmhO7NDAc
Message-ID: <CANiq72=Yn=owcyTGm9bZtW1ZMW_fggsRu2dGH8oRZRAdzyiukw@mail.gmail.com>
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:30=E2=80=AFPM Alice Ryhl <aliceryhl@google.com> w=
rote:
>
> However, a much more direct fix is to add the bounds information that
> the compiler needs to optimize this out as an unchecked assertion. Thus,
> add a call to assert_unchecked() to RegisterArrayLoc::offset().

Sounds good to me, thanks!

Cheers,
Miguel
