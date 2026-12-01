Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139077;
	b=jr8/6x8UFKfYHNK/J6QkhJfE95R5l2iQEC8KU7e9hsjyuNjp+INHGdsDT49bSPZw4s7h
	 GXNyj3hay1Eh9NI5TkfhOiggnCmYiZr/GLjvDA1BQW9D9sCxRoSCqWkDdAGq54/imK1vL
	 pmWs9F15lZlOT/OWjnZHgsPdyAJQeScZjEn5SieNr5JUYnognwosTcmgYrzkZGlYcT0xf
	 qS4ff9kUzlwraEJTVabqUA8+t89ZegMeDFjIyMQ4Wt3kcWHG2Em8e6UY06O2nrzZvvv2q
	 tmLbppb25HlGhPRfDA2QK74JM6tCTt0pL8Qn3aUrb9ho4qVuhaRi2y078Z2E3CEkmGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=;
	b=gS18E/baGbltSGMKBLnPJ/Sp8wDjVKzt9c35b1Wjp5zsU8ebuu41+XIvABsvLB+QZ2v7
	 WE5AYyELh5KYYtZ0Mc7XOIFNm1+Z0yRfLtYhkKTrkkdLPEm9zUHjiptTRsOAJcSSgyW7D
	 Ugj8BzWIuFpe7cmmjzIvFxHUlNeCxXMGiDokJfWntIsAKs7QlxVTGWJ94O5evK5G8vI17
	 aNmKj9TEp4f4+cPM1sMZiyQO8WCIAG0voXr+mRLscyOotZDqtXCZgS4F19SvPpDuQPnqQ
	 Sc5ctIAFrZ1ZoeVcg5/EYXQMoZCoOyY0+V65ufBc340WQwlMIDM7dky6ekn7unmePRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NwZrcEUS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50991606A322
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 15:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50991606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NwZrcEUS
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so15966842a12.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 07:31:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796139076; cv=none;
        d=google.com; s=arc-20260327;
        b=U1j0vNADmOnxgf8eXhOiGL1Grv90kUmp55IuZ2L7+ggelRRCEbdOoWN20gt1hibxBK
         qHaKkZaUAtYoWYXd4GuNh5bMxw9x5UobUnPFlt//TVyP/EcF8zEjsDV3Pwa5L5n9PzSg
         mAfqEHgAiZ4sSALefCzpTC/vpU2tZocGwtYyLbsEJ2hz8WyPCnQYRWLfCHlmbGpV4Vlc
         jstsNGrG8fCZmNN2iIFWJM5ternTVQW7S+djSRDMDlaStIxLQwiJv5Jqrlyk0FhIPFLA
         gcZ1NxrQQDXjQXVcgsjjMS4cTnWNkXHbaxEQ1lbOOPGHZksEGemuxZMrD+8UjQDF2/45
         jdTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=;
        fh=vprmf84lPb1iY7yiyfq88erP/B/W0Q/grU8mBNcNsu8=;
        b=RbLXCkEEK+mSoAr+gcJYm2OTVPKxPRR2JUTdOClkGpeBs/lIVWgdoJfgWrmm71mB+l
         sBp3WBpDNBKbVwV0/8+Rgwr0p+htpyrGIK4D/mBQDJeWzUlu6l81gyWmXwrBDeMP1eUl
         fwESEOw7BPN8va8Qc+SNec5PHXfPlqSOlDZLRlbwzTbEJnqPvhEYisakLTlez5DKasyd
         hLSZXXQ5Ju0cICEMLAdjds7V4bXr0uD7upjnZaytouriISULgv1ODsnWyvNNx8Lx+2kC
         DaejKKL/IDShkkwoWoMO9jtqpY0aIjFHZWxdZDnULldQAMMhVJ9A0R/oqWvKiYb47fXj
         eDCw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796139076; x=1796743876; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=;
        b=NwZrcEUSYOB+VjsOs/8H8eh3ukKB4ZdGQDVsgNy2gWEwTQNfDZ1ZCiZqdpGdAwzpFP
         Dnfr8jeVPsGIVUY3v9FIT3VPRDV9fnswnq2X/4wp7m8pfpTWqpwtCy9aQRrFap9FIkSS
         IwRJBIE1NaH3YdQ6gHZwgx38LjjFbZ998s7/v5XF7DpABsFKkS67lLDg+2l+yxdyjE6C
         v2YnioYsdkwrGzReywjEisLZDtrLu/S214UXNVUuHc9XddwhAUlHEugl5c37l+GU4xEY
         /9MOLVllwiWmLBTD3CJWRwoMEBvWkaNR9twSamXZ+zprB4iNf6SIyCv7c4fB8lHKa9Rq
         XBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139076; x=1796743876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWnWy8Zh+SfpztzUtxlzP6sc75EsMZr7Nhr5AgZBNu4=;
        b=naJdBuGlGjGitmX9LXdZfI4m6MHESJsfk+UJTcmW6TJo0tpaUKxfxut4Y/47RB1tWG
         3KJ2OLHgTZsyD5yceWMtIxqbmEWZuNkhup28hT2xuzE5ouKiAfeyLlIBPvGLbPmkUAYw
         lrjI2U2fdO2AXQRRZzM2Awkb1/dIo9N/sN2P/eU1svutB/oqNppHCm3z0RazRJVlYEnx
         kQQ3d7kCuFCRPveLqgSVqErbOPQvNENWVeAzTnrBwCuJGtQfYIO1oWqBe5plLroV46Cn
         CgFDYuI/AOHFZTEW/tAll9R581PvHHOWH4RVI+/8eLBo6DzQJ1cPVU6RoumTfKzaNxY/
         sPpg==
X-Forwarded-Encrypted: i=1; AL+hErH+eqSPVO9invylqgDoiA7PU+FrVMCuNYBpASFNRJqPZmRjqhRHY91LRGtaD59/ERxAkpQc@lists.linux.dev
X-Gm-Message-State: APuU4Z8/ao8cseEMHr42pRXKRc+E/9ByHHoZe3v3GhPre24zD/tsxDZ7
	aPyXoz0a5j01RyH0Psvh0/cj5VGH4QExpt4BdaRhg/o+JKnvGwa0GQPioY1Fh+RmAW0nnxiJyzc
	JL5RZTAyPvu5Bytf6fZfAIrx451wjXdYgm4lkVrw7JA==
X-Gm-Gg: AZFdTZcUSMYSvWzNo+mzoHPJ0A76atB5iAZkzKyLGElYdi2zfANyW6RMXSFqZtjrY9q
	17Txg5TkipIuYS86aiWey7ZTh2pUQnPOgvkh+e7HVxfxZzKqZ/oWWlohAGigpiolLJuVJuXS22g
	EK9TTveKRtX6gm9SUoTVDXWZDP5VTI0w9tYtSakPOiRZs8zgLIGSd4oPpU7RRrEoI2r8qeSPrjr
	2STJG/4baGuoIMHSASA7+zN1cFrZnWYU7EQeQ1AbV4PO96reYKaJO2vEm+9wn8bpOF1fsWqTgLE
	/RN8M5GnJSHcNnr0fvK82gRBMScfu7x8tsw0d0YHNZrmWUx2xOsPI7D/cp1cC1i2ltMDVMdGIXX
	crpum83e0rh53lR0I5mbWQes8HNVcTRJeZ8Wdc6hTNIDcLfby1sV6yu88ervNrQE86ave9A8=
X-Received: by 2002:a05:6402:370d:b0:6ba:9b13:1726 with SMTP id
 4fb4d7f45d1cf-6ba9b131d60mr20116580a12.16.1796139075543; Tue, 01 Dec 2026
 07:31:15 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-3-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-3-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:31:04 +0000
X-Gm-Features: Aa3M54pjtXw6aj4t7Qi7OwRjFcqLpQRFcXYpQbqEw8NISkCa0DOOk_76CMYr6-I
Message-ID: <CADrjBPpRXokUgsQuKv+sLgw6kTz+5cZdfUwx9t2siWKQU8u2wA@mail.gmail.com>
Subject: Re: [PATCH 3/3] phy: samsung-ufs: use counted config tables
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
> samsung_ufs_phy_calibrate() and samsung_ufs_phy_notify_state() walk a
> table of register writes until they find an entry whose id is 0, so
> each table has to end with END_UFS_PHY_CFG.
>
> Nothing checks that this sentinel exists. Without it, the loop reads
> past the end of the table and writes adjacent memory to the PHY until
> it happens to hit an id of 0. The compiler can't detect this, because
> a table is just a pointer without a length.
>
> To address this, this patch describes each table using a new struct
> samsung_ufs_phy_cfg_table which annotates entries with
> __counted_by_ptr(), and replaces for_each_phy_cfg() and the duplicated
> calibrate/notify loops with an index-based samsung_ufs_phy_write_cfgs()
> helper.
>
> Compilers that support __counted_by_ptr() (GCC >=3D 16, Clang >=3D 22) ca=
n
> now enforce UBSAN_BOUNDS and FORTIFY_SOURCE checks on accesses to the
> entries against their count.
>
> While at it:
> - drop the unused sentinel from the non-iterated cfg[] array in
>   exynosautov920_ufs_phy_wait_cdr_lock() and make cfg[] static const to
>   avoid a 48-byte stack copy per call
> - fix the "atfer" comment typo in exynos7 and fsd.
>
> On arm64 (non-debug build), switching to counted tables shrinks
> phy-exynos-ufs.o by 96 bytes overall (.text -128, .rodata +32).
>
> No functional change intended.
>
> Note 1:
> To avoid copy-paste mismatches due to open-coding, add a new macro
> SAMSUNG_UFS_PHY_CFG_TABLE() to combine entries with their count in one
> place.
> While it triggers checkpatch --strict's argument reuse check, that's
> preferable to risking copy-paste mismatches.
>
> Note 2:
> samsung_ufs_phy_calibrate() only waits for calibration and CDR lock if
> the table for the current state exists, even if the table has no entries.
> ExynosAuto v920 and FSD have such an empty table for CFG_POST_PWR_HS and
> therefore wait for CDR lock, whereas ExynosAuto v9 has no table and
> doesn't wait. To keep this behaviour, turn the tables which only contain
> the sentinel into empty arrays to keeps wait_for_cdr() behaviour.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-exynos7-ufs.c        | 11 +++-----
>  drivers/phy/samsung/phy-exynosautov9-ufs.c   |  8 ++----
>  drivers/phy/samsung/phy-exynosautov920-ufs.c | 19 ++++++-------
>  drivers/phy/samsung/phy-fsd-ufs.c            | 17 +++++++-----
>  drivers/phy/samsung/phy-gs101-ufs.c          | 15 ++++------
>  drivers/phy/samsung/phy-samsung-ufs.c        | 41 +++++++++++++++-------=
------
>  drivers/phy/samsung/phy-samsung-ufs.h        | 23 ++++++++++++++--
>  7 files changed, 72 insertions(+), 62 deletions(-)
>
> diff --git a/drivers/phy/samsung/phy-exynos7-ufs.c b/drivers/phy/samsung/=
phy-exynos7-ufs.c
> index ea3951ca1331..44e8f71240e0 100644
> --- a/drivers/phy/samsung/phy-exynos7-ufs.c
> +++ b/drivers/phy/samsung/phy-exynos7-ufs.c
> @@ -29,7 +29,6 @@ static const struct samsung_ufs_phy_cfg exynos7_pre_ini=
t_cfg[] =3D {
>         PHY_TRSV_REG_CFG(0x04c, 0x5b, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x05c, 0x14, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG
>  };
>
>  /* Calibration for HS mode series A/B */
> @@ -52,14 +51,12 @@ static const struct samsung_ufs_phy_cfg exynos7_pre_p=
wr_hs_cfg[] =3D {
>         PHY_TRSV_REG_CFG(0x034, 0x36, PWR_MODE_HS_G2_SER_B),
>         PHY_TRSV_REG_CFG(0x035, 0x5b, PWR_MODE_HS_G2_SER_A),
>         PHY_TRSV_REG_CFG(0x035, 0x5c, PWR_MODE_HS_G2_SER_B),
> -       END_UFS_PHY_CFG
>  };
>
> -/* Calibration for HS mode series A/B atfer PMC */
> +/* Calibration for HS mode series A/B after PMC */
>  static const struct samsung_ufs_phy_cfg exynos7_post_pwr_hs_cfg[] =3D {
>         PHY_COMN_REG_CFG(0x015, 0x00, PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_HS_ANY),
> -       END_UFS_PHY_CFG
>  };
>
>  static const char * const exynos7_ufs_phy_clks[] =3D {
> @@ -68,9 +65,9 @@ static const char * const exynos7_ufs_phy_clks[] =3D {
>
>  const struct samsung_ufs_phy_drvdata exynos7_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D exynos7_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D exynos7_pre_pwr_hs_cfg,
> -               [CFG_POST_PWR_HS]       =3D exynos7_post_pwr_hs_cfg,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_pre_=
init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_pr=
e_pwr_hs_cfg),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynos7_p=
ost_pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D EXYNOS7_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-exynosautov9-ufs.c b/drivers/phy/sam=
sung/phy-exynosautov9-ufs.c
> index 00b8eabd3cf2..1a3c77a16cdf 100644
> --- a/drivers/phy/samsung/phy-exynosautov9-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov9-ufs.c
> @@ -34,8 +34,6 @@ static const struct samsung_ufs_phy_cfg exynosautov9_pr=
e_init_cfg[] =3D {
>
>         PHY_TRSV_REG_CFG_AUTOV9(0x042, 0x5d, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_AUTOV9(0x043, 0x80, PWR_MODE_ANY),
> -
> -       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
> @@ -48,8 +46,6 @@ static const struct samsung_ufs_phy_cfg exynosautov9_pr=
e_pwr_hs_cfg[] =3D {
>         PHY_TRSV_REG_CFG_AUTOV9(0x04b, 0x10, PWR_MODE_HS_G1_SER_B |
>                                 PWR_MODE_HS_G3_SER_B),
>         PHY_TRSV_REG_CFG_AUTOV9(0x04d, 0x63, PWR_MODE_HS_G3_SER_B),
> -
> -       END_UFS_PHY_CFG,
>  };
>
>  static const char * const exynosautov9_ufs_phy_clks[] =3D {
> @@ -58,8 +54,8 @@ static const char * const exynosautov9_ufs_phy_clks[] =
=3D {
>
>  const struct samsung_ufs_phy_drvdata exynosautov9_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D exynosautov9_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D exynosautov9_pre_pwr_hs_cfg,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov9=
_pre_init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosauto=
v9_pre_pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV9_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-exynosautov920-ufs.c b/drivers/phy/s=
amsung/phy-exynosautov920-ufs.c
> index 7cf229b2b261..268d72b4763b 100644
> --- a/drivers/phy/samsung/phy-exynosautov920-ufs.c
> +++ b/drivers/phy/samsung/phy-exynosautov920-ufs.c
> @@ -89,20 +89,20 @@ static const struct samsung_ufs_phy_cfg exynosautov92=
0_pre_init_cfg[] =3D {
>
>         PHY_COMN_REG_CFG(0x43, 0x18, PWR_MODE_ANY),
>         PHY_COMN_REG_CFG(0x43, 0x00, PWR_MODE_ANY),
> -
> -       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
>  static const struct samsung_ufs_phy_cfg exynosautov920_pre_pwr_hs_cfg[] =
=3D {
>         PHY_TRSV_REG_CFG_AUTOV920(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_AUTOV920(0x246, 0x03, PWR_MODE_ANY),
> -
> -       END_UFS_PHY_CFG,
>  };
>
> +/*
> + * Intentionally empty: samsung_ufs_phy_calibrate() only waits for CDR l=
ock
> + * after the power mode change if the table for CFG_POST_PWR_HS exists, =
even
> + * if that table has no entries.
> + */
>  static const struct samsung_ufs_phy_cfg exynosautov920_post_pwr_hs_cfg[]=
 =3D {
> -       END_UFS_PHY_CFG,
>  };
>
>  #define DELAY_IN_US    40
> @@ -114,11 +114,10 @@ int exynosautov920_ufs_phy_wait_cdr_lock(struct phy=
 *phy, u8 lane)
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
>         u32 reg, i;
>
> -       struct samsung_ufs_phy_cfg cfg[4] =3D {
> +       static const struct samsung_ufs_phy_cfg cfg[] =3D {
>                 PHY_TRSV_REG_CFG_AUTOV920(0x222, 0x10, PWR_MODE_ANY),
>                 PHY_TRSV_REG_CFG_AUTOV920(0x222, 0x18, PWR_MODE_ANY),
>                 PHY_TRSV_REG_CFG_AUTOV920(0x246, 0x01, PWR_MODE_ANY),
> -               END_UFS_PHY_CFG,
>         };
>
>         for (i =3D 0; i < RETRY_CNT; i++) {
> @@ -150,9 +149,9 @@ static const char * const exynosautov920_ufs_phy_clks=
[] =3D {
>
>  const struct samsung_ufs_phy_drvdata exynosautov920_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D exynosautov920_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D exynosautov920_pre_pwr_hs_cfg=
,
> -               [CFG_POST_PWR_HS]       =3D exynosautov920_post_pwr_hs_cf=
g,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosautov9=
20_pre_init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosauto=
v920_pre_pwr_hs_cfg),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(exynosaut=
ov920_post_pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D EXYNOSAUTOV920_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-fsd-ufs.c b/drivers/phy/samsung/phy-=
fsd-ufs.c
> index d02742289654..316bab2c9ca0 100644
> --- a/drivers/phy/samsung/phy-fsd-ufs.c
> +++ b/drivers/phy/samsung/phy-fsd-ufs.c
> @@ -27,17 +27,20 @@ static const struct samsung_ufs_phy_cfg fsd_pre_init_=
cfg[] =3D {
>         PHY_TRSV_REG_CFG(0x04c, 0x5b, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x04d, 0x83, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG(0x05c, 0x14, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG
>  };
>
>  /* Calibration for HS mode series A/B */
>  static const struct samsung_ufs_phy_cfg fsd_pre_pwr_hs_cfg[] =3D {
> -       END_UFS_PHY_CFG
>  };
>
> -/* Calibration for HS mode series A/B atfer PMC */
> +/*
> + * Calibration for HS mode series A/B after PMC
> + *
> + * Intentionally empty: samsung_ufs_phy_calibrate() only waits for CDR l=
ock
> + * after the power mode change if the table for CFG_POST_PWR_HS exists, =
even
> + * if that table has no entries.
> + */
>  static const struct samsung_ufs_phy_cfg fsd_post_pwr_hs_cfg[] =3D {
> -       END_UFS_PHY_CFG
>  };
>
>  static const char * const fsd_ufs_phy_clks[] =3D {
> @@ -46,9 +49,9 @@ static const char * const fsd_ufs_phy_clks[] =3D {
>
>  const struct samsung_ufs_phy_drvdata fsd_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D fsd_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D fsd_pre_pwr_hs_cfg,
> -               [CFG_POST_PWR_HS]       =3D fsd_post_pwr_hs_cfg,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(fsd_pre_init=
_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(fsd_pre_pw=
r_hs_cfg),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(fsd_post_=
pwr_hs_cfg),
>         },
>         .isol =3D {
>                 .offset =3D FSD_EMBEDDED_COMBO_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index 5b6dca37b5a3..7b0c0afd16a4 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -92,13 +92,11 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
pre_init_cfg[] =3D {
>         PHY_TRSV_REG_CFG_GS101(0x354, 0x01, PWR_MODE_ANY),
>         PHY_COMN_REG_CFG(0x43, 0x18, PWR_MODE_ANY),
>         PHY_COMN_REG_CFG(0x43, 0x00, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[]=
 =3D {
>         PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
> @@ -106,7 +104,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
post_pwr_hs_config[] =3D {
>         PHY_COMN_REG_CFG(0x8, 0x60, PWR_MODE_PWM_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x222, 0x08, PWR_MODE_PWM_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x01, PWR_MODE_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const struct samsung_ufs_phy_cfg tensor_gs101_post_h8_enter[] =3D=
 {
> @@ -117,7 +114,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
post_h8_enter[] =3D {
>         PHY_COMN_REG_CFG(0x8, 0x60,  PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x222, 0x08, PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x01, PWR_MODE_HS_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_h8_exit[] =3D {
> @@ -128,7 +124,6 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_=
pre_h8_exit[] =3D {
>         PHY_COMN_REG_CFG(0x8, 0xE0,  PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_HS_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x222, 0x18, PWR_MODE_HS_ANY),
> -       END_UFS_PHY_CFG,
>  };
>
>  static const char * const tensor_gs101_ufs_phy_clks[] =3D {
> @@ -187,13 +182,13 @@ static int gs101_phy_wait_for_cdr_lock(struct phy *=
phy, u8 lane)
>
>  const struct samsung_ufs_phy_drvdata tensor_gs101_ufs_phy =3D {
>         .cfgs =3D {
> -               [CFG_PRE_INIT]          =3D tensor_gs101_pre_init_cfg,
> -               [CFG_PRE_PWR_HS]        =3D tensor_gs101_pre_pwr_hs_confi=
g,
> -               [CFG_POST_PWR_HS]       =3D tensor_gs101_post_pwr_hs_conf=
ig,
> +               [CFG_PRE_INIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs101=
_pre_init_cfg),
> +               [CFG_PRE_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs1=
01_pre_pwr_hs_config),
> +               [CFG_POST_PWR_HS] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tensor_gs=
101_post_pwr_hs_config),
>         },
>         .cfgs_hibern8 =3D {
> -               [CFG_POST_HIBERN8_ENTER]        =3D tensor_gs101_post_h8_=
enter,
> -               [CFG_PRE_HIBERN8_EXIT]          =3D tensor_gs101_pre_h8_e=
xit,
> +               [CFG_POST_HIBERN8_ENTER] =3D SAMSUNG_UFS_PHY_CFG_TABLE(te=
nsor_gs101_post_h8_enter),
> +               [CFG_PRE_HIBERN8_EXIT] =3D SAMSUNG_UFS_PHY_CFG_TABLE(tens=
or_gs101_pre_h8_exit),
>         },
>         .isol =3D {
>                 .offset =3D TENSOR_GS101_PHY_CTRL,
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/=
phy-samsung-ufs.c
> index 4f2db2ca83c0..49c69855f7ee 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.c
> +++ b/drivers/phy/samsung/phy-samsung-ufs.c
> @@ -23,8 +23,6 @@
>
>  #define for_each_phy_lane(phy, i) \
>         for (i =3D 0; i < (phy)->lane_cnt; i++)
> -#define for_each_phy_cfg(cfg) \
> -       for (; (cfg)->id; (cfg)++)
>
>  #define PHY_DEF_LANE_CNT       1
>
> @@ -45,6 +43,19 @@ void samsung_ufs_phy_config(struct samsung_ufs_phy *ph=
y,
>         }
>  }
>
> +static void samsung_ufs_phy_write_cfgs(struct samsung_ufs_phy *phy,
> +                                      const struct samsung_ufs_phy_cfg_t=
able *tbl)
> +{
> +       unsigned int n;
> +       int i;
> +
> +       for (n =3D 0; n < tbl->num_entries; n++) {
> +               for_each_phy_lane(phy, i) {
> +                       samsung_ufs_phy_config(phy, &tbl->entries[n], i);
> +               }
> +       }
> +}
> +
>  int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, u8 lane)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> @@ -76,7 +87,7 @@ int samsung_ufs_phy_wait_for_lock_acq(struct phy *phy, =
u8 lane)
>  static int samsung_ufs_phy_calibrate(struct phy *phy)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> -       const struct samsung_ufs_phy_cfg *cfg;
> +       const struct samsung_ufs_phy_cfg_table *tbl;
>         int err =3D 0;
>         int i;
>
> @@ -86,15 +97,11 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
>                 return -EINVAL;
>         }
>
> -       cfg =3D ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
> -       if (!cfg)
> +       tbl =3D &ufs_phy->drvdata->cfgs[ufs_phy->ufs_phy_state];
> +       if (!tbl->entries)
>                 goto out;
>
> -       for_each_phy_cfg(cfg) {
> -               for_each_phy_lane(ufs_phy, i) {
> -                       samsung_ufs_phy_config(ufs_phy, cfg, i);
> -               }
> -       }
> +       samsung_ufs_phy_write_cfgs(ufs_phy, tbl);
>
>         for_each_phy_lane(ufs_phy, i) {
>                 if (ufs_phy->ufs_phy_state =3D=3D CFG_PRE_INIT &&
> @@ -219,24 +226,20 @@ static int samsung_ufs_phy_notify_state(struct phy =
*phy,
>                                         union phy_notify state)
>  {
>         struct samsung_ufs_phy *ufs_phy =3D get_samsung_ufs_phy(phy);
> -       const struct samsung_ufs_phy_cfg *cfg;
> +       const struct samsung_ufs_phy_cfg_table *tbl;
>         int i, err =3D -EINVAL;
>
>         if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_ENTER)
> -               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_E=
NTER];
> +               tbl =3D &ufs_phy->drvdata->cfgs_hibern8[CFG_POST_HIBERN8_=
ENTER];
>         else if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_EXIT)
> -               cfg =3D ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_EX=
IT];
> +               tbl =3D &ufs_phy->drvdata->cfgs_hibern8[CFG_PRE_HIBERN8_E=
XIT];
>         else
>                 goto err_out;
>
> -       if (!cfg)
> +       if (!tbl->entries)
>                 return 0;
>
> -       for_each_phy_cfg(cfg) {
> -               for_each_phy_lane(ufs_phy, i) {
> -                       samsung_ufs_phy_config(ufs_phy, cfg, i);
> -               }
> -       }
> +       samsung_ufs_phy_write_cfgs(ufs_phy, tbl);
>
>         if (state.ufs_state =3D=3D PHY_UFS_HIBERN8_EXIT) {
>                 for_each_phy_lane(ufs_phy, i) {
> diff --git a/drivers/phy/samsung/phy-samsung-ufs.h b/drivers/phy/samsung/=
phy-samsung-ufs.h
> index f9680915545a..fd2dd9e19bcc 100644
> --- a/drivers/phy/samsung/phy-samsung-ufs.h
> +++ b/drivers/phy/samsung/phy-samsung-ufs.h
> @@ -10,12 +10,12 @@
>  #ifndef _PHY_SAMSUNG_UFS_
>  #define _PHY_SAMSUNG_UFS_
>
> +#include <linux/array_size.h>
>  #include <linux/phy/phy.h>
>  #include <linux/regmap.h>
>
>  #define PHY_COMN_BLK   1
>  #define PHY_TRSV_BLK   2
> -#define END_UFS_PHY_CFG { 0 }
>  #define PHY_TRSV_CH_OFFSET     0x30
>  #define PHY_APB_ADDR(off)      ((off) << 2)
>
> @@ -106,6 +106,23 @@ struct samsung_ufs_phy_cfg {
>         u8 id;
>  };
>
> +/**
> + * struct samsung_ufs_phy_cfg_table - register writes for one calibratio=
n point
> + * @entries: the register writes, applied in array order. NULL if the So=
C has
> + *          no table for this calibration point.
> + * @num_entries: number of elements in @entries. Can be 0 for a table th=
at
> + *              exists, but doesn't write any register.
> + */
> +struct samsung_ufs_phy_cfg_table {
> +       const struct samsung_ufs_phy_cfg *entries __counted_by_ptr(num_en=
tries);
> +       unsigned int num_entries;
> +};
> +
> +#define SAMSUNG_UFS_PHY_CFG_TABLE(arr) {       \
> +       .entries =3D (arr),                       \
> +       .num_entries =3D ARRAY_SIZE(arr),         \
> +}
> +
>  struct samsung_ufs_phy_pmu_isol {
>         u32 offset;
>         u32 mask;
> @@ -113,8 +130,8 @@ struct samsung_ufs_phy_pmu_isol {
>  };
>
>  struct samsung_ufs_phy_drvdata {
> -       const struct samsung_ufs_phy_cfg *cfgs[CFG_TAG_MAX];
> -       const struct samsung_ufs_phy_cfg *cfgs_hibern8[CFG_HIBERN8_MAX];
> +       struct samsung_ufs_phy_cfg_table cfgs[CFG_TAG_MAX];
> +       struct samsung_ufs_phy_cfg_table cfgs_hibern8[CFG_HIBERN8_MAX];
>         struct samsung_ufs_phy_pmu_isol isol;
>         const char * const *clk_list;
>         int num_clks;
>
> --
> 2.56.1.839.g22a8290db9-goog
>
