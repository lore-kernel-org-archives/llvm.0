Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437248;
	b=hke+Y1ZPOIMqUj2qi/u0zAXz2TGUFBzsVuyRz4YwLSqaXdLT3n4K/46oaPC0zo2kb8qe
	 JyaLlq0iINwX/GAcQx9rPTSZk93PAZc8nnarjSQG4O0hOZChMuSpS0pyHDVVfiNblA5Gi
	 TyhUXqguHmuJ6224PFWxLNnH+9U5boh6aFOyT4BEWbdFDBv5BBuaWRRaYXrJrNrXPvbtU
	 1QVs+JUJtbZ4LikGE5NDR4XGtnc6XGlYHSwhakjnyz2zrpuRWMkQJb3O2cpTzDIqzIxGp
	 38oYlaN1yBqE4FXf6augEcg6WdUnecrrHwJS/8AmxtM4rR/EuDnPScMNvam1eQkycBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
	b=ObKy1s3b/o1eWViutIIpgx9i3cYhyBjeSOeFOxv5Z0Fjc8AU8rTqcgpI9dII5Kl5HZNr
	 ET+phtiohtQGVBA9STjdvy71miy2DyRsNsp7+18jPh9CtlBuv8oRzOYPZIydSII0KnTBK
	 YkLrJxbSRw+P9shbWH0IYrA+9Yvg3G8gACkjERoPxxhglpUmziDeXoNwsLQ7FS/Y8W/ec
	 YN4E4lX8u9uFxemss36CGbYhDsDfI6sRt8rqX1DdYLeCWqmLxjXe5KJVB6yCfgze9cJq+
	 z95srRC4Fk+E0sK5bcL/59V7GPvra9X524fi/xsq2k0wnnh6xV94JcoQJs5p2lB9EHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpoCCiMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A650060A2622
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 16:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A650060A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpoCCiMm
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9213922de73so27115046d6.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 08:07:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437246; cv=none;
        d=google.com; s=arc-20260327;
        b=Lp+kAhKzdqeEjife8BKrxedFL7xDIO3asmxO90TlOZdnW2y5j40kV06oEmeCksfYYb
         tU0lC46jhjVQs6PKquK24LkJ/WfBF/01L+cVIRfJC+VrpS4Wq9TNy4mbheYyewIk12WH
         GiVqNWn6Kqhy+q28LrSy8a8+lpbsvuhhFg/EithUjKBJD8Z5uPULjL7iH68irBHDHFAO
         pXy/bIWHTR4SPBBbxZ8my6e38eTXEzeKGz+fBUn8AnS3gJQgSUj6WHJ9ugaC0MQgmRkq
         IdB4XiDC8vkAXvWkGPTxQDmSAH5iv2vXg8LrsVF46jKrkrU5xn6/0V1uTLIi77vmNuKM
         PKGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
        fh=qZOjW5jphKZpg6VwOl07HUzyjfM4TMt547ekohdXr/s=;
        b=JgfH0Q5Lrwd8iN3pEen8tBnSaoTMwD05DAED7bWvaextoxrysayd3aOP5jBuM6dc7L
         IvJPlXG+rpw1abjp+KfLw8lVlmU4YaOI2a6pgy7arEvhSUbWEpgKoaiaXLyBkaFBNFSx
         wunvc/7tCL365TD2jVMEiFbAADZmSvA+bXhcEou1V7XVl9JS3pTE924z4/FO3ySppZ+q
         jhv/axKMcRd64bCzVvwOvCcAxk6yq3FaZPl3nC+YQS14fIeWCvrdMKRY7EPJnmhizSOK
         kDD5Ie+1t4KWw/dJPvfU8ZKFNPWFmrZrV1IQchCdBwyMJr2OXTVne3gFTlRAChJ35Jlu
         uRDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437246; x=1798042046; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
        b=BpoCCiMmU57NL6oeiJpbOnvZXArOfOS00ZgXPXnotyeQK6gM1nj/WygMeZ5q+mggvb
         HsaO6qQ4aI0sDxTIMp+T9NWKuoHo4ab6lSiUjdAAjbSYe5on2cqNMQjvE8GQGldwjKCB
         sxIjk55gOjY9aFInqK5KiZdnUM/KIou/HTl7b/AMgPtgc1d6+lxb1k8Gyiw6dRZzfrTH
         AtkvloM47NiMV04BKrqLj7H73U0X3VPiSRZoMsr/P73eJ/Q/CDrIajBTZ5q4ytQPe6y7
         PkkU2P46wnA5mYAMCnhGfYIsIHIsqjXlEldieO2ZTx662/pZ9Xx/F5/F1b+CePZyFXgY
         ZHBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437246; x=1798042046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7aVdCt1qGFzWA1Nzk3NmSMlwQ+9gw1fX6zwx0waR9Y=;
        b=dI4QwLEgZDflZHTd49dzJ0d/nI2WMaV2MQWkZIfNsApbvqADzG4ZRcHwQ53VAuWWcX
         C3aFRxQ5Yy59EdkqfKV9u2dnTpYNSE8syln7WLtfkwDYZ64KY2dQ7xFQ9W9H2kpyobyA
         maCZO/IWYNop2thxSPvkrRai+zKmKy7GbSUcWzWSP9fA9JCNzrLsTrEmk9nXcoo9DSa7
         GJXHZ1xvuVWo6wqnDnjHOdhkXg8KKa2yYIiq4qdRVzrGkR2xmGpu7FvattcIfxLCLkwd
         Brky3PZwDa74TxjSEVVItEL2ETOW4N93Ac8FbxgfT/N/XayP83DCxEHtafKiNbPvIILw
         VJMw==
X-Forwarded-Encrypted: i=1; AL+hErH8fbdyl1dXdGrrANMXgEiPCcT44ax7bhLljZojZJmkPtkdnRYo5q53RA6s8WSQa0t7dRj8@lists.linux.dev
X-Gm-Message-State: AB4q+uHMRj+AY4wnwFOpcva52GcQddUwrMO64Ep8fw+moWjDAaThY1xf
	WozJ4tR+ZyqlCTLMUVmjF0t0KrufKPi+aJE8T1OYBGd6NwMfTcXL0YaXBXSJhpboTQGHWTkNe7h
	b/esr3RmNJ1EJ4vtdLFrH2QqnIz0mVY8=
X-Gm-Gg: AZFdTZcxw1SAl2PT+vfWMMW2CYUXDhyTrmsSHvoxv7maVHZ6CcbnskTa2UBzYrgP0J6
	MRcQ3s/FBpJW3gaS0I+horYTPdZC/U7SjP/bXkupW7aQhbItnUCAafI7rbfFaIt8j1FoNvuZwlJ
	sf2R6RZ2hK6Y2YLu66B/nJmB/31PA8bsHhetSDxaadBqUXGO+gBHM7x4+Uu9cxFx6kyWXAdUAJJ
	EE97BXmYrflivgYorVm1KGJHpAdGvEZ5GE1/kLgi1BrZNKnd8EyItn+T4NNBVd5sJ/7AF1aLyi1
	DMBZU9a2egNo1Na9oKuBzU1aaTLGzBQHObXLrZ8r95ibzFeEVdMl+O5SNnh0DrETDGXub3q9cX+
	dLMIfF2kRCEg6df4RmOC4HsyKYj858oaTCNva0ET5hoEYnbjfLNWeaFFiulE+QM29r2B75f4aH9
	ofUMwhCiVP21j8XI72e2GczJZm97WRJp8MjJUkkkH1ZLkjVd42sLys9tYo0Ko6uJs6nqc/494s+
	xqW0j1CJFRdS+cA+PrL7KbXY75xA4h+Qd47
X-Received: by 2002:a05:6214:20ed:b0:923:c8f8:b7f4 with SMTP id
 6a1803df08f44-9243581e7camr58455066d6.17.1797437246383; Wed, 16 Dec 2026
 08:07:26 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216152913.51fb22c6@pumpkin>
In-Reply-To: <20261216152913.51fb22c6@pumpkin>
From: Uros Bizjak <ubizjak@gmail.com>
Date: Wed, 16 Dec 2026 17:07:15 +0100
X-Gm-Features: Aa3M54qjlujR-SxuF0spW8QFK5NsOPVWgVLursrKo5I1tdVxX5eJrp7vSSh9kD4
Message-ID: <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments to stack
To: David Laight <david.laight.linux@gmail.com>
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> The kernel contains many functions that access memory from inline asm.
> A trivial example:
> long f1(long *p)
> {
>         long v;
>         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
>         return v;
> }
> which generates the expected:
> f1:
>         mov (%rdi),%rax
>         ret
>
> However if you stop gcc using the register that contains the pointer
> rather than move the pointer to a different register it can spill
> the value to the stack.
> So:
> long f2(long *p)
> {
>         register long v asm("rdi");
>         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
>         return v;
> }
> generates the unwanted:
> f2:
>         movq    (%rdi), %rax
>         movq    %rax, -8(%rsp)
>         mov -8(%rsp),%rdi
>         movq    %rdi, %rax
>         ret

This is an LRA (register allocator) bug, and it is wrong-code rather
than a missed optimization: when an earlyclobber hard-register output
conflicts with the address of an "m" input, LRA reloads the memory's
value into a stack slot instead of reloading its address.

The workaround is to use a single-register constraint instead of a
register asm variable:

long v;
asm ("mov %[p],%[v]" : [v] "=3D&D" (v) : [p] "m" (*p));

I will submit a GCC PR for the issue.

Uros.
