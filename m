Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733342;
	b=Au8f1/AGirV4Jf3fYhr9/0ZjQhlh/n88E43nhh0HLzxBHdJGHyLaxUtVrKl8yz1MMKxV
	 5R6IA6se4aa50FEE9KYKu/UVRCZybxp3jQu2Dl0HMChUT1F0jUSWB+vGe3HYfzwOr0iyM
	 TiQZnfq3NH2Wk7ZnZEaBBe0x7j3f3oqjfGKlSqynH5XpVvkaudlNMW16D9jSC4GH9IOli
	 0rkSpHbe2VaXVBf3yv4gApuR2ENvnwShmEruWQzqsKP+N7nZsGv6/f/sIXfy7SO0o1oDr
	 J0BeEI5u/3Werlq11gy5rTrIaTnzt7KCQVE3UP8i0UZ0oY9bes2T4oFVVc3NdodxOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IQCDxqBQPECL0H3PXy0BkPMfyultUachSi3VG/23CWc=;
	b=fnjFgfp7io/WV8YAug1WejjBiTg4FfxTBOeMeBiPlM7kU8aSmfvKJ/XSVjqiaZ1FpOq8
	 i30e/HKgq9mqaPTxl0NcRkq+wuU7LBKMUseVM2ZSPtnT76mol6ebvFLNnVwg510KhKC2q
	 D/2FKtimSdRBe2alalGI8swrjiO85S1wBbGU8acvuvffVY6u5R8QVahAsZbTLvRIbAX9R
	 rl7UoIPZoq3/dU4vxTKwjNZ79HsDcUMQqZvg0oJW0Yjq2aqPoNPKpAgBLJOL5X1ma6RTC
	 KOB055qnsQvGXsmbUgTEvuVPQKLAmxKLqm1Q2lcoaJYn50FRQDb7slWYKGHmaMWIfBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=f+Jb5eS5;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D05D606A32F
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 02:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D05D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=f+Jb5eS5
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so4173029a12.2
        for <llvm@lists.linux.dev>; Sat, 19 Dec 2026 18:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797733339; x=1798338139; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQCDxqBQPECL0H3PXy0BkPMfyultUachSi3VG/23CWc=;
        b=f+Jb5eS5enmr16aplTvd6jV8zR7uf+ZjLw4vTvcYjjXv6johBNpWPRlANJhEeZ+2Ty
         67+NAeN2ES9wLU85DrZZda/J0xnAxCFqX/8VLwr87FWbFWKMPkW9RlRH/Li1/YBEFwf2
         Pz00RGH0ytIneMn5ktdHwtDRQlqg1CXAkC3nw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797733339; x=1798338139;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IQCDxqBQPECL0H3PXy0BkPMfyultUachSi3VG/23CWc=;
        b=IG6qAng7DxEQjbcQ3k37/Tnu3FIAZUCaPAlApilSwO4LjSjUE1ewo1b9xRuyOx2RB4
         GCd5NMo76bC7JEzV9qk9wufQUemfw61jCRvx761sYlcPUgYdJ1JO/GmMrLnpm/8EPMhM
         F+r+AKUrw/+Y2rDGl9dYk8REOXkSWEN05qAjIu+vzMG/lArpjsOhWGraUWxXriFqkROv
         QH4X6IbBddPiF+2uZH75RAwYgCoJzJGswmVOGVntM1mUyAhh/JVC+cKt1o2tqX8zPpQ4
         gt90w70vGLqOZfWjXUtTbdgPQIHpQMyDSDrCpZRK4OdG9TfmxZItFErTfVA0DaMTKs9W
         uFNg==
X-Gm-Message-State: AB4q+uF0R0t3LqC8MYj5RgucfqqUGX6b+PMVLh7KN+eQopuPWRbIMMZA
	fFLPEgjwaURCtD3X04vbmovsqnw1EXXN50iT9a34JszVAA3ghITBuqYnvLwuQ9HqAj0ohGZjc6a
	AtiabRUc=
X-Gm-Gg: AZFdTZcE6tfevlcrNvbG9cingeoW5xstVJFAuaxoGRj8pqn0EMUd3GfaHD5hCR+sOaZ
	7nEyT93Bnm+2Bw5aahSEIV40xdWj3aZfdwcXEUqRDxWzWDWdwlyF6HEux5mkkr+dWUYPT6UzjBf
	TnYBTD00an/8cdmveLCu1lEyi6e5nGLGOLqt9A2WV8ACtz9Dkc77AwTF7GKptRvGEytRBTYsrC6
	M8vt5Hy//tMod3aKD1J9+CzsWIZSX2MsAhhDmhhX7vr/5Hk20oRpQsX9XiQu9wQjMMgvvceuoZJ
	G5glJms7DB9ZvbhwBN+PP6RA6Gtz1RnDRO3UDX0yjCod/ttRn/4Z5dfCK1xx90m7+u6fDeqF/cj
	14RxUFZWnhmBqc1IC5aGKX+MBDv5vJHautY8aWNKeeUBAAfQmr0tMzALffsmw4QBdb3xm0d6XPP
	6yTefkvX10fGTLdg8FPBczWHXz8rDyw/n8RHpHhHLBVslWH1hcLV45FHJQljmpzakUgTyDXg5lZ
	Z9d40jkwDgAbvHhwT8RgayrbZM3/O/HA6/P+pzJKEVS9KA4Xclc2gyLzQp8s1BksI2ZRzou/Nj6
	S1ia061p8I+fWMxskHRdSNLBcq+ai9Umi92VaNjJ5JzTfra53qKDsTD49oYPOf4kZ1afps4uESi
	2wZYnSZc4FZdD+TkqMUwYVvVE
X-Received: by 2002:a05:6402:e10:b0:6bc:9f1e:9f29 with SMTP id 4fb4d7f45d1cf-6ce654364b2mr1223541a12.30.1797733339331;
        Sat, 19 Dec 2026 18:22:19 -0800 (PST)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com. [209.85.208.49])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm744967a12.11.2026.12.19.18.22.18
        for <llvm@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 18:22:18 -0800 (PST)
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so4173020a12.2
        for <llvm@lists.linux.dev>; Sat, 19 Dec 2026 18:22:18 -0800 (PST)
X-Received: by 2002:a05:6402:c542:b0:6ca:743e:f29b with SMTP id
 4fb4d7f45d1cf-6ce6581b328mr802641a12.36.1797733338645; Sat, 19 Dec 2026
 18:22:18 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 19 Dec 2026 18:22:02 -0800
X-Gmail-Original-Message-ID: <CAHk-=wib9y7zx3KQj40KY3WGzLq9hZM1++P0ck6rrwJ06EQwYg@mail.gmail.com>
X-Gm-Features: Aa3M54pKOqmpJFOm4l8kJ1M07AWYq4BkVnYCYl0fqEI-LgtnT-KPfcjYRkWmq9g
Message-ID: <CAHk-=wib9y7zx3KQj40KY3WGzLq9hZM1++P0ck6rrwJ06EQwYg@mail.gmail.com>
Subject: Clang inline asm problems
To: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: clang-built-linux <llvm@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

We've had some version of this issue before: clang seems to be fairly
bad at inline asms that have slightly more complex constraints, and we
have that odd "ASM_INPUT_RM" hack for it, where we tell clang to only
use a register, because when we say "use a register or memory", clang
goes into "I'm not able to handle this" mode, and always uses a memory
op and generates truly stupid code.

Today I hit what feels like a variation on that theme: on arm64, the
__ternary_nospec_eq() thing generates a "cmp/csel" instruction
sequence in order to force a data dependency and a non-speculative
result.

It's completely trivial and obvious.

Except Alexei had reported a week ago that my trivial and obvious
no-speculative work was undone by compilers that use registers for the
zero constant, where the *zero* is speculative.

IOW, the "zero constant" may actually be just a random register that
contained some random value that the compiler had earlier tested
against zero, so it "knew" it was zero.

And then it was used in that nonspeculative path, and the end result
wasn't actually a safe pointer after all, because the NULL pointer
wasn't really NULL: it was just a random value that had just been
*predicted* to be zero.

On x86 this is kind of inevitable, and I did commit a7074f67f842
("x86/nospec: avoid speculative zeroes in nospec helpers") for it.

But on arm64, this damn well shouldn't be an issue, because there's a
zero register. That we tell the compiler it can use. And that gcc has
no problem using.

But building the kernel with clang? Not so much.

And I'm *not* going to do that disgusting hack on arm64. It would make
gcc pointlessly generate worse code, and it's already not pretty on
x86, but doing it for just clang on arm64 would take it from a "kind
of cute hack" to "that's just incredibly stupid".

Is there any chance that llvm could just get its act together wrt
inline asm constraints? At least for this case? It's not like the "rZ"
register class should be a problem. Clang seems to deal with it just
fine in other places.

Because right now clang generates code that is pointlessly stupid -
and this time the pointless stupidity results in actually buggy code
that is insecure.

                   Linus
