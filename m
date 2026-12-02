Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204205;
	b=Eue4gfahgBXOOsXT/e87vpz7JAlwgDg9Hlf2Q4IxTl4To32yPtnVzV7D7vU9WmfuDKCT
	 9BbcGvaZvqEVlYW3Hrh0KV+EkJQKsb/av8Ipz6EoyHM2GeKmqsnQ9sgdXbudeLD7a0oUC
	 s2E36H5ccZx0nfoMN5awC/JmCYzqA6cWWuT0Vj85df9bjWbLgSBcgfnEjs77nt7W1g9Pg
	 kfVnJsaLONXK6J2xyWclXRb0iSLO3wM5Xy+CEx6p+vomUIeJfd1ildOmS+3LTDL7Jy5vJ
	 npFE3zSRuPHXNXBK7+siC638vAtGaPe/JhVfuUl6OSklZnrsAmQI5reJdX62FfJBtDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
	b=VO3o+Ja961Go7xMPezXb+i8qWZVQMj0y1z0cCvzHRTIHDP2rKB+wFn/36I6Z1NImyJAk
	 tdoONFDec+oxruk9WCuFzHqPifT681LuEYxXyvRevuDsmjE79GbTS9q6OECUVv9PbemBl
	 Q3jMELrg0UR+4aEw/T5Ajmvwxy9LD0zQVxf7LCvZVI3rlJxfM4eatdDjxKTvxHe3RBS0G
	 UVKYU3f+0rzSdTu1nGR/zLWJj8uoNdCFahRh3paWFEtrZBeFwFZ6SDVEKmp07NuCzdCRd
	 C91dF3tro5hksujMmhPzcDIXValr6MWSKz7ZyOMLr/xIVsT/QcGzJylhH/0XejsTyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="We/9vmGg";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBC0606A32E
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 09:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBC0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=We/9vmGg
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso156821555e9.1
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 01:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796204204; x=1796809004; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=We/9vmGgQ8TvyWSxLSw+MA4WTlOro1ZrwTt9iTyUUOQW2FNxdFYG5cc8YUZNK3V5s+
         mzILHEAkfX8YWVTq2xvsgfmFZiDigOEFF9xHQkCjixNv5/M6Knzvx6fOkNEEiO828bJW
         xS6mcdTk5Az+1Gq8WWRsT7Pi34X7r/cTdGhzZ1TlbYTESv+GU7tdo8jVnbQ/M3g31Rry
         YZx7VeYt9COqCd29Zyid+l682mzFlTX8Isx92/wEF4+q6zPPw3WJ2Ckk23hslYEEUV0I
         j2fCAC0zH6Diswo8O4tn/99zUQtKRaOaA0dGwWufr9QTE8b9FGDuPHkNbvrHPexAKgBg
         ffxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204204; x=1796809004;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=dLOK4+/BKNOk7D5h5SFQXp3zwezLSqoxhd60/ZARVG3lE2TLURpfj6JbsQKt7zImVq
         Hg05XX6Ay2yUgXg7h4wTC6btvtUtZANbhj/pSrJQqWBQEEcP3+L3eKWGf4YVptGMiuRC
         CVqqVee7whQd99+gJ3xCLT6dFJcGq0F0sLFM7SROnyBASyVFReBJ+vlxbwKeX9/Bmyiu
         7VewKcFYi1Hm0a4a5U6pu89ZY5cbD4pF1j/4eyoEVqqk8/QWb47FxSII+RIVHs3iyLlk
         SCqs27cm23m3RJsaxWBkb+Mc3WAkN5XURTAfq7buukbSomu9HPUs7+wbSN6tKexCh4Np
         kHfg==
X-Forwarded-Encrypted: i=1; AL+hErFETWTphVuosFmburREWt6SqivRLbhY96iLaoTADEM7NirHLNyBaBZZq0qSLfVsETQgLlzw@lists.linux.dev
X-Gm-Message-State: APuU4Z/dRbIKxCAe1SBGyKdggpxBIW+biTPqeHlhSB08uM4huaZJmLFz
	NxP4g4lElL3axuCFBOuHZxfbPjLF3M2okQhU4SwpO1csfSPXCDx/ItahkE+aMK5bTGE=
X-Gm-Gg: AZFdTZdsIKd8eEc9yTrL8kWhBgkV6ry8/UrW+n9NwlaBTydnPrFOfNc6J56HPyk++rt
	kU01pkWwd21/2NTggTXGiUIYPYzRP8UBiYHJPl43pxq7kgRyNlQjZqUKCKFeTd7pb++aHSdFDZ+
	/7Xvsb+PDmej8LXvb3a1T40GwmsYV6nfrmhW7a1Hb+CNOxEHaGqNHRdMYRymtAI0AvHWLcDXL4k
	Cj/1KJYdCvn5fraDs2m8Spcvinoxz9/LgANa0y3fAqlQ3GbYlfToHLJAJcpHKAW/YFAfZgmN495
	I58LJ+EJbigw3t/xlQiIZBlBZxL30Vgfe0pc0PfZbg+g3HVzgHHrM07A7yboDqCzZFt0xui1k8Q
	g0YGhfOYN/r/d9Q0iAywOi++OdzBn3r/3g2g7hUMDUWhhQ62aO7bgx2+Q8ESwrVxkoAjJ8ifd8l
	ZsI77IfKa2WHopVTyjSyQ101LzmT4pN9fCMbmd2eTJHrLRtTELhiYhiDI3YRbFJbyGZ6YliLhxs
	FJY4h6LpE/yqoXJgyYbmeqC0j8pxe38zBBYJMjBvNyxNvxNvF9u5FytkmNS6Ylxy8dBljx8ut2m
	1ZUSZf6MD9yP6ci9DcbTj3pfDcsrIn7+sQ==
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr775567185e9.3.1796204203864;
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm2017854f8f.57.2026.12.02.01.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Message-ID: <9f5c1c3f0d47629e8d397233ffda1a0b9bf81c5f.camel@linaro.org>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam	
 <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, Joy
 Chakraborty	 <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, RD
 Babiera	 <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Date: Wed, 02 Dec 2026 09:37:01 +0000
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
References: <20261130225428.99361-1-irogers@google.com>
	 <20261130225428.99361-6-irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-11-30 at 14:54 -0800, Ian Rogers wrote:
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>=20
> Set .owner =3D THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops=
,
> found with Clang's require_explicit_initialization attribute.
>=20
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB =
PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/phy/phy-google-usb.c | 2 ++
> =C2=A01 file changed, 2 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
