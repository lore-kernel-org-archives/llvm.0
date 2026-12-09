Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815681;
	b=C4zgF2hSOGDEP5KEKRmDC4jr7O4tPSXNLP1G6Ruo7OJR6Fw/iXGP8d5IgYT7C+1fVRkb
	 +Tk10TLXYnN5fUPHnPgArblO7tYRPm6AaYjXDTWGcfKsNKsEPIJfEOFfHk6lITa5KB9Ig
	 EfZWObFe1PO37JSManx0QjnO0+yEUl1OHOWBw3dcyuQqov1HHfpeuybYfqpFnFkJDO7eU
	 IixlcNg/LA/Lm0EjYsry9kXkoj4xonKbcZxTk5GTZiM0nflD/W9Y+42192ktEq0HusOOy
	 VTGcky2zMfXyZ1gg/0FjkB9nKVgJhxuzlw/GjZQ9omhJzmjxTqk8LjC3wfY5WmHwooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
	b=qp3Pp987qIEizTAo3esAlrDmzIjMi+RaigVf0a5BWTdfWpX4N6LQnBZej0oU2651SmCl
	 hf2g41v3vsfUtc6gD0/O44nD9Vyya+SEHv+8pVeElGBsqE+QrcYX2WgaCfH3ruSdyCTx0
	 VoZVXuQ4tXJYzgQqzQEUhHrHhADTQPJfp73N8+xaAWZqaEqaSSs4vTK0HpB1IFJK2l7un
	 Lve/pKb96UKIde+o7MR7jwSgVZUh+xANrvwLqKoveA52wfpnquvzPx1QhDTG/f+KRWibw
	 8J5Y52be2lVu/bB0Suh6zp9lNfe5n+3tbNG53HTMA5OpMoR5ebnj8m7WGhJQZSUAISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AWTwcBzi;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C03F606A33A
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 11:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C03F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AWTwcBzi
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1013044a12.1
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 03:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815679; x=1797420479; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=AWTwcBzi8ZxkilSbxl/Dp8ne1A+jP40OA+KbcJW83M65/DIIHvS+ovgxwnQMOCXiIy
         zGyXIDN45G13Jd2hUFqeVraQnd0fvxtst4F1jti2wm7bOI/czzyIgMyd39Nx25XrPxrp
         JBOpMLDOdeiGuEG2lV0ltM+teYePntKHaZkU2SgGdbt0Mur5cRA6f6ILaBUkSISiOwNN
         e0RjpKDy1Q73Y9jy5wCYs7MQ6zFg3h4GayArCtYJxXhDDO6Pn0sXEvVfwF/wUxBN1QSP
         c3ozOGaxylY71qH0zk2hqYPTQeyMA8MEcbvLTeSPu5GffTNICikdRqBVB8L8iPOBAnSF
         4kgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815679; x=1797420479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=Si27DEMysUGK3jLiOZziFVX3viwyfpVpNNADIO1/zg8bOJDJ4bKbdiSrdr/Th2tGsz
         AeJ9MlrXsU0T2hq6spqNnpJHWCkdV78xxxWO0V3yIPhhzNS/qkC34OCER+MFL8hH4WBD
         aFRnLL/jpireuUrmfRnCnKsi16ljPuu1dfpXxLY13F/7zZHCUE+gsXOPqOXmoNP+e1ne
         vMyZBjIU+fdBZKK8RLwvzIyNlLd5SqQ4GZo9QB5R1m7NPJ52+HrsHT61FXhFf7vAtTE8
         OAflr9JhsDdLlxeqk8Xm58eVUHDX4u+ZQk4fKAOyzfWDJhFSOONpW/rP3FGvf8I5ISnb
         KzsA==
X-Forwarded-Encrypted: i=1; AL+hErGUgsQASnibe7EHwsyw4nkBdwwGvijRyZjlVmJixaLSZa6Qg2PzEcpSmtoZc/8e7HKfgqXL@lists.linux.dev
X-Gm-Message-State: AB4q+uEnzL5Lm8ze436ACWKBLZFoZhaZlDQCN/Ask8Kq+qS4h0nWT16m
	Ngbde3hsWbjcz35GgDx0Sw8QhiD6bNlAVvSPXqN+CFRQTjgO1+zqf4Kf8yz+JV1nrrk=
X-Gm-Gg: AZFdTZctx7jqUmZPcIAG72Bt6oAM/eLrb+32BkM7e2diYv2htm8aRyTfwgno3TwvOqc
	qc0ymwssAfCFg8+t55iOmePcGwCikqBSikijGIvAXe1Lq8jHeeNfDeNd8GWv8q0Z7KXE+p5Phtw
	kHlsH+B2HurYpfqVRV6XWod/PsxWzBeOLpPtv5RCQfNiRMA0jrEmHAvzA/UdIbB/Sgb7qIRBHSy
	oSxOBHOZaai9Ny4R2FSYENK08IKagW5OMm3wCdwQy+ZGJiqI4W+KdW/dceGG4OSLP0R194sCO4Y
	Y8H7GwCQz70Kia2s9eDaSMU8+fooElkoN1Cy2watZqn0jLG9i1f6tZ0Pqg4hvRdiZWxYqFv/O2J
	jCBOOcbnYogdhY2aXD7GRkPIoKR/YcyPOhN4eLDBfZhdsUW66zwxggcIsutq2uxbyJBSf9T7LgX
	lSVlIqTET+pr+r8ENSqIzLhL9KKBIcqzl7bfrZzdqbwqE0lD4MhW9Vjq436LZNXdM+Fu9h4CcTF
	UjmxJCfXvAJfe1w66PH5+x4B/puRhmnZBYgrdSvnL+zch9Z1RkkFoVg754eajUEJK5JloFXpFJ1
	h4ud7B6ljXbfRkXMa9mr5KY0p+E30DYiJf5l42OVNHZOiZtohtq2ngDTOOpix3QnlLj8p+oPTij
	DNbTdxK7UXfCD5nMxxQ==
X-Received: by 2002:a05:6402:5188:b0:6bc:a422:faa8 with SMTP id 4fb4d7f45d1cf-6be6660cd7amr1767760a12.43.1796815678718;
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:27:52 +0000
Subject: [PATCH v2 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs
 config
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
Message-Id: <20261209-gs101-ufs-phy-oob-v2-1-ae799b9ac9a5@linaro.org>
References: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
In-Reply-To: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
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
X-Mailer: b4 0.14.3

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
2.56.1.987.g2ec0ab4260-goog

