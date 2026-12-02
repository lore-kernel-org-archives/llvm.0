Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211166;
	b=q8yt/vt2qNwNE2qdYBJPDrH3ncdRMWTDCXWvm81+ldtws6Q5bEIzLJhWbH7wIsuV4zR9
	 I9vzERe+A3lUfse3w6IV2syfz1ODY6OGYgn/B5zpx+t0sO4BqHqFsTSksU1vOlydTWEzL
	 s8YqxE9yxYnKFewrXaq+dmQqbbMbok79lmIvk+GrJ0a8bS/7XWVg/CqNpPfIhehThoGt+
	 alj7WE50eWTqCHHx/xr9tgoQQ0eJggoajNTcx/LCfPGhDbFWvNKE3PGE/i+AsF4vi751S
	 690Ylk51RVYaeYojCa4gFipj8FOmte5/y7twXsOsAQT3RYZVjRI8panhTsDdbfrlcBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
	b=q6K1lmzyDRxbZcFa49htvb4iKZrCsMUetHj5XQfjWfyoxNA3qm+KGbYkJ0mi26A4Jkiw
	 57ZiWiTRZ8d4mFSme0SaiC8RLnGo7jNRom+t3JFwj5ihRomNuPW9aCOUlFhpanH/EPuSG
	 BNgvfYPezmInmSqhn2RP/+7eJW1MrALXHDSlZV6S++6JKVXdeSYr1QvVAHv7Fhb4apRSg
	 Dr81p0aQ7qF+BJpFDEg+d3Vzt0thP+SH/JDVrnYcL69zYE1q/TmdPCScmyr91eTU5EACN
	 Q0D4w3TPkxxjrxexvddYlWl1QHPAhsbMFXiz5BNxqwkgKzG9xYVe2Xic6Hif9Y5BRjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DcJw6+9Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D32606A31A
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 11:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DcJw6+9Y
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so9930665a12.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 03:32:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211165; cv=none;
        d=google.com; s=arc-20260327;
        b=meQpbWkjsoIHLJaIp3XVCeeognt7PpWoAAuUMxrUAQuy2AdqQYhshQNLg2BFPs3U/5
         z2PxHSZSYJui2FuYOSFXSbzTKNiNKZpiWrV3tFmL68bRb1LAr1QLis3YEugAqqMaiQVa
         3sZG2sBmbpNMVyIeFvaG1PJvrn3QmJ4RIMJYYqui2yLiUA07rMzRaAra1QSVukLcz9lU
         rRyE4zeyWSAvqBOv9VlpVJR5ytov+yRl+7okJBK0FsZWFPdHYw2cXMd8U7o0RJ2fSpYR
         EAstBeAnZm1JSfIk2DAaI+EjatfLH9tZB74dJRDYCZy30MYcH7K2iuTAE8baF81FRJLm
         ftQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        fh=F1YuJOnGzqQA9w1sAVZRofI0PRzot+TZk4bj76w7ADo=;
        b=kMsslUXq4Tzc2Rgyk17exyRzIH/mPqye32LInbxcrR7Vy20oZs06Ochj5TWTfWJSSE
         EAo/nBgYLgqgw5E6r95jZXwi8EsY+JSTBXVSR9cfA/YT2HU8OCCBXIP0RR3g/52+ozXs
         IXE8PWLd/Qb7JWqvlXQ7/bhc8y4pUTCXSUTJXkaVtDGBLXsbhfXeDX6rMYLFlU7FI7kS
         1YLtNcN2Lazvi/85T4ECYeOuP5Rit6UNdLj0qOtnwUIT0vGeahhkRNLWqcCkM1D1UTZH
         5W31Dhud0zo78lPFRoUMEGB/CGEEUZlB5Y2ZnnACn5tVC6X2AjwvI/7D2Rf/PUM3RZB8
         HAmQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796211165; x=1796815965; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=DcJw6+9YOMWqhureDlftddtzl2g3UQ2Xnb4HQbmEVdz22y+MovwDmqEln3MWvYaw8f
         28sH+lq8EoYWRSKrjwauPaN9TBOCWv7srvLT1M2MwvgefZrseXvQK0+iNIEBMjwRvo12
         IMbT9ltbP40x3wFXqmB/tDPEpsoDXvmBK4l7J5f//ze1H0A6I3GwMoRNCXT49HfWstMy
         zNYFTCRlFOHTEymEXptX8vKV/uhkJzBf0/e0kUBdNeYeDoFEgkumF7DQz1yU53i0i9tR
         b3pfxFQ6XRiFauj2ACvUv71vpRLgd53zwM7cuwi/4bpBvyfD9cfCKaKnoeh41YdU4QgG
         xxug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211165; x=1796815965;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=DbCLSfGj/caBkWZtPb1q2xsHn2HzorFNyAKt8cqlEq3e8Sfw7w5QlBrs0ucFBkanXt
         ROwKqZFSCghbvgNoV7Xk0KdYpBzAVCsyY1TPIE8n0cid7Btg/FC7zRhjDZMumuZaecCK
         myPHVXJ7eu/UB9T/52xwFEBkghDjwhvzMawgsuOs+xsqGM7RT8hVxgZxUXw1mTpougse
         fr9PEybuBBSdwzBpL40ONfaACHsGzPLGF9KLbCJzLuyFHTgY34QY3TJS+11Q6lfPxw0o
         7Ag8NhaOAR2/uq6roKtDHgs+nvjgpgz0r2aCwsD4KjMTOq4AgdBVB3KJ2mSuq11QJsbf
         iInw==
X-Forwarded-Encrypted: i=1; AL+hErHmZCOQCFtkuv6PKlaJtHV8xFUVjWj4H+cAuD2/yEc9aRVPB3NQ7eivxe2+/IMpWD/xbwow@lists.linux.dev
X-Gm-Message-State: APuU4Z+vof3R+1ps8t2ftRQjwcU3Z6mqVxSGBJhFo+HcI6tkaKTJL4q6
	j7bh4ba+atjHJxypw61sI7X2GeYiJixzQOW3Nj45mLt/1Q+PvXBbccTwJ/aEdzAUZIf5MndrNO4
	BasZ8GcfVcnU5LNx7h+9PAk0/qc7/hKGpmRjrjLUlQQ==
X-Gm-Gg: AZFdTZcuh8hAG0+K6AbU4UY2LUwW1WPY59z4Ojwsl6K8PyWKMKKdcE88lqLu7BpWBJn
	BeADcvHqiiRKC6KFQtkCWJHyJDXxJSjv0wUT5qFSAn7wd/Dy7GtJD3zsnp8MKxAjCk/9O43NYSK
	CUpLAXQfNByKplS4SvjGYggcSnh5EmL61NLbLgrhf28m1Nyo8OTUJohhGoptG/0uLeFE3w2C0GQ
	0g4jUFzsAba76GWSwZdL87sEHS9p8+AMh4WZfYIpn3zSg3HyPb1LF1+fwzIsC2ZJj44NSN15fv1
	B6J+Y2UeQ54i4Su+qyr0sivV4meuEJ6BzAqQNja9rAqjZqKaVY+04g7eN6XuT0wa8uoHNlEf+b4
	P8ScAsRu4sB/fFAbfPlFTojFPSCeOGpCevhWNttqXu6+aik6/uPzsTixIcSBGtLelCunhfZ8=
X-Received: by 2002:a05:6402:2422:b0:6bc:6c6b:350e with SMTP id
 4fb4d7f45d1cf-6bc6c6b3638mr1007642a12.19.1796211164704; Wed, 02 Dec 2026
 03:32:44 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com> <20261130225428.99361-6-irogers@google.com>
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 11:32:33 +0000
X-Gm-Features: Aa3M54pSm28VwOm1mK0wBRDpbKsj1PSTRmhIP6OIaNEZZdTxpiW2WmIpnOz-m3A
Message-ID: <CADrjBPrJu-yUZgV9M0Cv6Ppbedd=Wcb50Za11TJgxZFPCz8pTg@mail.gmail.com>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, 
	Joy Chakraborty <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, 
	RD Babiera <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 22:54, Ian Rogers <irogers@google.com> wrote:
>
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>
> Set .owner = THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops,
> found with Clang's require_explicit_initialization attribute.
>
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/phy-google-usb.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e534..b820b1e34ad9 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
>  static const struct phy_ops google_usb2_phy_ops = {
>         .init           = google_usb2_phy_init,
>         .exit           = google_usb2_phy_exit,
> +       .owner          = THIS_MODULE,
>  };
>
>  static int google_usb3_phy_init(struct phy *_phy)
> @@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
>         .init           = google_usb3_phy_init,
>         .exit           = google_usb3_phy_exit,
>         .power_on       = google_usb3_phy_power_on,
> +       .owner          = THIS_MODULE,
>  };
>
>  static struct phy *google_usb_phy_xlate(struct device *dev,
> --
> 2.56.1.839.g22a8290db9-goog
>
