Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693867;
	b=QYnMRbGOg14SIwBkPgNkZn2oz1I68IC4Gmezv/mltdeOmPkdAdZWxEk/mJJ3RYDmO6sC
	 P7o0n8Z9p2kyHw9yEF53tIqzX6Te7LHsyZIDEBollpP8NnB3D+fkG69avYPLaXgXiTx1T
	 9C15eSUgEQmHoUmAiJsD4x+drwiXFfnXk+55m3/K8B6MQ/XmXzNA8toNHn7J8iBXQ81Ji
	 VyBXk1CBL8BnPi2UXiFi97ea7X4Mei8UW58ez5yzK7JhbGODXKfyQA0PwRmH4KBmYz4rV
	 r5R9DYiMRnbpn6B+l2jQMPfVppwarI92kavvafjpkGBCac7V9Jz7sB55lOkTxZfNkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bzQGnwjy5Nw3gpK4BiFUfuxx4prS1gXYNzoDVxFNrcU=;
	b=4eDAVftf1K1Dx2ULx4TMZJFxTs2JfIe07coOGZZEfV6MUhXCRWspW6zaJb+MMcZpIsWE
	 rep5RBUKeNP/z4C8GLBC7kCH3ogycdxwZWqs+2WAccJrNOCqc75oVJtcZPCNLgs21NOfc
	 Wq4zz3TRqQ2AFxc32DVAsG2CXLwIF9P+nQYF0/paJ9iGkjZ3pAbxN/2/UNKXxF8SGK/Zt
	 2OLnTfaLn+PGJOD9cBj/3IuoI98EU5tZfZFAhFV3bdwh22E2+apuG6aV+B8IEAk7PNAjj
	 V+Gdk6V/RbHpWpzVCjplLcyzRnlEXIm6wp82pRFEmUu5Tfr+LwQQj2AGGrpSMvv2cRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAazb3ko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B833606A32F;
	Sat, 19 Dec 2026 15:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAazb3ko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC611F000D9;
	Sat, 19 Dec 2026 15:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693866;
	bh=bzQGnwjy5Nw3gpK4BiFUfuxx4prS1gXYNzoDVxFNrcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAazb3koSZBQLFXvaveItYWXHEAqM8R4cSx5dutjmgOuB++3oDEyV8EGqDNuCYh0e
	 M7IojLCNfWFg7nhreaa4vgmS3o7YE5Far5TW+4rLzYjheVA8nsxVtkywN9TBunYf8W
	 fUJXlWYjrPlb9uMLSkOlBXg4xKo3D8WDGJ9PI1dJ5Klwz+Qu/+19ZK/BGWDWs7NamV
	 Yc4ODWyvvyOSkahFgW6R52ZU+xEl18rftueFaS23Cx0UwBl9vFUC5Qt8OhoKBjYUf8
	 g/t0PRtVkhbRj5FY7EsQjE60EveruRjYcQnUtftHWXBAA8c+LqtoCWaJdjak1CXDG1
	 3U6TMeY69FA3g==
From: Sasha Levin <sashal@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Bill Wendling <morbo@google.com>,
	Chuck Wolber <chuck@wolber.net>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev,
	Marco Elver <elver@google.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH v3 11/19] objtool: Point the remaining coverage accesses in noinstr code at a sink
Date: Sat, 19 Dec 2026 10:24:24 -0500
Message-ID: <20261219152424.3772201-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203094731.3062999-1-sashal@kernel.org>
References: <20261125020603.3934222-1-sashal@kernel.org> <20261125020603.3934222-12-sashal@kernel.org> <aw_HdaWNvTi7Bn9M@jpoimboe> <20261203094731.3062999-1-sashal@kernel.org>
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

On Thu, Dec 03, 2026 at 04:47:31AM -0500, Sasha Levin wrote:
>If you're OK with those, I'm happy to switch to it for v4.

Ping?

--
Thanks,
Sasha
