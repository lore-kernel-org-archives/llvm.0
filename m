Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993606;
	b=WbNZaWeFNlEVaeFU59BTRuRywnS6XmWDlawNAa0KEhlUuEiCnyijLjuC36nXO3I6A+lk
	 JJwwoJDlRAqnzSrEyFiQwC8dpl1Dd9220dgOkBfkiEO1TiX8Pfpq9j27UAewM0aYzS76F
	 ylSkWR0vNUhQrvZQbWrxJTdkw33xqw9Nl5olgMmEiR9HHcjU/DkwmHtusZTtVz80YQwYx
	 CJSlRbL9CjSwHH04QNO60KKKUrSCnwUK3tT/WG2yeEQKihqCxjIow1aPttjl8bKO6QsQK
	 zBAxc7J0nB2B7NTiVvm9OY0ykwCZzKB4yppxoyG84+QmjuWMS/E68fbS2GI7P8s3VbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
	b=C4hlYQU/4cja5MUTBVqLy8y0UF3PiXzG3r9uToZe031H326thL1/yaYYwQS80qCCvgzF
	 YCygCFmfDFKfd6EqqMTNUl1TQ02WujV/nPdmzg6VCuaQ2RP5W5cVyh+H5FTu5/UXk41EZ
	 t+NI3ubHESbYnt73aVcfWdmggnmcNh3X7yuvgsY98WvJDB8VGJ21apgi5doxi9izfcX2Y
	 MuE/6Zjf32qK1gZG+j0JAmNoZj9xIvmnVFvlXIMJuPwiI/sslUsT8mR1DLDwPHJJunjgI
	 09RW7Mw2gCsXtY6FHbfhArufcts3vMjKjlxpfZ0rE47KhFrjse77YWGGEdLx3twHH6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZDowv52;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6629C606A6AB
	for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 23:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6629C606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZDowv52
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so5755090f8f.2
        for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 15:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993604; x=1796598404; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=tZDowv524CD6q2rhOhvQDlxkpAJBlgml+yd08Y6yt1bz3ntYjui01TRwq3HbwpD56J
         drYVIDpOCSPj9v9YTZStJsxlTgR5GrukVXgRzsu2yoefQNuZNY4jfbvL9UJ2CwwBACNk
         T7tF9yTQUyoqVMLCQuAKOpCewJMpd+Fk9KWaPlywyhttqBD57LCzv9l35X+IAGeEQuUj
         2l/601RQKoeRXR6zayexkfOzE1MQplzSvAdK3Q+uTSDUZJjzYh+bSmXg8V0T6nicBJxf
         EJ/tUqKf6glCGbyy7gl32fLJwTx8EJ3nh3d18uNDSJbCYC2AfLW/0Th4rBbV3lR21CT5
         rkjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993604; x=1796598404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FsSgxFeWVQdRl8F0VeFkWL97x9OUq0CsR5wlX+PGnlI=;
        b=uJg4kvpXaWWsRyTWSSxefFXIEU+9gnVfgM8FHB5Dk/FYa58K/l6E0HlJPoULrR0RaG
         vf+XDSRdyV1NMjmB4DXek+mtLQlLXpI+aTx24S4QzV/E7G1BwNqyYQE02tPDyNLhClQZ
         xmO7bsvCwItZDDFdEHuR77ZW3yAWbww9hq94t2N+sCzJYNtbtTa124nTtZyuVJAScwrb
         azpniHVImSxYVZGy7XnA5SfsNg8q2qEJni0vvswEcTPqn+DdSWPaoM3sD+JxQh3XJvv9
         ysAnDZQMj3Ausna1rlfSDkbtXVCUQP4zMlSgtLuvEc0FG2p4M9n78lA4WMRva6uilSZ7
         pVpA==
X-Forwarded-Encrypted: i=1; AL+hErENElAYUM+qjivxi5+lfDMvTPVT4JcRwmW0u0tKbdHXpiEG0Ewu5eayyp1/Mrt1phHhw9ME@lists.linux.dev
X-Gm-Message-State: APuU4Z+tnFLOsXC6f4+ePJgHaVqD0BR1wQZutG32WuK8kT0Dj/Uv4v+6
	7eYru/jByaPlh9HAyy3CIXpcydGZ+luXMRsoyKcs+oQ+/601c1A9w8mE
X-Gm-Gg: AZFdTZcbhTij2vOwRiL8hMVUo20W93hOE0aKjpmfueQXrpKpHkXXhcPhXGMMQ8WBgmH
	pmkYe4t3hhqRZSa9ZSubKoVdnWJ9uw6GaYIc43xbBPmImKHKayIPniFQpftNftyT7Rr+0rMKDqs
	x82kWhKgUqdOzAUUbcxEES1XhZRNz8+aG3/eydH6rhGj2Ngomsf10IZLmwEpZdYWeoSjgdgbgCE
	BTgw0TnUjohf7V5Jex61k0N6ZHtwW/76ol+4OT+xxnoScLL/aus+0Lan4BogsnTFFmV27e2ZCb0
	iKYiWZEfmStVXuHUYsqtsY25/YWBB8A4QbGkrIi7RNl9Q91tDQVqFnKGr2HJRTRFETssU6raWFv
	ZlEK3xz+CIsgq1f/H0bqp1+MooNBFyMsYtGIE4AYjdUl0pYsipALQggmNu1qMrQTZ3MzUxCme8k
	GRtbGhpBwMGEeEcteHWgqr9zznt8DvMgvA5HrK7Y1Oj6M6PW27mYpaNE+J17O8T9VQjaCz051y6
	NbX0eyUjo4UmrObGYYleg0w2IAhP4U7ov8PrVCQ3f3fhzQCmlfy7m2dMwSMhXxwV/ycLkVLQ4PO
	VeNe6Pr3yIfegq1AHiMCki7GlhjS/AU+hHqQ/PmwMCW2kwG/X463YFq2mkgIJhZtG6WJ7s6z3G0
	Rcx2Hd4QrE1XnHjzhcw==
X-Received: by 2002:a05:6000:4024:b0:491:f150:caa7 with SMTP id ffacd0b85a97d-4abb5eac4fdmr64069584f8f.54.1795993603832;
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:43 -0800 (PST)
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
Subject: [PATCH net-next v23 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Mon, 30 Nov 2026 00:05:41 +0100
Message-ID: <20261129230558.612526-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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
index 68d5736ca3cc..835f789b49d8 100644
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

