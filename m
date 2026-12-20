Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788206;
	b=dbivQKUweBei3pd0p4/HDlzzumVQrDzUbyCaptovTh46xVKSlmONuEHHoslIjIM8CUTK
	 it2gywFYvScsmo+GMnGiJHnS2Dks6fTp0aoICpKLKzz5EN11RXBZUjrkykqB91oOSMAO3
	 JfVK6MsYdSg+zVGAFZ43mctXmGblBP4398hTaDzNfI0T+LCsqgfkfhKcOuUcgZrj1QaH1
	 Fe7DJoJdwURcsf+OHIl530WwInbH1t0adbyHcpGbWErDcBrXK0xoUOLy8V5o3m0q2GjKs
	 o0icCHXHoshJqcgT6rLNc4BMe0MkYXboE8Hm7AxB8KD3DdRmJUo27D7tliM0FwHx0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qjV0QIqdO61E8v+14kx1SupDol/MWi3iQyn6gaL8PuI=;
	b=g0k3OqX6h8DeYGLNcRj1xJACn3AOKt6pC9SnQN+i2BYye0jvixocwyDacGrKm7b8c/Q/
	 6+NrPHPIElan14TnlxmeCFwimPYUMnmiIPY4DmfhOu6pMcDfcsxbQf82GP+fOAukx5xsa
	 BfHDcVDE9lyytOt5fdMk4gpoy4vy43zae2vN3ux+a+1YSomGmCnyjny62fNNGTfm3cOqK
	 Qod3kTJa8Da2jGT4XyFPt0QzN1IOJLqkjLE57vcFm8Vs5984cYTKfY28UyacYeFZEVUM8
	 BvkxrdKE/ACj1EuklcDfuFV05AaX1muLMFU2CQIWj1gPP+lB4fm87Z16Vqjv7cl73pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=MTPF+JwW;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE51606A31A
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 17:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=MTPF+JwW
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so655446a12.0
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 09:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797788204; x=1798393004; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjV0QIqdO61E8v+14kx1SupDol/MWi3iQyn6gaL8PuI=;
        b=MTPF+JwWkjfAfSpcezxu/GbNVhxMlHR5+GW6czp6z0xhxTWgrIRq2dxnH6BWKbUxfd
         EuliTUtzSKxAww8NThkw64YCtXVFl6z6lNqSyPsI2tanMgwi2GXPhFRSt63mroUdTkg8
         QOEoGhpWHX9rJE+LggI8kx2rE/x+aD22P01I4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797788204; x=1798393004;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qjV0QIqdO61E8v+14kx1SupDol/MWi3iQyn6gaL8PuI=;
        b=wKkqIf8CiCc4Lwam7G8qC76JDwJhYNGzFGnmQ5D0wufPCk1lwwIJYJsYaNQnz8TkZP
         aEciSrBn+ItdfNF6S1sdFfJ3ZyFSsMbgmd1nCLqLjTPI8jXp/01qoKIqNPn54/O6eJJT
         8fUh8K72ipqGW64hOLlOShzjmoHjTFh3L8fHhnWp6Yql3yyUkKFY3gzzKSAppbLtGLA5
         Hl11z1gQFgsYUwye+splhg5yCZ7WOvVVxbhSHprqR2P+1G8OvOCcLDNuuuWEX++hH5KK
         kk7nE5u9LtDIkppNyRLDFllmmR1RQY8Rn3gsv3TNJelDKsxR7ciIk68JSiYA74PKeaSa
         oQUg==
X-Forwarded-Encrypted: i=1; AL+hErHUh+QCcvhDkkUoJ+ytG65jqDJOplboccHP6pkWl+e8hZRfupNpmdinhzaAon15byGXZwtq@lists.linux.dev
X-Gm-Message-State: AB4q+uH9zz4tEvZSRp/yPl9h/WDXhr4g0KmXrRDpW/Jj1cxaDKE9jQBl
	nfpVQGOGdoI9c+ngFAAGs85WRbFwix5PaYa3iV2J0S2nSFeOut/plvHTnctFj+/aakfge+hD/4+
	zAm26J4o=
X-Gm-Gg: AZFdTZc3OpGQnJDh0SPZI0lg/dxmKd91On+RJyfSlmwX2Q1oDj/L6I9S6eK0yIuH3FG
	+QWXDHqTqv30+pwj3eCrPlqr2Rjshjy14mcfPRR5nq50nptvRS3l2nircHZ+FfJVdjRYmaeV146
	S+QQqk/tD2E4VQC1NqdB3TuPHchK88LwH2rlkWKYROdbXdtRkSn52joSHQMeYUAIeII6A0Pm15U
	7/ZRdpztIbebiuVP0A33gP8KJTKwigmf/HAZvYg0PtRfrVve0lgaHna+r7GBM6rd2ANEdAabymG
	fTSaXZfRN3ZloSOuru+iwF0fkeaEFYgbF73lnVEDS0USicIdI5V3QgxVlRAi7Pe+ctwHCg0Cn+G
	ohJo8Ip5czzeG5y/GWYA1RiIk71I89HSr5+t9BwYgRXSHuh8oeP3wmA9giLh/xqEJ6tk/ytBMW7
	Zuqw9VEMo9p7A0V+9XeQwEqg8/udmn58/J7Ms0QGVWAWZgZXCF+UQ90DCzplG1kwwU53SerXO+A
	KTlqSSPqkmuZQzZM6T72Y1P0+mnlcsaD6R2wXnr/xDaPOSCtxp0/P/chJ7C+q1KbyM1jbzHICeC
	Vy0RbMt29fhkJ6sMrZmpCdcYj54MtnAgF+DYPu/e8mGJZpzkO9Fz6RYbypqoYAs/LhLG3ZdSbVN
	IAcUQ9qn8PZVhwX2+IzGbdEGpvrtgjw0b6MKpD5M0NbwYLw==
X-Received: by 2002:a05:6402:28c9:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6ce63ac3f37mr2355826a12.10.1797788203784;
        Sun, 20 Dec 2026 09:36:43 -0800 (PST)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com. [209.85.218.54])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cfb284ede9sm594183a12.6.2026.12.20.09.36.43
        for <llvm@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 09:36:43 -0800 (PST)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56b64846dbso470585366b.1
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 09:36:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqIHEUIKAIadMua7dNOC2TXRtFhUZwaZahSue+aXxN8gmS0sNKO/s4e2zszQIaTrcQgx7i@lists.linux.dev
X-Received: by 2002:a17:906:e10a:10b0:c59:65cd:e62 with SMTP id
 a640c23a62f3a-c5991505ac4mr221984166b.33.1797788202915; Sun, 20 Dec 2026
 09:36:42 -0800 (PST)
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
 <20261220034318.GA593@ax162> <CAHk-=whNTxEMHj_XkAE+ec+U5ZkHnfKb8ZqQAfwBcUEVKBjcyQ@mail.gmail.com>
In-Reply-To: <CAHk-=whNTxEMHj_XkAE+ec+U5ZkHnfKb8ZqQAfwBcUEVKBjcyQ@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sun, 20 Dec 2026 09:36:25 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjQzjtkXGCDk=pieTN0EPdy4fy_Si+cJMoyti_GLY2V-w@mail.gmail.com>
X-Gm-Features: Aa3M54rL26y4mO0uDtzbr47iGzLdDHTXKf6JROxOcsUTqX4lN7XZm_81t6zdjgQ
Message-ID: <CAHk-=wjQzjtkXGCDk=pieTN0EPdy4fy_Si+cJMoyti_GLY2V-w@mail.gmail.com>
Subject: Re: Clang inline asm problems
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, clang-built-linux <llvm@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 09:16, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> Even just turning "rm" into "r" inside clang would be better than
> turning it into "m". It's what we now have to do - badly - in the
> kernel by hand.

.. and if people worry that with lots of arguments that would cause
some compile error, maybe only do it if the inline asm has only a few
arguments?

Wild handwave by looking at the kernel - four asm inputs would seem to
cover it for us (although in some cases there are a couple of outputs
too)

So some completely hacky thing that just counts arguments and says
"here it's safe to just use registers instead of memory" and just
removes the "m" from "rm" and "erm" inputs and outputs would appear to
JustWork(tm) at least for us.

It's obviously not *fixing* anything, but considering that the whole
"clang deals badly with asm constraints" has been going on for a long
time and there's an issue opened in 2014:

   https://github.com/llvm/llvm-project/issues/20571

for this, maybe at some point somebody should just go "A hack that
works in practice is better than nothing"?

Yes, yes, I see the years of "we've tried to do this properly".

But when "properly" is taking decades, maybe there are smaller steps
that could be done to paper it over?

           Linus
