Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844436;
	b=JL2Y6vX1yi0ORGn2+F/kMTOZeacjtAKvNOANaE6vbAHT996UXQBSe/J774M6r9pehSbj
	 x2bk5aAUVekFftF/sUYv2o+q7MU2ALEYCKpY87BWqpjhEnD3vLnW/RL6ZxzMDTrx6xLaH
	 +fF7k4UPXtTWVK4xOBP4/cIhQQdIVDJwR1kvl0dGjndpDiWG0Zcn13JMOAN9DVhbYiMGG
	 i13c6XoI773LvrKmtgjyDaDKdDoG22XdIO+rn0//gz5BnUPc/d01m19d//+idKszIyRhm
	 YRijU0f7bEnQe5WWpjwa1NJmh+t/cPC4pyiQPrTeg0YRTdO5nwqGoLpto0PFcf7P1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=WYpHnFEBeq5PVH4h5KZZLlzvnt+MoY5BiMBsj9qwQTdSL1Vek9wWxOcndPFQ1oNZJzve
	 aMcJg//4lCKmqhMAmcRdNzDa9pTAqZjIAZt330W3mLxRjTbKfvDujJGCGfA4aPBMYvRdx
	 Gbz6uTd+zgCHZLjZ8Hm13pTo5eFAdSRPXQJTfmfE6BwoJZSKuDQhcWqUwIrxkh8Z/O2Y1
	 WA8jVP9Nhscycns9x+cJaFkKGfA/aB+QA8ugfz8FMlBdjQpYy+g6R8cRVuzLBhdVjFpNa
	 TY0wyCjic3VFR/f/iUJKZK7yn/t/4guAULK8BdkqdLSA7XbJq+BxLXIlW1vkO78/kFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrecGCO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FFF606A6A8
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FFF606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrecGCO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a358881793so892208f8f.0
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 11:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844435; x=1797449235; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=AfrecGCOfjKSjb0gTsXjF8hxkES/cU1F8ODgoUmZDRfYxMwGgg9jIfVFX17O6BdMpI
         2JYwV6ioEJPLFtcmfTbK5ZVB9dYB6EiOVufz6CoQQbgfauI2WwxMOPgePq7QPsfdaT+/
         uDYs05NN6f2v6pcVvJIKG0Hp1XEgM9X7DJfWtjRlXWTeWaBEwrAhcuOUSQaPIskMsxKV
         fy4Cy/SXneuW8ub6JoFRGtuRb7WH1Gp1ShZCjb0ntdTIrAb7YAouNu8iCFUOgkMjfb3m
         WLfpK7WJcm3z7Cl5TzFp9itVxh5z2LoHFN1vxIT6JDfhm8hZF7iv+EcNQ7WpNk40XjxG
         ep8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844435; x=1797449235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=CpiYFYR8RrH3hi+vXz1OdW9CZaiQPd1lh4Vyz3PD3uPI0HHELvPRtcGtElQXYlK5gJ
         DCDZis1DJK+YcvgvR8vZMmOiFFjNHWj8J7YCAZOjiUEbOAa/iVZrlrJ64+p4CsAKsVqO
         oKU6Z6893YiCdjXnl/lroo7XcexWse4yu60bLG1YG+U9apLdNdhWutvdS+UDl6ACF/U0
         gA/OFwaB1iToL0jk/fW2/6FvM4wvt7tbQWRoEbll/X7uBiDow6v2llMowgHseDHSYUIp
         3d0b2VZhAw81RDZRjc70iV6QoOdxnxFZkgWmLiHcCvr80S+3375zEwrTtwjvngrSoOlC
         hOwQ==
X-Forwarded-Encrypted: i=1; AL+hErHwsdOfJ2EjxSl0XodpFysp4OOHtsMAiKMlcQlklb3TNoGL93AWyTQkTva5qyPi9gyVG97U@lists.linux.dev
X-Gm-Message-State: AB4q+uHmyQI3q2IEztIlaPELT4ENVCUt26g42srWr0fXiUlsaD3rYvgM
	4fFKKO63P8XWy9yeKxWoxDo+O292GeNJfux8o6g1LVIkzYB5vcOEJQUl
X-Gm-Gg: AZFdTZeyjPrASH569NOPrApNSf5tjdScUa001KpeqD3Ps6TdSPAGcEp7dkaFmu7xycH
	7FfbVJKjRXS3Cw7AUwwVQgzcJpA0S9Wm3yV8mhfkWkjijvifsqgeXAbcFqxY1G9BQBxFfAa1aC7
	6w4jLPytkFDptbLezE+vG47ALkwNcrAKBBYczt0mvO3scPIVb8njvxGxzVZ13L7Xim5yk1/+R3z
	BGD+AiI/WDn1WDG/rjIl5CS+QzSivyxVXZ2fobICzJrm8KewB/82s7GdWouySkWCD0oUZpC1uAC
	zZqRNUirNau/l/nJVmEUZxvRRVDpgJZlJIWjqOdurWo0PV/04OEwhH+U4gC6oPEtzfRcRVTdIXg
	rZeE/JlHm6M6gBXTKSFTGNoHDxjkavMcAimalXa/ReU/7w0tVucSEqUC+1mEgzDGoOwDx7qwvUe
	1DPZsZpucrVZEWrkyhrE4illNySHsQDVqfDCQS292LDznCJ1O34I7bj6uGENRVUSKulka7rjVjY
	xpnAtRyxir2tMMxjwYBKDif3k//g8pWTcWS3k+FBtnneDjIORZuhKmA9dZKOea5qK96JMW1fjPe
	hcX9pYr9Y0gLLubXiK96m2yoRapcHrJN7J+bJRPtKti9lIslFsUXi6bXvIW5Fz/x4AMuDPE+Jxh
	g5ZQ+tXrdCqCYZ2ppRZdBG7tJKrZMCCFzRQ==
X-Received: by 2002:a5d:5888:0:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4e04daef9fbmr6651195f8f.56.1796844434990;
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:14 -0800 (PST)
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
Subject: [PATCH net-next v25 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Wed,  9 Dec 2026 20:26:35 +0100
Message-ID: <20261209192644.816952-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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
index bfa5a7248973..a642823993c3 100644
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

