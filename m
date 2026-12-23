Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036312;
	b=ODsWWY40vTuQjDBkQ8yDI52GsViLtjO9tmU7tyAYCpxayNjv8UW56XyAkuDdTpbIiIaQ
	 +Y2JqFCoyNKGSpVvr5EE+NFYY3GfWvYGaXIWZjkZwgP+1i0iat+ZoJAEmh3SF66jCyTWg
	 BaRq7zSeo/rGjemItE8oqXrkaU6cgVTSXcxjhMKP41a1euJleZWUOOpZCKA5IBjyDlGyy
	 GGBmCx7TJYo+W1KNH169C6Oe6YHOZhyXNZGdxwU+rSBByQWNSoVOQfrKq9WebKKBo+5dP
	 97VW6yA8Jgk6d3xUdrTxziHSh5E0PyLOo3oTGT1+rPMW1597a7hCvu71y4sbpj9MzKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
	b=K1RxT9mKQKAChumgpDm2crKW3PCEQy97yyoiwoigP/keZOJQXswws+U87YZwW5Npo+R5
	 fFt/oY0byuqZDErR9tcZ4EdHQBuMtZv37q85qaQ5tysdeiw5tL7Kxrt+XzT100EK6ykiP
	 WVjv7COVs1z+/blfWuniucTVevJuI0TyDrNRoc2I80sX5IzL8NavghUHWnyIeMOI71AW1
	 GcYScNAAyq2WVy17vBLaJEjojlGjUVgXjQJf2OGxQgKei7HZ0RKj9oD5ufcneJSf2rniQ
	 Y8PUgRiYHkWVH579FH/YWDGhKjHJJXSEeoKJ7Al3/TJSczDqIKscQoiGPH61vVErbgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=illinois.edu;
	spf=pass smtp.mailfrom=illinois.edu;
	dkim=pass header.d=illinois-edu.20260707.gappssmtp.com header.i=@illinois-edu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qChINXQm;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD416606A31F
	for <llvm@lists.linux.dev>; Wed, 23 Dec 2026 14:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD416606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=illinois.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=illinois-edu.20260707.gappssmtp.com header.i=@illinois-edu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qChINXQm
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso211872c88.0
        for <llvm@lists.linux.dev>; Wed, 23 Dec 2026 06:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=illinois-edu.20260707.gappssmtp.com; s=20260707; t=1798036310; x=1798641110; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
        b=qChINXQm2NFrnMi/DmLmnBFmEywFzXHqyAWz6nawYBoJIzzcf2SoUGs6VtZUdT+En7
         EEcKiXnMnWRi4S/zUrDO1RbZr/0yt3xJHH6OQxt8e6rxeXEkXux2GdKLlWvjnUTeomCd
         gMjg6FXj0iLUxbnQUIuUFqHdlZM/vLQwYSYbInaAVIc6uPxU5vkU7gHZEkMcbY4F4Emg
         li1e3mdRlC0MSRu3f9wF/NuniP5Gr8mA0snq1w/PpvbirZPZgC8h0BXB8wBEANJDuYj+
         JELkGR306Ed7st8pwLAnN4fTOzoHqurplup25vZ/vTCoLiDc7rXtTF1pdVsetgcttUIG
         n5Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036310; x=1798641110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/nBHRtnIxD/LmoSKiLQ+LB2nCq9u9fyJJdSWrQe/A8=;
        b=fLJWYS6pg3ccFqLonpgPmkLqPPwQGWSXRTMgIIA1Ddptm5hrEK0A5BxSFMUeqVsf+O
         lnIjQf7WD2/X/8VLWvMWAnlWZ3bxs0kla1CWLdv9phf7rHwcS0/kRjeTYMsFMTrVttm8
         UcEnT4NBIkafSMUal4iiS6u1M36Gp2jXAxouICgeE4LhO3pQBrfXoRNFtMN/u8kqMMtc
         Fn0QuViI+j/zzmy6UPuwngKvz41AGqqwMEUTj7HhFCXDSKusj+sGH4L8WYTXUFlQ3wyZ
         AUrPDEmnTlCTkhA6foOYXI9qbptuNGFh6pzAZApA+mhtTF+l52J6fLE+fXnQukdvzDQ8
         7nfg==
X-Forwarded-Encrypted: i=1; AL+hErFkJNFEtdKpF4QWUw7eBOKXVjOs39I81mtF7V0I6vWs/FXiTMaqmNYEg2VGz6l78/QXYa3x@lists.linux.dev
X-Gm-Message-State: AB4q+uGq0xZ1iC6KPawLuY8y+zofTysVR4ti+YRgVyZP0u+jrVBixy7i
	JZDXBi3+RUOW5lUX4eBm5Y/lt626ua2Mx4bj1JI4w7qbZrQBYEgPd+7Sv9g1Akz9Ag==
X-Gm-Gg: AZFdTZeRyrfXsu8kpijSQlG4Abok6mboWu2zUmLzqppXTK2/P1aXbjJXl4xTDVEHC7+
	Ey0ZmlF7DL37x+/uj3n/itD68IdTokU3DRaq6eUZcGkLfNODvlrgqKuxdV+efXnxO1j5U2UMzUP
	wBmfw8s2LbOgAzJi1wSFDgphiEkvRSzvVdKy67cGLfYrHXxvcmcHXUDcXQwc9AMuK1ll0qZpJqX
	UOQE+H/rA1dHqc7Bkdq1c9WnVFimMjRdurWS9bECMBy0I7i15+1rrL7q7ETbC3RG+rlW3Zt5vwR
	8wP5L0e8LAtQG341mVhLa/SYOSFJ+mbWFiQJXwL92YBwi2m8jHGXYEswljPz/6kTm5g7gRUVbgJ
	BdklGC16gO8MAXBOWbfpVVtoSpBj793FYpWv9FmjTni+17IpMKDq3MynkzaAQdVQ1A1PeMp6Ae4
	xef8JIk4Sk/tFCLPBXO3OO8gd7SUcPigNsMQks3375GmC21k4o29D5WmL9Ags5Cm1P5w0KWpVWe
	pR9MyGwInQMOMk07r/hFlyH32DOxk2o5jtp6mlW9G2dGIOy8I1/Keig8waOUV88jg8r386s5UQs
	23Xjd8U2czJUGGCjW9hoypxvaQlRYXiuRTHR3BAUm5jMUW75MUWzUZp2XsX9RpjfiEvZ2A==
X-Received: by 2002:a05:701a:cbdd:20b0:1c3:b66d:e161 with SMTP id a92af1059eb24-1c9b76f9b86mr5256823c88.11.1798036309677;
        Wed, 23 Dec 2026 06:31:49 -0800 (PST)
Received: from localhost.localdomain ([2602:294:1:a858:e2b4:98dc:5b16:ab9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm40736185c88.9.2026.12.23.06.31.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 06:31:49 -0800 (PST)
From: Wentao Zhang <wentaoz5@illinois.edu>
To: Sasha Levin <sashal@kernel.org>
Cc: Andrey Konovalov <andreyknvl@gmail.com>,
	Chuck Wolber <chuck@wolber.net>,
	Dmitry Vyukov <dvyukov@google.com>,
	Marco Elver <elver@google.com>,
	Alexander Potapenko <glider@google.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Justin Stitt <justinstitt@google.com>,
	kasan-dev@googlegroups.com,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nicolas Schier <nsc@kernel.org>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Wentao Zhang <wentaoz5@illinois.edu>
Subject: Re: [PATCH v3 15/19] coverage: add MC/DC measurement
Date: Wed, 23 Dec 2026 22:31:40 +0800
Message-ID: <20261223143140.43945-1-wentaoz5@illinois.edu>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125020603.3934222-16-sashal@kernel.org>
References: <20261125020603.3934222-16-sashal@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026-11-25 10:05, Sasha Levin wrote:
> Add CONFIG_COVERAGE_MCDC to measure Modified Condition/Decision
> Coverage (MC/DC) [1], which is required by several automotive and
> aviation standards for certifying safety critical software [2]. Start
> with Clang's source-based code coverage, which supports it since Clang
> 18 [3].
>
[snip]

Hi Sasha,

I appreciate your and Chuck's effort in putting things together!

I tested the Clang source-based code coverage part of the v3 series with
LLVM 23.1.4 and had two assertion failures, both regarding MC/DC, one in
the compiler [1], the other in llvm-cov [2].

[1] https://github.com/llvm/llvm-project/issues/92216#issuecomment-7742882433
[2] https://github.com/llvm/llvm-project/issues/255403

In those bug reports, you can find how to reproduce them either with the
whole Linux + MC/DC workflow, or using just reduced C programs. I also
attach there the bug-triggering expressions I can identify from Linux
codebase.

Even when assertions are off, I believe the toolchain just silently (if not
segfault) drops coverage mapping regions or computes test vectors wrong.

On the other hand, unofficially I have some LLM-generated LLVM fixes that
let the Linux + MC/DC workflow run from end to end. I will work with LLVM
developers on them. Source coverage without MC/DC is unaffected and I could
generate llvm-cov reports using stock LLVM 23.1.4 for defconfig (plus
coverage, virtio/9p guest and debugfs options).

Thanks,
Wentao
