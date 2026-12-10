Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906369;
	b=osnJtPPlBtawKSBs67/d8ihIFkdqs7mk1POIJmwcy9hQA6RVPlhatlpuAKFMshE2pw89
	 +K4AtrUsvlpPG+P6L6lBEw9P2DSTI280ErB2KmEPKKGUrfd8LjjWSTvS2Fd1Bg7zUUSF0
	 AoYvEH8sxSEN92FofJBMqhocrCJYqxuWrB2GkBTF4Gw8c8S03pzc6p7OkSsP+xrqReU8L
	 7ntkAcKyEDEH7lQqgb7mwXKzBmM5sSsU47ysWrjOX4pJ1pWZC/SgXve5JNHbE0l+/baMk
	 ub5Vx6Rc008fp+QR47dkGrYCRLkCwvSp/SjyZURlpioY8NwQM3OxMQmCyEE9MtWJwFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=lINOX+5pQqNS098r0251XMGHaSsb5tNu1h3bocipobvUnsNBJ9s/lv1fBdzc0IR7b4iZ
	 0Q/aAYbbA4pJG+Rb83k4XOve6ovlgwb5OmUxj+dgyB16La0eP+DYElIEcUU/iyseN4PPl
	 GUEdZ6WkANhanO+PIbeDt+URowgUeQD2JajTzMJNqRCsOLRCDMDRawVzq4RudV2oolc5c
	 Kukore3KvHZkuwja22+euNZGfV7GbuttPZofCoGRyZWgIzg91z/SCDo8bQlj04ah5GRp9
	 qrx91kM7MPzqocwEITDGXPKWjHwaLdAEM5XKq5grsKlFPYg4cL86EeerjmS8R1BxzrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeTQgEC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14D4606A31D;
	Thu, 10 Dec 2026 12:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeTQgEC3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F751F00936;
	Thu, 10 Dec 2026 12:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906368;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VeTQgEC3IAjvZvSOuyyV86yUDljgI/LlaXuBrIjMvA0gaLA/8P1VghRFrpCRpKzRD
	 i/t2uTjXNfEAJqcle8OPIY8LxanN/BLeMIIQwZvQCCdvBu/hFP1+7rDPfUIpnPhWnl
	 co1Ouf7+modH5uk/iPgu4V72QuHhg6saswnbhYsgiIkrigEcM5CC756Y+Q3oGlXuGq
	 7BDuMtFkYICQMWajvvoPzu9QxhinfN0raoDlqW9Sb8rxjRzVa2bloFfkq4UDN4+uHF
	 chCDsshpbPGRw9DFo+D+2tylVjBk6okGR1QgFVRIUTOxzGd8zq8AbfA6X9kmfdcasP
	 jMB7PIOmk6/6Q==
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
Subject: Re: [PATCH RESEND net-next v25 00/15] net: pcs: Introduce support for
 fwnode PCS
Date: Thu, 10 Dec 2026 12:39:26 +0000
Message-ID: <179690636660.3307.2790825256657075945@kernel.org>
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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
