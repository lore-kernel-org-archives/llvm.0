Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408029;
	b=2+jUlY2Ri9Tf7w3ZonN5NY/7XGP8AgI8KhDXnkTJBKj8XuqwyRbUlGV23rVo7duUFbJb
	 vX1SSR4gDW6Y4msHS4DnXnfGA1ntsLKywSVnXzvJCXnSFnr5s9cM6nYpPErIzAWmPN1b5
	 AZCESi85lGH95x2bvI3553OTAzrzz60dz++WvXCUqMMqvqeSs8hYRAuMws+rxtHp1imqg
	 zhIL595CF8oUlf629SEO18J+HemF7sGFI0DjCcrCbbvk2zBJYd+xhqOwxylrVZ2AMflTn
	 3IEwqftZ1P9KWqrGC9fpaIfnvDLAYwzvtvjnu4yQMf/e+Rl3UHvz1/QLUiGqZAhmE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
	b=4ZuYqGiVQBRj3z+1yIqH0vptJVJocGqWm59JT78Hy1hrNgt0DjxzGYO/xGN+a/wPF/e/
	 fSSRUIr1sYnf7Zc6BQDF8hYMtGOy9gJlZKUgFU/CQDisDVW/2ObP/WDL0nVEzlB0IE4MT
	 DWIL7FLWCW4aoEWWwJ4ndHYV8cLs1q3Z9t0/r0uipr7ibKQwZ/DMtpfJhj0gE6r2WciDU
	 HfQvG5LB3OssePi/GH3jSVlLQjs63LMIGBcg0elkBtS9+Ad4mNteYSACsXBFOix546im0
	 C370MrvX1nwZepbYWsLf9XKVgmUEws6dYbfCzfDDnno8EabM2Gb4gn/X1dN+VDTlaEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2lDpINC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0583E606A31F
	for <llvm@lists.linux.dev>; Sun, 27 Dec 2026 21:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0583E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2lDpINC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso33486975e9.0
        for <llvm@lists.linux.dev>; Sun, 27 Dec 2026 13:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408027; x=1799012827; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
        b=f2lDpINCLx0ErVeZXQA+Iomad7Yy+LnjqXu/lXlYLBchXXbkZzhjd44lTiZssi8f2L
         zWCBdFl0S+sQzy0rSGOVTR1l88bYkj3ZrgUZQEFutKue/XOiP51WU4o6MXdTndERXQTI
         m2l3Ki0E9TaPLblEl+2baDB4sn1iU3IJfrITlvb9+ENsZfwJoibjVkZ3c77dQyhWal0f
         qrGhwzs6yflcaAZUKGF32fd+u9oehNtaBAddsOLafx5fHpTzgWNlEkzcFZDWavE5q85n
         ybutpjALDvHyXC2rHj2yOlJnldWrQT1+5r5IQDB0SyzmwhczXjGNdQwT3HS1iVRsPw1r
         q+Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408027; x=1799012827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
        b=EpN3j5Zfr63csGmp2YpJDlDTZJ2mNbzuN/R9VOnAtihv2EoINIv9WPsEwWRx+IEBau
         9o4nbOalzvdNAW5s3aGufi0Wd0vGufZ81Wfc/wGlC5zerb0QwirDWmPcFKk3POy0GF58
         Q0R9Z2SSVuejX1yuhqrj23Z/r9qCzoNPjnUN+6XNOrGmyJAGZ4ajUlmUYOtXMWmQ/Dzf
         qrM0SVNPq5BI/GQGdV+/+2KYy3qCtiCpP2CQjr73WxNAt1Sycrk0pqu4+Nea3PMU86cf
         XCq1IfYDCT5Xsf1zhWdLHDO/gO0XxFo1pm1P4SkJzNqr52AE5ALwv3JebNuhrJ9YaI75
         1Suw==
X-Forwarded-Encrypted: i=1; AL+hErEm1utwE0Ojthsl4QnM6pa0IAAf8DmpPgk4In2lMkuM5Xx/v7r70c2W5UfJhUC4KZuVtztc@lists.linux.dev
X-Gm-Message-State: AB4q+uGZIBeLW68ojKAYoWC+C6Vgn2dAGzE6rOJBA6ZVue/LqA4f4QGa
	xkjIrzCsgSSEuHmqJgXH90LOO45pCZ4/O5QItgZ73gJ2YmmdD1i+3FTK
X-Gm-Gg: AZFdTZfEBC4bu9ASB1ryLdgE1qLi4SeEbbl1t2N3UyhwhbS6lR1jwKG7oH5Yust7DY5
	KuSn75x6OGbHqhDFzapc5ZB+hPUydX+LfIx/eAhSbjyBlTdsinepGQh/NMYn8MzC/OGLHKrYB0h
	jTrGWhplUXCoYdi+2Q4LuUO0MtVW46+mZirIOGCek4PvOCUfxiN9Itkw/AC6SBsLhHEVA5V5XWO
	Q8YmEP9Xt7TBF9DCkT4tvcyJGNufttuVg444YZ5rxWztD+mzOpRhFkum12m7xUaCivLWe2lnnOH
	EZo+HUzPzCVLiFtL/aGYI2vD0lC3XN8b/nWC2RgsD81YDclkjS6gAn/IRneIAfA/f9m8QMd2wG8
	21WRiUNRRgbWCA0/9v3n0eK81+jS2BuSHiLAB7H9AX4Syh//7wZx9Xx0VsNDp2NLWLm8bUqF1XC
	cMU3teUVGnQZiTo52aFxjyVuzO3tDsndMHiLhkaAD5uh3GfB0fKaJ5o8BJzvQ3KdU1+sJrtcZHa
	UKXvH6uq5LU/4ldRpROZvPoZ7BmrLonHKVJJX/CM3JSRvs26lNkN5EpCA465vJ4YL0WGozPkDWf
	qgGVQHVCsIlDfEWDeJP/XPwKLaLAzpGjFgwR+A2XBkKT6pVpc/TPgiJcQN/sZ/k7j6ZD5vvLpIM
	AERjpNBqE+xlvUdv7lXxEUXR1M2s6ROsc4QJ+U8ZkuIxXhOetFxHC7d4+VGC2PWSWuuDreG3jQj
	uxiQPrCiYKQKhI2xESprWja9BjilGt9mYXv87rV6D1KdEBahHEzbsZHCWvJEgaXEVvOb4KRZyni
	g==
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr37639505e9.28.1798408027143;
        Sun, 27 Dec 2026 13:47:07 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm454854855e9.2.2026.12.27.13.47.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 13:47:06 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Date: Sun, 27 Dec 2026 22:47:05 +0100
Message-ID: <20261227214705.1537-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227193039.GA885922@ax162>
References: <20261226182336.25194-1-pepe.schlehofer@gmail.com> <20261227193039.GA885922@ax162>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Nathan,

On Sun, Dec 27, 2026 at 12:30:39PM -0700, Nathan Chancellor wrote:
> I don't think there is a point in taking this patch now that this symbol
> is deprecated and made not selectable with the dependency on BROKEN
> added by commit fe91e4e9da70 ("ARM: mark CPU_ENDIAN_BE8 as deprecated")
> in 7.3.

It is deprecated, but still selectable on ARMv5. The dependency is
ARCH_MULTI_V5 || BROKEN, and ixp4xx_defconfig explicitly enables
big-endian. The patch leaves BE8 behind BROKEN.

I checked that defconfig on a79543c10b20 with Clang 23.1.8. With GNU ld
it stays big-endian, while with ld.lld it silently switches to
little-endian. With the patch it stays big-endian with both.

IXP4xx can also run little-endian since commit 2262f02ac2aa ("ARM:
ixp4xx: Relax endianness"), but OpenWrt still uses it in big-endian
mode. So I think the patch makes sense as long as BE32 is supported.

Thanks,
Josef
