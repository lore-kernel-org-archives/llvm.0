Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138895;
	b=lXk+HtVhTbMn7hkhva2JMKqvIFLL6EDWkA3FDuSfvZYM4qJh/OZfoj538+TxKQPgBdFh
	 9xR5B1IsX2m5Q81ge+roF71KiGTwWSWPj+OgKwmMF0+w+0XM2OCZxde88i5ycUOO9jzjr
	 x75p3xz8OVpjiq8gMEbxyZWVyc8Qmb49NrOGu50uuMLu6b0Ki51Bj7Qbajf2TG4CIWYdO
	 2b4BLd3BQuFLk58noMa+KTJ3Qvszol6CGQURFzn2BnW8FlrCmUcf5WwYC5L9fLNMeiqKT
	 T4HgtgRPCYE+9IqHljeunmvn7M0y/DbW5/O3+eqymUqlOv/t6XXENhvgQe1+boUnBQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
	b=Xm+nxnJMHtg4DHCVZkOcVauQdOHSUKKQTLwGDzWigkfyMYq/kbzo2WrA2y8LjNWt4+Mx
	 d6Z7LHf/q8vt3AK45LSVOj471vDuWN8E8K4XGp7Dtm3L69htLG7FNg1lhubZXJiDpy8/O
	 wFA4RLA9JHNXQ8V36PZc44L35uRZBgpBgVi08CmY1iI6Ul7sPN58UGxl0Sv8bv9Hew/Py
	 ibCg1AQ29UmkT8DiOFMZWyzyKbyhZ/ClW+bAABAr0+WoWMS3thmhVOnSM8bmvXYpkxUh9
	 u7JcScfLhTnAOLy1OY4+0WvaV16N7cOyWkzewkaUkD31j8ploxVAUqJ+kN4lKg0kgzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uFBztexc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04BC606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 15:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uFBztexc
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so8346814a12.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138893; cv=none;
        d=google.com; s=arc-20260327;
        b=cOYA6DxQVReeHJuNhjMJ60+mE4wLVJYkyk+F2g1/Eu8kZGw2wd6HuwoDsYZ+rSNaWZ
         bnqW48oxrCiwba1dAfximl7Ynlcdoqcc94ydzonSAS8kSnqkLcgVCt8CkZ9oGHf+5hgI
         tv7aDt/Hpfv+1xtrWfLTbTpaC70Tpj+eKqyhaUlAKC7NdmeQn+xYcuPLou3L09f5owYL
         iWUeuacG7B3hbmDPlfkNALp7gdExInNHfH/qLZiSESLHZa23TtUso7O6BBMw4ogMSxoz
         Cisa47U9vw8XFyUf7Bx2tFEG+SyBaOLajZGbHKzSVVkxE0koY59zsYW9zmh7R4sidMB1
         G+sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        fh=sX85BQ4xE+TlGfEBs8ezMMRUb2WgmHAPD1ZGbttaDQo=;
        b=FMOLkUTAR45GghncirOFbAnTTpdFU1RBfxRlbt4Vya0LtsaTOCOXzcH2vHAcKkfo9p
         EExLofAGXvpDw1XTowuvhakBfUuQBkbZCjXoW3mbVLzTjUtD8Xrog2PbLAgAvPsnx6+6
         B83Az6rkIGdfpJpQmwrWqs8BGcT1lt5biEEd07y9pqXehDqRiFPnLoapeD+CgBvseWbj
         zEbHbisiJw/FyFoEfi/FdjdbEahkFbdKQ63faLQglGnAYa2bKLsdrtVaMnzEl04YKuwp
         YT48pojXOw2fiq0enPUyy0ToL49bgFot1fgjYB5zohZ5ZYcHh1i+Y+wzeFl2SvVbgtLP
         +TRA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138893; x=1796743693; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=uFBztexc09C7bT5iFqS5bm8kCVLNU4rfi1a/5ygdkFBmbWqbfNKB2RcCQ13ekTKoao
         zwf1U4HHDFaZagLeIOmma9qqxydTSWAbljALsGBNO4BHfdg7kmovxsoJU1qS3UhxTmg9
         xVtIkOLLuhdXx67qkJvb1vy2/XAEas7vjISH8mX2CYednFl4yFYfJ2o+bqFSuyl6j04t
         OPvbtTPkRH6wD0ih+BiK/zjQUMwFUQrZvC1Szh06o1CL2EjjqbwrI/GGdhQl1HDQjLfk
         9KIeGn7GyAKTlTl9EAlRKiBFcitO/2zrRmEhDXH8/B+dSfDWXHaEZHyjyttWIEQF1OS/
         6arQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138893; x=1796743693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=kur7cxck0ygef5Zad8Hpg2BJsdDSSQ1SnTkiAYN0yG4geXw0kMDdHZjBlZDOtUfyM5
         ObJwlOBlS7BEOF3OjI3FCquCEXdiRDYKYhVCcE/mWlt4j/OguQd5gITrUHiZq7YNTfuq
         Lw05xBO1Za7o8IvswzoInQllaXIV9XkAmifC5o4ZE8XvQkDCGyPB7BkNoNoOMW4hE8jN
         owPBpx6GfK2IF4D6h6fa0jN4Dcb1W1lyMJ+tcpjzATAXJv1idb1AMLZQNM5G2cJfe4Bl
         mQIRPUvn2FPCy25RAtE3dr+Yr63JpIb7kV0/zaN/CXMWFwp0LHs1vXznnRwtcwwpRzGe
         7Jng==
X-Forwarded-Encrypted: i=1; AL+hErGFlBtsliZ2iC1jxXKxSMBYTSINTOn6fZJBpqP8QDV4d3tYPJ7AliEk9gqSipwVUOnim6uI@lists.linux.dev
X-Gm-Message-State: APuU4Z+mSCWGjp8G48VSLAQ8KsZl7BPYQhHnQSHgXR0goBTmC4kcc0Uq
	K8VfITx2pRVvMTz/+2+yn8jWeKghpI56yezzSkmkk+GRzv3DLZdN2iPiSSlfW7E0uk7kvVewtUl
	YEyR3rOG/vm/1/0//W+m6NJBav++ijAjilnpYvMY0Lg==
X-Gm-Gg: AZFdTZfT2SadQi8WKOQlZssETsUlWbnQ7+3rItYvqnHIFkZHUUgVKsZhdIZDSPwg8nb
	j0alHeEc01Z0NFexFmtkVOKJCc1kzCAugOamjn0mrt1sm/9LcT9gFhe/8LvJ0uX8N9P8+pyJYlI
	K5o9I7SCtHYcmhDNxudwnD8z21WJaMBsxiHoCFJQbX2IqyTJFIgOYpS5hJp8yyuKrHu7TQJwBYN
	hiDK4BqLMudqwkvrM7Po5smj32bmhaJlfpULlTF3VMgPcF5YexojNtjEJfxKzIOOJwzUwEuSMKt
	j34XImj/j6CcBbTmvyJ2D7UqqcxSdAf3GCYKdnttMOCE6P5XtYqMDAAGk+U8bZZDGlLrjzyAKLf
	8vUipU+rV/uQT5xZsOPZaDMIZ6kcKHBztVmMVy0zR8FteddzOP0w73OF6RCKD6zZR5bYXjgc=
X-Received: by 2002:a05:6402:400d:b0:6ba:7ab7:b44a with SMTP id
 4fb4d7f45d1cf-6ba7ab7b952mr23247094a12.20.1796138893087; Tue, 01 Dec 2026
 07:28:13 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:01 +0000
X-Gm-Features: Aa3M54pxbxQcbnRE7MGmzr1WmY3px18z1ydVQxcy4qXzSrVj76vKdfCLI0nGHu4
Message-ID: <CADrjBPpzvtujE2PBEQgQgH1x8T3jvZ6q+Ot9RSHz7gsjvudKyQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs config
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 at 10:40, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> Booting a gs101 platform with KASAN triggers a global-out-of-bounds
> read during UFS PHY calibration:
>
>     BUG: KASAN: global-out-of-bounds in
>      samsung_ufs_phy_calibrate+0x144/0x530
>     Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
>     Call trace:
>      kasan_report+0xb0/0x108
>      __asan_load1+0x98/0xa0
>      samsung_ufs_phy_calibrate+0x144/0x530
>      phy_calibrate+0x70/0xc0
>      exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
>      exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
>      ufshcd_change_power_mode+0x58/0xd0
>      ufshcd_config_pwr_mode+0xf4/0x1f0
>      ufshcd_post_device_init+0x2fc/0x4c8
>      ufshcd_init+0x12bc/0x18a0
>      ufshcd_pltfrm_init+0x200/0x3d0
>      exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
>     The buggy address belongs to the variable:
>      tensor_gs101_pre_pwr_hs_config+0x2d/0x40
>
> samsung_ufs_phy_calibrate() iterates through each configuration table
> with for_each_phy_cfg(), stopping only when cfg->id is 0.
> tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
> so the loop reads past the end of the two-element array into adjacent
> memory (offset 0x2d is cfg[2].id).
>
> Add the missing END_UFS_PHY_CFG terminator to
> tensor_gs101_pre_pwr_hs_config[].
>
> Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS ph=
y tuning")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-gs101-ufs.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index a15e1f453f7f..d4af94f3fed4 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pr=
e_init_cfg[] =3D {
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[]=
 =3D {
>         PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
> +       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
>
> --
> 2.56.1.839.g22a8290db9-goog
>
