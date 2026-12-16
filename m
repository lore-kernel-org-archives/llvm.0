Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439594;
	b=V9cGyJNbXwpL7TX/0RnJ/vSxLqZ2tGKiIqr6A0F6S2dE874ZNp+oCWY4DRv8Ph4+8DsR
	 L2iTDRaBhzuJc1gNyuz8EcvV1MFf8sszUUwVUuf4doVk9BQSZ5q3pzITP/AI3g2NIp7Nx
	 +iCzP4GYQzQUJkQyg83CZDenjyRo2vW4a6ytRkMhfE7PM0OGefjQuY3G1Ifa5MuLrt1kI
	 1nSBek+GZbT9mNbkWt7uFSjCYSrIUbCck8cePorgLs9z2kUyalAztFCWTps5VxFF4JtTR
	 HhIaqfEoxINMweUWhTstnWTPi/7DTsZLehHEFw7/sqC2FtOgCnoO9cmppQQb+Nv1pSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=evUuj+qNnB2CYx11gEvp0FbEPK+H2RMIa0VwZ8RbVnw=;
	b=po7uiZIPdhPxcJggdRpi2mXHYdL2srW3+NHi+Hvg9QHsIai5UH6JuJ9QemJ04+gpEQAM
	 m9yy5GfWYog6z+o7u6pffqzMfqfmF8Sh60delzZxx19ykZfuSvPZ9Bpi9U5aygC5JxMME
	 fNvBoQhdPwFZWtWAo11HP9/ZxALjDR7mvONA6sRwP9NNZ7KVBTtSJX2Ziz/a971JnjGge
	 G/MMn3GN7YfeU5R0UyhikJA7I1rbsBQz9pPbTx5zqHU4gXgixDB4z7q+L7h9JFPB/YlIN
	 bbpdPC8L/VKdNHbznJ2rZMX0Sqc37KtFSSub3I1Eqht7ik0+nNN+RORsEvLvO5bUuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dar69Aje;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5724B606A31D
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 16:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5724B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dar69Aje
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16487035e9.2
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 08:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439593; x=1798044393; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=evUuj+qNnB2CYx11gEvp0FbEPK+H2RMIa0VwZ8RbVnw=;
        b=dar69AjeTcuovgx5rMCJr9O6qmFTRN/uoZuK6KC8tfDsTZODDGKz/UR9NpOIg3G2Z9
         itz8zUBdiV2/c6Zr2NS/jcwSAzxWTIxgupM6mi3yUhtVRb9Isfpfuq4PVPrPZfwwpZCb
         pKkc3FIhAtScdTKxpvTjVa3RYCXECWf1WXZz+6pb8dUT0PM99GgOqfpp4518aXvQz2H0
         GAy9UtmjkGpm6zgEM1prGKiC6Pnb/K2ko7smgjpK5fkK6Sb0/YERwwaTZwOxjswgPZRr
         MLbWcu6MKEfiUBH85m6vJ8/4kUyIHr9jzoYPNH6x/kUPi+kVomCtSMXuObo1nYxOI41c
         N7gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439593; x=1798044393;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evUuj+qNnB2CYx11gEvp0FbEPK+H2RMIa0VwZ8RbVnw=;
        b=obIimuCmR83iSCiTfU3giRtJ6QVdVdrvcOSCy4s1aTUqFrtIShhcEnW1PSFI2g9Y+4
         c9sUfKwHUZQ8mux3iE19NRRIXs6SAF7ban+Mpzs5Pc/b5UmZVYStaU3vw8HeZtSCVYix
         iH8ezqpnnc+UYX5PUaBCSYh4vluCT2fCrfPCB9su8nHkDd+7nbu3OE2NV/xZ/DilRe4t
         5lGny269IWPL/u04SDQo2UxnEo+NtUa8WxzVzMR8rE+KacIoBlemCjJf0bYowj1C03bV
         vGKr6QGVxZYOEByr1XfcuqLWNj5bEk9V5R/NLnYTWWqwPOdByzsx/m7v+siNyhdyRjnm
         /fUg==
X-Forwarded-Encrypted: i=1; AL+hErHe77O6TaGjI9KJY4xWyX4VEjaKJg8KsKe2ntE+wK9GTyCMQ1k9GJsQaL6RB+OrJ4M2SLpY@lists.linux.dev
X-Gm-Message-State: AB4q+uGb7O2qTdfaLIl/oIYkKElRJyECKpUiT63IuLVvQhMoCcXYn4Oq
	6NSFmT68S4cVeGdC4DsgS7AHROwXQbynlRscdXK4tAuafYwlE48c6MWf
X-Gm-Gg: AZFdTZcL4u67WLMzLneNTRsovlWi3wQFq5nS5pKwEZCmicLY5MvVIEwuvU6CRFsPree
	g4Xw27RzpkaPgoxGYci9tR6PThVyZvVbYfS5j3a6OaGEjQWGc9lg/Qid8xz0ja62FaeTmNDNBc9
	NfQ/JuJrzWSN3cuG1yP98BR6N9yAj0X8ZtOzGQ0xuwzwILuKqzE+paAP006J3sWq2pHA82alg4y
	WG1B+HT2ZpBF1RbxX7OG5ulYyBZn9H1wzKtmuOc0vuTNcHnac3lrmj6/SHI4XLdRQosheXD/z9S
	SeWGG37e4lFD7O3aV74APhTW1G/+Vw82eNlI8S3W6UthBRLYMH6/iiWW7AxbRZ+aVEcQ8V9Ds96
	GXQEYFA0tBPT9YDrdD1D0M0R/BnpzrHygrTbfltajpvxIu59iS+VgQyfQZb1HM3pXiay+iwzPjR
	ob/qa3wfq48De0CqOH+LlTtZmdpUvjL7jf7czxpFXZYgBX07dXommgjMKhnkN7Z9ypF7GJ+8G72
	cwu4edeKChp9bM0WlndH4LN3Ch0c5DMrxQhkWs/qrDfVYNlZ14ukUIT413vT/87hj1sUzcmAd8R
	x0p6URypo5Az3a9rhBo9WaxceSH0EswDKvRBO72DwE0dyD6v40bxzuoFo8YF5eH32GnwoZPZX6M
	1rBYkHBLkLMo=
X-Received: by 2002:a05:600c:4f50:b0:4bc:549a:d5c with SMTP id 5b1f17b1804b1-4bd936c6cacmr64233715e9.12.1797439592661;
        Wed, 16 Dec 2026 08:46:32 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm899985f8f.34.2026.12.16.08.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:46:32 -0800 (PST)
Date: Wed, 16 Dec 2026 16:46:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Uros Bizjak <ubizjak@gmail.com>
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Peter Zijlstra
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Nathan Chancellor
 <nathan@kernel.org>, Bill Wendling <morbo@google.com>, Justin Stitt
 <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, Alexander
 Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry
 Vyukov <dvyukov@google.com>, Nick Desaulniers <ndesaulniers@google.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments
 to stack
Message-ID: <20261216164631.49f6b255@pumpkin>
In-Reply-To: <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
References: <20261216152913.51fb22c6@pumpkin>
	<CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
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

On Wed, 16 Dec 2026 17:07:15 +0100
Uros Bizjak <ubizjak@gmail.com> wrote:

> On Wed, Dec 16, 2026 at 4:29=E2=80=AFPM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > The kernel contains many functions that access memory from inline asm.
> > A trivial example:
> > long f1(long *p)
> > {
> >         long v;
> >         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
> >         return v;
> > }
> > which generates the expected:
> > f1:
> >         mov (%rdi),%rax
> >         ret
> >
> > However if you stop gcc using the register that contains the pointer
> > rather than move the pointer to a different register it can spill
> > the value to the stack.
> > So:
> > long f2(long *p)
> > {
> >         register long v asm("rdi");
> >         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
> >         return v;
> > }
> > generates the unwanted:
> > f2:
> >         movq    (%rdi), %rax
> >         movq    %rax, -8(%rsp)
> >         mov -8(%rsp),%rdi
> >         movq    %rdi, %rax
> >         ret =20
>=20
> This is an LRA (register allocator) bug, and it is wrong-code rather
> than a missed optimization: when an earlyclobber hard-register output
> conflicts with the address of an "m" input, LRA reloads the memory's
> value into a stack slot instead of reloading its address.

Does that mean it can only affect input parameters?
And requires the 'register...asm' variable.
I failed to find any register...asm near "m" constraints
(but that doesn't actually mean there aren't any).

> The workaround is to use a single-register constraint instead of a
> register asm variable:
>=20
> long v;
> asm ("mov %[p],%[v]" : [v] "=3D&D" (v) : [p] "m" (*p));

That doesn't work for s390 when you need (say) r8 and r9 for a
128bit read.

>=20
> I will submit a GCC PR for the issue.

Thanks.
I looked at doing that but would need to create an account.
You'll make a better job of it :-)

David

>=20
> Uros.

