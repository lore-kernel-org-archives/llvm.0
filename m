Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029806;
	b=TEUvAPdlhuKwTa6M6k21v2qZOBcU2Sn9NyZ9N8q2dmUombQE4K0QcOWBskTOvMhKCqL0
	 oq75O3dUK+bRBxNjXA36OEMdcdp3i6Wu1NqvzEli8xJx6hv0zDe7K5PLRBEk3cRM9vo/R
	 nTv+jEz/xRAtfm/QRQ5HgCBhX2fWYluGNxGO3zEqxAMazhdwF/9PX90arAqGH/uIlSsZ1
	 7BcGT7S/tCMD4nSPV9LRpfKGBXPhmz5Z/6+/d2glgl7VVK5eD+HEF1sbB9/hnBAD4a58y
	 +z6kDjdVLo78SM650HyDf+1x6+r8CZWDWiWLY2HcoJjveU8U+YO9GgJimwZJVicRSVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029806;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FngCiIWMQwt1e677JoU/l4y+GXj0gfz1o01D226Foaw=;
	b=RHWI1igBt+swbi4XWSOI3omjNKycIE4SDonDn5QiRNiLi5MeEdXQxocCymb2XTEZMx3P
	 /PvjGuCmTS+t7ZLec9e4/TRI6cmVl8rjDCpT1nGkQTMGG1DfmTbL1Zvf9h8W7PTBvcKPL
	 m86jXzr+fwrfVML1vSAAt3o4INmthnh87XsI/K3DylzQlK1rvBPmn/TOwJApkb9MJijUi
	 fpghaqJKTPp5hUs6TONCd54P7bon6pVadz6Vj32HhB1W3qRWMrOXI8RoQl8AZC27BSRv4
	 czntyvxPtS3+sy5XcekH3nSLllmeyCV0mYsGL/IDnKKuR2AiczEqdME9HUSL4o4BqXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dddPXeN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1078B606A31A;
	Fri, 11 Dec 2026 22:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dddPXeN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CE421F01562;
	Fri, 11 Dec 2026 22:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029805;
	bh=FngCiIWMQwt1e677JoU/l4y+GXj0gfz1o01D226Foaw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dddPXeN6LiQkspNo2NNZIR4kz1KGmC/lC75Gr7JQ5BIdnnwvHh3q98XlmwOj3pcq2
	 QJprubnxZ31vY3CeJRVxVv/oBVFc9MQnKpXLkBLJiH+OePpQ0XNLgA8vEfsVwNfTd3
	 lPQ8gtQeLKoenlkFXR0Zl9ZBHGsFJe6eTHN0anRm8iQqLRu4+lYD/u1WyIsa8l2UCw
	 IC3fDGMTBzQyBHu8HZSLBMLnfhJpANubxVMZ6IzSOgIXUBwlGErhz84snz/kOMuGKP
	 RT7br2LkOmqTo/NgrAV500GlsE8ThB+y+vryop+CvWX7kpddEmbB+JO3SFACCvD82M
	 rViggGKLFT95w==
Date: Fri, 11 Dec 2026 15:56:39 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andi Kleen <ak@linux.intel.com>,
	Youling Tang <youling.tang@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <20261211225639.GA2970893@ax162>
References: <20261103060658.696994-1-martin.ankerl@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103060658.696994-1-martin.ankerl@gmail.com>

On Tue, Nov 03, 2026 at 07:06:20AM +0100, Martin Leitner-Ankerl wrote:
> x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
> -mno-sse, and clang then drops __builtin_prefetch() without a warning,

This is now resolved in tip of tree LLVM (should ship in LLVM 24):

  https://github.com/llvm/llvm-project/commit/9682f1ea33e3f15c40b0405d03c7571465505ac1

I think we can just apply this workaround under a

  CONFIG_CLANG_VERSION < 240000

conditional now, which would address Andi's concern of regressing GCC
and give us a deadline for cleaning this up at some point. I think Joe's
provided analysis could be included in the commit message with
attribution to show how this improves the NIC receive paths, which is
further justification that this is worth working around.

-- 
Cheers,
Nathan
