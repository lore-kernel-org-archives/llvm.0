Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408976;
	b=Ay5kTrQcYSNtsWem65Dn5LG8VozAyAaClFv12LxRSukyPHDLAdFA4el1mlYzLvvo+CAw
	 HHeEOExJeI9r+LCXXxlWU/v1Yf971563QZlSJesyh3YqKK11erDyuRk9jpiwLROoprKDC
	 FnYyjc3A0BHHrgpms3Fa3X7TZlZLsLxX6amHCs6YwO1F/ED4fAHwwfIkgg6fV3SkEW3rT
	 4hWaPaKi+fp4G92BdxrG1IJFI5pPkSiseZ5o1XaME2I8cIfAGy8nI01YPNTevEpyRjHsd
	 ssP/JCQCN1lCrPtUtOh87Si1bvbppglhtxgwaFNZOCfed8LDD6jaqE5HOjV9GP0eQsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AKAYvqux3brP3+AnjkL1Cm1Wbe3iuSzlW4DjJ2QLMUM=;
	b=1nUGMIvFFodr15wzLwTRKBfirZbi4UFp1V1jA2I+BT6vcjkXLCgK2kJxEYN8v0nu1wuH
	 fTSi9K8EoZAJmX4hUe/PJi1y4GI/BSvuYl0e+hHAikW6Voi4E4nFAUZbK+CP2rGdnNNyK
	 g1is5LybbDBx5bUPJ4Ccwr2ReCfFPOgZgclKMQmkLsh2HNBrKb1+9K4dieWk2Bcpth9KY
	 gSgv6iNnhE6i/uUmeTjbs6SfOJjfLYfiTFu3yfqH8G68zcasBW2txCCXMjyMSE6DCnca3
	 MFIEFAV+LqY2XYoQiLlAxYH0NAv3n0NEOD3czRNwI0p3H8HOarvgkGgkesr4eGFM6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1tXcEs+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82EA606A31F;
	Sun, 27 Dec 2026 22:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1tXcEs+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E49F1F000DA;
	Sun, 27 Dec 2026 22:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408976;
	bh=AKAYvqux3brP3+AnjkL1Cm1Wbe3iuSzlW4DjJ2QLMUM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F1tXcEs+MTIg9t0rQ8NgA73DvE6PEX64JmWs2Do07+j6Xx+AkMs38QIdyT1BNB5yV
	 3hvzEllleM6xjyDYkpMtrjPCR9stw89YLFGtPtBGtz4Ob2B/kFuSamxRirZfEDUEgo
	 XySziybXbcMyfx1EkyEt+jjR7OWHyMBaJjtvKxCnP/WbbjeZ3zMZdOtgZSCgTPwzyX
	 ixPRXTHcM59c8D0dLAWjeE8S60cEGZsmzNvM5QlY+ev1dxMFhWAPRdpT/Qmj8L7zE3
	 hMiMs0dm4k/+K321Xf6xirIHzm+zO2QYcXtSx1Ssq6A0OuuPIQTHwObCgMoX4wqNl5
	 94ZQzlmRjeAGQ==
Date: Sun, 27 Dec 2026 15:02:51 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Message-ID: <20261227220251.GA3036516@ax162>
References: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
 <20261227193039.GA885922@ax162>
 <20261227214705.1537-1-pepe.schlehofer@gmail.com>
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
In-Reply-To: <20261227214705.1537-1-pepe.schlehofer@gmail.com>

On Sun, Dec 27, 2026 at 10:47:05PM +0100, Josef Schlehofer wrote:
> Hi Nathan,
> 
> On Sun, Dec 27, 2026 at 12:30:39PM -0700, Nathan Chancellor wrote:
> > I don't think there is a point in taking this patch now that this symbol
> > is deprecated and made not selectable with the dependency on BROKEN
> > added by commit fe91e4e9da70 ("ARM: mark CPU_ENDIAN_BE8 as deprecated")
> > in 7.3.
> 
> It is deprecated, but still selectable on ARMv5. The dependency is
> ARCH_MULTI_V5 || BROKEN, and ixp4xx_defconfig explicitly enables
> big-endian. The patch leaves BE8 behind BROKEN.

Ah fair, I had misread that as '&&'.

> I checked that defconfig on a79543c10b20 with Clang 23.1.8. With GNU ld
> it stays big-endian, while with ld.lld it silently switches to
> little-endian. With the patch it stays big-endian with both.
> 
> IXP4xx can also run little-endian since commit 2262f02ac2aa ("ARM:
> ixp4xx: Relax endianness"), but OpenWrt still uses it in big-endian
> mode. So I think the patch makes sense as long as BE32 is supported.

Yes, I agree.

-- 
Cheers,
Nathan
