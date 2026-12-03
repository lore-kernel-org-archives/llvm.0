Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318149;
	b=c1VoHsWz96cKqe+R9LsJRWcuBbag+n6+Rr4wBpIruKRD70RnnmH6EOnPFsgOJLAb+9X2
	 NsaQ/XPPj9FpOiQxJ5lZQ74Hd8oKMbaSZHb1G4HsSaZf9C4iPwnZEj4LztG1mPvB7dZWU
	 S69//q6tWpTSakQRgyxXCWmsiLgfyhlaiWDnbpquLGpHkg+SRZKctjHCbOpQOCBa7shyn
	 iS9VmFZ1/mj2QL/Ols7XO80E/zAiRQta7iTAmMiiD8Z+oP8vY02Xw3ViDniiCFV4c6kjK
	 JYR6PA/8fF/6ULJ1kn5nl3c1ZzeuwkO1F/1m05Z6MJ/IzbvgIl70lQigDzr7aIt7RvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w45c5m7XJ9W4DMhvMTlc/pibphl4+SBryw8cOxtMD5w=;
	b=saee3teK2txtUdL8hl9Hd2lqFY7X1n2dA/FKUfsP3VNHFOVC2erFRvDkEFHXes0GS0JA
	 dLPi/52GHAUle7k6LFfIdXaBA2l3WbSmOCG7SCO2zSxtHVu8LpSj7nQ5kql8sFoMzpOnX
	 uw7AKQqLVkMW+F/doGLV6UTxtcPoR1Gm4uQVdsK9mFH7+NIQzIwG38+k5FZKq1dFZKZW7
	 +YPdBn3SzCRvR9CMMDRBlKiaOrjPQcRxmPV72PJ0NJs7ydmq5F8vCsQbc40b5PbCFJhcp
	 j7IH7qR7wC0W9nwdkbep5vfSy8YsjMqsI7M49zLVvZ7j6Tg59mtKTyNUhqxJ6LPTgWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JrnM3Kkd;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2EA606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JrnM3Kkd
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so13048185eec.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318147; x=1796922947; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w45c5m7XJ9W4DMhvMTlc/pibphl4+SBryw8cOxtMD5w=;
        b=JrnM3KkdRmcsX7AL+wtkVXtKGDqD/cTY2OmheKLfRAFph1pmKgqBm7HSwCbB8lN8m4
         +fWKq7Yhq/rUoyYb9Ncv8mIg+V4VnkLrzb6FV01qxnyIg4525uE7OXpxJS16ekLaQjgY
         qGFzTS1TlMX/elNKfyaqoPmM2cZRUm8EstsMWzr71mMfEGf1epLMsg8OblCIMtcGqwFf
         3h0DeME9v/rQQxIvUh2YyzHQo8uhQJnUupt4SXaekclLlHM2rpnLdPxA/b40x3WXdhHu
         uDDh34Kzs5MMSEQ8xrruvjGlPymA5SOgl7K1sWIlb7aDcl+ItbjF9oyqv0lSOepYTSAU
         GpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318147; x=1796922947;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w45c5m7XJ9W4DMhvMTlc/pibphl4+SBryw8cOxtMD5w=;
        b=DzuQ34LG8WC0zDS89hE0YvXh7iKolE/BvMNMD8byNwADaA+nDCj6zOYO4NICzfdJZN
         I+ErLEMo6x9WFdHr3xzppwxqZ81N01bQfXvTbY/oiScrOURqXD9gh+zZS+sOkwM3SqPf
         CB1u0ZNaRVFajyOl0NbFcW0Xh+EmhGGLs8NNDxdM0XpOW+OYbKvG71/mCWYkoVMifjYF
         b56A+lohJuV0ta7RvIMhvCj8re05YDjp4g+jCuuQoAFhTvTSiNa9lov0csi27asLsu9S
         szUiSMDrFU6LfEQVK5XGpokXuIk0wRTe2bNWXkdlsc3L4dKCuCoaDldkybheZ3dy92L/
         x4XQ==
X-Forwarded-Encrypted: i=1; AL+hErHnsVPQDnK6ZloUgjpKtRTLqUPN8QBtj81CYrJX5jbDYhqylzDiEKKEw+exlAC5gEoRi5VM@lists.linux.dev
X-Gm-Message-State: APuU4Z+W6M/8CsM/4BWTdQAYVOWI/lREpp9kc5bYcq7tP0R2OQ6Vjqxa
	gXvAfPVYhVboDZiIYuLgrmK30gYBTUy6/J9FKcBNTUmoyqleMPaELRk15pMl+vndvsZAi2z/+zD
	YEr0GXt/9QQ==
X-Received: from dycnr11-n2.prod.google.com ([2002:a05:7300:e9cb:20b0:387:46b7:3e71])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6908:b0:382:f0d4:1e77
 with SMTP id 5a478bee46e88-38571219f03mr43062138eec.36.1796318147079; Thu, 03
 Dec 2026 09:15:47 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:03 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171504.437153-1-irogers@google.com>
Subject: [PATCH] drm/rockchip: dsi: Set .owner = THIS_MODULE in dw_mipi_dsi_dphy_ops
From: Ian Rogers <irogers@google.com>
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Nathan Chancellor <nathan@kernel.org>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). When CONFIG_DRM_ROCKCHIP=m and
CONFIG_ROCKCHIP_DW_MIPI_DSI=y, dw-mipi-dsi-rockchip.o is linked into
rockchipdrm.ko, so omitting .owner leaves phy->ops->owner NULL and does
not pin the module when used as a standalone D-PHY provider.

Set .owner = THIS_MODULE in dw_mipi_dsi_dphy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 71f68fe7f121 ("drm/rockchip: dsi: add ability to work as a phy instead of full dsi")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c b/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
index 30d6f83cd5da..d0e2c8338d87 100644
--- a/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
@@ -1366,6 +1366,7 @@ static const struct phy_ops dw_mipi_dsi_dphy_ops = {
 	.power_off	= dw_mipi_dsi_dphy_power_off,
 	.init		= dw_mipi_dsi_dphy_init,
 	.exit		= dw_mipi_dsi_dphy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int __maybe_unused dw_mipi_dsi_rockchip_resume(struct device *dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

