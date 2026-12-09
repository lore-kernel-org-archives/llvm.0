Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841181;
	b=b0sNhiSyr8v4Ajb4i310IqVl56MK18QZtZuPexT2fkC5/mz34XCJn3bvc4/zbqG/0IAA
	 1cvazgMLbIv/f4LVEPDAvDjYi5nXGvVaUK7py3DUzBogzVr3ngGdpzQPigQLSrQR0gdRv
	 X8N+8TrANcZuV5bPsLUujhzix7tFqH06tv60yEbvul5kGD8c7RB/YaTbaH7MiRyJbD+FO
	 lo3rq0BEP/fRhEYVqqLzA9/fjckRag77JhYXMy5sljoloeILJMO8XkzJmK3IAKQjRv/o6
	 l2vpb2OshwNdisgeeDEDhTSK2gGe8/H0FFjw1H9FRaUcxrQyy1xAUQ+ubDuB1QkYjbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1hYVIi+wgT7vftGkf3j7yk/K7ylO+R9ed2MxHmbokMo=;
	b=uvMhZ/Ju1mGLeIzNSqaASvhyh352sFGYQTxItswBrLnH50I/MwJvau18juDdqz1dep8g
	 UZDtPXbc5EpMirZTwHTO6KNZwS3LLD6UYy0jFt7XXW0VKgIq99Zx32tCunGXi6BUmXPRe
	 ZFbWSwuEBymDbpo0ZpnA7k963Q2lI/Wa3SALAyqSPN8igE9uh6hk69ym/cm/u1+eJZV7c
	 WPRzRps9yfhq7Mz1Bw0SjHpKaeUR58A/reDlS3lBrO+qt7nQHE0jLFOtMhnVTn5iJPH9+
	 F0LUCfR9JUGKkO5klFZD5YRFp/IBORIx5l7CxzBe/T82fH7OYkmvaRLbIR9Z7CS5Rkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoC0VZl3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0C1606A334;
	Wed,  9 Dec 2026 18:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoC0VZl3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C651F00A06;
	Wed,  9 Dec 2026 18:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841181;
	bh=1hYVIi+wgT7vftGkf3j7yk/K7ylO+R9ed2MxHmbokMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MoC0VZl33wn3xViJ4MkjUdL6SZ8khRha+qXi0QfXvaN0r2lkbytApYsk15v+W0NoY
	 YtVgMMaiAdBkLYqItj1LJXLstZrYNKoROLtANWblQYS0cVrSOFPUIqlQ8wOegIy9ML
	 KkSLq67+BTfdgQT6garW/lcoUbXm3ORhaTEB8Ru26V94NVkqd69iuKIRmfl+o5YAFQ
	 44XZBdAOkNsGyR9FpXDup6VYNFoPxRWXDKShXEFc98NlMxSoM+gImkHB6dgSuPB3H1
	 YrIaQCi4t8mHB19AIvJv2cbLNoT1s2qM2V1MV13Ljn2dx0ToUHrBbAy66vxo5JRR//
	 0zdp6dPoEEeUA==
From: Sasha Levin <sashal@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the compat vDSO
Date: Wed,  9 Dec 2026 13:32:58 -0500
Message-ID: <20261209183258.874429-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
References: <20261209092740.1055831-1-fuad.tabba@linux.dev> <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 09:00:04AM -0800, Linus Torvalds wrote:
> It built fine for me, but I guess I don't do the compat-vdso. Neither
> of my builds do (I have both a 'allmodconfig' build and my actual
> config that I boot).

arm64 defconfig with LLVM=1 is enough to hit it. The six commits were
committed 19 minutes before b83b037f934e ("Merge branch
'ternary-nospec'"), after -rc6, and were never in linux-next.

With how much you push back on last second commits in our pull requests,
you should probably avoid them too.

And now that you're developing more yourself, how about a next branch of
your own that gets tested before you merge it, even briefly?

-- 
Thanks,
Sasha
