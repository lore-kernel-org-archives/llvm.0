Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588710;
	b=IBpZSro0zTEVLiiYLvIuZ0a4HyZXOe8xZGvi1wcela/fapiklErDeeK6wrX2U92au/CZ
	 W3A6RNZuCui7gdYW/S7qw/Pvt/PuqGCKP1FF80KqI6u03HiHNmLf87MARAAiujkR/yGRK
	 j3qggYb/eKI7vFg3SBcyHvSgobhg+97mzcQOlEOHz6MnQO5cX93/KrlUMHpxEclMi5KWC
	 /1qO2c6wXc0TczBR1oVSBNCFbVPUTRLN8kh6/Eey3IkjJRaZRmwOvmemD2oID/Vjuq9MA
	 5372R+lM53iDpCMwTBbVlygwQhYqYUxYHbssQtmHl9jlk4DJ44zL+sBqM+1f115jiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
	b=Y9JoN7gfaCjDDVb2CJFyP9FxK6Ee0diJ7L9hREcWuQZPZtuqaki1xBOkcam1FKuUx242
	 LfFBC1LOhSUSegadM7vRF3S9qcDbRPD9UilGP7fRIRqgLumcWmEoqHhcWuWzlQChKMQIR
	 V0TBEWDDwkPwRPdwZwm217zdrDE1jvlPhYhTLwXEj9TwFUfADnO5N/3fK5pqtldmCmsz8
	 5BgwYp8xPViPPpw8A8fBYb+wjYXPDRz5XR2K7Hc2k/fq96zBqMV2Z/RbHtc/z5oD6uua9
	 JbAnY0xBhq85s4nFUQ5wvTwoz0A5Oti6S1rkGBqW0AEz9aFlrb336bJFhHjBsnvj8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SlfwfTdZ;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DDE606A688
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 10:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DDE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SlfwfTdZ
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1905654a12.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 02:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588707; x=1798193507; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=SlfwfTdZXOJ+k9ChTeC89fzYDCWZiQEudTt92J0cLx2sph8fFUVA2wvtPReyfVNas5
         4FmNTMtB9TWL4Xemp7SDRdAYUc1cYTUHOrcZ3ROZ0vETVDRwqB/kf8wxqv4UFajd0rhl
         oIs1J3fsQ/xnpUPMfHQEA2qeXjok9Er9lu6UrHsy/UJPBlQBEQ3KJVbqAgRGUzRixCN8
         MOx6O1uU0sevTev+bijK/pMYpqgbtsSO9x5swRPyIdyf2kLZvCMaEWMr05coAhMtcr+z
         yidIjJsyTxHgoA28927Jqz6pgUPN6k2lb8L7NJebeNlZRaXHpufCAIS0ZeaGQFzaYPfW
         Z4JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588707; x=1798193507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=ITm+jFPghjp32S+RHibDvTQ122J+yIu45VujsCobcislgfElWw192UaTWWE+R7HGEr
         wb+L+aGH9kLgn5f0o/GSvy/vk9q2vipCmWUMDEv/8xg25EfYwlV68sIT9mbah4ygzcoI
         5PEoUhPKDFkOxqlt8LLCCbc+2jhLcY1tcn7KjMxIQRcDN+zWIr2VRADum3OK91LFcDYC
         tzbWbmVqLNGGwDBpCij7hkwYGwKZ7tlrXvlLY6i2T0LKJhuZgAE4nwk1ualcXh3Af/M9
         vfnAdLbfPLfO6qo/UyqrF8AqPSCV/3Fq7LcM8+lVU6Dy4xa/iVEaZTasNjIE7dssHddF
         q/NQ==
X-Forwarded-Encrypted: i=1; AL+hErEigeeLAhUi0hGnQeihrdz815iM6/J0kQZEBCX3xzVgoXRzlf4/Ov0fO0GF2EJDsazdkIbj@lists.linux.dev
X-Gm-Message-State: AB4q+uGL0xJqvz9LwtDaT0RgXjUpa+J/kNasBlKAlRBd1kW7bMtIhGKz
	ZjPjubiGsuCbJgTmanBrqX6y2xjKBXZ86M+M6Ht8wDOmhh96Oz58H0+XdnehBchuS90=
X-Gm-Gg: AZFdTZek5RER894sswbhiz/ySF+UTbRf6CBJ2600/bc5xLBYYF/tzQVgldslDyt5AYT
	scB2dSTeQVt0OSYfirtYQ96gOAXq7vj7TNe3VnXjCQoR/PX+4z1dp/Yq4DygXezC8PWFuGuWqmw
	N8AtMUCdaJCHSw1qR7LQGexJykynfeBMdF8Rz7NYP5mTXN/7CL4DlZAn3iNrL5ZGZ5jWcApVNpQ
	d2aGhNuxFfWQJj/aVMgb53stZpg/unYs8H4QDv+Jme79tyMdeWCp6IuewlL62kiQecaCoUyq890
	MJW5thcaSYObSkVcxnWYdwGYoP95HvWXMRcrZv6AwHJcM1vHagBlRWWZEqdOEF6DbZ67EgQzy6x
	kftkitkk7MYOUbqxnyJYPZqdOmmERgfmA1tCG0b5GRhXB0wMShRtJE9ceHeG8ZXf3JCMTgIzZQX
	nQEQ8gq+FWyt+Kfw8YA3yiY2H4YgM0b50oNl88mOeWA/RcBqUrQSqsdhuh49IsKT0uw4KTtelkb
	JBNbmgriVHBMbga/NQ9/8L/usTU/lydGVT/9xza6GtyLPDGbJImsYXc3dU/CUcGs/9KcLdc5Pkf
	p6ZoDl6VwBg5OltmutUiC7ohcFBqo9H9ISCfrJ+NfNHXFIbOwMtihZdsYLJP/uL2/LJ5+MQTcC6
	ScZy7jImX/8yed3Qqhk6yNlhAKmZzaqi8u0EAcAQ=
X-Received: by 2002:a05:6402:c542:b0:6ba:6ec7:abed with SMTP id 4fb4d7f45d1cf-6cb35483337mr1909889a12.27.1797588707057;
        Fri, 18 Dec 2026 02:11:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:46 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:11:38 +0000
Subject: [PATCH RESEND v2 1/3] phy: samsung: gs101-ufs: terminate
 pre_pwr_hs config
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-ufs-phy-oob-v2-1-446067929919@linaro.org>
References: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
In-Reply-To: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Booting a gs101 platform with KASAN triggers a global-out-of-bounds
read during UFS PHY calibration:

    BUG: KASAN: global-out-of-bounds in
     samsung_ufs_phy_calibrate+0x144/0x530
    Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     samsung_ufs_phy_calibrate+0x144/0x530
     phy_calibrate+0x70/0xc0
     exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
     exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
     ufshcd_change_power_mode+0x58/0xd0
     ufshcd_config_pwr_mode+0xf4/0x1f0
     ufshcd_post_device_init+0x2fc/0x4c8
     ufshcd_init+0x12bc/0x18a0
     ufshcd_pltfrm_init+0x200/0x3d0
     exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
    The buggy address belongs to the variable:
     tensor_gs101_pre_pwr_hs_config+0x2d/0x40

samsung_ufs_phy_calibrate() iterates through each configuration table
with for_each_phy_cfg(), stopping only when cfg->id is 0.
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
so the loop reads past the end of the two-element array into adjacent
memory (offset 0x2d is cfg[2].id).

Add the missing END_UFS_PHY_CFG terminator to
tensor_gs101_pre_pwr_hs_config[].

Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS phy tuning")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-gs101-ufs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index a15e1f453f7f..d4af94f3fed4 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_init_cfg[] = {
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[] = {
 	PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
+	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */

-- 
2.98.0.rc1.299.g237ac43ce3-goog

