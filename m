Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318250;
	b=v+qdMekfnNGhmuMymIrKSwjbnY7dspZVtKdccN74uL03fjjoPrqA51xoG8nF5SYd9sEq
	 VVy4fniwnV+bK5muyHo/+QL/eaL3se3gnfEJJqe35nPZbt8A3UE1tbLboGSL6rs1UkKOw
	 lmpCD+9V66Q3GsWU8OXXwanRLXY1EmHUuRdfRbiBSfftyNiQOD9CD4m60aqOzY56/twE8
	 t9k9dSe21Iu/ctaLnqW3e4uQvb0RxYCnM0ATGqxW43ygPpblLhERYhkfNNeyKFYo8rX8a
	 JZxF+MZMXzBZZffpLy0XHfKynQ9U1jX9opLfJ5MD6iT1uFuEttMaGV3yU4YdtiB/wyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
	b=p21ZYjK2Hv1oig5BgEvrFKGrwrHicGHNEPq2/xOhKNKsWsYLdKizSlPStgKtwLWCfdjn
	 zQpFLqukwHf28qy/PJ3sYlDlDLariusth380iGbZ/txWGNsct221jdjrZYQRIYHtdQ0p8
	 n42Ks0OllN/M2WIz4vjYjf9LEghykTP8xyWR3Sai7fgywwqm3VZ3LmdepzkpuGoNB/LDF
	 bvflY4u66BlO7M5oSEPaUikfaM3aX4ByrBvlgXbCvXnzEZAhUAMzPRPtWya4l8cHIwe3k
	 fR525GbpDNj6GCvwjmbR9BfBNWKvs9epUufEHVn2nAwqNJBC6UyYAM/Vm1XPrLZKPgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="e3NQgXa/";
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ED1606A686
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56ED1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e3NQgXa/
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71ad7f06ab4so14472355eaf.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318249; x=1796923049; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=e3NQgXa/zlx7DZKKsPQo7qfENWct2BUanRjKdzj7J8EYsqtPSIxaWotQWUZaTVXEwU
         sG1WwTBGhQCMi6kl1Dm0kTsrc30xG6TpjcPEroiOIA4Y0PiMBo24wO/uvHojTjGW8OJm
         86Yd9Ci6quSow5eHlgg7/DDW/wwKxFA17CRCClmhxftDLq2FkLi3yk2lbGVa6/dtZhDs
         9NcSl4RJGX9n03PEmF9GqEg6HgVKdAdDq/3nkgYZuYxsCjfhtgPe9D2/E0/ti937k5OV
         QvRwFIZr8XGmhU58TWurELVbY+o4NJ6B/o8gK/RUKrjG+2Yq0WCdy//i9hOFHHYxbCoq
         t7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318249; x=1796923049;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceiyIKv0Dot+eIkBd/ep/JxEI+VFsj1x0/mAJySljYA=;
        b=aRwKs8uSJI9xBViXmrSRSVUrAQNO8EIPALNaLHiyOREElFUP4CG6MXvY2g3bAmU2hf
         iMkrVmzXKoVWxFHQMudKHObpu10OfJ3zIgeMN0QW9y4A2GXYrzw+Nwl38ndQrMy3YjRy
         2c94lmG0PB85zeKKPwTtfKzf499myixDsTNp/xL8PwJGJ+Wf4AMeUAnWlTQ1I4idn4E5
         YHMIw6RWi0JcIfl/EBUtOgdf4EALxNYZAAxs42lk2fJhVlwRtvJh9aWufEfHRhpH8tXz
         tMXWd+KUgpMB/8vgY+azHyyaTtY+6FzovSWtT2brIKUZQiT+gRHfU2CwGGa2khCDwVQ9
         yOLw==
X-Forwarded-Encrypted: i=1; AL+hErHrBbXg/UJd8v3rBbJaTV+698f2ZxPkeXF0vDUayepvmY3nw94oUmvOf/y26Yy36gZW+sHy@lists.linux.dev
X-Gm-Message-State: APuU4Z/TDHKSjMWOzJ/euW0abuIoSU6SnWNqVr0VczEmVOT60GMC5RJS
	wf1nV5CZYYHLr3B5J2T67O5C68EkHHKIGxcdeV1L/MCV6+nqLKo0Rrv/hMiAlQKIHC1kzlxWqN6
	jIAMA8nxTvw==
X-Received: from otbek7.prod.google.com ([2002:a05:6830:7107:b0:826:a87e:af1b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:441a:b0:71a:f498:3048
 with SMTP id 006d021491bc7-71b394384c4mr34060941eaf.25.1796318249042; Thu, 03
 Dec 2026 09:17:29 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:41 -0800
In-Reply-To: <20261203171642.440891-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203171642.440891-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171642.440891-3-irogers@google.com>
Subject: [PATCH 2/2] PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, Jingoo Han <jingoohan1@gmail.com>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep are currently
bool Kconfig options (where THIS_MODULE is NULL), so omitting .owner in
their struct pci_epc_ops definitions does not affect runtime module
reference counting today.

Initialize .owner = THIS_MODULE in all three for consistency across all
struct pci_epc_ops definitions and to prepare for annotating
pci_epc_ops::owner with Clang's require_explicit_initialization
attribute.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 2 ++
 drivers/pci/controller/pcie-rcar-ep.c           | 2 ++
 drivers/pci/controller/pcie-rockchip-ep.c       | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index e6060bb0bbbd..d5223597b5c9 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -8,6 +8,7 @@
 
 #include <linux/align.h>
 #include <linux/bitfield.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
@@ -949,6 +950,7 @@ static const struct pci_epc_ops epc_ops = {
 	.get_features		= dw_pcie_ep_get_features,
 	.get_aux_resources_count	= dw_pcie_ep_get_aux_resources_count,
 	.get_aux_resources	= dw_pcie_ep_get_aux_resources,
+	.owner			= THIS_MODULE,
 };
 
 /**
diff --git a/drivers/pci/controller/pcie-rcar-ep.c b/drivers/pci/controller/pcie-rcar-ep.c
index e33c66caa1a6..b9df4699178c 100644
--- a/drivers/pci/controller/pcie-rcar-ep.c
+++ b/drivers/pci/controller/pcie-rcar-ep.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/pci.h>
@@ -463,6 +464,7 @@ static const struct pci_epc_ops rcar_pcie_epc_ops = {
 	.start		= rcar_pcie_ep_start,
 	.stop		= rcar_pcie_ep_stop,
 	.get_features	= rcar_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static const struct of_device_id rcar_pcie_ep_of_match[] = {
diff --git a/drivers/pci/controller/pcie-rockchip-ep.c b/drivers/pci/controller/pcie-rockchip-ep.c
index a20536d50c9c..4a6c9dfeab83 100644
--- a/drivers/pci/controller/pcie-rockchip-ep.c
+++ b/drivers/pci/controller/pcie-rockchip-ep.c
@@ -14,6 +14,7 @@
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/irq.h>
+#include <linux/module.h>
 #include <linux/of.h>
 #include <linux/pci-epc.h>
 #include <linux/platform_device.h>
@@ -704,6 +705,7 @@ static const struct pci_epc_ops rockchip_pcie_epc_ops = {
 	.start		= rockchip_pcie_ep_start,
 	.stop		= rockchip_pcie_ep_stop,
 	.get_features	= rockchip_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 static int rockchip_pcie_ep_get_resources(struct rockchip_pcie *rockchip,
-- 
2.56.1.839.g22a8290db9-goog

