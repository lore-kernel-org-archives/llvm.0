Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318247;
	b=BhnC19cClKw9V5uKior/UbOKmhHAk0YM1gh3LTmUZFsLOgi3ntDfbEwHFvSzqwmmlI6k
	 HL66ydwXTBt7ZasRHO89LWjUbK3O7BUy2EJpxrpuKG3liu/VU4fcQdj5zfGDdbsNKIjKd
	 XIG8ReLRsVuKJyaH+9kerbKChbPnQHYtfgdxsT/Bn8HlOWihcfOa8klXUuQQ2TLoUEi0r
	 lbEhKzfOn8VFeHwuCgvizSYvzVYtY9NDFsamt9Ce34VvNJhGOO1Ty9308w4Sprk/pcqTM
	 88sHWS21GOgOJd9Clzge9ZWwPuBWxr6MChIbRkJ26L1NbUUIWjueacRwTa0oSt3Idgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
	b=f9RvNqlTILo9GN/ooqvksjbKGXzpRUExXk1FMT7gcK1exPN/6Z4o656E9qIe02bH5O6v
	 SsKA82qjmxS7+yhK3vcMxOq4C6GcxPdQ44AFGedSM9kJdnTYKgz8mobcjrzUZoC8uxb7e
	 efBxDUOS9sh8+VX5OQLXnpqqLllUoYqj3qn/UdVg2k73fLOXeUqeFHbey2zsG9f1bwOLZ
	 yF7HxtwPBlmRD+ZRxFkUHJ51iVQb5LZxyCuksGHRdQUZVXrz23V9n9WPbZjUx4y2UfOCr
	 2q5irHBiDC+XWfp+cn8d4qDmeme4wfDKPEhT6hdUM7kH03XMyhGiFEJjkqKx0cl5dag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AOVbqADP;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96123606A683
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96123606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AOVbqADP
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2517c88.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318245; x=1796923045; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
        b=AOVbqADP15hDkT6ojfE437fXdK/OIptXtnNxGryglgX3PQpHgfAkEzPhY+3tCOstPY
         /rKJ/p5oRS6H3JAemFXgFgR8ttawpAgxFmA3l9iadOsnCDa7BIlClerNdtmRSqMA8jvJ
         eR70kITWgw/scsimi6zHXEPbjfvJ3kO0oRnHoVF+4NYGPzBTtlWjhYjNKYzWhHu1cQI+
         LnJR9FXRVJJwnH9zXK5hoIOMHImRBtW0yXOJJh+XaYhSiHTlTQaRBNoruC/WGayscJVK
         pCUD3VlY1SmqNNB13WQI+u7txjCYJUHMLTMVl8u8jmfbXjpkvY33ONMi1ACgOiiGNLZE
         vrPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318245; x=1796923045;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ztn+kN7tj1NnIFfn6G7BULyCS6HVIDaLQvjXJ3xR27I=;
        b=EdR7Tv7Shr7E+eqNgy8NwKYQyILfr7YPg52uyK0NIASDxb2jTM7z0lCuSY9v1fYVHJ
         if7spfliSErQjY6/0si2e2DMHFqQiNxQpLwMqfX1pcpqyRaVgB2LjkrtnLZTMJhxejt0
         ocVvY0S5M4hNecByOXDGRHsSxmElKF0b8sSYeXVKEfMGWtIeskEs1uag0iNDvUcttM6+
         1RI7MR0QBMdXVR9qOQlI9pBa3ORoZtyy9soWkHTb5Hcfw7EMVoYW5tnp9jvGPES1IXI4
         ptRI2K1mZZf4yiSFWaGLz84cytddDKWfM8dLSIzRSKYeGMeSEpdHuAz/jqC5uUr1xnXi
         vjfg==
X-Forwarded-Encrypted: i=1; AL+hErFnuTrOhdtqm/LI/r7u7tShEVX8VUdjoIr1dXKq8eLCLXanmfTJaO8+0QxrncoMvuCcA8mu@lists.linux.dev
X-Gm-Message-State: APuU4Z9+kg7ALS5RPoOPlVw46pLV4MDI2MpXaXXCIOuaIvscSbu2QtBL
	Gn9gyN7Sru7Ph7Whofx1DbX1v3A3NDYY0ehhmboAMbvLgeVfJTXyXZufKUDOVGcK78T3KcKY6zx
	rOaqmtKqP8g==
X-Received: from dlbrd22.prod.google.com ([2002:a05:7022:f116:b0:1b5:b72c:2816])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f319:b0:1b5:cdc4:c43d
 with SMTP id a92af1059eb24-1b5cdc4c4ecmr2812034c88.13.1796318244283; Thu, 03
 Dec 2026 09:17:24 -0800 (PST)
Date: Thu,  3 Dec 2026 09:16:39 -0800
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
Message-ID: <20261203171642.440891-1-irogers@google.com>
Subject: [PATCH 0/2] PCI: endpoint: Set .owner = THIS_MODULE in struct pci_epc_ops
From: Ian Rogers <irogers@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-pci@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pci_epc_get() / pci_epc_put() reference count epc->ops->owner, while
none of the four struct pci_epc_ops definitions under
drivers/pci/controller/ initialize .owner:

  1. pcie-cadence-ep (tristate CONFIG_PCIE_CADENCE_EP) - fixes missing
     module pinning when built as a module (has Fixes tag).
  2. pcie-designware-ep, pcie-rcar-ep, and pcie-rockchip-ep (currently
     bool) - initialized for consistency and to prepare for annotating
     pci_epc_ops::owner with __must_init.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Kconfig
module eligibility and Fixes commits, and draft the changelogs. All four
files were build-tested with LLVM=1.

Ian Rogers (2):
  PCI: cadence: Set .owner = THIS_MODULE in cdns_pcie_epc_ops
  PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops

 drivers/pci/controller/cadence/pcie-cadence-ep.c | 1 +
 drivers/pci/controller/dwc/pcie-designware-ep.c  | 2 ++
 drivers/pci/controller/pcie-rcar-ep.c            | 2 ++
 drivers/pci/controller/pcie-rockchip-ep.c        | 2 ++
 4 files changed, 7 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

