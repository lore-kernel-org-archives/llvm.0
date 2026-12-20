Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738202;
	b=DYfnuPce9nhH2dC+4bpjNWqYiJu0KDlTPeYcwyRUL59dfhDTuWhb9HHlOqVUyxOMk9Gn
	 u+KAaCE1/QqR7aEifaV1FypgaBw9si+Ror65j0FzXxLmhLms7zB5UMSyegTC4dLkBCG06
	 gUH3qc+C7CQy4IvrRixS0j+LF3nZi5X3xk7CG/qTBRb7qIHoZhqf1qgT0yYd/hPiSZ5nO
	 hf60ALjEQDkgA1lLQAQZXT7T4XY2qWmlPkAMj1Pw4rAUPv1z3lWM8kqKaxoVrQgG04w06
	 fManoOK2IxBdB4mdWS4nWc+OVjQlgrP7X3paXXOakzQPfo9TJmPGQUDznYhxon7Ovdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qPxd7vgnGc3vYPWqGglmFg71EciQpavMgSZ6AwccR50=;
	b=UKvD4A91ez3EmrhFvKBUCMapSn1z38JTIAi86jvBOR3hGCfCOqVnNW0OVIXHuK88fXt0
	 VM4zrxYcCFbRAPF5yQPVgZ/CkhYTsQ7/4loQfBk6YJ67SOSKwWQLh5iE4Ax6U2NzBcg5p
	 j5A7cB0oUd5nXnxMYuebqceXl3VQZlkcHEwdtWX6kt+zX1X2f48awCRTF4w4IfjJedmpA
	 GKBh+utWt5PBjA0mnh3FECeMNFWDTynL+N7xm/SA29OobtT4IjnyoebMLTlOo2lRqfJFV
	 h6x8DMElXcYzYMpO+YVT6ewGkc6fgh4zgoOL63u3t+61j9KckYXqRq6JQnznNiK6EuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQyMEYYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE737606A31A
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 03:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQyMEYYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5211F000D9;
	Sun, 20 Dec 2026 03:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738202;
	bh=qPxd7vgnGc3vYPWqGglmFg71EciQpavMgSZ6AwccR50=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aQyMEYYX3KureGESV8VmadjXoRnJDiQ1MaPz83u7+lJk+XBJ3kNukEQsQqAaclt0V
	 gWnWJijTRLiyK8kkG365bCEB2sWnjSXA4iK135uprbUTinmKGPPV1rYx1QWpveXjVy
	 XhV+ClFqXCNhkClzoWm6+EW2eGBkT9xTA33R1PJPtCUhoHCumd9CeRQXB1T9FxCcwu
	 Pa17PmCol4VRcSYZsIKapwT7e4BPw5Urk9xXnV5PZ+Vp4SBYdnF4vGrVjYnkY4m1lx
	 tcvegxEDBb0USmAVgmkSiUAgtH1mgp3f5pMSR46E6ijMgYlGsoghYe3WGl0SObXI8A
	 BT8ISrVP08+Og==
Date: Sat, 19 Dec 2026 20:43:18 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	clang-built-linux <llvm@lists.linux.dev>
Subject: Re: Clang inline asm problems
Message-ID: <20261220034318.GA593@ax162>
References: <CAHk-=wib9y7zx3KQj40KY3WGzLq9hZM1++P0ck6rrwJ06EQwYg@mail.gmail.com>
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
In-Reply-To: <CAHk-=wib9y7zx3KQj40KY3WGzLq9hZM1++P0ck6rrwJ06EQwYg@mail.gmail.com>

Hi Linus,

On Sat, Dec 19, 2026 at 06:22:02PM -0800, Linus Torvalds wrote:
> Is there any chance that llvm could just get its act together wrt
> inline asm constraints? At least for this case? It's not like the "rZ"
> register class should be a problem. Clang seems to deal with it just
> fine in other places.
> 
> Because right now clang generates code that is pointlessly stupid -
> and this time the pointless stupidity results in actually buggy code
> that is insecure.

Yes, we should absolutely get this fixed, as it has been known that rZ
doesn't work properly:

  https://github.com/llvm/llvm-project/issues/162567

Someone did put up a pull request quickly after that report but forgot
to follow up on review feedback:

  https://github.com/llvm/llvm-project/pull/166022

Nick helped chase that after the other "rZ" in the arm64 vdso32 debacle
we had earlier and it looks like it is close to landing now.

Additionally, I believe Bill is still churning away on the "rm" issue,
just an FYI:

  https://github.com/llvm/llvm-project/stack/250972

-- 
Cheers,
Nathan
