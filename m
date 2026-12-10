Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906117;
	b=jFzEy/Gxwd3twzF1phQklhgVbz+h4HJs7mNH6sGIspZkfzVDPKwG3y+tbSMHLeCl8R/2
	 XK5MvgRvfVYuovw3aOwrV0x3i0V6DXZF6mPD65QRXjhqWLkY4Hz96mJaFsV/yGhjKfHIk
	 zjRLKzH6cCDsSJx0mGY3v0XoByR67mz+kQFF0Vo+5G7+iV/EnI/4G+uVDCbnFE6xTYJ6o
	 9WRcuMzrYdOOHRWIwKp/2JQvT5y7YSgHKsFTzpv/k80eY0UvRO5KGb/PMuDy6UTTsxeIk
	 Y2xX2FDJy1OU8VdFu+81fXpxklPln4BS1AqSBGnv0+8P78w2OFXO6iefBqc/uxmRQeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
	b=BNCHi7hK41t8oG+uSUaHy1TlFjaPgmWxKti145Fi67Jtp+gSiGD/boDhdgVCy4n0voUy
	 X8whVt6GCnsRmZdFNakQYjTypWryd0OEx2RNuV/09cmCfCUf1N+ER5QkNqI3/TaXMoEKf
	 xQSR+AIsbwze2zwmDHreYDCmw1zwIhsoB2JBHlegQU7RMVhXSVkPuiieOM9wRriMmYItP
	 xDTbkybGfrtU0ZQR5vSleN5S+AXqoU2TNv9RDaCbB+dxCShGiRCGv6BuoTr+ihOpyMocm
	 XvLwLZK9t/ZfDghc79djAO0AJ0ntWchkWmbTcnE1B/VZSBSPX+kGaEAm1j8jEglQuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvR0JuQc;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A22606A69F
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A22606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvR0JuQc
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1718089f8f.1
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 04:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906115; x=1797510915; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=nvR0JuQci5auazXWL4KHvUFXOKvNSVGtUKh1IMeREa1gzngXd1spCUZleQVLf2tPlw
         tq/8Kf9ZCZLJZOFkQbEb3VmugKk5+v7+QZcQFhtS77aFPvnaMmGC76DjI+TaAcBUcn/8
         m8hPBOMIodT73u1pwOQWQNBWY/vb2fDYcXzPLkR3gRAW/7Nw76XFL2+VIZnuyctgM5+A
         NZvbisPb0KtXbOUQVR4/GJ+vqDJj5APfNSkAE4/X17b814UIUE0zqXhXy81cTuhHHnkD
         G+0O7mKruLo5S0Dc4m+KOod5mbP+uH4yJkAJTrFFDpO4laiYouB2bVuS4E4YuVa1FdjX
         q6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906115; x=1797510915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YgAS0VzG6AX+u9Z1FRk/Z+rTgiY5oDDso7nWGeXsOyM=;
        b=SQ2CakT6POyoAOMYz2KaFssu7mDhlekDU9iBBjBVrvXjgplCZ+Sl8AeWtYWCa9SYJx
         rjvtC2HQnUAkWA7IPpnJTncbYOCHalKah6I3skOl6qayDDt08UwdHlOFuR3LQnio9v5P
         wBYOlVSAKQ0VDOj1s341Z9t7g27epqFGIJLgzys6o5G4oaWSiRkktZNFn3vLAvEhOoZL
         I++q+Tg2F5W2f29KrWUTwUjmbWC680ublFSq84pX/YJ5udK2mia8vNxlpSC2CVcWBVBh
         VimVee4qly6WCQ857BTGnI5se4v0kxURttr+ibc4OCXPMVAH8CdWnwO/Z0yb0RAKWEvK
         5VdA==
X-Forwarded-Encrypted: i=1; AL+hErETTf9tmtiUWt/VNdKEZIBQjg0kPq8cgxlK70ugRi5Ag+2Yx8C+0URJ2TTjR9VAUKPyYYjg@lists.linux.dev
X-Gm-Message-State: AB4q+uEQQBC/fojWyEMGrZuVFB0+1sDXDja3XDZjjSVao8elRVoynLu5
	cW5IwWmy8ZaAG959JyHlJX6nqDgwG1PH18Cl/nThLeSBbUt0C+AUPvEv
X-Gm-Gg: AZFdTZcuGrJfm62qBrCiKqCFu8wIyG+N7UjFNfLSo8/wXBPSVhCR6BstVE0mC+o/Ys8
	2B3TNgC8vjGelINdT4tyG4aeHDz/Y67ifZbEaj8yRjeBSZb/DoNit8myBgRwH0zS8zmmqg4u+kA
	NaHBCQ9L+FDKIbpmIHSpKKh1K/qdt5rfrdPcl7A2snKNQ4bflibhm8Oanoc/DYwdCBLW5Mb0Eor
	8ROKiE5jcbaefwxMslnIb5KVXplH963WKUXNWpyCwRU0oPD2h52mcnbio2xMt1/sqo53FZs9wZW
	FzWtTloxg8fvmWQWEBbv7YUlfw0azCl/wAwy7Q6MFIdL2UJZjBpT/GwnE1fLmErmvBcECibRuKE
	6vX7E49sUzEXSt0Us3lmypo4ynLvbDsJ+AIKmuBZqMTuxe9cpHATEIXxASAzDM1TDBBATjHwq+G
	vUxsKgJ9K+/zd6vjPowmCdtEAOvhhq0oVUaOInDKZ0oAfNAPSIZmylUMJRYTJ04cvxPbtFCk/wC
	KXqFYMqf9Qdv/63wC/GboyTUgW4WvT5of9t3/uLYxprqvbCjxUZLA7QX95oYuTn1yI+lZVLbweD
	xaRWSp5FJLjjkpXGqI1RjfmAckZVSKFu44xaETPEHal+Op/QvvTZRGdqciFjcU+viMpoU36n46h
	IBnBc7bKKKvij0b6hjVUec3qggs/yQcAIvw==
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr9913558f8f.48.1796906115067;
        Thu, 10 Dec 2026 04:35:15 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Thu, 10 Dec 2026 13:34:38 +0100
Message-ID: <20261210123444.1105789-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

List all the files of the Ethernet PCS subsystem and add myself as
maintainer.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..ee75f6acc2a8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -10036,6 +10036,15 @@ F:	include/uapi/linux/if_bridge.h
 F:	include/linux/netfilter_bridge/
 F:	net/bridge/
 
+ETHERNET PCS SUBSYSTEM
+M:	Christian Marangi <ansuelsmth@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/networking/pcs.rst
+F:	drivers/net/pcs/pcs.c
+F:	include/linux/pcs/pcs-provider.h
+F:	include/linux/pcs/pcs.h
+
 ETHERNET PHY LIBRARY
 M:	Andrew Lunn <andrew@lunn.ch>
 M:	Heiner Kallweit <hkallweit1@gmail.com>
-- 
2.55.0

