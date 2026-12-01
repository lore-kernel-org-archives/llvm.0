Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162715;
	b=keJUVi+0+NC6D8EgKX+GGbhhs5kYRw4Gf3bfVRIGVEKG1UFX59mLo+/vaniB3NuhKEvp
	 ZoDF/iUfsEgKuvP/BD1SIgipXV2eyXxIXdglJitwwGcqopW7kC1FJmrp+YaCmOJDC3vYt
	 fhmOaGg2NMMOwXS1U1UpulP0vUeDx2XXvDqcOp6bIv9U3PBsdEKRXoh7A/fjQcYNXI5hu
	 Rs2jIruBByDilMwdmSP5gUkLKQ8u1MMSpVXjRXTKIi1MHf7kP1zcK/qzi/erpc2pKIK7q
	 nzNdFHcPlbNVhDmL7AWJ2G583Mzw9R0TaVEkXCItNj9fi8riwoc6ngrpbqJHgGEY2jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
	b=QS7svRuYUgkMaUeQ7FwZ75qgS64UJ/IVf60S3shJGdp9JMGZ2YpzA9cDslBO0qrXhuwa
	 R3Xof4PuMvZCpvqbpoYlfGLunmtjbDAEMDu4lPHZ2ZZYqEWY25BHHxDqVi1nriThxEaeY
	 SCW/BaWbyg4BgsgQvCPlbGWFnGyVFiPZiaFp9+Vtc2dpXENY38BgrjD8iFYZIULF1wv1n
	 U/MNecfBfKwdZoKn/n9CVJG26SdfrSiKDgeJO74/+DFyxdkeEQuZ/gt6T7O+fcPc/VAgB
	 KfljQnay13DH6WgubIeHeVOe8vqFjSAX6y7B+1gc4jbYnMJ8Vbq8W89Rg/A9y/DYA6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Utqo+9D9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409A3606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 22:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Utqo+9D9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so7558264f8f.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 14:05:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162714; cv=none;
        d=google.com; s=arc-20260327;
        b=qCSx5HmKIAt4jxw5IwqDk95cYKy7yNpqrKb8ixTg3kETKFmnImQocLm8RjkpKDQKm/
         pcX9NTwStn336uOKh4rZmjF3AlyNAAAAKB5glLkycowA5wg8sZBMLDGOXdzGgkM8cVW9
         9DKKipXOtspsxXXMzinSrP08E20NEH4a3Q4tFFTeoSjKkwGOnfJABXdahM6pZ2xA++WT
         VGo5fFlw9KDFWv5fdYEhgRnwal12f8kTfeMzeSnDEEXdJQZ8HCsDx6CEn0DgzIQvIh1s
         0C2azIxd/6nkwINtY9IeiuYZXnWrYFOa6tAqGJXR0VmHWWCKBsmU5yPExW01ZI9CXSOd
         Jvjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
        fh=GK44hfxZUk9EQN/rbyMFscyWQ08xum0UZCa0EKiGyXE=;
        b=P0Z4zLG4tf7MHdEjcl9CGlTn5LbuHdkgfkEkoQPPlFwsIgS1kl5+OH3mWFllhF37Sy
         RHWTaD2zKmTyRFIrcb8lVaZqMvDb+IBsLsaK2a6ZIaDgbu09VzdU7ffYuJf/Q8upzlta
         wb7kd6lzaNdet9dkE2J+KA+Oyq301EO2myQsv/52xkfCrKVihL85jSO5xUWcp4gcNp2f
         Mqv9Kc8w2K2h4kwEIEI95M1qDualFT9+v3fqz4QOwUsS0T0ruothFkDe0Fe6+6nnXWMo
         ZoH1KKALWvoAj4Ve/BVFNHlsC2z0VPpoAgG7pPYt8yJFTobSlCiRLFC1T+BuHAs0Hvk1
         jDfQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796162714; x=1796767514; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
        b=Utqo+9D9jpa6Un3by854ZLBwePrv7D/BfquNL2/6o5vONbtVV7Vtg3wg2QzqEPQR79
         +IGXR/l26xq8favNRbfYU/Ok4wqEs0Max9+c1VStdnntRz7gntXlvacakLZobzuAY2YG
         EqrLv597TPK2NveECNJkWBeJ/dl/tHQvfficrfHEK3zQe/uHuDLYnpxtZ5RF37sUajBk
         uUcb2tKm9r/Sf3GgkezHxlPIgS6Op4ffVrS6WerH4kvxZz11SeoF03JO0IYeQjYseAEp
         pEnWeGq3WK45ssmvgVqO7L5WpKjA787eklMEUPXWKSBb4vdz5HE1ralp+b3Fq4Dl/J0v
         OeXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162714; x=1796767514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6QnrqtAQ3eYjA2AUyhdpf6gSoRTuECQ75lLkX8af7o=;
        b=c83HLB7oWGjkSoMReU2CdWQmKhDAvERnBq82w6H5xnwx7b7Xv6ORJLX+PsaUkW1Ra3
         FR7iVQAP1YihTWKr4v2xY3rzNwbcu3Ao4tOnuGV9mCtsrQ/X/HhJX9w5kKRUomR6b5Hr
         KTKcbwH7+jUnFTg0QvncGy2w+V7KvTC7NcVojBoKAyL15HY1bGsimbNoriKG4iQXKomt
         rubbmWdqsjB8jeMRjwT6OLO4+H+AP6Dv2WgMS0thuKUpwKUNlSB7WE8gz5grWGlGKSYv
         d4dptrKuH0vKRHifv/yh3MZJ7r6Ep8V8F5kPCvdTYO2vz5oHPjD8TkKBVEq2OyOK4sTN
         0frA==
X-Forwarded-Encrypted: i=1; AL+hErFA0j5B1g7/kpJFv/14W3T1e0b8zJ2J+AVhmM9NiuQI2SG9PCXUZpHsXm+zeU5/U7h0Z7VY@lists.linux.dev
X-Gm-Message-State: APuU4Z//GxfEQ5JGAR4Rvod5/ff/muuJUtlcTJ4PlgysLJyphQZQInPZ
	di477RxPLDufgVOozxxsC1kQepkxQ15XdTU/pE5GpfBoi00prl6+m0MAy51xeU9rFow5cw+2F0H
	FqH7M/n1IvUuDRaoykZox6sBeEBUmMWS4P17piWEi
X-Gm-Gg: AZFdTZdftC+tAoF936x06tvF2OWuB+az+EQqr+jcDfmXxuD9xggHG/aQzR5IQNyKL5Q
	NvxuuRQ1YUyvtuIOIF5gTbxC8w9vZgcSPNb1oSD3rHPxVzWyeq81TsMV9qCAuf52hQBwHw5rRt1
	zuhF8DqQm90unCa90ww+61iXSXXhMdIjBkto9EOodfQ484Cw2qTMBGqk8M7UcCyQMrJUexzEdvP
	uoQh+rp+eD3KSyNqzta1Ml5Ul76pv19M2hqGJpvnZ9M8jWxSjp3zzZOeMZ6zHUNIwKD20NHHUOb
	VYcn5kZe4PZmfjJqfwuD3ZI45DC1zqJLA7G4yxkM+RH+DNYuBnzwxHGy9+s0grjG1FGZV6tt5hh
	Zrune0Wy5OnOKYwavUWtts+M08UsGqiwdgEdbl19+MkAkUGgJ0B8pERbUMcbcrOejF0N3c9NKYY
	BqYkl6/NKc8XKGBxSjWpT0pbDCEY6sVdjIITk9GxuxN6myzZ9ouP9lnjWpz7EvyfOKw8Nu756R9
	6N2mVSSShM/ExapMbLerCkrE6DtfhqeeGdhDw==
X-Received: by 2002:a05:6000:22ca:b0:487:1662:cf4c with SMTP id
 ffacd0b85a97d-4abacfea532mr80270541f8f.7.1796162713125; Tue, 01 Dec 2026
 14:05:13 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201090627.699022-1-arnd@kernel.org> <20261201101314.233335f6@gandalf.local.home>
 <23f85d0b-5d9e-4728-a969-5c083a1b33f2@app.fastmail.com>
In-Reply-To: <23f85d0b-5d9e-4728-a969-5c083a1b33f2@app.fastmail.com>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Tue, 1 Dec 2026 14:05:00 -0800
X-Gm-Features: Aa3M54rakTvJE16I-cEhYNgDbWu0lHfuuzOQgROZo7oSWeowYqaNtQj4hhnoJbk
Message-ID: <CAKwvOd=iZDq83GPddPLQSf6nxOaDORnAtrkxzn-BA_Nyv-3S-Q@mail.gmail.com>
Subject: Re: [PATCH] seq_buf: avoid clang section mismatch from
 seq_buf_terminate optimization
To: Arnd Bergmann <arnd@arndb.de>
Cc: Steven Rostedt <rostedt@goodmis.org>, Arnd Bergmann <arnd@kernel.org>, Kees Cook <kees@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:54=E2=80=AFPM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Tue, Dec 1, 2026, at 16:13, Steven Rostedt wrote:
> > On Tue,  1 Dec 2026 10:06:16 +0100 Arnd Bergmann <arnd@kernel.org> wrot=
e:
> >>
> >> I'm unsure whether this should be considered a bug in clang or the
> >> kernel, or what the best workaround is. The two options I considered
> >> are:
> >
> > It's definitely a bug in clang. If it created a specialized version of =
a

I saw this thread earlier and rolled my eyes. This wasn't a compiler
bug back during the countless other modpost warnings we've fixed in
kernel sources.  It's still not.

commit 2780860eddec ("include/linux/list.h: mark list_add and
__list_add as __always_inline")

commit f9d2ee3f51d6 ("riscv: Always inline bitops")

commit d5fd042bf4cf ("x86/resctrl: Annotate get_mem_config() functions
as __init")

commit 1ec2362084a0 ("ARM: imx: Annotate imx7d_enet_init() as __init")

> > function and that version is now causing section mismatches, that's a b=
ug
> > in the compiler. The kernel did nothing wrong.
>
> Not sure I understand, do you mean clang should skip the FunctionSpeciali=
zation
> in interprocedural constant propagation altogether when building the kern=
el,
> or do you think we should teach clang about the kernel's concept of what
> functions are allowed to reference .initdata?
>
> Is the clang behavior fundamentally different from gcc here? It seems to
> me that gcc just didn't hit this issue because unlike clang it does
> inline across sections.

Asserting "clang does not inline across sections" is a _false_
assertion: https://godbolt.org/z/7TTnxo9Wb (i.e. observe baz jmp'ing
to bar because foo was inlined, despite being in .woof rather than
.text).
--=20
Thanks,
~Nick Desaulniers
