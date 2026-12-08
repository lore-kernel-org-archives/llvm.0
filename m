Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737794;
	b=Lsv9NWEfpjUClk5EL0pJr2Wu13PlO/5IwzuU/YMoCCNwLX4+E9YabNk7wgeDnO5aEjr5
	 acv9TKQb/T+RibXYr/vuh59aYtUlpeuYgzzGsOYqmhRDqoZ7ISkJRD9fmHsYP3B5suasC
	 aXzGl0YdiRf6YBPmFnh29/4dumwQnesVmCC/Mc0It9nrDF0Iorg74w9wiPOdVfGUcYOJt
	 skyGnx10Q44330mstdnY9GeMO+bHjlFwnXEQzWl7fB7p47SDYx4Tva4W40ulDBxnbE2fM
	 LCoRqTDEkMWXMLGR8YrMeuHB6aEsKlN0BHUVXxwsIwShATCCsqFvTwS/XbGDfXrMzWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
	b=pBVK9A409Y7XLYnEETAq9P8vDkSYXJ1QjA7DBrAY4FS2ER9Amxc9ujPE+OJ0TqDwmkHF
	 d5DuK7fiH5SkNbAHT441xznrnPIYRrXdEhC6UV+rvGUupzkCDHWnk8j2u/1pk7BfkYDJg
	 0JaDlobQUBxN5pyfA6MtoPPWZ/HuPUyF7zPZ/gdU2pJSbaOEjjmz4KhfqHkt26fNHvMDB
	 TMcjrB8i+NA0i4Q//ffoYMEYPgUMlsfHjtvRrs5ofNNgpWFDmVFhW7xzN+HcTqhDfKCYg
	 bCNBrubz+AsdP6PoI7q+cZj2tnOz+96ZpCBNyyyv85HCpz99Xc3qzl11EusNXoT8NtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cv3Pi3u7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBC7606A6A6
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 13:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CBC7606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cv3Pi3u7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso40887735e9.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 05:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737792; x=1797342592; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=cv3Pi3u7XwL+KVIDI5f+WmQxTr35jLfyxlboAQ48/1NPudmCF31gD0S8cn4Iqcaje+
         FPmMvc6UTxOXot/l3ac9NlNVkuXOu/PUU0JSBnxgyPsYUK1DFfWFBJ5TzUKE3rSAV+No
         mJHRyv9a5oKfm0hLitwjAq3IGs6KbU32JxQetYvR+/z56M3GrxzZnc9iQ+1+sxvbF0PI
         EH7B9O3n4LXhHnoPZ5djyvoghKd+i1ngvpXUUW49njrTRDx75ImkIoihNsMLCNCDx3bM
         LjgIauytO+esmZ7S1VV3k5+Pu9RGvjHdXoLC45NM2IL8dzJ7un/QzeebMLIHqBbMja4K
         rarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737792; x=1797342592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=claaAG3/qXAvQidBhXpGlDYiiSxyGzYAoE9VNMc6rjw=;
        b=lfcWHIBKkkKUnwmrobro5tgbzip+pqAz1wi5s7e/ADxJoxY9Ei8Q/vBZTP8jhXDnOl
         1Z4Aiut00n0z9cWxl6UWu348EJvx6v86YhO/FHKf7xpcHEdvxvHDEjyjYXfWDmCkY8Kd
         IrpmKqrCHCFk0S3iGWWHWGJsrVD7Slg6aBG5lxnO71KYSvrO8emkSiryoJ3yh3Jh5ka9
         p//F0xHQl4imRFu4sEO58jKnh94kczXXQA1g6euWYLL/6eChPrcWT7zJtBLnEn+pZOnO
         1Lqr05uxgHOZl+wSyo49oEKNeAfbNJVUCRu65CsC5qap6C5oDyqBICT6FGMWM0+gwwiX
         UKVg==
X-Forwarded-Encrypted: i=1; AL+hErG3pkllg9rO/xVQruGiVBE9ll5taKzItffLssIW1EgmtKCA7XYR9Ybuu7qkI6krqMEPwUNZ@lists.linux.dev
X-Gm-Message-State: APuU4Z9BfbDgiMtzmS8Sslc5GlKKUuqXy3o06S0Ny5lcxQddBzplJr4J
	2f1MFecUw2pZIsnorJmTWiJnPeMnf4MYDXHUn0GRKeBKIwkq5FjzWYNO
X-Gm-Gg: AZFdTZdHAzH+vo0nBEhFYHn5X59dtXuIP6hxyVZqyB/22pHQtLbbay7VBGL0NxUu+px
	SvYCl17RILoZSHVMA4f6629s1tMRGLiUhrUcr6+7TJHitZAEn5nyRrqALDeVitNSPwEpM3G01XZ
	hZKxSsb9zhtZwSIiuetTIqO2ZhJxc6+p2IfHT+q9hChxodKw3pozcPfIwtiKw+Xx6UmJp3ijcuA
	jt3/VEg4F7IDkFTEfhCwqXUFhEl6x5a7TJfHhkOpkR16S15jwb1gXsWhohZPp+ToNoBJZBOs9xa
	8MDfG8af7ZkpYabNyNWNFYAaBltOMklAEl7WeXNrWtd8gFNuG04Lyzud4RJ/UL4U6kymhD2WXJj
	sK80VBdRnK8APXkdbbXIN6geu0KifdScntOjh58fyRHKCAYgvWCZFveFf4yBC/iiN/L2Syjw+AU
	64SVv1JNv6AFZbR0mnQMD6C/sVymzEyWYtNc9D9zDvdbsr/1l3vQdeDW5wwfcDHwoRQOO+cSvtf
	mQp1X4Dcp0wn/4FppL+9g6PQ5r9XWX/kgjhYYqUPOVnMpiM97um6cq5JUV9WxmBSJRxycgGKFiR
	vMnOgcteDaPue+LVfMBDgBW9sKRpkY7zUeh6uGdD8YLMHjOqXfLrvbcji0z23OKmtbACnpaVzv9
	p1jT4g5M1jliJ2EIMtQ==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr259866225e9.22.1796737792555;
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:52 -0800 (PST)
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
Subject: [PATCH net-next v24 11/15] MAINTAINERS: add myself as PCS subsystem maintainer
Date: Tue,  8 Dec 2026 14:49:05 +0100
Message-ID: <20261208134922.236684-12-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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

