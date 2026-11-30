Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079291;
	b=sHcCL/3Kqc/ut92iH1kOnP0CwvwaTWeGjHWHR6gfoNm0Hh6eGdxg9Q40Cx0op2UaXlK8
	 aKdxCqr53ol3VCSZGaLYPIzfjM85QRwva4cHasNRT3YH91ZgLm0Ca3hJKT3nxF17PRSkF
	 V9IgGP5HNubRnQWPMCEG9GphiKbVKkyJYyhsyPVGh4lCFyt6KdpMCqoZBTJQjbrowdac5
	 zj+G82SLQUSINHgosEyy6awIS+QrQA8VRj6EK2OZ/DzTNuto5aeUafJwp1cqdwhccezLq
	 gUtwIXDFeG0kMPiKIqghQlwXIgqMl2SfewSmKkplBIuaNuCl7hUBHJqDx4rMWI8xL+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sG051382ioT5HtlTMptSOVf8d1qOSEco0Hvbb/hVCAE=;
	b=1nsEEz+x22Z0tJlrcgM+nE47Lzyo/xXFUUU3+vCu1ZTXrpjvP0dx5hgs2GOJl10xmSYR
	 AGxH2wYIQKhaQDc4hNViZJHd+G3Bh3fT6GSld4E3etEQVtzTreLKOsD9Jsr5SBcgdlpYW
	 EKUmSozVmE1W9N9CbIOWKSuIj5cVGEfgHDSHrBaiFm3t1Ok5q6Cu6y3iJyq6OW+LV3G1K
	 LxsSMTtzyOyShP6uveG+YdXQsjHNVD/8ZjfHZtIqXRvTHCZ/y7MZvOGmldrdPhQ1DnIl9
	 cmfhta+KLFmL5xfoTtlXS0bf0ctwllDYpxpJ9ogE/ojpP8ONwUsPOMaTXDJl2okTwKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qx+DA7yu;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7440606A32E
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7440606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qx+DA7yu
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-7044b48537dso8340693eaf.2
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079289; x=1796684089; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sG051382ioT5HtlTMptSOVf8d1qOSEco0Hvbb/hVCAE=;
        b=Qx+DA7yutRH3fhuR3Z/d8HncrNhl8uMcEC2zrsME7w+vWo6ko7QGwta0G7LlZFBVmm
         D2N+st08zfrmjc0IJicTHH9zJH9o3HAjZdo5wm06j8Yhf996F08xuKMhxIZxGf72+dp5
         wwQaFwOVJAyGzgH1bvUgx1KxzMyQB+Kl1asdTCTqiQ/k63+IB7Lq4pHWrCcEq/lDM+/m
         vSH525gzFJd27XgrfyX+/dbVJjuIJdIqW+Nh0VgfZi5oIumkfvnUab18JhxJ0BVQmWy0
         GpZDzeSXo9UwokYVhj//ntPanolPYmnCbmUBEvZ1T5LmbCrx73OCa0hB/TsE8WmAisc7
         BaHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079289; x=1796684089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sG051382ioT5HtlTMptSOVf8d1qOSEco0Hvbb/hVCAE=;
        b=WPt9mpSSs2ON3DJbFtmhDIHLlmuUO2IfZa2FLsiYzuzJMxzwaVYFZeb8eD3JrxFlY7
         bJuskKI3p91YQj1LMoj7RGsNT1HaUbwcEFlYVYpA3UTVJQS4PDgh2wHkmBs1bnoD/Nuu
         pLAwxGL1ijWyZYHwy+/PVvBbGlsesjI8qvFjfF3/dWlP1FuEnuBO2pXflqABfhFHj2mF
         8lFHsn7TNTOHx8DscQW7cTdyOhKTF8JuWtqSt2Pv54lpFdrnCTraAbier8o5wuexozrT
         JXxa92+3X/LZPnq5SEglCU36OTBiYEpMhQOrbq1E17taokbMrq9cpABKDboI9TF+R0lr
         4/5A==
X-Forwarded-Encrypted: i=1; AL+hErEHMIc3dkb5c0z/NNDxdwIbk3hscWxIHka1jYofZhU2TsH++RJHFt7mf7hF88MnO62Bg2IJ@lists.linux.dev
X-Gm-Message-State: APuU4Z/HGWaqKfY6ziT1Q0tDfkM5lPLn6wuLK7o7+hnSkE/MhwXlCZSW
	xwIrCylltHkN1fD67IIGvgeEzQgSryWwOPCkPD3Ee6hnTW2Vvit8J4E01THUl6k38MwN1p4uNft
	YlZ7j0KqJ6g==
X-Received: from oarb10-n2.prod.google.com ([2002:a05:6870:c04a:20b0:495:bb4d:1619])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:4088:b0:708:f388:af75
 with SMTP id 006d021491bc7-71b39576de0mr25807647eaf.46.1796079289357; Mon, 30
 Nov 2026 14:54:49 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:24 -0800
In-Reply-To: <20261130225428.99361-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-9-irogers@google.com>
Subject: [PATCH 08/10] phy: starfive: jh7110-dphy-rx: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Jack Zhu <jack.zhu@starfivetech.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, 
	Minda Chen <minda.chen@starfivetech.com>
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in stf_dphy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: f8aa660841bc ("phy: starfive: Add mipi dphy rx support")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/starfive/phy-jh7110-dphy-rx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/starfive/phy-jh7110-dphy-rx.c b/drivers/phy/starfive/phy-jh7110-dphy-rx.c
index 043a7e11d187..895a9ff5ca0d 100644
--- a/drivers/phy/starfive/phy-jh7110-dphy-rx.c
+++ b/drivers/phy/starfive/phy-jh7110-dphy-rx.c
@@ -144,6 +144,7 @@ static const struct phy_ops stf_dphy_ops = {
 	.configure = stf_dphy_configure,
 	.power_on  = stf_dphy_power_on,
 	.power_off = stf_dphy_power_off,
+	.owner     = THIS_MODULE,
 };
 
 static int stf_dphy_probe(struct platform_device *pdev)
-- 
2.56.1.839.g22a8290db9-goog

