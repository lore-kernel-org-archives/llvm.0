Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135218;
	b=f10sUDulfYT8jtSlQ+sq0BVJyPuQAXZ3VHsywWvMzH6Hg8XSgKw/P+BWhiaMTnTBDeyR
	 4TkzzdfXrJR6X5j+DKqyFABq0/5Pw/+WcpbPlXEs2igl2FuRSuEGwzusNqu/os6UxHV9O
	 zJbJ2nQZcDDAeI224tWY2auVkEZLbssOtxUBE7Jn6e4aYqCnqVz+rTSP1tmeMfrHfFsso
	 8KrnJMb+KnHX5g4MOL5kE1ZS26CFYUeo4vsTu3Wu6Gtw2PuJGr+jORRWNd4/E7zn0APf2
	 rHyAkwA/1mNYHy0NxvW5YC2e08DmhR/9c47zsDxp2FlrayCohd4mcH2qJnx/3CV2fqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135218;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ZBBKUTu1C3iJG2nOLPJRkabS5u7Ug8wM/FnmbD2eFS4=;
	b=ji86OnP8MoVH7PGeyD5Lf0SwRV7WtrXxlCGe9xkn+1coZwpDyPEq7nBAWVGnmSi2qKQg
	 ift0w+PZDC7e0TVU+ml/QDlFCXIf7ZcvKLzGatpXWGzJxPA1IkKcmHD9WfQWwZ/3Yt9HL
	 FE/B8TGxKzd8Nns8/iNp+5kRXXifyK02Yw7HIPP/6geYbKePik6eSWGoRqPyKGozGqwle
	 kmDU7901tdN78FLa7RhaxAnlhfXrabJLNbpDQYbf9EVdTnh6nSeDkKulJ08knKitbK1MT
	 gEtaabnxfN6T5UQAZNEusLxMFQgRVHVZFYfQkCsbWsfjsEt3dXTRYIlk55r37GTJn4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+1UmoS2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94236606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 14:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+1UmoS2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21FD61F00927;
	Tue,  1 Dec 2026 14:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135217;
	bh=ZBBKUTu1C3iJG2nOLPJRkabS5u7Ug8wM/FnmbD2eFS4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=U+1UmoS26xdd7cfTJmrHV11rwN86uV3BTUeqBNsI6lxI3cX6VRLohmFLsgvQH9A4c
	 EGvEG4SReF7K2oclVD/NG6JvVDBPKfO3btv6qkRxXJbIm5hIcho/rDr45m5+L+SKFw
	 42wki1oyDVK/c+icOb/1zeJWiELZvifdw8ZhpCUlg+AfBfZJ3b3gqEafmYTchUXDk1
	 f51SM2vvkSnbEpijWGpKriOy3092EVg4vFV1GdtOVGxgw2TQnX2+mfM/ZC/9BIb1fJ
	 WkSpjmgWqVGfpUbVX2crDJNndGi9X3oYRFzWBwOBBkFdstb1VXvKjnOLhRl2+ihgte
	 096do04HL4kZw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 656CE198003A;
	Tue,  1 Dec 2026 09:26:55 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 01 Dec 2026 09:26:55 -0500
X-ME-Sender: <xms:LdkOa-_eUAG3m-39vNY-D5V9tR3HVX_EkMBwFqA1OI80B3Wj95tLaw>
    <xme:LdkOa5h5nNma6NloPo3Eml6_w5NSWhuQYuhkBUrVfQ-gwH13m90RDjq1Ev5I9-zsB
    7_Cjy8TsbGrPStkdCtw5oh82eHjD3MK-zF-0h3s2PgcI9PfCwqdWayc>
X-ME-Proxy-Cause: dmFkZTE1+siiXAiGTwhD0s3st9CmZWEPEr0L+yaBEVUJrZZ+4s40viPbuU0c4pdaxtv73/
    p0RbGDKqKnE+gmaLN58PwF5C3DTgpXKZXVoqnfad+rFNSriH7Ky9jmLXyVyfCeNC5x7p4H
    UPv2+0wKrez/YgXHU6jJk3gNxQ/e57ijJfh69AwEXQsDG99CRp3eaOUWGOQPfuP7O0Nwr1
    pi6CIJDGjDke1hNF6d/gm4Uc7t94G3wzk9kGLdSE4Z7GiGfKfGiodmhuyUgrBlGgkMB6wr
    c1Yn6qFjbElajoaVDg/AkAtmvBv657DS2WP+CtqljI4zAQqpMMZu5gTohaIXNPSltslNY4
    rEvDxCAPHeqd0W7YfM1hWcDpIYHp1Oh13Xs+kwT45mEIoeIuji9AUSkYY/7gb9fzxRq8FT
    q8Liy8MlHYEeLj65cJLwPnKIOQAHwGy6evnvlubYgGvhOIV0dutaWLGj6Ex+om/L4h39Xd
    vCtLPg/0+6+GTUkKO2nYVliXk6tRfrN7NJ+r+ohh61h84mqK9yT7FxCI5FujthKGkVYOBJ
    cvEw3dZ92cIM3OZZvfa+yQRphG9bOiudpv4LRSWH1qKlkGGKRGoubeyh0J83rm+aJG9uVd
    kfVYm7g/Ga02VST0ZSI219BibiEUr3nOPVIIY1mHQvLKUu+rvNjKS9Kk5KSg
X-ME-Proxy: <xmx:L9kOa4k-w1O_4l0K_ldgmU_jsnlZPpBTaovKkfLg8g1_M5NktJL1Pg>
    <xmx:L9kOax4W6tq5sGiBp8RHnEX-Os9a-QqNCcX12G1b9DUMwzqYXajr2w>
    <xmx:L9kOa2i6DGEK5umjXe-rAinHKMIl5ZlMuW_J2Vdyl5jyN3wBUX3gww>
    <xmx:L9kOa2HJLVimaFOkUdEdjHW00L-ezJAIz9gz9ft5GpgNs0y5B_JCiQ>
    <xmx:L9kOa0SiZAW-Cefdwrzd-JS-hVkDvGZ2QB6kB9Ia0_l0hCad_NIFD97g>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 22B86F80096; Tue,  1 Dec 2026 09:26:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ANiK-aqZcWyV
Date: Tue, 01 Dec 2026 15:26:31 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Catalin Marinas" <catalin.marinas@arm.com>
Cc: "Ard Biesheuvel" <ardb+git@google.com>,
 linux-arm-kernel@lists.infradead.org, "Will Deacon" <will@kernel.org>,
 llvm@lists.linux.dev, "Arnd Bergmann" <arnd@arndb.de>,
 "kernel test robot" <lkp@intel.com>
Message-Id: <852b0c1d-957c-4b93-b9e2-d07959d34dd6@app.fastmail.com>
In-Reply-To: <aw7WXAhAp7cbUTJu@arm.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
 <aw7IrcvlNbqt9Lem@arm.com>
 <7ef4ec68-6fee-477c-a270-a3a0eae7bf50@app.fastmail.com>
 <638a6732-47e1-4efd-868d-53e13eaec4ec@app.fastmail.com>
 <aw7WXAhAp7cbUTJu@arm.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, 1 Dec 2026, at 15:14, Catalin Marinas wrote:
> On Tue, Dec 01, 2026 at 02:50:15PM +0100, Ard Biesheuvel wrote:
>> On Tue, 1 Dec 2026, at 14:29, Ard Biesheuvel wrote:
>> > On Tue, 1 Dec 2026, at 14:17, Catalin Marinas wrote:
>> >> On Mon, Nov 30, 2026 at 06:51:22PM +0100, Ard Biesheuvel wrote:
>> >>> This reverts commit dc0a08394804 ("arm64: Work around convergence
>> >>> issue with LLD linker"), which is superseded by this change.
>> >>> 
>> >>> Reported-by: kernel test robot <lkp@intel.com>
>> >>> Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
>> >>
>> >> Is this happening with your efi-zboot-elf branch only or mainline as
>> >> well? If the latter, we'd need a Fixes tag and cc stable. I'm not sure
>> >> what Arnd tested on.
>> >>
>> >> Your branch moves the INIT_IDMAP_DIR_SIZE and INIT_DIR_SIZE reservations
>> >> inside the sections and they depend on _end. IIUC, they become part of
>> >> the section size and moving '.' backwards is an error. I found another
>> >> report on your branch, not sure it's related but it looks like it's
>> >> caused by wrapped values:
>> >>
>> >> https://lore.kernel.org/all/20261120005637.8iy6yHZU-lkp@intel.com/
>> >
>> > That just happens to be the branch where it was found this time, but
>> > it is not related to any of those changes.
>> >
>> > Arnd's testing should be entirely unrelated to any of this.
>> 
>> I double checked: the randconfig from the linked report fails in a
>> similar way with v7.4-rc1 (but on a different symbol)
>> 
>> ld.lld-22: error: address (0xfffffff882fb4000) of section '.init.data' does not converge
>> ld.lld-22: error: assignment to symbol __init_end does not converge
>
> Thanks for confirming. Happy to pick it up as a fix but do we need a cc
> stable and Fixes? There's the early 0370b31e4845 ("arm64: Extend early
> page table code to allow for larger kernels") which added this linker
> script dependency on _end. I guess we could also add dc0a08394804
> ("arm64: Work around convergence issue with LLD linker") as we are
> practically reverting it (or just mention it in the commit log, as you
> did).
>

Maybe Fixes:dc0a08394804 so it gets taken back into v6.18, where it should
apply unmodified? We can always backport it further if there is a need,
but that seems unlikely to me.



