Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786997;
	b=nZa/atMd/D4z7uhw9PCg4bY3QwGlfg1H+J2FeR8/jLlBp7XeeNDBY21kUHBZwE+11l8y
	 ooAXOL0LI+cz1cOay95I1v+7xR5ltyWkKBLx4gYbeQAlRgS07mPUXM773EKChcOXCOtiz
	 vxKBEpQ9tZZWVq7975sDiQc8Duwgvmfs0MuFZAqGUQ6ZBf+S3NpVZpbCyp1VHt2HNL3IE
	 2pwyVNJTTXXaPdpKCTVmmvyeOMIqGdsqhZDO12WABJQzQObOwI0fLKMM6dItBI1dlnYUd
	 kzdT35jYdAtDbAgy6ZGuVokr4aFUm06duVwOFzbAk7J4uX19oQKHbqcZX+mKIvgAvoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=E2v7M1NhIOqLW6QDYl3C3AqHe+kQ8I7p4D0HNP/Q0R8=;
	b=QnU0KKWHL90mTpowhTM+PzQMvNoyfNZauYK+AgvttNuwf87WRyeG3UghaGrL4PUR7hVu
	 8dmW+9lnhvIyvawgxVOp9aXID/USOJbmVjc1GVL0k547oNeXI1YyuVE94zXCeXl3MRrT1
	 szTalvbW00ag3bVq++GL0VwWTEn7zKWNuGXjw9Y6/8nZiyijAJPvujXalaxLmSUTlJLke
	 vkzzKoM3P51H7f2UujruY4twpgv2dYf8KUSu7+utpU3NT7sZkcOjXffuCy9K1zptlHYWU
	 FKbd6RpJjaTmrxMcvk0UnDwgx16l9pQyo11QUE6prUXwHVlw3vFQAhJdJbEv4GytuAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=eFaJ8Bq2;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DF2606A31A
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 17:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=eFaJ8Bq2
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso4458016a12.1
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 09:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797786994; x=1798391794; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E2v7M1NhIOqLW6QDYl3C3AqHe+kQ8I7p4D0HNP/Q0R8=;
        b=eFaJ8Bq2B22/gz+d/A46P1qtzAJRkMMrRS1mbhhkWB6WRIQb4DzttF1ti5XIquyD+M
         YhN8fcU/oIOOud+W1CVMRXRy1gEBZ72CXduQ9kiQ5xD/pQ2yLqvuMBhMicT8DI8PRovi
         J9LOiqGwlnRS4FWDqRhSf4IGfbU4ziCaysNxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786994; x=1798391794;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E2v7M1NhIOqLW6QDYl3C3AqHe+kQ8I7p4D0HNP/Q0R8=;
        b=ftZ6L/xfz97HyMWBBToM7FdSQgnyboRt1CPb+Mo5PQBMu0bP/vlccLyikK7p9+yYbE
         79/U6RPvqQgnJBq5q/SOCDbL9o4jpoWrpz/q6Jq9eqcuy0TLYjpcRAbq6YyB0t27Yk+i
         w44p1StRPbXuAOW1oFz0nmR7NMsqunOAUC6Zjzjal6LRjFBskd02LXTf/fDojuyUN6+N
         LwBtoaBPXGrG5A6sZImq47NNPuMALu+plA3i72F6ScsBz1VpYhrGQxFctPkJV5BYxEc0
         UtugyLoLCyz4cRrsrAZCsD+GtGz9fDY9VvA6i2l5Hd/CD9KdTZuIEFLNFI3dL/gU9tQg
         ePXQ==
X-Forwarded-Encrypted: i=1; AL+hErE25rMs/eaY/LtuVpn4/pXiPVvlN+0NsExMORD0FjGyJHP6XyeCT72pu427E9BsOvob00N6@lists.linux.dev
X-Gm-Message-State: AB4q+uF3VwSRue6tjQNMxS84X6JnJq8vqCLHnvWPkq1S2le3OBhjHLiA
	aM9Gjs8m9cmxLV1DtQq10s/p4y8PISHNV30+P/CPH0c7oebgvHYmB3FmMmqSWEbTqlUDHSFKSRo
	xWp8bogM=
X-Gm-Gg: AZFdTZcEN3LvBZ4DwfLfNaRpgcK/L15LZNpb8htbdNcAl0nkTU2fgvC5mil7ZJRmzv9
	tJG9QR+BVZiJbJ2Jp8HXImp92Dd4uh5eedBaQR/KATURy29+aDMTIFPPj/ohs7RgrEEZWwgqMQS
	T4m5SGCKsEQgqaBL+mFnZ7cmShk7dJP/5kd2a97ssP9r2CiWAB+WZdi7ZdYXR72MNsywJBO1hNj
	KJVtgij+Ikqfb3F3z9+th8SKy1AGOMIiFjvJnUxnnjjzPtOMDXDqsGGIi8VRVh/OTTensthxYSo
	omd5u9gufqgE5MfC1LgXk4kj5MLot6FsScL+9dDgFEIHGCkpQ88/HvfiYz/piAvXHCEZoqifG/0
	m78ndXLheXpquj0M/mPUTHBlCXCz4w3YJeaH+23LSCpeIbmZQNWYxpNBTHRJQhVa8/fnP49QjGf
	OHVx7h8eCjiaD1RgrqOPF1tUXAl0NTTdcS+TR6B8XsBFjOQUbfWpVuBKzp/8xrJ3EB0a+wuQ+qH
	CqQ6ukWnGw6OADJiu64UXOGFFfoO0w+1abos7WaMgF8RjscppKjKhhtI248Qjo4w/xhuRmCO4oY
	ygGKS0ldozC+jYQFdNnbAyZRkURBtPc1N/TT26ziCi02Bvb/Lg9H1g+Bi5SJOJFr/zzbPO50/5T
	MhTG96Aw3979HqmLr/qIlDIkPBISERCC/0XviyCZBBXv6cA==
X-Received: by 2002:a05:6402:1954:b0:6d0:a9ad:5d09 with SMTP id 4fb4d7f45d1cf-6d0a9ad5e72mr464565a12.39.1797786994218;
        Sun, 20 Dec 2026 09:16:34 -0800 (PST)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com. [209.85.218.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443570sm1296327a12.17.2026.12.20.09.16.32
        for <llvm@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 09:16:33 -0800 (PST)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ca0025c1so617148066b.0
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 09:16:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFwhyhw+lVKsr6aLnkVLTSvN/elQ1anIVsmeVV5eCn0V9lWWOIX4WDKsIx48TELXHsx7XuZ@lists.linux.dev
X-Received: by 2002:a17:907:3e10:b0:c46:2987:2169 with SMTP id
 a640c23a62f3a-c599c67ade5mr264970866b.24.1797786992696; Sun, 20 Dec 2026
 09:16:32 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAHk-=wib9y7zx3KQj40KY3WGzLq9hZM1++P0ck6rrwJ06EQwYg@mail.gmail.com>
 <20261220034318.GA593@ax162>
In-Reply-To: <20261220034318.GA593@ax162>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 20 Dec 2026 09:16:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whNTxEMHj_XkAE+ec+U5ZkHnfKb8ZqQAfwBcUEVKBjcyQ@mail.gmail.com>
X-Gm-Features: Aa3M54rHD3BSMO955Y8Mfear-LtTZXpy8JmFHqAR8dW9I_5TW8XBgxBUzFshiaU
Message-ID: <CAHk-=whNTxEMHj_XkAE+ec+U5ZkHnfKb8ZqQAfwBcUEVKBjcyQ@mail.gmail.com>
Subject: Re: Clang inline asm problems
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, clang-built-linux <llvm@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 19:43, Nathan Chancellor <nathan@kernel.org> wrote:
>
> Someone did put up a pull request quickly after that report but forgot
> to follow up on review feedback:
>
>   https://github.com/llvm/llvm-project/pull/166022

Ahh, looks good to me (well, conceptually - I obviously don't know the
llvm internals so can't really judge).

It would be really nice if somebody looked at the "rm" case too.

It's mostly ok to just always use 'r', so that ASM_INPUT_RM we use
generally isn't horrid. But when I was grepping for it I noticed that
we still have a number of "rm" inputs: they just never came up in some
of the code sequences *I* looked at.

For example, we still have it in networking code, with our
asm-optimized "add32_with_carry()" that is used in csum_ipv6_magic()
using it. I suspect that case is entirely about "old compilers
couldn't figure this pattern out, and it's used for every single
network packet so it used to matter" and we could probably remove it
all these days, but ...

So clang takes that code that (at one time was critical, probably not
so much any more), and turns what *should* be two trivial register
instructions into

        movl    %ecx, 4(%rsp)
        addl    4(%rsp), %r14d
        adcl    $0, %r14d

which is a bit silly.

Making that use ASM_INPUT_RM obviously fixes it, and generates the expected

        addl    %ecx, %r14d
        adcl    $0, %r14d

but while I was looking at that I noticed that the checksum code also
used "g", which clang _also_ messes up (it's basically the same as
"irm")

And our timekeeping that wants to use 64x64->128 multiplies and
divides (again, compilers have traditionally *completely* screwed that
up, and turned them into very expensive 128x128/128 operations) has
the same thing:

        movq    %r8, 8(%rsp)
        movq    %rcx, %rax
        mulq    8(%rsp)
        movq    %r10, (%rsp)
        divq    (%rsp)

and in that case we have one case that uses "erm" becasue it wants to
also allow 32-bit signed constants...

And we don't even have a ASM_INPUT_ERM for that case.

Without the 'm', clang generates the expected sane code:

        movq    %rcx, %rax
        mulq    %r8
        divq    %r10

and no, those excursions through the stack arent' really noticeable
compared to a costly divide, but still....

Even just turning "rm" into "r" inside clang would be better than
turning it into "m". It's what we now have to do - badly - in the
kernel by hand.

                     Linus
