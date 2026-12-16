Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434956;
	b=Hg2ytteV3mMX95wQgGLPG8tTXXmzJkSQbLhzB2tXW+msneUD8WdK+/sqZ9zRF5I8RUsv
	 mfyb9vdGGoVQq1mb+kNy546S2KDjj9IpmpbEayfGFVaEM797XNc1psna2jFug6N8Aqsbl
	 tt2KYcM7PSda8UYUJykTdcwHmDc5cVSdUMfUypicA9y7AwvW0ShiLeeLY5aLUD7OoRwTE
	 hATFnivL7GnK7g4N4evEFoq/vV9aNvE94jfrSgIYErtj3DjC4XlD484Cx6CgnlIQUtTZI
	 /EV3rK8p7ruVJF0fjEAzIWSOTngq6SOfU0A3UCxwrbnze1Cwj0SfutClQiQHRnZKJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u6ek2MDyo88VtOl0aOOwjoFYGNkhF2VcWKLj930rx2Y=;
	b=4WdgUH7DNVE+b+aeE38/NCV/SDDjvZIAbUODSTSj/y+zM3eXoCWY9tHYAEKQE094oxkh
	 B1mjZ7AGddN1zQ5bK24rcw4ULpkNTaG1qGAnHomMZ+PjjkTXlPPZVea+wdYVy+drkv9FU
	 axL1PIOG1+ho8UKibYnq/om2liFBKy8PxPfDG6PQpCY9yITdRkFRM/a3GkbqAWO8S8YUj
	 3eo21xnmYFjrFOrh2iX9a8QDYCMxfwowKKMAMxu305jIHnQsSRDQELuuLS8Fi2tsbPzbz
	 I6Cg9c75SZV/vZOZU99ouRchpq/zqWt3Kf2vnDUq8qzTB12WBCDyPRhSKASm1MfjWNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+2AlYCu;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63863606A320
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 15:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63863606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+2AlYCu
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso18833785e9.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 07:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434955; x=1798039755; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6ek2MDyo88VtOl0aOOwjoFYGNkhF2VcWKLj930rx2Y=;
        b=q+2AlYCucdjcbmzbCJnbJz5SpgYKpIhmNTFa1LSwELcwjNAe/KjBf1SmIG3ScwIjs1
         yddFXG5uYmkCyHqO15pcZTiODh6l5h/c7MUyGjt75YOpNpxRZsnfB2itnK/ameBAeVEE
         aOSlGu69qNHw2YdO5iPN7RV6okm+LcjUU5mWtnPXHQVnC4MBPqraPtASyKGZ+tTIHIb0
         4J8LVieNlDLiFR7n9/5H3G8Eh67dmkg/AS2O+UehBJVokLHUgBKkfS89SHgxRGCaRPpz
         A6/P0difl09B0pFEF/pzjOs2dJrJTKN5LdX8PO3gh8qHqSERnfYuwWxOJci1NchP/wob
         qDbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434955; x=1798039755;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u6ek2MDyo88VtOl0aOOwjoFYGNkhF2VcWKLj930rx2Y=;
        b=HG01Hc8vwBv2QGlvbZF1XIiufqMAapWvjrNy1jhTqB1HCGfAEomVEJ/wXAWrwNryKW
         tTXXvrIhMgaE6uTCslezr5JWd5ry+5PxkP7dL2IQpPJWFQ21MLDL/MdAf0sHtmmdECMD
         7RaX/lpT1YV8EN9ztGsDGU9FgY0/KUis1S8WA/NEFlBGA+E6dGybXyx3Ri2dWNCZED6W
         LacVDfFWtvl5meVjrJs1twnlvCfGkS49JwQzKIt1jrk/fzTulWKayzErzpjYSzNYN306
         ROZZotm6dn1KUyN1rG04xjMkzGxe1HoOJRc+4CuDIqLSAEH59YU3awghzuIN4vvXoB6S
         ecfg==
X-Forwarded-Encrypted: i=1; AL+hErF2ZnkBc4g6Q5CVkMGZG/RnlNt09uIPctqAuTw+Tx4YDRLX93EMQBhIWvDikOuLQsbXRdkX@lists.linux.dev
X-Gm-Message-State: AB4q+uHjXFrX0wq++VBjKOA2SR5iBuxaAYargK8t7mYyqmVLTgwubEZT
	IlSTW0Yfp/Dm/RiGwt+e4b3lAS8finzcSo89DJynDTmw2cDhXQYlBHxD
X-Gm-Gg: AZFdTZczoK6/+VKIyzT5TCX4SvUm/S46Em/jYizXL31QkHZNZGJGJeQ5ThlIsJFkhGk
	RoKyC+7KiQmHrRMJeKJL9TLt+61yWz5E5GQrG5sCLZ8ilNPQ2aasTH9paC84zL1lpOqG+7h2OK0
	ml8ewQ/D88m5w2o2H0v6RNVVxru5jUNXcmELfNyamqBxsx0jhmeSRH+W/ytNTjrKSHaQuye3xJA
	x46VNKIWR0Mg7uWMYcVcw9Ov//VJ4BUqCSYA0bNWD9N0srmy9cxfDThH6E/kSHE4QhRbnGYkiwi
	IFzQRo3NeEL6iVwFfnRiW2UEQIM44hkT0cwyMgt3VjMrHZ3n7fz1pvVSYPmeiyRb46epcSukVY2
	15a9tY3l/TK3pRUcDI0hgyZBf0Y8QiYif427RYy1YbvDVJzLFveQ8hQU6iYN57rSJFurKqindLn
	W2VsU25TWGYt+fxEqw07p2WSf9auoWwjnY7WhMvs8VdhfEu4RrJbqnU6Tp/3VJ8zcUfDldiXhdV
	s6gEBhJo3p6EO7T4CdFytSPCQkjDiK8UxUUaBgrJHzEoopkE94xoFqI5XUKkySlgLo/9tButvDO
	OpeRcbLH6CRTIRnIKPk2FUqnVWgaGFV9rE2CrgfgnZ4chqIsV/MdwF6jhKY+RfDncFhcBK5eMkV
	+mOAbkuES2vA=
X-Received: by 2002:a05:600c:8b08:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bd945ee330mr44913655e9.25.1797434954606;
        Wed, 16 Dec 2026 07:29:14 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm139770645e9.0.2026.12.16.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:29:14 -0800 (PST)
Date: Wed, 16 Dec 2026 15:29:13 +0000
From: David Laight <david.laight.linux@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar
 <mingo@redhat.com>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 llvm@lists.linux.dev, x86@kernel.org, Alexander Potapenko
 <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov
 <dvyukov@google.com>, Uros Bizjak <ubizjak@gmail.com>, Nick Desaulniers
 <ndesaulniers@google.com>
Subject: gcc sometimes spills the value of asm "m" constraint arguments to
 stack
Message-ID: <20261216152913.51fb22c6@pumpkin>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

The kernel contains many functions that access memory from inline asm.
A trivial example:
long f1(long *p)
{
	long v;
	asm ("mov %[p],%[v]" : [v] "=&r" (v) : [p] "m" (*p));
	return v;
}
which generates the expected:
f1:
        mov (%rdi),%rax
        ret

However if you stop gcc using the register that contains the pointer
rather than move the pointer to a different register it can spill
the value to the stack.
So:
long f2(long *p)
{
	register long v asm("rdi");
	asm ("mov %[p],%[v]" : [v] "=&r" (v) : [p] "m" (*p));
	return v;
}
generates the unwanted:
f2:
        movq    (%rdi), %rax
        movq    %rax, -8(%rsp)
        mov -8(%rsp),%rdi
        movq    %rdi, %rax
        ret

This is badly wrong if the intent was to add an exception fixup or to use
a special instruction for the access (eg a register pair for an atomic
access, or a special base register / address space).

I've only seen it happen for input parameters restricted by 'register ... asm()'
variables (ie the above is fine if %rdi is forced with "=&D").
But if the pattern can be generated I suspect there are other places where
it can happen.
In principle it could happen for output (or inout) parameters as well.

For an inline function who knows which registers can safely be used.
Especially if you need to explicitly pick an even/odd pair.

There are plenty of places where an address is passed in a register and a
'fake' "m" argument used to avoid a full "memory" clobber, and I think some
where an input "m" operand is used even though the location is written to.
The above code generation could break any of them.

Marking the pointer volatile doesn't help.
Cast the pointer to struct containing a variable size array and (IIRC)
you get an ICE.

If gcc guarantees not to do the transform for output parameters, all the
"m" inputs can be converted to "+m" (or "+&m") outputs.
Otherwise the addresses have to be passed in registers and a full "memory"
clobber user. But that loses any addressing modes that "m" can use.

David
