Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079272;
	b=q1exDscrx6bondRwGXrBkCRnnDIkT1aW+XkXuIJ1r5TPCTiYqTE/rXMr5D6+XmfSqCrr
	 HOPx19VWnIjgBaA1KVYwE/bE3LklSg39FEMyz9zk7wleHsnxZLJJK7oZpPgpXzoNhFSGV
	 riAwZffvjpPv2KbwpTdkM2g67g1pv0O+OhzWZkl60aSbOznUWDzp/h9TMD40x6MdNMa9o
	 StlFe+HVhktgZt3TioVX5HDXN+aHJcpas+RGAq0FzBsGu2/JPYcHE0/STD4LFME30nm//
	 UskSDpkO9/+RWWd8StpkLBaJqVVdpjgchiKTAW7wp1eV3g7/Zi04GZaa3H6Fm5uq6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OBKjiltY3hZX/UTWqyWa8ejDqcDDijUjq30fIdA8FAc=;
	b=LuWiXG4ojMFjUgrERDju3EIxdnEyEhTk5UDeGwIy0YH1sFIt2EuX6jxacK/n2nFZy7Xa
	 vRowFGV0xj9c80pIPt39IiRjvGlphLFiw9b7vEUJ5OGARW5/GLL6/zh2rX1yQmX84cp4B
	 a+AocuuzqRv0dIP31rAnZsMnzq2Lyk/JPpqczW7DBzBw7RGM4GTVOWEy8xlabgzKrLKjQ
	 hL1n+650U05mT+4qFL62XOldDEtg/yYMluaIHNZIvhqrM7kCk4rgihor6lRpsZTjUNk/7
	 sfe6kj9tcQuqGTbxaiUhrzNZBRpUDeRTciXt2FNqPSCjg/jMqSRMOhOUxBFaUC5KysQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F058tVem;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7F0606A32C
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7F0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F058tVem
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-14373747468so10669952c88.1
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079271; x=1796684071; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBKjiltY3hZX/UTWqyWa8ejDqcDDijUjq30fIdA8FAc=;
        b=F058tVemEJO2TEcDEqW5BJRLZCZOkGhHENUXGaPgwrdZoBN0N3LE+QejbuxxApKx08
         3oD2q3pIRUJX/od/wyIg/FX27qcqTSB+Bv9kr5c5+n81/Zk3CM4dJg3hqOj4VMHbP6OJ
         y9Q6eAxg8JMnMz+c5bC90Z6Ws9KjkTURWYiNvxqWA0285/b5V8e+yQZkA5ZtOxPhiBjA
         KGU3cUbnDgRy7MhRUSj4L4p7ZiQ27Gx6xt+dV+yNbx+U7jO5kY4uTwqdMpMz6322k+El
         +Q0orZuRbH7VERS2Cv7iJmbh4GammfUUoRFoIbgCRg9MeNnPtfDI0J+meFpWNeMOjGBg
         +akQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079271; x=1796684071;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OBKjiltY3hZX/UTWqyWa8ejDqcDDijUjq30fIdA8FAc=;
        b=ZgAjHeEg+9CVXUciEMTtinjpaIwBw0ET6oS3ZDB2daMmlFgDBfvpe9FnQK/gcjsHO8
         aIn4069SLqZhnggKaQqkMUfCxYxyUNmhEWKdPnYKl/LclhF6kNqES2r0Qas/lDHkE+iH
         ZABcolOxOUW3wb5Ef9WFNP2nXN+jmZrGGarrSmJ5KSufgij6MxQCJCxIhxsoaDmMnfQb
         taXVp5zfC6K82RHqgb4f2zZiufyksSI4WchNmarVVGeZEw/Mv6ZQ35iUlxrXHdsNpcpS
         XGA5Nha5J6j6p0vHT8l4xTbsgQcfagsVFsOsImrFiPQdzR8yJmuozZIoy2zZS1GmL8Jj
         VPLg==
X-Forwarded-Encrypted: i=1; AL+hErHFnyg28stM34NjX6gojk1OVUsmVMltSqcGAO62N6gRzLBqFsH+rP/dxT3ITZBtzWZP4KB4@lists.linux.dev
X-Gm-Message-State: APuU4Z9J59SRBPfUBduVJouy61syuQDF4Fk6WyKkGNSJiCExRfPA2iGK
	LAn/d+/QtS9hH8hQmf3P3E34Voc0iIiUvJKWtuHW3WDPQIAINs3NCbcq58QrSaVfSqWl44zmjk+
	l1B4MXzwrrA==
X-Received: from dlag28.prod.google.com ([2002:a05:701b:251c:b0:1b5:1a6c:af8e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:3d14:b0:151:6e80:baa9
 with SMTP id a92af1059eb24-1b55687f17dmr48086561c88.12.1796079270938; Mon, 30
 Nov 2026 14:54:30 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:16 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-1-irogers@google.com>
Subject: [PATCH 00/10] phy: Set missing .owner = THIS_MODULE in phy_ops
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while a PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Ten modular drivers under drivers/phy/ omit
.owner = THIS_MODULE in their const struct phy_ops definitions, leaving
phy->ops->owner NULL.

Split per driver to simplify per-vendor review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All ten drivers were build-tested as
modules (-DMODULE) with LLVM=1.

Ian Rogers (10):
  phy: allwinner: phy-sun6i-mipi-dphy: Set .owner = THIS_MODULE
  phy: cadence: cdns-dphy-rx: Set .owner = THIS_MODULE
  phy: cadence: cdns-dphy: Set .owner = THIS_MODULE
  phy: eyeq5-eth: Set .owner = THIS_MODULE
  phy: google: usb: Set .owner = THIS_MODULE
  phy: qcom: ipq4019-usb: Set .owner = THIS_MODULE
  phy: renesas: r8a779f0-ether-serdes: Set .owner = THIS_MODULE
  phy: starfive: jh7110-dphy-rx: Set .owner = THIS_MODULE
  phy: sunplus: usb2: Set .owner = THIS_MODULE
  phy: tegra: mphy: Set .owner = THIS_MODULE

 drivers/phy/allwinner/phy-sun6i-mipi-dphy.c | 1 +
 drivers/phy/cadence/cdns-dphy-rx.c          | 1 +
 drivers/phy/cadence/cdns-dphy.c             | 1 +
 drivers/phy/phy-eyeq5-eth.c                 | 1 +
 drivers/phy/phy-google-usb.c                | 2 ++
 drivers/phy/qualcomm/phy-qcom-ipq4019-usb.c | 2 ++
 drivers/phy/renesas/r8a779f0-ether-serdes.c | 1 +
 drivers/phy/starfive/phy-jh7110-dphy-rx.c   | 1 +
 drivers/phy/sunplus/phy-sunplus-usb2.c      | 1 +
 drivers/phy/tegra/phy-tegra-mphy.c          | 2 ++
 10 files changed, 13 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

