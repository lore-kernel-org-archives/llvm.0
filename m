Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446053;
	b=NjbH3gvDBumcKjkQaW1JHIIQ6BJ7TpC603d7j7uG6P4+azSwr6+SMqR7RCJQGl9yqbKn
	 LGUyLwvV6g1/sdsw9xOL03N4cQxBKG3yrIQGcRDwHCn1UhnTTjyOFyi9nxYTi/TPbsTIY
	 hJsrwPAoBVf+SWhHT6xIeOeUsQ1gWn6SC/CsVDss/jb4zY6rWbyPwn7F/nRNOO93/FYFQ
	 gSgkWIl6gvojJMEzhCMP/cfugPMKUqVQdRZVQOLoSh7jD2UfByJPBcid9agpxL314YxlF
	 kXz80vUU/EmxdP2tvmEysSezjowqlpTws+IoiNpfy9OrEFcQSAkUvZsVdtpg5p6OOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EyhBwJwAfIS03H2n28E2JMNyEiCCZumWMxBvDty0W4o=;
	b=xc3Q/tfYX4fAtfM/sJiiIY/lsAaoPfkp8HcF6ulafE3sXK+fi+zsrsSgBRgQoUtNw2eN
	 GS0N1LGatD+dTCXRfYAN5iQhIgZNYKeC4P6/JwixwFQh2tvhuunMO7HA7hLh/fK2iygFb
	 IP7n9q6SEXY0pIz+v1ZIVbRnA+vqaIvDywboHZd1eYoSYtJu4vHg9fr2N8b3zikwUnQ/Y
	 9r6uvEmPFuik/DHS6qWIPWXWIPd8rVbdz+O0BFfyeTElbYUskzRZRGDCbvw9PzjeU6uvG
	 gNUCqDmAkxAyIBxoLsKJZxGGzLaNFhdO/WPI+mU0Yq2RjwXjWdsLhDpBVh+f+6dxnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vIaUoTa3;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087F1606A31D
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 18:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vIaUoTa3
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so634279f8f.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 10:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446051; x=1798050851; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyhBwJwAfIS03H2n28E2JMNyEiCCZumWMxBvDty0W4o=;
        b=vIaUoTa3L2d6yGI+2AUOjw0abIUwoJ35Mbmg7YMUf2yzpGYpExzl+I7WAW4htqDpIS
         rrlFF/Qgxoe3K0h/vSPaPlBE0+9s+ML1Ug1DhhQ2LvmgkT90whqa39b3hbO3REbiJSza
         bcbU+GsUYF8BykVsiXgHcqk3cucxQJLB/2NvtWrsZZFNxHRDfRhPby5atMiqHIdGhedG
         wHl6tuEYRFfbp71bcXHD0d8mkscdhezAB3u4rc5mbXYeBnDswm1+pBcFXjAihwVV7cRw
         02CH1300R/YsLLyZFICbhqxI6UhFRJW//Ubaa7F4I43jb4Ne6y9Qd00TIgkIWlO6i2MW
         X5iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446051; x=1798050851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyhBwJwAfIS03H2n28E2JMNyEiCCZumWMxBvDty0W4o=;
        b=y+jLuSwt3iIzbkFVVKYKVsconqTI4ARhucSf711JWaJumGjRWrRa0TB+iq0YhI+xA1
         4QfiKiv9/ncWG0fW27xJcFY9qTwfdCf6llaDzEsMTkS9Zov3TduhIMMYZFT/9N8UX0KT
         IMN+DXnRqinMHDgx69RzoUvdoOCDjOZUwidXN4UXBZDsJR7O5Jr/G36tnGB4JuQU484p
         QBLjah69gGG+rMwcYIB0WvqSznFzW/nWYi8XdEwiQewRBQSLtLWlzQH8Kc3rpZChtgxB
         AjNuK4/GuYZ+gtOS2NPUr488vJ3YOplORfz0BvVLNFy5GwZxIua0ojR+KLqD0DDR3pZB
         gW1Q==
X-Forwarded-Encrypted: i=1; AL+hErFtr7u/T50zw7ZpXKl245PYcc+JNs5dU1P98p9sq08AqeY6nNVcYN7RSSiwbZOpebdm/Vmo@lists.linux.dev
X-Gm-Message-State: AB4q+uE3LdzUd337K2yheNFZTUqPBf+7oqzQxGIOnymBcDI80OdZSy/V
	4n/QxqabTJIN8tOvlOkdneQ33BsAFxMNdFwDtpjvkXLWbuFZjLOMuMJj
X-Gm-Gg: AZFdTZd+LoRUyJ9R2vHaBN9Znf9aB5pVVjNHR7nVuGIMWnFA2BEAvryFGzhUQ7WrZKG
	USOPXeBF5e7RrLVBXlv8ORSLOI4OrJVguRs6oNgs79EDwU1cqB/H6/PUgUZPddfltCXaywx4Jt/
	ZQuimAuy5xMiYtOrtBVZ0MbPhnjzUUpgEl1XbWOqcvkdQEXgIhaeKKMwXaM8LOYYxVm++Xel0HW
	a6ke8YOPgkolbuC7J8udLy79aIwmDs4tl8810TJWRb/yDZ0jQnILee+8I5ervJQkddyg4Ws2FQY
	jZRFbuLRMJVz4bXklk0EVI0RvLTzJ+6h1Dxxy0ldEr4EFGQQsE1SfJoMkbzBPG8Aqij0eWJ3Ewf
	XNpih3mTxd5IwOwKHXVABhqdDXm9V4VAIwHktdqYkewVfp55PKdu1iZ0BQRlfT9dPTheQJHYjWM
	KvXa6zIxco0jM9Z1JcvLiry88gKHm4I6eYrNGmhhzO+vnW+iJJD5waB4RDIu4KuEokzXOJ95N7W
	ddOovxk0SVBKHqaqPppV3GqBiVliWQfcgepwzMIcGaYsA8MqcUmKrJDjeR2ZPDM1k571lxNN0U2
	CXtImlukEYaFCBIPek96K/f2XwjHwCkEAAIj4ZLKqjb+jdS/3dhn5itdhTRaYvy7E7qR4krioDg
	J8VQXhobK04s=
X-Received: by 2002:a5d:5f81:0:b0:4e0:2b75:635c with SMTP id ffacd0b85a97d-4ea7f47ef01mr5993988f8f.16.1797446051392;
        Wed, 16 Dec 2026 10:34:11 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm7990027f8f.56.2026.12.16.10.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:34:11 -0800 (PST)
Date: Wed, 16 Dec 2026 18:34:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Uros Bizjak <ubizjak@gmail.com>, linux-kernel@vger.kernel.org, Ard
 Biesheuvel <ardb@kernel.org>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 llvm@lists.linux.dev, x86@kernel.org, Alexander Potapenko
 <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov
 <dvyukov@google.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments
 to stack
Message-ID: <20261216183410.4e29c3a4@pumpkin>
In-Reply-To: <CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
References: <20261216152913.51fb22c6@pumpkin>
	<CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
	<20261216164631.49f6b255@pumpkin>
	<CAKwvOdmLAOceGAu0SjxzWDfYYU7ps5XqPNQXCit4xPNO_5eR8w@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 09:57:07 -0800
Nick Desaulniers <ndesaulniers@google.com> wrote:

> On Wed, Dec 16, 2026 at 8:46=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed, 16 Dec 2026 17:07:15 +0100
> > Uros Bizjak <ubizjak@gmail.com> wrote:
> > =20
> > >
> > > I will submit a GCC PR for the issue. =20
> >
> > Thanks.
> > I looked at doing that but would need to create an account.
> > You'll make a better job of it :-) =20
>=20
> My hope is that one day, kernel developers just start using the issue
> trackers for the toolchain bugs they find (rather than cc'ing folks on
> threads and expecting them to deduce a sensible bug report).  Christ,
> if creating an account is a bridge too far...
>=20
> Is it a matter of "I can't be bothered to leave emacs" kind of thing?
> One wonders...

Automatic account creation for gcc bugs is currently disabled.

David
