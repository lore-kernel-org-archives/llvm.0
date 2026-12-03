Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318248;
	b=n3MspdBjO0GH8//sfQe1hHOD7VSbZhR2reOpgRxuw7v6pB8SsulX5bgDdA1CiHnf5YjV
	 t385AgAFJkNPQ3IJ6IxaD3XbhGdOxRfDcn8ELXMvqN+YXUkjPqfxhee1MmZ3zmzfl47aM
	 gsaYeeBO7MjiKM/qp0rJnZu0UNIzMRUJTunZVBCQ/LG2Gz/YzqXFEhvPMq83YEA70nw7R
	 Wyyyd/WGIGTxEVfIxgCue7TZqkYAsIAzDAz7/bGZhXfdSTdyco/HSlaGM0/7vqzLYmjVL
	 PAGPnSHShWcMdQm9TZmw1ED6mTy6oKiR02I7iRTr6KzWyRPdecDEQVf3TjUN4Ab2Fww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8KpcnAPIuzbM/LDJ/LMKkReOv13naiOHH8XuWDNniP8=;
	b=WUQbNZjoVfLzxrnqKKWmmLwAY83kN28HAHjCbqkT5cmgXQr7zOBE7BDo7BF/r+qGEKyU
	 rll/kTA8GwXTg6q/tZvs3HaWgcE36n16DHLAZIH1nKtHyV15RkvzqM1/a3FEDSTIdW/Sh
	 gfS9IyZbw50he0K3vz6RW6pmQ6siXLywX3qj5OP7QFrjrwri9Qijp7eyq2CHyHKKX8KCf
	 SKW/9mRSaUPxOe59aVSuf0FJn+lx+O//hS1e93plm3txIpImWLi9sK2ZpJhbaex26JKqh
	 AzAgWvuQtxNMCSyNUzzE2FEkLM9NxUSk1uFeCMjzEdMPDY4NLhxiDVEy+YxJwUSymGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihDp+4zr;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EEA606A68A
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9EEA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ihDp+4zr
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso17614810eec.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318247; x=1796923047; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8KpcnAPIuzbM/LDJ/LMKkReOv13naiOHH8XuWDNniP8=;
        b=ihDp+4zrfJ+Nu3dH9lI2bCbvK2N06n2V+Npa1qv1wX4cNBpMnzHLi4YezLBUntvEcG
         EVG6ANUUQpnlMI9qU/yDssrJqq2tYDrb1ELOBW/SDufm1IFAFcyGruqagW1EsbJVZUiX
         t6PdgFfPDnvyVN9Ythmb6OftDN/9zsgSap2ggEklsXJm6efdwZ2jJ23DTFKUEKkkIdzK
         9sIJHCQ0AlvD5KHKX883vaSk5EbuTrxe24o7Az6TXHU6l+Ccxl48n2/+ul/p0/wzlKke
         qYWWtAsUebgY46M+yV+C8hGrxUY6ImFN3quNBY+qDxGCsDRamq5RmJfSr4vjx+hV20AG
         BahQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318247; x=1796923047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8KpcnAPIuzbM/LDJ/LMKkReOv13naiOHH8XuWDNniP8=;
        b=zsgsHZMpaYfbWJWGR1B1fq1h1wE/9REiX4sG2LzIVWErpuByDClTHAN2QGHWYPn64a
         ZC/cA4Yr0ibanVQ0C7noZMFko/ujwFz30A1B+YIL+hH32ajqmcV7NzkwJUpWgHlYTCEz
         ybMDklDVEzqQwtQPpCpvQFfnXxaYDHIM1o2oiNKBoHapXLWOUEhmze0U8iUrMICISbWG
         h1YefmX3ue9WYoFzVpdWD5GKestKtE5yW0+pVT426SwFxrBEhvH4pMAcVAjLFKsdUGXo
         N2jTcezToen1OOE/4D9vZywpapJV+KaOINA7ueC7e+9N2rkhAix8gLFTL1ma/Na2jX7o
         OAMw==
X-Forwarded-Encrypted: i=1; AL+hErFpf5TBQZXcTJ8cjpTUuxeoLoF64F92kPDYlfRNIep5UMKfcQmQcxECJ7/kPw8VmKNguD+H@lists.linux.dev
X-Gm-Message-State: APuU4Z9ZM4yemiG+FtVRSM2vm6udG54S4hmfmpfTgp8xxNOzLHEqEK2A
	YiRs0Gr20ddaTJK0417B6tbIOK/INiRRLorhuJ1f07w0ERYGU2r17wEHlK33O/swPHDili2usGY
	GVNpeH/Og4A==
X-Received: from dybnj2.prod.google.com ([2002:a05:7300:d082:b0:386:a9a2:8073])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:66d2:b0:387:2c32:61eb
 with SMTP id 5a478bee46e88-3872c326766mr7842228eec.26.1796318246510; Thu, 03
 Dec 2026 09:17:26 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:40 -0800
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
Message-ID: <20261203171642.440891-2-irogers@google.com>
Subject: [PATCH 1/2] PCI: cadence: Set .owner = THIS_MODULE in cdns_pcie_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, Aksh Garg <a-garg7@ti.com>, 
	Cyrille Pitchen <cyrille.pitchen@free-electrons.com>
Content-Type: text/plain; charset="UTF-8"

pci_epc_get() calls try_module_get(epc->ops->owner) and pci_epc_put()
calls module_put(epc->ops->owner), while __pci_epc_create() ignores its
owner parameter because epc->ops is const struct pci_epc_ops *. Because
pcie-cadence-ep can be built as a module (CONFIG_PCIE_CADENCE_EP),
omitting .owner leaves the module unpinned while an endpoint controller
reference is held.

Set .owner = THIS_MODULE in cdns_pcie_epc_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 37dddf14f1ae ("PCI: cadence: Add EndPoint Controller driver for Cadence PCIe controller")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/pci/controller/cadence/pcie-cadence-ep.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/cadence/pcie-cadence-ep.c b/drivers/pci/controller/cadence/pcie-cadence-ep.c
index a967f7762283..eda5e2da90db 100644
--- a/drivers/pci/controller/cadence/pcie-cadence-ep.c
+++ b/drivers/pci/controller/cadence/pcie-cadence-ep.c
@@ -648,6 +648,7 @@ static const struct pci_epc_ops cdns_pcie_epc_ops = {
 	.map_msi_irq	= cdns_pcie_ep_map_msi_irq,
 	.start		= cdns_pcie_ep_start,
 	.get_features	= cdns_pcie_ep_get_features,
+	.owner		= THIS_MODULE,
 };
 
 void cdns_pcie_ep_disable(struct cdns_pcie_ep *ep)
-- 
2.56.1.839.g22a8290db9-goog

