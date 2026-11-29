Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993743;
	b=1tCQfqWYDmpJ5je4yn5BgxX469j8fs72glUW2fTmB6gPIy+XBvf/6vCw9Q9ORqIoxS7/
	 Xp27W0e4f2j59O3HYs0HVZRtwIMrMWXztS6JUL8Wd0HLzrZP2mDAQqWa2ymi/BV2WnedC
	 7haL3BcdFZ7dYHErBivwTrryneTs6ARc4ujGnDM4bKmGws4JkOnLjfcDC1+T1N29ZogpX
	 p8FXXKOiRsiNCjbzRTxF63RaovhKjtLgcDmsQ5KdSA1FOv7fXjqFdFkaA9X6wqFTUMYNp
	 fQg1BYQaa8QFcGqSaq3MOYnfH34ii1p9OFGJeIKiYWZ+yT32ySOK9iKr6G/aKgC5ZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=moCqXGguquTvcmM/y3cZ5LdsQ4rVKJ1AViANAgzRODlOqjGuozUGZabTCraj9vM93ke8
	 bFk3E/V8R0TQiqXOLvkLKKmgd5yOmdfyiBuDttzCBomQ/0BXOohRQq6UZ4F+n9lxPvtDx
	 UR8dXeBbc99vDiLK2vP6Cm7yk2wxWUiW3O3pmBh/WdjgvvR4e2Thlph9yVJvlEVE69CXJ
	 nzu7EFjU0B5ffo5m1mPt2/lk+rRkKav1WluxcVI7F3h8Y1wKP8eCfUE9Pk69abk496L9d
	 MDHUjNIDIgtpCNK8VHewrrgEXP0BEI5Ed+h6UKfUzmGmljxQD2Hzw6XXMMYdPrIyacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF0YJKog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408A9606A31C;
	Sun, 29 Nov 2026 23:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CF0YJKog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64C21F008A0;
	Sun, 29 Nov 2026 23:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795993742;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CF0YJKogd0XZjj3DV24LmLUsrqYDBG6IQsiK+5nzilCjyThyrhMp2kCr672oLUuAR
	 sBmvXGYPE+z4FFyThDOGMjs5PEb44aRU0VM5PYFEZS3iNszHU/bJ+ozaSXxKFESo2f
	 tWD/Nqhw+Y+3tj++EZeV3dYnsRdEaFrCQW1F9XoTHhcC0F5B1c+G66KWCDV+9mNEko
	 AM5dcRoz4Kz4D61sqK7QHXYGkKNkYIotapEjW0leVdpbmZPK5/8m2plfyoWcDqeGNy
	 OX+Im7RjWBkf7+SEwjvSnY3ZP0feFGfflUAQ9LPLGvL1oOV9lGHw/gdnPJqY74wIzX
	 OS0WTrYWGZ93w==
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
 Re: [PATCH net-next v23 00/15] net: pcs: Introduce support for fwnode PCS
Date: Sun, 29 Nov 2026 23:09:00 +0000
Message-ID: <179599374018.3305.12658787398568569648@kernel.org>
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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
