Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885786;
	b=JBY237ey+qdPa0QA7sWPN+n3A7uUupyG9zZYdjwIlcjb/eE9cjkf0Rwviv+h/nvKZHOW
	 umAWe4q24lVQtxLqHPlTDmOQAYQOz/EDAl01QWem7BHiHVFlHt+FsK22P7y2plxSdJH0D
	 oHuo0Me6vlEl5n+o8PA/PWGGfvAn8lZ2tv3ubV5aSHtWr3lbOtA1NWNtSkYqnuvrGnYVp
	 il360GlPia9iDbdXhuTy0sfvciYp97C1ILgMs06WqEffOgJYL58uQu9NKxdFX4vRGjPnk
	 etF4tPoKYuwusNqgZRICxHaCkmF/KtwiLyWZ7N+rD/S5bKnvN7Yoq8/7eIMBHWCTcaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885786;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=wwZXPZouCL6YpT+U/pYxMSHo+yKAKvHBryqGSY1B3xw=;
	b=AHfW0QvZjzn9lF31DGVWnSxNOYeQ0dJ70Ijng7Eq8c5y0juoPSZE0YVtVS2RmQDxYYco
	 /hT9U5JbMSMUOMeWCZaXCtfEKAa+AftVLqieyICQ74GwUX1ww2NaWlTrt1X9ABbNvT/RI
	 retrRDI0AXYRD3Zlr4OESms3D1LCsZiXVKui9Zp13Ii2rWnNP0VCHPoAYwaPg8XUnnisy
	 UMfK2wX0uouH+ZNpak7Z54nQa8E7XSJ3iwCQwpyKaySjiRUe66gmDzCTM+POabdCMa77W
	 uMXGFOrJFNi0ZG6+xzPKQ8X3sHlEcq1CP4eDQzDgk1g3VGnObrgeiDGJBw0Tl+lptXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cViV9xiQ;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F212606A31D
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 06:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F212606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cViV9xiQ
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=wwZXPZouCL6YpT+U/pYxMSHo+yKAKvHBryqGSY1B3xw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796885784; v=1; x=1797490584;
 b=cViV9xiQkFywJKuY4VcTMBBTGNl2u7oID4KfOnMXnVGqRZEskWiEudZW2ZK6f3DAQZZwgLKr
 7LZ/mUY/jqTQpUa4M84joy039g0GPyfJCtijMhjl+tYf4Dq2qefRMzU2uKnidKYuJjTcaI1y20k
 DIdB6OtY4V46T9Bq2AXrCLD8=
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 98e6de961d8df2ef;
	Thu, 10 Dec 2026 06:56:24 +0000
X-Mizu-Trace-ID: 98e6de961d8df2ef
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso3993e87.1
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 22:56:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF945FTxxreUg4WLSwLgcncuy1MxhmnnyWjDWlgJpmf16qJ1nu8TiOnzewgEPmPTQp4lZ5/@lists.linux.dev
X-Gm-Message-State: AB4q+uFGaHs3N6ez3dJB6Paz+aDHNZmVHXgriWxoukoqW4SpSBOXXYYN
	kEa+oGHqw2nPeSjflFmE0l8/gU5a2/GFppedY9yFq8K2l8ZBIuVPBr4VLwGeUjLjt3JWBPQvCfj
	AixLGX81t91Ejsgt2LVNFWvxrHLrSMcB10LutXKDx
X-Received: by 2002:a05:6512:2313:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c472a4318bmr66613e87.6.1796885779236; Wed, 09 Dec 2026
 22:56:19 -0800 (PST)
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
 <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com> <axmg3oYcGYkp9Z0w@arm.com>
In-Reply-To: <axmg3oYcGYkp9Z0w@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 06:55:42 +0000
X-Gmail-Original-Message-ID: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
X-Gm-Features: Aa3M54peRuMMUDEpws11YUSbQx4B9L_ZE3N9dCqk48U4qF3jzpauH2bDP9wGgsU
Message-ID: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Catalin,

On Wed, 09 Dec 2026 18:41:34 +0000, Catalin Marinas
<catalin.marinas@arm.com> wrote:
[...]
> I think we should limit how much we include in the vdso, or at least the
> compat one. Something like below (claude helped crafting it and
> testing). Not a fan of the guard in asm/barrier.h but we could introduce
> a generic vdso/barrier.h and include that instead of asm/barrier.h in
> the vdso code. Anyway, the quick hack, without dedicated vdso/barrier.h:

FWIW, I built your diff with clang 23.1.4 on top of mainline, which
now has this patch, and again with this patch reverted. The compat
vDSO builds both ways, and its disassembly is unchanged from mainline.

Cheers,
/fuad
