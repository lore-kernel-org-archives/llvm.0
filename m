Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446762;
	b=hV2baL1Hmt/S5Bys/bfIobqoV/eLGwqDPAzosqi32UIp41clyyAhoaGh0fN7dSqWC0a2
	 tApM1h62nASDmRZzJbmx+Jkyt+mtoS4kFFq6C6gY7GKEhc+U3TqGTAlNC3heeEpIoO62T
	 UMDROQlfHQPFkYC8zoft/pTXk5IFriiknVsrvltKjpqCooI7qMiB/YpnF00TDPiwacoCr
	 gmovpNXcU9w7pZ3XTyedUIp37wsizaqZoQjiRNzwy1HDHkAvJnDofbTGYkBH/vbf+DzGK
	 FyfIrIkDCvYA20WHLGWg3mZj37VMKz/qTVWoqFMQ0yd5MYedBrKohA/iu15Zg+l3qww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=wF+wBuIzPkyOxBNTqYByW1NlUNtQCtvJOXhFfWRMzQU=;
	b=b3n8TQLiVI0QGVGHd43qwXMIB/XH78SqhVllA9O0Tsf03UWXA3etKc52WtRsCZksjeo2
	 zswfxnyKllZ5bhfjWTPC5XtuZ8yIeX7/X26BB27Jb4Lm7RSFG8x8ZjuRfctf1OdKOtRE4
	 j+hoggTtudilOu1k9xuH7PyLRQnQRcjLdYrUAR9YK3YFTtmvKSHOVPYKidGVqv5QwdbPz
	 L8m++ow23IKDwsYIi+C3ZgLMJuiBvkYqeZQkQzrbsqeB0mg/zNiFgA3SbR5j1j945saCg
	 MNacI1dMmTLTo45ifHCLVUx2ww5u/5graw6EbdxEDNqeRtrhAC8ug0xEW0cMFRhANKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Anz+bmKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E32B606A31D;
	Wed, 16 Dec 2026 18:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Anz+bmKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AB51F00936;
	Wed, 16 Dec 2026 18:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446761;
	bh=wF+wBuIzPkyOxBNTqYByW1NlUNtQCtvJOXhFfWRMzQU=;
	h=Date:From:To:Cc:Subject;
	b=Anz+bmKr2QgrZbDpB/gX0cEUYsjyx9cs0xgXUhOi04tdOhOrm8Lr83whpyyODV/ST
	 2PZfS+o1xgOEEdL+d1lcsvlFQNf2PJMpUWai3gQS3XxEe0QR4KqI5SdBySJqNIallS
	 U51WswVJkYwYcNJ5kWr4x4HxP7o51wqLJp0jJlZUJZfNpKKmQxmDlCCO+/0SQRKsPD
	 nSGHhZZ4G0YqHF0GyuCbq1ArWKJ64ct1d1dIkWx9L9gecS65gNIOsFRXGEkTxFJoPk
	 lRVyOsqOElERRZcWaTp+3t7gUc1aK5sbdEU14mL2jsh+lYCTSIqDPngzu/S9Yfes4Q
	 j/fPzCJPPG8aA==
Date: Wed, 16 Dec 2026 11:45:58 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Cc: ojeda@kernel.org
Subject: Prebuilt LLVM 23.1.8 uploaded
Message-ID: <20261216184558.GA311815@ax162>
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

Hi all,

I have built and uploaded LLVM 23.1.8 to
https://mirrors.edge.kernel.org/pub/tools/llvm/.

If there are any issues found, please let us know via email or
https://github.com/ClangBuiltLinux/linux/issues/new, so that we have an
opportunity to get them fixed in main and backported before the 23.x
series is no longer supported.

Cheers,
Nathan
