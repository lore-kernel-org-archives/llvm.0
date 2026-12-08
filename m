Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737926;
	b=URwEFUo7UN3H4fGJVwJtL51G7irwCXLCggiJzOXlMyVYOIpLz0icUkXTkW/3ywgpVZ49
	 v/nJtYYzzvbICAlIp5fBq6SH2PitHa3KaQVSxsZV5L9V1LXfB8OnlabX5oEVyBo7AsoJ+
	 0Rb7YvyTnk50GI/nF7c3ZITKIV8NqcDLoy5mVTf+3cBjENhpPWW1BA0ZZWfTSDGZrN9J9
	 a4vVsV7OuP/g6B6znT9gplJGGSby7vSVEReW8+nJ5v3BGJ07ewydiPtSfNZfviaa4xVMx
	 ZXDy3zORHWKU2IEanUqC8Wa4+oiz1waaMVV114+2nYsewoOLgNhBmDY4sfgHYbq5QfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ZWaLRTbQmeE3S21PS5DK9Lhpy2JIf5UHhaxjYMGIVLG9uVRIKQMzQO51H+/lIO8RXD2n
	 Yy9pJQ2Zzn99oBsQVCf6AHNeP6ZS4KaTXGK41IquLOgMQdNJdkYxjgSbD+Czm0g8IafOX
	 WlFWZesVFhJdKwzotQaDqBADEcPG8SHUa7j7XwIcQ9ZNEyC+x6xb2gJ0ObVLywFsyYvRT
	 Vxh1mGno7G7Fs3Lgjmb/xKG/iMCSvrmjyiZr7GYDPsYgRpUfnZAenA8gEYN7KmgRwaoE3
	 qY8urgySa+iDymdf69lkjlXXKtmEozuhPSZP/fEYY1aPfAnCR09GlTXjtHEcZlAmy+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwc+DESf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81380606A32D;
	Tue,  8 Dec 2026 13:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwc+DESf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954651F00A07;
	Tue,  8 Dec 2026 13:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737926;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uwc+DESfh+1vgiCKjht/Y0mlwvzt8ipnhIYaGMtg6kr2vjv1kKVlFmgXotzibQWRP
	 Yd6bTAfnE0XIYia2cam1sBZ7J43/Qt/q4/bP1EaFRhW3AtcLFrZcfKaERK+93JCKr2
	 eR69QIUJGBmoXR0rAsl5DvZUP72sYG5XX9qGbmCUlyZsMqmono+lLDn1Eqo0fYlX+J
	 LgYw4IBUElM3uNmpdwccr2VRKoeHP61UM2HwNsdGeXanXDKk2lamsFZtAVCqQGWe+r
	 G6BSUIhXGLXrt7xLtVZXsaiVkt2IE5Zbi4HLcFBm+W/uqrNp5CvJd7Qm2qfQOJM6NT
	 YDES1Z15roYiQ==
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
 Re: [PATCH net-next v24 00/15] net: pcs: Introduce support for fwnode PCS
Date: Tue, 08 Dec 2026 13:52:04 +0000
Message-ID: <179673792413.3307.17587946548136823666@kernel.org>
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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
