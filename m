Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443840;
	b=oMSWUCZN1XR0/rAhc39C2kK+ruz/muW/bVOyMUiv/vZaJ2VqY39bFnYvq0c2HYLDF1Yl
	 8h6f7eN/HHPSLVOQjB6YWTk9NHr53syMmlfsS5W2D4U26FWy/1DL09+F3Ml9Kf7guoRN2
	 ZqopzXEd0BdhrKlkvG6GmpJrktUqlG6mmt97bfmZ0uiq6bvPBvqtC4ZVhuMg0TJnsCSLe
	 XlvzA6pUS0dp7HWdGd1p7u1lAHeW0t/zUjxtmUrf/u30QLKOUwXUgsZxvze9PQiLjXc29
	 uVtmOAQvMeEPBqFSAPnnkkHN0iIV+Tffog2ox51l9PHUR1CBdX4Y2teI9UJBW2FUl0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
	b=lglQsGI22Cq7rRD5UsJpNl74FINAqe0MmCrVkEe7Pl3SLOp4GBnN0UorX6LkELFXv+/S
	 eFSeigdlNwJAml59//Xh5JLmL7jgD8wD7bxVAlgoCNM4n0p6LHpuMueiYjXZuG8NtvCxx
	 sqRylUfVLiSozIZBU1YMrQRXu7TdXByjchwK6TSTbb2tk0LHKy3fmWlPEXgcdkwkJyyNR
	 FXVr8ghKlkDJSHyxlXmyDLgeoGP2px4zvyn56xanAdRl2HwvoSFpDHFNDXTIkNje8jJaf
	 TySv5BZucyyAwrpZkR3Ogrx8v75uFcqa4fqAbW+EfsD97LTCJjKuPiL7zh5n+zt8kAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sj+8l+7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621F2606A699
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621F2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sj+8l+7U
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so18333265e9.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797443839; cv=none;
        d=google.com; s=arc-20260327;
        b=qUzt4KZPgjwEjoEnfSofIDT9WKONz5a2/OoTo2HkM4uvuzWNAMSc5pIkEKq1ky4imT
         yVo+V/PYCRfZyu+vNoIsJP8gE8ddNp2aKPeL+M8xTrcSVF1pNMxJ8lujxlHW1vsBQ5eo
         XYFuKlpvZkXROiY5d3p5GyKMEKhtKz6ymLwjp4RSraurHRCEMhGEOPauOuuXXs3J40Es
         zl7EZgBQpm+VLh/+h/tEor2s86P+mUXHjaEFnuC0G2LHYrmTSNRAwlbaACG0hgNQiZ0N
         jsUJ/eWQP9BvCuSvlkeOWMLJuQjrlb2sHn5f+ofnC8bof3n5Ega2FJeB+TBmLanJ/uLz
         nsWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
        fh=U1VGtw4C9rwCA4jjoy1RZ0utjIZWIQr0e8FTNeP/LhQ=;
        b=qTEPHjQdx8+PznfLJR0mEaoeYWTk/rOS7fhd4ym3Co2f35NvqcUwgUd3mtMLMque9v
         NktOYafic7uCl1D4RT9wJ3TVAoDkpH1vP9NQJSCk/o8A3IO0Zl/bQqPi0YxSRZnz681q
         IqJXcMP4+zITaQfEYToF25CW0K/p4NykceR5Nu9vDGy6j1EbAQkq6QCXRr6ch634P6ZC
         eECelwvt+uZJ0R6zOWMuA+mM7Mm86PQrgDPnCO00vwW1DL4Xc8e/oVzdIb34WgPCoKgs
         TYEIhHRDkse2qD0V43bHyXdnBrgWND3uSiPrcdTalOjmFGdvRRUG4lWvrVFC0YeJRN8C
         bYjA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443839; x=1798048639; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
        b=Sj+8l+7Ue2Yz0euBvYNb8dtpjzh74aux6Sr8FGwdQTjUGW3dnG7r+NuvYGXZNlWMPv
         BPaP5f2GMz9yRnKwgpzhx8xVgzS4mdVygY0kSGMgvOMMYww9j80KkhHp75FBRfaFUPY/
         7CJ959gMVDIJP3DNL/mpWfdfVT8z4b1uIVCJJFiG3xWFy2J48wFlSGy7p1RHaFVF7D5v
         woV/oo3KLhAWGTnJRkPzAz7fuBXtNCXeFzlobk9lHHDXAHJfCzgwXBHbFep1+i44TlJL
         h9gIwqbBzNKr9DP4nXrbUDdmsMcz5ipij2Ryu/KibWCvC5+KpKWlcLMNoxKZnabOo1S5
         Zz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443839; x=1798048639;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqxBnCyvVyDQRM68YrzXL2e8IIbgqQG+/ZZ+om99now=;
        b=I5IMYtAQWpIbU87k64rZQDd/Qch2S8YW5Mo30u1FKRiBQKFhx6h6ne+wWvytnzjjj/
         cL/mrD4jHYnkSncrL1nfGoq7vhCAI0q6xIiqMWB0nKBF0F9FZ1g2KfOYYHviO+GPvQDH
         PD6uMqTLVZ7yarsHMxMijeXFuPSL2XhffCdbLT/iaCZQ1NbVAkqq4sVN7ZPkoHZ/HhKB
         eItF3/0t/cEvAg95ajBYFhCywxdJjZHhcswqz2Fwn9Z4m4JNnbUkNbHvZ3BtZDQ1Qawj
         3dPtzkyDIbdJwsXCG5mcLJn1vN1ICWA/6YQHKPG5BxBT+YRSSzj9lkhR7INQeLn/4Xb9
         dcuQ==
X-Forwarded-Encrypted: i=1; AL+hErEFD8dR5xQ1TjHNoVXSSHtASRBRpk0kDKItVCHatF85bdajw9dFFKwJ4pRzqltTyBqD2qO6@lists.linux.dev
X-Gm-Message-State: AB4q+uEEgXrHmdWfFVBdmiTwYM/Nr5iDew05zZWMhsgSjRgzDz8zTHIv
	WCW+Ystds9B0XjAReA9AvIJsFUQQfNx1lQ0G/5NWotSm++Bj2dZ+TUlyxXy0zKybIqK7EziVP0c
	HiMU8apkfSFeFYpeZso6Z787sdwN9UPYomeQztnfg
X-Gm-Gg: AZFdTZeo+DYGHrryIwgGIOhAT0CYWoDiScEI/zBcRyhKOBdG2nEuGem9WUpjWLOrj9u
	Ld51DHG2HjPFoWkYx6OOwDFTKFw0uBHo5OhVp2rwkFrTyb6b86Bl0E6wka22F8WWi0j+WLyiRcL
	D1KvXdARnbwc1y0TxjaguVleNcCRqG58eFLacGD9GQAGSXcV/44Kwl4d74lucyrGluBo8/jBFgd
	fKFXSrmefe8O6/zVlBZdPMw0UJgBW1Gcagbtnq3NKFTNOFhWNpWBtq99FrcorogTw465rbz+LEW
	4fvfRy2r6GWGK69/fXjYyKtfkK1iAJsjMGAHJpice16X5/0pl+k7+60oXbJUzKe3O06Z4vMdVr3
	N3B7t1FugbUZ5b07k/SQ11MxY42XHdjfoYyFj2u6itw+I5lujRv6fbeDycwuuY2G2xaUNd91UdS
	32kQYJe2wmpY0xrGnAIHO5WRZA1+Fms5otezhaXCZ9gmywkYiECPmAQQsuN1Pmq+Nh0HtedANy1
	HaBfEyiB60geNS1cwRQJDw3vJTpqa2OB1vrVD1PHiLKfcuPIteV/EUq4SZzu/THRgSId9zrjEVy
	5XAI
X-Received: by 2002:a05:600d:8402:b0:4bd:9417:dc50 with SMTP id
 5b1f17b1804b1-4bd9417dd9amr43413695e9.15.1797443838334; Wed, 16 Dec 2026
 09:57:18 -0800 (PST)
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
 <20261216164631.49f6b255@pumpkin>
In-Reply-To: <20261216164631.49f6b255@pumpkin>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 16 Dec 2026 09:57:07 -0800
X-Gm-Features: Aa3M54rt2LxFVJzkb_94wmMCLBvLBSVXyX4fL-tLwlUnLn1Ja-nZB9_AAMDnHyE
Message-ID: <CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 8:46=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 16 Dec 2026 17:07:15 +0100
> Uros Bizjak <ubizjak@gmail.com> wrote:
>
> >
> > I will submit a GCC PR for the issue.
>
> Thanks.
> I looked at doing that but would need to create an account.
> You'll make a better job of it :-)

My hope is that one day, kernel developers just start using the issue
trackers for the toolchain bugs they find (rather than cc'ing folks on
threads and expecting them to deduce a sensible bug report).  Christ,
if creating an account is a bridge too far...

Is it a matter of "I can't be bothered to leave emacs" kind of thing?
One wonders...
--=20
Thanks,
~Nick Desaulniers
