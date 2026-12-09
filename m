Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844827;
	b=GGz5cgF+cmu9rgWHPdoNcljPE+rM6CBEd4i/iJJHwsdzKhE8abTw9MrQ65rssnOTslB7
	 dO6s8npAacWaQwVrHYCg6IHjwqfFG+G6NlH4SgZmhc7bKJZ1HdowgYahFuTo7LNGgAERy
	 WbZqmaLQHjn9VpOCkbxmIZBqO010uZkVPo7amC9GWEXLolagAAoMMqJ3LUkSCdx2UTzQJ
	 Yw6SLPOQNc+zEsSxBRnm0HBpBdWfQzjwkd4LHOSuarPLT+RW3cfHjMVit6YzeBuO3Pz52
	 Ua4ZBIeAjcr8w51yLC/8a81ev/J80qN+8qwnnKb4GN5xMnLNaq7nLpUGQNX7Po/IOJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=GKgWdRZsu0F5CMwtKA5+BsAPzw1Zj+5NOCLgvyx0jSZCGFtdV93qL53SMliwFTwGIU4u
	 KnjW0HG4z/w5iHpYdDrhBLivzSb3b4nvLyBxsK/86JqjxYhrAEdNlbWiIeHFhufYqutBj
	 VihINK1yjxdelHiHQDWyKbv1Sh217mYE5gsUwq0ViHGrnefjlgN7oow7z8yWT1p30H8bL
	 RBIflvJQaBpZsy25CDCfX7KDTRe7YQQmDEL+dIEwjRihSEHlTTYihFA/63FSKJYKDkqcf
	 bcTZPH2fEFFl+Gc7f+Hq006cFIxlDXyWI6aqERu9zfguRn75Zsh5IbClrpw2ndAVcyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de8loQDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC68606A31D;
	Wed,  9 Dec 2026 19:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=de8loQDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E24DF1F00A06;
	Wed,  9 Dec 2026 19:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844827;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=de8loQDimiXt1VttHU35/eOHDAQ6y9qUYj+fFmRoD3xtzCj2bmabAXQ/X7JSm1uM+
	 362CZOO9Es8lCwY1SxBryeZDbF9gDdq998Kz/fBuQrLFKglgRnvL5GZv9m+fQjUXp9
	 4ANpBtSSeW6dgeyzIkw43MX9QZ2gws+qYbuxhLUgbzf+CNKSeiNfdMYHzOwvRgcnft
	 g5aBowYLo9Hx54rdiat3aJb6KvSKPReGYqATvsxsMOfrxprnF/MJqmCfOzOn39Y9sp
	 Q/FA3hZYPkCbkP+eeQ3R/GaeIaQtEh3H6U/CaB4tlSu8RxshSQlpRHZA+nRxsK6xol
	 sHgp5JE4a8l1Q==
From: netdev-bot+sinfo@kernel.org
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
 Justin Stitt <justinstitt@google.com>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, llvm@lists.linux.dev
Subject: 
 Re: [PATCH net-next v25 00/15] net: pcs: Introduce support for fwnode PCS
Date: Wed, 09 Dec 2026 19:33:45 +0000
Message-ID: <179684482546.3307.9219086892578048063@kernel.org>
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
