Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079288;
	b=rh8D0LqeHzwvV5tzUUuEZilhzvh2zCon7GwQMUMKeQ+hiNLGr0RYYaZPmfolgtmRM9tm
	 iQDYPD1zk3HgwoDXF0uAdkC46+k1fCdnPKt4v6LOhdq5pMf+ha/c46x0knv+2nriiP4PB
	 CzlesDfJHOCrZttKSSv3xU04vjfB3v+Q69mL8rVeg+QVa54HyXrWzSlV/ntP79+fbsf8K
	 WO5ngyMkEbX1oNv9zvCYfbRq53S7K1CYiHRXXdLmLHq/01ayJk8inlpg3Yo+y5UvaEbs4
	 WwCakeTwaAssCm0L72Arqe4k4tN9yuzGZZUpNse+Qej27oigGAucQQYiMYc+wQYBDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
	b=ZUmBSGWzMVHC2gllUBBc3ua5qcX8a2JMdqmARwBRM73yJBLVBVePqPAIACbPyvcpFSJi
	 8pJXGXzEiaBBix92fG1shQLDY2Uhf2poZ09IHL07FnWOo7nL28DU/BooK0buXwyVDuGwU
	 nCg78b+i8XIbsqvVm5r3LDSlf8kk2v1n0muoXijzoxrLhzj8lgFLM6D2+CYf5eSno4LBE
	 F/0072K3+G53hwW05gTyvxltNOVZGZS2EUeiNU32zjRnEdSyfzSgZhWhlLFhJmduecFBW
	 L44AW/EYg1jloo5XPuuOvek+zThFw06Tx2/n6Wyk3jAUOPuESn5xcZqHz1F/QWplvNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="W/Oweddg";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEA0606A329
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEA0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W/Oweddg
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10909255eec.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079287; x=1796684087; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
        b=W/OweddgR8jrN/yfELiNdD9vE9QZBAfVLmSQVIEy4gwztMVNE1ZOBn9JjkinBaLTjX
         FnEv63L2sjhoh0RxJlh2RSVR3wWg65kPtdfe7l9pGNgsCr04xRbB3Q3t/5CyhPH5XLfr
         KosRbd7JwyuV2yVVL7q4oymisq+7gUx6hM9a9MSEZ8GrRr5yT+UIYcyVq9K4xf4VUA1G
         PEg8wbbW3cpmms9JvQ8rczialFkJa+Bg2PdSsWHxq78tLJR/oKn2xqduryKhr7bGtqRg
         /M+24e79QS6EAzD2MMicSu7G326SMT7HgggrnPdV4FIpciJ8TUnWBPMDWooAEuGz+kkC
         s8kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079287; x=1796684087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
        b=e84Wx+jhPFXZdGuAyBRqrrOZiF6sq1tYHuYdlCxZSmvTW4aV/UAF1AP9bFyBv8YzgR
         x7tnI5JXIMnOg9f4TTkckhuEraA5lnbCplCBO2zsyYES8LSrCL5wKy7clH+6MQXi+GyK
         7RRMVKOYlK1RWhM1i3JQPN7G+gSc/xIw3yflp/wVt+4cm+Ar2NMZ9gjoqWyuh2ZUw8Q0
         C+y/hl4vLYibWrgST/4H2DedG+gwR8OcNnBPnfeDREI3Z/osCOdOsEeaKHVQPEKYWMHU
         aoK2XPndExIgb05QJqmTFOtD+56G0UuVPoBm23BKtsLZNUNmXQfHFTAADw3QjmiIb+E6
         +sDA==
X-Forwarded-Encrypted: i=1; AL+hErFW9QKaY1k5BOrkTWV6ud2v0e/bK1+kzwKwXT06KkE1olBqWkaqiYLEP2kyJC0cekGr5/Wf@lists.linux.dev
X-Gm-Message-State: APuU4Z9i6BG4Ku87cEGLJpbMlaXvOpCmmaNNJB7zdusaglV1ydCzVL4J
	0K+3SP4FpHzeKj1fpswZxAYytki5AykO3svJziSaFI4VratsUsOIkdWAoNaOrsFSvzmt3cKQTvq
	ENPSxYHA7Sw==
X-Received: from dya17.prod.google.com ([2002:a05:693c:6211:b0:386:d2ec:161a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:600a:b0:37b:4a2b:81a
 with SMTP id 5a478bee46e88-3863f13587fmr33619124eec.4.1796079286778; Mon, 30
 Nov 2026 14:54:46 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:23 -0800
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
Message-ID: <20261130225428.99361-8-irogers@google.com>
Subject: [PATCH 07/10] phy: renesas: r8a779f0-ether-serdes: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in r8a779f0_eth_serdes_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 742859441d44 ("phy: renesas: Add Renesas Ethernet SERDES driver for R-Car S4-8")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/renesas/r8a779f0-ether-serdes.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/renesas/r8a779f0-ether-serdes.c b/drivers/phy/renesas/r8a779f0-ether-serdes.c
index 721d8ae527ca..c82e82fe7656 100644
--- a/drivers/phy/renesas/r8a779f0-ether-serdes.c
+++ b/drivers/phy/renesas/r8a779f0-ether-serdes.c
@@ -404,6 +404,7 @@ static const struct phy_ops r8a779f0_eth_serdes_ops = {
 	.power_on	= r8a779f0_eth_serdes_power_on,
 	.set_mode	= r8a779f0_eth_serdes_set_mode,
 	.set_speed	= r8a779f0_eth_serdes_set_speed,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *r8a779f0_eth_serdes_xlate(struct device *dev,
-- 
2.56.1.839.g22a8290db9-goog

