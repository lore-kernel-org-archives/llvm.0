Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849463;
	b=vKUvV4xVDol4VX6e36ilgIDHovexO8mhW91kUj6Py8wH9tcVVCNj4psc2Q4iSkRDGXxK
	 /2ExgqjJnAqOtipXQ/t50tq23/RQ7jqQXgvPWqAgDH4+HBQ9v8Nyi3zOoSj6fBvOOfGIv
	 TiKVmGaMyGA2HxuX2ZIfq1qulXdT1O4/9MvqijGtXHs0Z/pZpxARdSmbiWgCswEwFbkFB
	 H5Mk68MginiTp9j+CW2axf7fIMRnunPJE/wP287ThbjyTZ5xtHqYvCdn59mxumrH3YmQx
	 VVCP2Qxo34UgSYoMU8md/DjIgrwx3gRhXUT8vmcjurF2xfB05PEjHVwUGyX17AEhl2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=A3N4aJGR2BYpByQIqeVVMCkgbSs1/muQ1r6lfrThqO4=;
	b=zI6TrxAPhefep1Tnmnil60bU/V15jFTL6ruX6i9AQhI2gHD0M5GpQDQTRgWnme2beDfs
	 A58v0uHhSsreTtW7u3hDVjEkv8c93cgILgWf7e9X33DPACdFvCEOKy3hRrZDH43x3v+co
	 IswU7BE8jk8exm4R2onNBLdEes8App1tKcZ6XpqddiRWxMMh2Rem1tSL0FNbIkV4J1nQy
	 87AmLKYgYf5f4fTKtFrsW8+sWxWPpx8e200Q9fhdc04pGyWSCjkUpPalaBcWNONMUfUEz
	 A3v3m3unevvf2r3e50IL++xL7x+hYKMrbL7OI55yG/Qz7FoURiwux/Tyqcm5y+PDZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiozImAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C18606A323;
	Wed,  9 Dec 2026 20:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiozImAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298BB1F00936;
	Wed,  9 Dec 2026 20:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849463;
	bh=A3N4aJGR2BYpByQIqeVVMCkgbSs1/muQ1r6lfrThqO4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RiozImAKByXQNpqUgE4+YZ8psfumkulUGeggX64Hf+vmbXlQRmTiTEqSydciSZBAk
	 MX5z7f3dEWHizrliY3XUEsrIbLLysiQixeEgebQMpPqmOpGRIcvK9mB3ELH+byDrnu
	 DCf45+4FAtmbT+gFt5f0TxLMkndIdvuR+6DBAapXqyTdyLZLC6q+cW4z2163+WRzr7
	 SIayWOggK568+yXOmQuGuvAT3IUJypbD9TrjFKKZ3PJwrjQrQWwZe3Ts8y5FjtAzH+
	 EHtfhS+7mfIkuCIx814BHyuY7x6AUxvUUncijJKE3mzPp+/4WorAsZlEZIDZNK8nXq
	 VI6tDpz2JqNuQ==
Date: Wed, 9 Dec 2026 13:50:58 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
Message-ID: <20261209205058.GA535184@ax162>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAKwvOdnfxExr5EAuy6Hc7hoodUBY30w3SyYKJ8oJd==ZiEB9wg@mail.gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKwvOdnfxExr5EAuy6Hc7hoodUBY30w3SyYKJ8oJd==ZiEB9wg@mail.gmail.com>

On Wed, Dec 09, 2026 at 09:41:49AM -0800, Nick Desaulniers wrote:
> On Wed, Dec 9, 2026 at 1:27 AM Fuad Tabba <fuad.tabba@linux.dev> wrote:
> >
> > Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> > __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> > that take operands with the "rZ" constraint. The compat vDSO includes
> > that header and is built as AArch32 code, for which clang rejects the
> > constraint:
> >
> >   ./arch/arm64/include/asm/barrier.h:118:16: error: invalid input constraint 'rZ' in asm
> 
> Ack, Mark _did_ report this to us. Would be helpful to have this in
> the commit message.
> 
> Link: https://github.com/ClangBuiltLinux/linux/issues/2127
> Link: https://github.com/llvm/llvm-project/issues/162567

Not quite the same issue. Those issues are that clang targeting aarch64
accepts "rZ" in the frontend but does nothing with it in the backend,
IIUC. Maybe Bill's "rm" work could help with that?

This current thread is basically about '--target=arm-linux-gnueabi' not
supporting "rZ" (since that is the target for the compat vDSO code),
which seems expected since I don't see it as an option in GCC's docs?
As a result, this code cannot be shared between both vDSOs in its
current form.

-- 
Cheers,
Nathan
