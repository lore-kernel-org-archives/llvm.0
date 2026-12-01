Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138942;
	b=eKrruc3zJVLGo2hNnxzmmjvj23aQDrfJYuvDS0ypxgk0xHyX2ZpBV8g+6IBtIpSraVkQ
	 QAT1AxrpY0wzUeo4FtCQZ6zE4TjpkQ1govcE0u8hPl38byI39KMqoN8mZ8PWKoPY3wJgZ
	 waT/aU9zRB1XPfTW0jZN5DwZpn6BNXb2y7hHvDRY59+tGLFvsGtHVuH6aeFbLHNgdrMa+
	 gBWj/52vQIw4eXcTbUYkcd8l5vS2BbQ18x26/BSTg06kZTMXoAKRpxpYgheg6ri+0V0sN
	 klstPAwASrIqUTnHNvmDQqO9ICqHt3LONowyOVliN4yhNGvM8axHOeiEuyplI9f5eYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
	b=vJiv5bZzdmeUB4VYR+xfXjH6JB2hU44h8O+tkU90USxplRvZGrG7nhI1QTHe3qAaOj+U
	 E9XUGy7gHh2reXDZfaSgOYkF53Kq+j1nrp4Ayyp8Dgd5sriyGY8EPCL7Wokio4lpzBkFo
	 9W3ifxNkcUJ+6j5orLcdcJ0gRUJ3MxEvFcRl0Fo6qvaj6ObHMkZCUCcJJuH/9pxldhJqf
	 gvCr024bHrL293z/A7HXaLIn7GV3og5oaPIG6C70mxCq1ry2mQp7l58ZpJl4ugbe3nqii
	 a+7r0Tru1zvn0yD1ImyyWpPZ9a4L/d22szNU6iKEjRSh/l+8AalFoykg9xXLLF46ykQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lriyuxB2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02861606A683
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 15:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02861606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lriyuxB2
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so15412591a12.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 07:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138939; cv=none;
        d=google.com; s=arc-20260327;
        b=L5MojhyIdDsAEFuWsnGgW76+cFhcwVgtkhi8X8O6sRLDNQLGlJZjdt58n4QzsEO+Ba
         +Z5p8oCeWQDAuj7mY5tjsbA5ltSjAzuiaFoJjJ3wkLwq4PnHkj744kHucyjn3+ZE+MJU
         re3nZj/LEjcV/BFBuqPG4Wr9WDerxSKSyGj/8xTvmclLpLe2YhJSuGvMPNn8+HvYX2Xw
         3OsrWVdvO9h6CphuJDHotrhliRC/Thq9+GcjUwWGtsTB+6k9sRDinKlP+zPLRIDAGRJO
         9AS6+75MuKFcmgA+qfLXI/50qrd7inowjFBnCh1Lf+I2dG05D7OGH2GWYE1LaeZ9mAEf
         U/4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        fh=Ji0I3wQ23kTVIGlAgUTsPd6LSvyhc+rdfYCRlzty7YQ=;
        b=HQ05+fb/0AVM5KJEcEK9jSF8R81GumtzCM8sedNQuAJZMqKdNLlD9hSrdlsHkqjvMB
         WagqMXlZ8hy1RMdXI8LaL1LgsNiAlRHoD+xWB3z1jzmRvORs7ddtX5XskO2EyN0d2eyh
         4zatl6gY8tHO/9/rqSgZdBEcLAbMa4UWBoaXrpjB1EfJ3XOdgTI/UlcUeZI2sPtnul+U
         o1ziBPIxeme3ZnUvJtxmNrDKDURCl7L4u72IdftFBWRXTMivwfDPUXURSTt+Y+sEQfLF
         J08pOyIZm2yaCekZMoR/VWMqpnMZ7QLsMRB+Czohhn87yS0GId4os7k3gV5zpxKwM80k
         mpUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138939; x=1796743739; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        b=lriyuxB29xmmEI0iB7Von+esxpAkEIjUjqEat9PxPsd+ICTCoQsTVQIXnMEOK0yfhS
         lPD1/wsXCVtkC45YpiQZxhxibTQl5Fp3M1/Cec5AwBbQcM9E4UfNZWCQkeLobOPY1ohn
         9C9gbJukfFgU6lFLTLVV5PIs4OiS7vxf1bqmrS6DgYZ2TGT3EkFEcvwgqEJ39SiyWO5G
         0Q57bQuEp0pa1E8/LS7IPpt8BnKzGH45dtE1NoCax40MLsY7QDA6PRlfOnjHKllwmigH
         lpxEp8bwLggBP9rYJ4e5wP82OsSrgVXXhGNRFKO337jNhiITliNtBNhtsyZv0fylicgH
         9mpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138939; x=1796743739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyRyGE/zt+wm6xM6MTwTX9URzZJowFCDWumdq4IQjnw=;
        b=YbEHkjcXg054NL85l0twVqCQzupgOoVPSTURHmvytM4soP6yeb80ogmMnh71UOcQ+a
         Ttvy7pBZMItKfoMOaCXOXfOlQtCmE80o33njfIKhbD4P0gio0kAwrOJI6NESSN6zVcFn
         Ax7oUFqlngol+0VRvRqmG//VthM6N8OgGcCm5Am+0VxXuAyn9EW/pKqUlwIu7wK5RaUl
         e74fo5/xEe6xYunFEGLQJBCQvthDt5Lft74aIAJ70nNN3HPRn5Z5kbQixihspK63vuC0
         qwQkf+9AyZvFisYxyKigW6v74XzbfJcPCVOecvGLLxm+bKNp/lRoRu///Pp/BsVzXVNi
         sIEg==
X-Forwarded-Encrypted: i=1; AL+hErHTgP1Zds/C6mVKqbzUB1qvoIwLhBMkywvbnb61yqn+1nUztOmChnS3+vbNXeKUWLwqUT1c@lists.linux.dev
X-Gm-Message-State: APuU4Z+aXu3GIeTxO9/rgYQZC44810brrv0V58w8vLSn/UdGmougwclV
	qvCflsgz+7KGEtTqvk9GFlf5cTkStbWNdNzDtaJ0BeWRTRf31AZSKoVJE+DcFochUMwSvdGy7K+
	Jh9sp6yUkpWxQmuc3etd3YPUfcFsxx5I5T7r54yq97Q==
X-Gm-Gg: AZFdTZefbG8UexCPcey71oTKAHvfELluAhimM1pVDTMF/32d2vgojs7TzhfNkkwOKMS
	ETMq5iU0oTrEIPzp9L0qXSOYuqdz/9cxL2FTj2Ch2ft7A7s/ZtpHUhibChUVbr66rOob+xZWBdf
	eB9rmMF5MviHdtZB71fVaIYHKl0xvbiyv9yV7Ibd0a7TFBoDZ7T6GXb9FuVrA4p+x+wxbC1KcAt
	BPq275XsjXUUIRy4QgS4yQx9ewJsD4SCOJPVNNy6l1dntAfPznDD2kwwShklROuaGBbmzmHKa3k
	5vkxfPHfvWyYKVSWP0aAdtZh6N4nBDXUQWYby05zDQw4JoACXmBfMUzDBkZHVcf3KXJiewwphp+
	9VJnscF5hslV2H68rmXBIuf904f+mUILsZD3tFSrgx+EOV2NcxYmwT2wS9u3a76MjqoH5y2U=
X-Received: by 2002:a05:6402:444b:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6bc31798f44mr2606133a12.17.1796138939314; Tue, 01 Dec 2026
 07:28:59 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-2-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-2-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:46 +0000
X-Gm-Features: Aa3M54rizXDwuT8dl1rCUHucBaVd9vZKTkNT5MfT1FnSFnOMQHCv2Gqld6M1yMc
Message-ID: <CADrjBPo93KmOY4w9h9qVW342S8oEHknE4dpmZvqKUP=F3vbVfQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] phy: samsung-ufs: embed cfgs arrays in drvdata
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 at 10:40, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> Each SoC keeps the pointers to its calibration tables in a separate
> array, and gs101 keeps the pointers to its hibern8 tables in a second
> one. struct samsung_ufs_phy_drvdata refers to these arrays using a
> plain pointer, which samsung_ufs_phy_probe() copies into struct
> samsung_ufs_phy.
>
> A plain pointer doesn't carry the number of elements, so neither the
> compiler nor CONFIG_UBSAN_BOUNDS can check the index used with it. In
> particular, nothing ensures that the gs101 hibern8 array has an element
> for both CFG_POST_HIBERN8_ENTER and CFG_PRE_HIBERN8_EXIT, as only its
> initialisers determine its size. In addition, the arrays are never
> modified, but are placed in .data, because the pointers they contain
> aren't const.
>
> Embed both arrays in struct samsung_ufs_phy_drvdata instead, with
> CFG_TAG_MAX and the new CFG_HIBERN8_MAX elements respectively. This
> makes the number of elements part of the type, moves the pointers into
> .rodata together with the rest of the const driver data, and removes
> one level of indirection. Drop the copies from struct samsung_ufs_phy,
> as the driver data is reachable from there.
>
> The hibern8 array now exists for all SoCs, so test the selected table
> instead of the array in samsung_ufs_phy_notify_state(). SoCs without
> hibern8 tables still return 0 without waiting for CDR lock. They now
> return -EINVAL for a state other than PHY_UFS_HIBERN8_ENTER and
> PHY_UFS_HIBERN8_EXIT, as gs101 does already, but enum phy_ufs_state
> has no other value.
>
> On arm64 (non-debug build), embedding the arrays shrinks
> phy-exynos-ufs.o by 48 bytes overall (.text -32, .data -176,
> .rodata +160).
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-exynos7-ufs.c        | 12 +++++-------
>  drivers/phy/samsung/phy-exynosautov9-ufs.c   | 10 ++++------
>  drivers/phy/samsung/phy-exynosautov920-ufs.c | 12 +++++-------
>  drivers/phy/samsung/phy-fsd-ufs.c            | 12 +++++-------
>  drivers/phy/samsung/phy-gs101-ufs.c          | 22 +++++++++-------------
>  drivers/phy/samsung/phy-samsung-ufs.c        | 15 ++++++---------
>  drivers/phy/samsung/phy-samsung-ufs.h        |  7 +++----
>  7 files changed, 37 insertions(+), 53 deletions(-)
>
> diff --git a/drivers/phy/samsung/phy-exynos7-ufs.c b/drivers/phy/samsung/=
phy-exynos7-ufs.c
> index 15eec1d9e0e0..ea3951ca1331 100644
> --- a/drivers/phy/samsung/phy-exynos7-ufs.c
> +++ b/drivers/phy/samsung/phy-exynos7-ufs.c
> @@ -62,18 +62,16 @@ static const struct samsung_ufs_phy_cfg exynos7_post_=
pwr_hs_cfg[] =3D {
>         END_UFS_PHY_CFG
>  };
>
> -static const struct samsung_ufs_phy_cfg *exynos7_ufs_phy_cfgs[CFG_TAG_MA=
X] =3D {
> -       [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> -};
> -
>  static const char * const exynos7_ufs_phy_clks[] =3D {
>         "tx0_symbol_clk", "rx0_symbol_clk", "rx1_symbol_clk", "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynos7_ufs_phy =3D {
> -       .cfgs =3D exynos7_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> +               [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-exynosautov9-ufs.c b/drivers/phy/sam=
sung/phy-exynosautov9-ufs.c
> index 9c3e030f07ba..00b8eabd3cf2 100644
> --- a/drivers/phy/samsung/phy-exynosautov9-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov9-ufs.c
> @@ -52,17 +52,15 @@ static const struct samsung_ufs_phy_cfg exynosautov9_=
pre_pwr_hs_cfg[] =3D {
>         END_UFS_PHY_CFG,
>  };
>
> -static const struct samsung_ufs_phy_cfg *exynosautov9_ufs_phy_cfgs[CFG_T=
AG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> -};
> -
>  static const char * const exynosautov9_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynosautov9_ufs_phy =3D {
> -       .cfgs =3D exynosautov9_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-exynosautov920-ufs.c b/drivers/phy/s=
amsung/phy-exynosautov920-ufs.c
> index 21ef79c42f95..7cf229b2b261 100644
> --- a/drivers/phy/samsung/phy-exynosautov920-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov920-ufs.c
> @@ -144,18 +144,16 @@ int exynosautov920_ufs_phy_wait_cdr_lock(struct phy=
 *phy, u8 lane)
>         return -ETIMEDOUT;
>  }
>
> -static const struct samsung_ufs_phy_cfg *exynosautov920_ufs_phy_cfgs[CFG=
_TAG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cfg,
> -};
> -
>  static const char * const exynosautov920_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata exynosautov920_ufs_phy =3D {
> -       .cfgs =3D exynosautov920_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg=
,
> +               [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cf=
g,
> +       },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-fsd-ufs.c b/drivers/phy/samsung/phy-=
fsd-ufs.c
> index f2361746db0e..d02742289654 100644
> --- a/drivers/phy/samsung/phy-fsd-ufs.c
> +++ b/drivers/phy/samsung/phy-fsd-ufs.c
> @@ -40,18 +40,16 @@ static const struct samsung_ufs_phy_cfg fsd_post_pwr_=
hs_cfg[] =3D {
>         END_UFS_PHY_CFG
>  };
>
> -static const struct samsung_ufs_phy_cfg *fsd_ufs_phy_cfgs[CFG_TAG_MAX] =
=3D {
> -       [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> -       [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> -};
> -
>  static const char * const fsd_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
>
>  const struct samsung_ufs_phy_drvdata fsd_ufs_phy =3D {
> -       .cfgs =3D fsd_ufs_phy_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> +               [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> +       },
>         .isol =3D {
>                 .offset =3D FSD_EMBEDDED_COMBO_PHY_CTRL,
>                 .mask =3D FSD_EMBEDDED_COMBO_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index d4af94f3fed4..5b6dca37b5a3 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -131,17 +131,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101=
_pre_h8_exit[] =3D {
>         END_UFS_PHY_CFG,
>  };
>
> -static const struct samsung_ufs_phy_cfg *tensor_gs101_ufs_phy_cfgs[CFG_T=
AG_MAX] =3D {
> -       [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> -       [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_config,
> -       [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_config,
> -};
> -
> -static const struct samsung_ufs_phy_cfg *tensor_gs101_hibern8_cfgs[] =3D=
 {
> -       [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_enter,
> -       [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_exit,
> -};
> -
>  static const char * const tensor_gs101_ufs_phy_clks[] =3D {
>         "ref_clk",
>  };
> @@ -197,8 +186,15 @@ static int gs101_phy_wait_for_cdr_lock(struct phy *p=
hy, u8 lane)
>  }
>
>  const struct samsung_ufs_phy_drvdata tensor_gs101_ufs_phy =3D {
> -       .cfgs =3D tensor_gs101_ufs_phy_cfgs,
> -       .cfgs_hibern8 =3D tensor_gs101_hibern8_cfgs,
> +       .cfgs =3D {
> +               [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> +               [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_confi=
g,
> +               [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_conf=
ig,
> +       },
> +       .cfgs_hibern8 =3D {
> +               [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_=
enter,
> +               [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_e=
xit,
> +       },
>         .isol =3D {
>                 .offset =3D TENSOR_GS101_PHY_CTRL,
>                 .mask =3D TENSOR_GS101_PHY_CTRL_MASK,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/=
phy-samsung-ufs.c
> index 56c2fa53bf77..4f2db2ca83c0 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.c
> +++ b/drivers/phy/samsung/phy-samsung-ufs.c
> @@ -76,7 +76,6 @@ int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, =
u8 lane)
>  static int samsung_ufs_phy_calibrate(struct phy *phy)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> -       const struct samsung_ufs_phy_cfg * const *cfgs =3D ufs_phy->cfgs;
>         const struct samsung_ufs_phy_cfg *cfg;
>         int err =3D 0;
>         int i;
> @@ -87,7 +86,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
>                 return -EINVAL;
>         }
>
> -       cfg =3D cfgs[ufs_phy->ufs_phy_state];
> +       cfg =3D ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
>         if (!cfg)
>                 goto out;
>
> @@ -223,16 +222,16 @@ static int samsung_ufs_phy_notify_state(struct phy =
*phy,
>         const struct samsung_ufs_phy_cfg *cfg;
>         int i, err =3D -EINVAL;
>
> -       if (!ufs_phy->cfgs_hibern8)
> -               return 0;
> -
>         if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_ENTER)
> -               cfg =3D ufs_phy->cfgs_hibern8[CFG_POST_HIBERN8_ENTER];
> +               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_E=
NTER];
>         else if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_EXIT)
> -               cfg =3D ufs_phy->cfgs_hibern8[CFG_PRE_HIBERN8_EXIT];
> +               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EX=
IT];
>         else
>                 goto err_out;
>
> +       if (!cfg)
> +               return 0;
> +
>         for_each_phy_cfg(cfg) {
>                 for_each_phy_lane(ufs_phy, i) {
>                         samsung_ufs_phy_config(ufs_phy, cfg, i);
> @@ -324,8 +323,6 @@ static int samsung_ufs_phy_probe(struct platform_devi=
ce *pdev)
>         drvdata =3D match->data;
>         phy->dev =3D dev;
>         phy->drvdata =3D drvdata;
> -       phy->cfgs =3D drvdata->cfgs;
> -       phy->cfgs_hibern8 =3D drvdata->cfgs_hibern8;
>         memcpy(&phy->isol, &drvdata->isol, sizeof(phy->isol));
>
>         if (!of_property_read_u32_index(dev->of_node, "samsung,pmu-syscon=
", 1,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.h b/drivers/phy/samsung/=
phy-samsung-ufs.h
> index f2c2e744e5ba..f9680915545a 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.h
> +++ b/drivers/phy/samsung/phy-samsung-ufs.h
> @@ -95,6 +95,7 @@ enum {
>  enum {
>         CFG_POST_HIBERN8_ENTER,
>         CFG_PRE_HIBERN8_EXIT,
> +       CFG_HIBERN8_MAX,
>  };
>
>  struct samsung_ufs_phy_cfg {
> @@ -112,8 +113,8 @@ struct samsung_ufs_phy_pmu_isol {
>  };
>
>  struct samsung_ufs_phy_drvdata {
> -       const struct samsung_ufs_phy_cfg **cfgs;
> -       const struct samsung_ufs_phy_cfg **cfgs_hibern8;
> +       const struct samsung_ufs_phy_cfg *cfgs[CFG_TAG_MAX];
> +       const struct samsung_ufs_phy_cfg *cfgs_hibern8[CFG_HIBERN8_MAX];
>         struct samsung_ufs_phy_pmu_isol isol;
>         const char * const *clk_list;
>         int num_clks;
> @@ -129,8 +130,6 @@ struct samsung_ufs_phy {
>         struct regmap *reg_pmu;
>         struct clk_bulk_data *clks;
>         const struct samsung_ufs_phy_drvdata *drvdata;
> -       const struct samsung_ufs_phy_cfg * const *cfgs;
> -       const struct samsung_ufs_phy_cfg * const *cfgs_hibern8;
>         struct samsung_ufs_phy_pmu_isol isol;
>         u8 lane_cnt;
>         int ufs_phy_state;
>
> --
> 2.56.1.839.g22a8290db9-goog
>
