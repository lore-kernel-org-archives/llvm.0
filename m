Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939142;
	b=LkXM3BHKdU0bO72mxAWg30R5WK8jUBK/FqGB9WlQqksC5L/WzSy/U2Teh0sf4bckFXFm
	 cz9gFzjzGuaEr6ea8HvdapNuMKH6FozO9dvYn5K4Pr67O6NeSiRfsTR8HYzjGnfEZRmmg
	 hXu+gI2IU5fom/CJmYls6fOmJI2loj71VkxQ7Yk7Q7g/teWhLCnSmpTGYk9qQbOvs7ghq
	 lqQwXa3lGmLToDp+Y5TMWUR8/uNdkvBHJRPBMJkiZmylwdVWUN55Jm5cKvx/OvVWqnt2V
	 4pNnr/TbXepKpEAQDyQFEEIaeOy2ggqDSwjqmUEQS+WMHQJrQF09DjhlOE1Rdmm1B+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
	b=siEGlWZHZ7RBTH7HDqJquGBt1QyUm2wC1XFk+/XGloRQoGiripeHfmpOG82ybvRrz74n
	 QPwehqDjoEetpPBBV33P+zxdSsdYRrrVZT8my3Es2oyIqYZuu/pHSs9jaYQZjEECyBOx1
	 1sFe/MWLJYXo1g9fLHWoEDVtpB3acAfxWJ6Kitn1HOhYplwdCUxBfoUGaiSNnqCH2LttY
	 eAcKup/XB+3m8tkil80mldP2fF8UpZyaqhKLYM4SuOSC98ZDrB0a7J0kgTWDsvAKHEGIR
	 AUhUH7jwOk8eKnukpqraIby7EYJa45ffVKzDyt7I57FvqiyHGbzb5xRcfsaggN58vzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FmDmMYrJ;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC80606A31D
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 21:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FmDmMYrJ
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so51725b3a.2
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 13:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939141; x=1797543941; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=FmDmMYrJyfw43yBdHleQ4QCwSZbySOzS21MjlNZu2d76Xq6ASLYzRDI64cSMQOH9xu
         guTXOPi9LTG6wFqktHHlJpDjmOTAmxRHMISHnpLgA9/swbzYrTvVrUa31b3MhAP7oFzk
         tpTXx3rXh3WbSJ2BVr+zDRF2+t0bw4pzTV62i2GO1oYJaCesR44cxzr3ULUFZ26RZR5T
         tDKU/cMBPhrIUpzyqVucDqgU+K/5KmYGLilZDOBeo7OOw129tUgy2g25bnLSI8DdN8Ev
         7oHAR/obUdWY4UxwZwUzPkRJr5XskuEOq/ajIKjGY4qzh7aJTXkfMU44PZnBMk/X/L7u
         diKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939141; x=1797543941;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcUbtkfOLYjlfwqZ0JWAdHjUkrHTGwa9ZrGM3p8GZME=;
        b=sYOk1HJNxFSPAFmaSfehHcbg2iqLMNsZxlotI7aTcIm1+34KrYWGhHe9cSPKfsc93e
         4LXm+rzEp2iO7rJdA08Uyih0jYfq839Huna0y2J1caY/7D9WUEy360IDQsG/PAD3XyoM
         mw1PayzeBi28IZQxP2hClcI6oce0OhmPtDYpyy4iKx/hPllkkbDVWCrQ4/dQC+UA4BSi
         ytDGWNJK0Qbcyk83ZAroN7ruHBLSS4s4l6CbSQ7ASHRv2TXUlzr/aa+xb1wdJCmvym/B
         RyXM7ymp5lA4Oqvggl719AKixXZV9L6j80yT64eNts3RAWbHpbY1z4UahPiYOTxBetuR
         PC7w==
X-Forwarded-Encrypted: i=1; AL+hErE/tI/wSpCL3epbkDiUslvEpHIUX66/Iq1l8kH2S0LBY5BLsE9WLzSVsoNhaZYNFBF6Z2lw@lists.linux.dev
X-Gm-Message-State: AB4q+uFAezgxbmrk2gXuh4qbLFZNJfUQ8P9Ahxuu+U269AJvZZtm1gKw
	cBo+1DjgTzqbEfhnj9my1Nk0PS+j4b5g+wkrLJzRHbYVDxeENLd81PGms1oCukJlQzE=
X-Gm-Gg: AZFdTZeVS/zR/XuRQXAHObsKRUwB2yzCBEArybWS5/Jjk7XnPr3nS7NgMo/YRfQjft8
	HH/j2bjdv52lL25EQZqaV86CAsS6NjvYxac/aVQwHc1lMml3JGSVf3ayP2RaVacxcU7J51Ht7aw
	W2rz8OGvuPI9b5PbsRxTbT/G6uWDFZL2ZAhWYsKx4Mbd36joQFrq0AYyEk00WS31iVTswuegPH8
	7UzceyUK6vd1f6R6YoZWmiOAlRImpqGfu1L3hgE612kpqH0UoDLF74YmQeV2ZKfSxqfhvOvp4tw
	iVhFsulPjc4eDZJMr8IsFqkucADCGGP+ZqZsfsmyzgNIj+muo05AjWWDeZqsQiRUtvJyeHcVj1u
	NiHyr2VZuBUTRdd+VJw+9/2L/LjsbGvZyor3UYI7lJY6oz4llnkk+hvynyjDPkniu2R1O2WvSaQ
	L78vnPIm+PoQOUPEKwTyYthj5EdLQ/Inzp/JUe0QCLM+iwIyQlcEnw0fNIg1MbRhvvRqB+hOetx
	pQ2f0eLBpsh30IB+oZk5jmSeFBJSqc1eT/DUKPU2st5Dgx6+7kMdkuDyp1yVDfC1CF9WdG3pe8e
	b2DRT7AaHVWb1p0EQR8/K13YxA==
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr374632a91.8.1796939141353;
        Thu, 10 Dec 2026 13:45:41 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bea306c1sm43419a91.0.2026.12.10.13.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:45:40 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7hik10na8q.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com> <7hik10na8q.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:45:40 -0800
Message-ID: <7hfqw4n723.fsf@baylibre.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> The slowness is unrelated to this series.
>
> Why the clang-built sha256 is so slow on the FU540 needs further
> investigation.

Found it: the purgatory stack is misaligned with clang, so on the U54
every 8-byte stack access traps to OpenSBI for emulation.  Fix posted
here:

https://lore.kernel.org/r/7hh5gkn74l.fsf@baylibre.com

With that applied, the clang-built purgatory on the HiFive Unleashed is
as fast as the GCC-built one.

Kevin
