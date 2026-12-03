Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326324;
	b=epZ1hbQtUt6SvyqwTjiBK+BU+2kCaotM6MvLgQgeR89fD5mnHLCHmIAW5cNchArwqwZH
	 BD8YTMplILowIJmTIf2f6jFUM11eLfxG7fv61/KFwGjd4Ulbd/CmtGfxIQh8m/bgCJXgZ
	 +FH5znqhYLu8tw5jgJNf7OcytOlTPRyz/aQFxgR0My7m4DH9T5giC53u4AjwcsZj/XJbI
	 suT+s0pw/QUMLi8tpxehpXbpwybQjZQDesmxretP/+SeLbiO45s6GPZkVl/R+eEfe/+hH
	 028l5UR/RvwpuVYzUHjJNTXyw9qpFTpC3upyJck7f0wzhx9Ce/NQV5uqdOkeqCzoVbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
	b=cRa26579UiaFfZf968iNDXCqwfMjC5WhCoB4mos4fwHAsP+3wybcZUmxQHpqkQBuqeFA
	 RGoQFeHxuNAosvVroBsqGpJfiN26l7FSdatTagfGn8j9ETN1JS8GfnXZINZthSQDk7kYM
	 wNBvswTUQ1Woi87krOliIYXABH7h5gbFoQiXunZWpWmSdEGSVvAKgbfv2fClijK6nGzvM
	 fGh705foTSvW3uBgK6yvvuJF7dFKtedGI2muNG98/y2p9Yt7BgMbY9ALJ7ZNBkmAmVofF
	 N7JgnCcWOUuY98ngR8k+NeknabRLQreAPPe5O2FcBNwW0wyKMSlw6SpysTLTq01GJKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TwAFcd0R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F723606A32F
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 19:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F723606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TwAFcd0R
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so213488c88.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 11:32:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796326323; cv=none;
        d=google.com; s=arc-20260327;
        b=PAa7bHd8ATU6GTiT+J5YmJJB+zJG53xwlWE7UtMhvrOZ00suyL8xpX8C4Zvxdr4jiv
         yRR7n/uW71q0bPJJcznXq2wd+grfnaBeh32ZTl5BJgXMP8xmelBoJ9CdlUbRzNKIs2a/
         1FUTo97Ps9zLbnAZnoVe5Kq+6/buyTu60iBcpANL7Jbq0r5N/mUCD8ybZcfX9N23IVtb
         TfAkwZupneP6NBR8ce0LOMy3j9mdQm8bCOMrwwcV08HgzKzsT2IAJ6SGm5Ov8zsn5/Xt
         3iL1IEvElEUmTJCG75gH68uB7Jl5O9XzyXkzX7gbG7Ibqi3wz6LDXPRvbxtzfOjnARQ+
         JvWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        fh=faJNmAPydi9oizOyQstWyjCKKNXanRMJZMIq6mm6p5U=;
        b=YMQkPjue7NXBqq1LN1Q8i7BZSMpYnlnhS5d1z62U5eRgmkJ4/q5qAqc8/mRPVaeGug
         T7tofIw1h6OXn0jrWdzbq+PwfXGkQB1GCtedcHWtfvajzJffxcm159dcB3dZScS/f3MU
         KTHb4HI6Rs65xFEVngYnsLkRTakcZjku9fO2KjmArcWxpsVJFndQdrVqVPH3Lpl426Lp
         5sD75czrC8h9YI1t3yQadY/0HYJkiuXG0mKSQSZawmphKEaK3/Sp+zMkAYc1BjgU9nWa
         7D2lghL/Il0reP/O2o8kY6Nyq3gZ/7JlZzcUktUoAijhXiAddUDISqBkEtDj024smOlA
         S9gw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796326323; x=1796931123; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        b=TwAFcd0R8rs50fkzkGeCz2bVjAQ869DU4fooeGXybMs7EAUcqC01zPxZEFsvzq11BO
         8GcOgsfaxzuIlhou1Awm079rNnn3UqnmE1B3k7zwNBPQ49KNHjm9Ze8Tra/256DAgh5b
         YsONX0VVmSiXzC6q0jol6wDPXAZq/cbNPzHRWJM9ZT6zLNCnq6ZczSyGqmTCJh12GMmY
         cj0ruhJbV6KhF54OSvUuBWUWCDPg4dfufzIwsGKAmHixpgWetk6HrpBqpKjCnHPCrSK4
         tNhm4tb4oRVQG0R92szv6U9j7l5dDXXXDALFM5pZzSM8CojwF+LZTt8WC5whf6g1ZD7Y
         roag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326323; x=1796931123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ktZY1ExqNVFmr13auIu5KsQSldtkcf+vWoi1TR+zpY=;
        b=UpI8kWi2Q9vfJ3SMXMnJcojj9mgS999qX6R5GbbMu2nPRfk402BmHPmYsx/dxGM11T
         JhLDRtUD4u/nO/4Evry+rUfgamhi1bJF50QXndY2XMw7BbjgYMQR9yZVFphfoqHhNOKY
         92LsfggzlRgs1r3uKkEkZhXELYGFN0c9x6YFy+CtfTQI1ASS0VnOl6/LFTj/bODykaHn
         3N9xkqafwe9W1fFoUv5rled8hy7/2kljWF12o8HnJVP9ukyVxv5X6zglWlbdcxvmd04y
         TH4lQqrF01SKAuCPds9PYMRFJEi0Wv7lH8p+dw2WnvM67kkv9Hd8Qi6zGM5skCLJmcAy
         0iBA==
X-Forwarded-Encrypted: i=1; AL+hErFnRm2Z82aO1IvfnOSpQKOdgrwmj9A8cskgg+p31m2dSAYxcSXOwYKKMr/651LQ52kzHBq0@lists.linux.dev
X-Gm-Message-State: APuU4Z+vTN1vu4Z31jnC5VbqIwtueqlxrdq8iI0tSPg4X8pliDl77ha1
	wyT6TT8RvtyMy4cgfXWWJXf7Bnoy/4IBLO4AXJd4Wq915zWQ/zVyOQ7clJ47JtAHaeN5HTRzhf6
	ZtaLcMVz1BB5/n5CUogiE6N79klBGc4HqHAhDedgN
X-Gm-Gg: AZFdTZen/qB5BQSVoPUUHM1JSa3y3xQ2xsbLqRyoHKpJLHUIbksIwwDy77LKeDFqpDz
	eBAUlycM2IEwclJMtQclNCwRjyM9DehdHMRBpmc6+zMKQy+DKF82PjaTe8JBh59Px5HWV/0cPYF
	NIZdDvH/iudyDrIqQrh2GctBItZjwqSSuqEGur2dpGFSsP0IBeM978Eboz1DI10IaFM6dLZhdJX
	ORXwohC+7DryOOiSeKAXpAvTgmTinEyaKY40+Mbk5Ls9fBJowBL+8hB1qOyXbMKcsnjBivpaqRe
	n6G+j4WBZUjVO/An1sbXIcK4JNXzU2tkwQlEvm8EWUj6QOv2fz6fsibgiM+/AdJVF+jRN+asvh1
	GEfVgTyd4NqEjVwnHyfXq6hhC1IiL3s4SlJQEDFNVBypsbiot4biq3R9gWyZIrgL1n38PbcSeBu
	rFgJVVviPrVa8l0VHGiMqDPeDkY4ewWZ8brc6M8toFk1qrePBMPTcmV9wp856Sup1e0xKZTE4HJ
	ZsXFDUy4qbvMWteEgifR5ZSM5lX42DK8QttJw==
X-Received: by 2002:a05:701b:2403:b0:1b5:bcec:8fa8 with SMTP id
 a92af1059eb24-1b5bcec9204mr7829960c88.23.1796326321850; Thu, 03 Dec 2026
 11:32:01 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
 <20261203181504.46492-1-sashal@kernel.org>
In-Reply-To: <20261203181504.46492-1-sashal@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Thu, 3 Dec 2026 11:31:46 -0800
X-Gm-Features: Aa3M54pfnhTTWHucWKFV1q3v7vP6Lb7MwHIRkUlFwia3EwttRzqdUBbwdrO1HZ8
Message-ID: <CAKwvOd=gucwxJKenHmmkJBjbYcLwvJhont-hkfrFVYMDRdRNgA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, Rosen Penev <rosenp@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:15=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Thu, Dec 03, 2026 at 01:01:48PM -0500, Luiz Augusto von Dentz wrote:
> >By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors if
> >I enable CONFIG_WERROR so I assume this is just checking for new
> >errors in which case we need some sort of history to compare to.
>
> LLVM=3D1 is the usual way, but CC=3Dclang is enough since the option only
> depends on CC_IS_CLANG.
>
> You don't need CONFIG_WERROR for this. All of these warnings are tagged
> -Wthread-safety-something, so your CI can just fail if any line in the
> build output contains "-Wthread-safety".
>
> Could you send me the build log with the other errors? I've been
> fixing the new clang 23 warnings around the tree, so I'd like to see
> what's still there.

We've been having a few maintainers dragging @$$ on merging fixes for
nascent compiler diagnostics, such as -Wunsequenced-volatile. See also
https://github.com/ClangBuiltLinux/continuous-integration2/pull/943.

We could use help from other kernel devs that also observe these
warnings help provide reviewed-by and tested-by tags on the
outstanding patches. :pray:
--=20
Thanks,
~Nick Desaulniers
