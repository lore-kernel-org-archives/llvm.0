Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446872;
	b=PW2bFE0tIZQR17z5+IFQ4NFOJFkWTcaBewhciBo2dGo69GZIqGJz/HVvuxGc0R8MFZEs
	 0bzNRjpHRWMXAyPyHdlE3KcrNroNCuS2Dw7ncX9tY2fiuCyTPsmmG4j086k65lkmxLTVZ
	 QT0Jbb9qxdyLti0Q2Jn94gyr/5kw80ysbDner0zwh7khNFI9W9pqGBmaY3HVpwKAjYeaz
	 zGNpu7E4/VUiQgSS84HYHomveEIcdNVpviqfjGSN9EbTQQmGsIFCPotOQdS+fhUujLr1B
	 mvqid9upgeT6ij/V+j0jHcpruTRTbDGKyDn6gUjvBjC/mu9YqekHmysu+9Tdfnl9soQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
	b=LMPwaPx4QvuMZPbfJS7ARKNdeilxOzYqMYeIDNh13TnU8ItiV6v4YXHswkj32BIMQKvp
	 RHF8zFg9jD4A5EIIhIcXsm4L3IwturyftS2BfPb3T/fpFOPcITWutb0dWn4HBZjLVfCQa
	 lxWUW6Xtc7PuMCE/6S9DlWTJ8LuqojDj/l2EzzxIfZrCmA18Bp7DbKy1SvugqTL/iYgLn
	 /dKdee+ysWzT0pHoG+hAyko9LK37bYujxeNHeazeERBTAK6Zj7lljpQQsg4tdZYIinXxT
	 mDwEVutdN1QzvFEKVbDK7m3r6aZ8QCkdzhIvzO4iHIHDn6tuOQbXhQyns5xt+4BqlvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dl3TKYbb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01592606A320
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 18:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01592606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dl3TKYbb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so17785945e9.3
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 10:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446870; cv=none;
        d=google.com; s=arc-20260327;
        b=HxXx32cn2LUF3oZEDGmZvrr6M0biCejvVNpVRbKgNz/8WEdF764yWuiK/JhZbaTUbA
         r2lu+EvfEj32knbluhTfZIMDm9/IwtbBW2Vp3rU5fe4YACmvvuy07+IoamOG1dEG88hT
         vR5388D9wu7Fi7hmo6ZoLWwpsB84r9+G9NOR8TTtguF5fonayhngbtB8tW2xmhhWpvzn
         91BtiXTIuziJgwFYERRUQpu1bKKr2B8hucYDu2zK+fw/pJi6vlN4sfnKXEOlQN0okhHd
         MFNX/v0XS4pvC6rR10Vws6r62hfmAjWQHUsQXTsa7K6Ly9o3p9vFoPsuWobsA+h+0JCt
         sgCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
        fh=QfcFU51CPEGsZ3WJ2Aw+BvwnPzLcfdxSjEE4uegkXgw=;
        b=rjzpVhG7OpQwgjVAQnU6lF95UrT9V0oGcyvAKGm/7zXJkctAFm52IQ3WU5OcwvnJvX
         baqdpO90oz8r4gpXwv2w6Jzv6Zvp0UdI/xuRAJYhn+kYCvz5On1BOaqcwJ+cDGKF97tO
         9gHZGg291hDon4X3Nw0IijKeBLuexLQHS9ephwpl9NhjGt0Gg/X+e45Ysc3N2x4TLN6n
         sZ1HoPMuzykriWklnXmymLqVjKHFzmVr2rlTY5BEOMSMrN03MKnme0lSX7zp4lQfhIwu
         MtCB9kRWkTvlXNpEs23e30BLGzbwjy9kwnCfh9ezq+piC5HHUwD8LI6gpD0lLEUFynfc
         c+pA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446870; x=1798051670; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
        b=Dl3TKYbbm4GwYpWOph1OTpWrU2CT5o5qekC1u1TwZjQ4tKI9fAdNEE1jjWN0n44OL5
         4COab4xia/PUmUS6Dqnv0jpfnKYPhS6A5f5qx2FML65Ow2w2xd5kND3HLW3279IpDS1T
         IKbKveJ6xzS4yyTO4mbKyHQk1yt9p7n71rHL1JIJ/jona3kid+C7RygDisyGLDVcc5QW
         Ora/AhvfksJcL/1B8UQ7rzmoCtdnS8CEwVGFTAJ82SmPO7h3ZkwL1jCwL81ebbkdzU4y
         LBtbfmvHJ9ikglhsOVVznRQwu7kOlaLpdoiEDvmmoTTomD14HQ1gnyikwQz8PrMk48Gr
         72EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446870; x=1798051670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbtwa59m7Prh3nrPBAF/zGuIO3UqHSnACAYjfcQ04gA=;
        b=w0Dhlgq+fsY15p7iO/CPYKxoDv3lHEK8A1k3pr1rgqlblzWJ8FC288PqKiPij/1Xpw
         sj2D4y+UHCeujLz1W8j3AOuXBcPkOpS6OHq4TrhXmCenRj26OU+RRWTu3viwjgQgp59R
         mf/54ZnqwZLcfS/NXutknSQtnECKbj1qExi05egljDx7a1LDEWTspcfH+yxA0E7zXRe5
         VEhKpm8PDZFHUN51okPK0yNHIfbFLHO4XTQeoD++gIdGrowc9VLPQNZ1ROLJdGt3ObJO
         vcAonGmye+6n/9kBxeqZm76N7SCFXDq/iehsWJZDnO6Fr02mAtybUtgBEyxMPstAbUEN
         PRIQ==
X-Forwarded-Encrypted: i=1; AL+hErE5U/ciN4D6su2WYDz6B0KthZu0xagSOZUlRTe0jVAYyUyMgEU9MparX60KmxkyyvKa8rA8@lists.linux.dev
X-Gm-Message-State: AB4q+uF+4VSMFdkukAva3UTgNVICnTZl6klu6a9e6z0vUzr/R5nAKSdl
	atbnk/LqHYACdTGUlxbAIGWqmF7vldnfP8CgShf8d/CrmYzKqQgQft/UHrgC8N1aMCAWgmw75Zf
	97JYibDKsfj4yGXonIJvNhOJJYY3Epe389wv4mdUf
X-Gm-Gg: AZFdTZdjG7ww7PxRoCXtIZD83ltcHIRPthgSpd3EpEU/wSKJs/79rr6HFm1PuWqqTCx
	FPRV7lC3RV/v/l2JoGvIaDg76tkvYfFTKzTRw807stLoGDYYq6C8YH/3EwJwjXN5WZYa6/48xy3
	0TVNQRvu0aBb/1ZHFElSNCurubBVRgb6fYTC8H2XpDukM2rRF4Fenu5TstWDG86okwHFkHbkimF
	xm+gxpCXugUmDUoePF/kB+OuTCsoDWJvFxpmvQIT+63nbTHKwi3nohbMBDw7qgJ5OHhho3o+AFZ
	IsbftKYGV/Z0niim//t1Qi+FozuqgWZIlyHTP8bqjVkgboDzcdt6/HBUc8hACzjMjnf2bUwBAt6
	zINAJ6MZRXpb17/UwXI+UkOuCCMFEV/ZMow320n3AVxWeKvVVZb8mdj5aGcc7B585b1Aqinr+4W
	UtjJ6lzRDvoNVeS1HILIRD8FE3niviI2qhtRu2p4DWC+tdwmqQHltSSeQ+o71zVsyaTQMW3/AyK
	QrBaiC2gy84kBbs3yHMwmzmE+TuRfjp+eGMQO+KSdU4WLngtN1ivPmEQlpr
X-Received: by 2002:a05:600c:a47:b0:4bc:3399:c9bb with SMTP id
 5b1f17b1804b1-4bd936bc304mr65763815e9.14.1797446869807; Wed, 16 Dec 2026
 10:47:49 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216152913.51fb22c6@pumpkin> <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
 <20261216164631.49f6b255@pumpkin> <CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
 <20261216183410.4e29c3a4@pumpkin>
In-Reply-To: <20261216183410.4e29c3a4@pumpkin>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 16 Dec 2026 10:47:38 -0800
X-Gm-Features: Aa3M54qlvmTLDBVkk2gHxxv6UK1xgx8x0rNEFMywg3Dbrw_dKiKc3KGdtR0XP-k
Message-ID: <CAKwvOdkeGrLaamUGcO2pZe+_qdnWX6dhK-YZizgP3Jf5=B=v=w@mail.gmail.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments to stack
To: David Laight <david.laight.linux@gmail.com>
Cc: Uros Bizjak <ubizjak@gmail.com>, linux-kernel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:34=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 16 Dec 2026 09:57:07 -0800
> Nick Desaulniers <ndesaulniers@google.com> wrote:
>
> > On Wed, Dec 16, 2026 at 8:46=E2=80=AFAM David Laight
> > <david.laight.linux@gmail.com> wrote:
> > >
> > > On Wed, 16 Dec 2026 17:07:15 +0100
> > > Uros Bizjak <ubizjak@gmail.com> wrote:
> > >
> > > >
> > > > I will submit a GCC PR for the issue.
> > >
> > > Thanks.
> > > I looked at doing that but would need to create an account.
> > > You'll make a better job of it :-)
> >
> > My hope is that one day, kernel developers just start using the issue
> > trackers for the toolchain bugs they find (rather than cc'ing folks on
> > threads and expecting them to deduce a sensible bug report).  Christ,
> > if creating an account is a bridge too far...
> >
> > Is it a matter of "I can't be bothered to leave emacs" kind of thing?
> > One wonders...
>
> Automatic account creation for gcc bugs is currently disabled.

https://gcc.gnu.org/bugzilla/createaccount.cgi
>> contact gcc-bugzilla-account-request@gcc.gnu.org to request a GCC Bugzil=
la account.

c'mon
--=20
Thanks,
~Nick Desaulniers
