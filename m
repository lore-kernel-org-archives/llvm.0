Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.239
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798798819;
	b=Qy11N6BoBlCWmZL3JULjk1L2FuGiosOoJCV6IPphir/kiKnifl5wpVuVK/xAQ4whCvs+
	 WG29KS/2vMytPx9adAyscb5qA3qgB7XzTM/hSF29TJZqxSz6k3Fegohvjg1QExMaG/lWP
	 slTODqEaTiEuuM+BArKk2O3Crt3IjSxFfFR0bNPA3iRALGdSiqXWNaS+aVJ7k5kF+b8aC
	 UlWwtcdwg2csdZRrTCp8ZDttP820cbEyrkN6yN4kbqERzA0hD0fmYSEuuOqkjvNJu4mPO
	 rV4oUo+jZSB0JcY7LD2V3naYjOteod322FvN1+5uIYsrbm20QaPYf99r6KymN/vjKyA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798819;
	h=DMARC-Filter:DKIM-Signature:CBR:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	b=FBXNTznHbZZIavP1qTPhwTGE1i4s1uHSGljipxHtCQO+rC0jL/ZqxsfgTOOxGhKL42+C
	 VvS8PbkfROmBvNZk8H6Au19tmgNGToMiS3jyENjqefoMdCx9huqrKBl0iRQtgsG/7A5cs
	 VU9TuhWav8BGHmH5XDL8+pxGlbo71S+vBlOdA8TjS3J9aPM4dUyDqsZFAKA60saGIccnX
	 of5nYBN3xRSC+YaNCeTqI1yOOZ0W5sS6agx1nVa/VxUGp2NpKISVGbO6671UnXn+WutuX
	 xTrykOCsPWHcAVNXUy6A6wln6uLqXwbk58KBd6sAynjpDa7CSaxCry2K7W2GNzEIOzQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shibaura-it.ac.jp;
	spf=pass smtp.mailfrom=shibaura-it.ac.jp;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=VQIPI0wl;
	dkim=pass header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=NsC1Wc5f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=202.18.120.239
Received: from maildeliv2d.shibaura-it.ac.jp (maildeliv2d.shibaura-it.ac.jp [202.18.120.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D8F606A31F
	for <llvm@lists.linux.dev>; Fri,  1 Jan 2027 10:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shibaura-it.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=shibaura-it.ac.jp header.b=VQIPI0wl;
	dkim=pass (1024-bit key) header.d=shibaura-it.ac.jp header.i=@shibaura-it.ac.jp header.a=rsa-sha256 header.s=google header.b=NsC1Wc5f
Authentication-Results: maildeliv2a.shibaura-it.ac.jp; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.200
ARC-Seal: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp; a=rsa-sha256;
	cv=pass; t=1798798812;
	b=qbh6R94px2GGRxXjkSI6LEsU2tf9pa8/vgi5bwFoF434nzBuuMGPFPGCOyNZabfhZg9q
	 5QUn+FB27ioWH5phpEavylqkfMieVgk9yWTd6ZG6F2Utirn7gaY9qd6+iCUoRi/O3XVSW
	 mVYmn/zyMOi6lRL/dlMdIctDvn9DRCIbhM=
ARC-Message-Signature: i=2; d=shibaura-it.ac.jp; s=shibaura-it.ac.jp;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798812;
	h=DKIM-Signature:DKIM-Signature:MIME-Version:From:Date:Message-ID:
	 Subject:To;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	b=ssHk/M6+uIK7LxtEYkBJKMKIdVgJCwC7NQv8zjZlJKXj4FCRgORi9EGHXZ7UeAaOvQj1
	 OhDRI5D0Bp3NzF1krItuwbm3C62A1oQ7oUXsJ5fAuln0vk8v66Gg8o1lACLMny9UnnEzk
	 naceTloUAed9hEs8DqHTxr4UbEEbJc9aNw=
ARC-Authentication-Results: i=2; maildeliv2a.shibaura-it.ac.jp; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=shibaura-it.ac.jp;
	s=shibaura-it.ac.jp; t=1798798812;
	bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
	h=From:Date:Subject:To:Cc:From;
	b=VQIPI0wlM/bnBmfcB+8sTZRM+KavAGyi3k0qzJhKg8wFFcnwU2xywiKGWr0ikuHOq
	 WKnPPo1/Ij5W51RoqAf5v/6so8VfFX8XUGhrzCt9ENajvyhxk3C7D4x6mWMPr6JIJY
	 Oy8SNjSpEwr8carxbMwyV5PKHZpQqJ/TTfTQ55H0=
CBR: GWALL_O365
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by maildeliv2d.shibaura-it.ac.jp (Postfix) with ESMTP id 325B95A00FC
	for <llvm@lists.linux.dev>; Fri,  1 Jan 2027 19:20:12 +0900 (JST)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4eb0b989f0eso10150490b6e.0
        for <llvm@lists.linux.dev>; Fri, 01 Jan 2027 02:20:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798798811; cv=none;
        d=google.com; s=arc-20260327;
        b=PM+89YeMQdiBvMk1lk2etb0YlqN+SPR/fYYz6k2nDyWC9h52zjuYCxZ58Zv71iujIK
         nxKFieHj8h4+nEatQ2njTkHpGsaaA8sLjCOKHvjbm+44hzeFT68W91kmzuJv30T/GINX
         nDdxA775XcGuI2L7Mec+9vFqyOa2DVqBr02mRoIA0r4KYUeCl/4cXD3O1eXUkRuEf+5Z
         4cUiUUqQuLlfq7BHKp2doNaQwj1vUzoU3Kfv1B4rPlxb4nkKDdg72XDbiR5m1Jn3ff/Z
         uVGMYi1OuNz1vBzHINloQAm6cSwn2eiNbMSVmpr3hYRkC2S5bhXGLotu1ZREdpNE4we3
         MLrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        fh=gyhrz1mnVYH2RuVrMioiNSTpQswI9HHLQ99+OmfPpWE=;
        b=KEQT/J1N1w7ddbz/pax3ulblZpZKlE5h1SX5ace77jKvwI3ouVxtztZIITBN0K4qhG
         Y4O8wbd/+cPpN/i9HfH6v5EjHzmpI+2QXH63WNVsplQC7kHi9uIAg4qMrQGv5Y/+2imT
         CWP52wRrCfn/pYsNcPTaKKQ663cH+uCfG5JSl5I3gxK14Qgcw+NLZ/4tsaOFMwIvI6/R
         Qo2cKF3Fg877joI6BbEcH0iV/cdb58xlVLk7UsfUFH1sLRUXcWZRAdKgMI6rLZKcBwUa
         iPZXihmEj3I5ZFooMh4aeNkqVUzSbZh1hgBDM05UA/7XpqvCk3gYrJ36MKUf50YjrhDJ
         /crw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=shibaura-it.ac.jp; s=google; t=1798798811; x=1799403611; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        b=NsC1Wc5fQgYLtrdyjt0e7SkxKI6GbfDYCdYSaa51JwgsU76IaYyM/2HutrcLIhOwCc
         L8uKuj7ycsqDMMNrdkbGmOX040me1RMRQZZ2M4EUD2OaIzMCNAObDDVr+prlWpXdvaNj
         KwfakE1SHziPr6l2y91TmbwYcqaZa6ZTBnfco=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798811; x=1799403611;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yl+g9jWoem+iNjYypTMdMkpFR5l/EZ5FD16F7fgk7gA=;
        b=snGn7qMl4aUkyAc8E2M2+bscGd7y+deQ4sV27z6dB2af6Sc21nsEfYfAracVhCSh3w
         iUhIGwO5uF2Jgp7e3do6BrDxdRDGs7hvUdBzvmDIl2SRr6BmbqbcCtz7U2ki5W4eIWS9
         +LxK/8LSixHzBPgmBP6CH1qFm9udTPzrboWQYMHwGD8oKOYISX4rf+N3F3XfCr7CCKqU
         DGr1MCEgyJydb3X2MtZsetTkhYZiVm0c9oX3h+9fi2Q/m7PBryXkJ+IpYwdpouvAF/nJ
         BWfCzPsb/yJNErF7QeFxUcKOiR+hxBEQffTkd8yf9mn4V4PcL+C6wbzMcpDla4sPuPwv
         JNDA==
X-Forwarded-Encrypted: i=1; AL+hErG25NeAS24mvSnfc3qQ9R6NUbNnD1XmwrMFDM8QbR3sXqx/zHLCD1EOfGZsMittPGIA99Zu@lists.linux.dev
X-Gm-Message-State: AB4q+uElJE/2K/dNmSveokGDvop8rncY4EMDDZtck+o0jPdJZCw4/56V
	c0bBQp0Oc1ny9Rv8hH3P+xScq7OagIyT88/iP09ZBaB0jI2FcoYY2fMdeAQn0llmhFlOdVbGF2u
	J3NqNXLx2WgBpuPBiYonaTBmbgSsfYpvki7Cu/x4qyJj9/xpBUJ8EipCdEMqsm2jGU3ZOdE5K2x
	5CRl3BOIjiCwLs30ibbUvNA/Sjg3cGxVKNuWdMkt3MKgH0WUOHxYGgkNXsUIakva0=
X-Gm-Gg: AZFdTZfT4xgtkpIVCOrxV4KoYvkDMUiU53crfPI3Yn7pFPNjlUTDWY6oJ2hIrq472dL
	Sn/svtRLWtcvDQp8WVPjhbTfp5qJQb2qlzbpUVmldfNfiKdu/JFgcoiUji3JM6ZKSAgf90x3p/y
	kBPjyiBCLWgnYX7uVoQysz7sBPGvENSZTP9M1/jiNqh8zeM4DNF/aPZwpD3cAhSvfnOjRoFlhP/
	1pIZ+bj17pmoMWkZcLbvSV30+0=
X-Received: by 2002:a05:6808:6616:b0:521:561a:8e90 with SMTP id 5614622812f47-58929937682mr23292467b6e.3.1798798811271;
        Fri, 01 Jan 2027 02:20:11 -0800 (PST)
X-Received: by 2002:a05:6808:6616:b0:521:561a:8e90 with SMTP id
 5614622812f47-58929937682mr23292458b6e.3.1798798810842; Fri, 01 Jan 2027
 02:20:10 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: "Tasuku, ARAI" <mf20005@shibaura-it.ac.jp>
Date: Fri, 1 Jan 2027 19:20:00 +0900
X-Gm-Features: Aa3M54o4vRWs6HVQi0-uA0v7hIa5nCgZH7YvTnNTb628dDbCvGB5w8_VpV29teg
Message-ID: <CAO+_YLVa4CEa28ZYPji0Y+BY39Gt_uSM+kh-duZCnKrZf9dUHQ@mail.gmail.com>
Subject: [PATCH] gen_compile_commands: Drop *.o from the help text
To: Nathan Chancellor <nathan@kernel.org>, nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 321648455061 ("kbuild: use obj-y instead extra-y for objects
placed at the head") removed support for passing individual object
files, but the help text still lists *.o. Such paths are rejected
with "unknown file type".

Update the help text to match the accepted inputs without changing
input processing or compilation database generation.

ChatGPT assisted with the source and history review, reproduction
tests, and preparation of this change. Claude assisted in reviewing
the proposed fix.

Fixes: 321648455061 ("kbuild: use obj-y instead extra-y for objects
placed at the head")
Reported-by: Omer Zalman <omerzalman42@gmail.com>
Closes: https://lore.kernel.org/all/CAGLNFZfd65P3C7wd=ShsG3BwVqx56-3FTXRARvFXVoXEJmj6Lg@mail.gmail.com/
Signed-off-by: Tasuku Arai mf20005@shibaura-it.ac.jp
---
Omer proposed restoring *.o support in the original report. This
patch instead corrects the help text, since support was removed
intentionally in the 2022 change.
