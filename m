Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835625;
	b=EU5no2t99gxAiNzuhgw3iaqQ1DjpCa9OHDCljGUO2F87LvP0Y6J5UYDHwO2+2TGsUWMs
	 Fg2C4FEuH/SrgM9ACvrS9fLDkQL7rb6zQhSrHAM67+02LKP0KNiVsRDJ6g7G6PvSDwPP4
	 0KajgRSmNxotjiJAEmM3ko5bFuX7X6TjEnkdXkycCy4nohXGDIE4whfAvvlPH/ryQIWhu
	 SdBetxTjKx346g7O9QLLfnW5NcrLGDN6nVmnq2pwNd2ZOKmJvfpi4fNZJRGEEJFnh0g37
	 FFOCKV/hV596qrhEnJAmb9l7o67F53C6Pm9Ou9QUx8NDUs+/jAb4VgmfQgo+ZgJCLCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
	b=XjcjxIfQzBPETiU+D5gChCxHBqg4O3st3gqFvoFjiFNX731hwsFDUyB6uo+FPoq44h7p
	 E+yyQxrKnUtnfQ3QNB+EmkmysRDvucZyb/fEHc8hqyhQSc1Y0HPPU8xfdoNYXGvk4xYxi
	 3pBxEzWGnSExQc0/vjQ+MWvef6KWnWU6h28Iu8AT6XR3+zky1srcSsS7u21VsXEf9QUzP
	 SeOhmJfABk/GiGBrO0aHuP7AjWWPz+mCCWeMw8zCq/P4yHviYJqcMzQgbfKL4CIEfIRwI
	 ZvAHm14C/Xz0AphX46TkYuGjwXC9cNpgEh7tPA/4+6xY2H52KszBGvf9F2Eb6wCIh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BeCBDkVF;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BB6606A336
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 17:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BB6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BeCBDkVF
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55435ba668so177893966b.0
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 09:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796835624; x=1797440424; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
        b=BeCBDkVFOcRufxkZrSc4TPzOk+LPkd45Eb8B49oS/K8ZSQoOrKXCilbpChP4dSffQ8
         KYfwYalfzsAMrB+sNFFJtBuTmndUCKiuAZhlJ7lPPBRfEgT4BpuuhnEt6fdKJoo2SASf
         lA+unBk8+x+yTZGxK0VDn86TOLFDfecBVCtWY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835624; x=1797440424;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
        b=tpUcZ+EuYLA6qwDnSnYB9uMKffBL2ONeljyS9wSo6sEgAZ/AuAnUEc5SL7TQPU0+46
         d6obE3T4eAqZUo5sdGsrMBvhzsjdPq5DlwBfFSEijumyNvSc73OllNUv4nJyxdSh4zBr
         PumnHjLZeZuZ6P3OFUkP1jgNDg87jDFGk2NZV+6qhN2kxQW0JcxmMkXL2F4b7n5PzCf5
         EAvVzoAGpDFJRnUsnp9Qv63DAhTFlIViSSa/bYi29acWOw2c3HUFo/Jdfv7I/gK5DEkb
         Piw9a2DE7mEc2xvdpzupRsIx5fwglYB3PeCozuZW+X2ijaWEetzF0D9j1ILnJRuPUdSI
         8I3A==
X-Forwarded-Encrypted: i=1; AL+hErENa6xGbypUOUVgIwb0xUlF42IZ1DKGKjqGoF/UUZxbqZ+jjyYa0Rp+Y2ypShMdd+V4xvZ3@lists.linux.dev
X-Gm-Message-State: APuU4Z8AQpxZ+H9xcCTQjukXAmkNaaLixa+JG0aFC5k8Po0acC6zZrfX
	Zk/fTFWieAQa1gfbaPwzgBXfmSPW2gTvYU7MGNHQ/rhPH3XF1AYSz5IimcLDY6Fk8MdCYJWz859
	3xqkljCE=
X-Gm-Gg: AZFdTZctEQnd9heU4YrYZV3wBs4S6gOsROye3F0ORIfiXLMCZlbA+az6uKhvrTtOuP5
	CuGKXGk2pfxIdYEjdrzdFkKyMb0g2B4dwkbs0whmDjv8o7BlsnF9Z65VlA859Ey8kKSSc9Ql4Xn
	mwoT/XU+18Y9MzXCEKITPuWA2SO5lCTk6ZA1IX2dQjYL5UxdinCOTyCO8MhbgAhG90KD/AqMEXf
	eUuIfwUEHzSVurA5LQX5mSZgtqIdB9a32JnGKxnIQv7/fQhMih3o4QasCown3wcj750lr20vNc4
	zqp7uI+NoBfxKbdy7ZhJ1/9F75ByS9HncQjlEajf+ZTGmxuGPNai9WCgmX2Xs3Ap8rILy/AIYl6
	wl+WAStI8hrQWfJsGndu5Xi8OBCItMZJvm4GAQBi4GMSouxSJ8NFJPTFA/iM8R3aFHIDk/goL14
	5WsVr6gi+NfVEWVG8lElDKxlC0Zmv2WwtWrrCr7HR3Eb0T1OQ4W3mdsuBmT9DUNYweTtqWtk5JY
	Z4FM29Ntdjtc8hNgh7D+nT6P+ZZNHS9oGjXsClXWdkUXsOLb4CRE/RfUzksQJ1tfjmsz5zQP3Rg
	OJrAlqa1qaPWVa3Gg8b1rLqq0I1ldaLgb+CV15KR1d0R+O+1dtXmUiSgx1kGEjExh0yvbU8vx2F
	Xhg==
X-Received: by 2002:a17:906:5187:20b0:c51:f492:3396 with SMTP id a640c23a62f3a-c559647ce4fmr213168066b.19.1796835622167;
        Wed, 09 Dec 2026 09:00:22 -0800 (PST)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com. [209.85.218.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9984fsm90522066b.83.2026.12.09.09.00.21
        for <llvm@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:00:21 -0800 (PST)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so177752066b.1
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 09:00:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHIjx4mrHQz1OzyjjLo9df0PopE+qSOAoUBsY90v6m1Y6AGNx+DazsHe+VKY3oFDqqkW57l@lists.linux.dev
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr264859566b.43.1796835620974; Wed, 09 Dec 2026
 09:00:20 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
In-Reply-To: <20261209092740.1055831-1-fuad.tabba@linux.dev>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 09:00:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
X-Gm-Features: Aa3M54rIHWaaVfqSu4C1Ts1uoHOT70aH7ooEd1zQXHAwJD_5-ELoge1EBx7v2BU
Message-ID: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 01:27, Fuad Tabba <fuad.tabba@linux.dev> wrote:
>
> Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> that take operands with the "rZ" constraint. The compat vDSO includes
> that header and is built as AArch32 code, for which clang rejects the
> constraint:

Oh, interesting. I just copied the array_index_mask_nospec() case, but
obviously with the zero register case.

It built fine for me, but I guess I don't do the compat-vdso. Neither
of my builds do (I have both a 'allmodconfig' build and my actual
config that I boot).

However, I do dislike your patch - because if we need to add guards
for arm32 code generation, I think those guards should be around *all*
the arm64-specific stuff.

Yeah, the compiler obviously didn't look insitr the strings, but that
preexisting array_index_mask_nospec() doesn't work on arm32 either -
that

   sbc     %0, xzr, xzr

is afaik very arm64-specific too. It's just that the compiler didn't
look inside *that* string the way it looked into the constraint
string.

So I get the feeling that pretty much *everything* in that header
should be protected by that

  #ifdef __aarch64__

Or maybe this should all be written as macros? I do note that almost
everything else in that file is macros, but the new __ternary_nospec
stuff copied the array_index_mask_nospec() case which isn't...

IOW, I'd like this to be a bit more consistent and logical - because
the bug happened simply due to copying existing practice.

          Linus
