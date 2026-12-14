Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287459;
	b=H+hkYFoHx40WW5t5YenC+xMchqW4rfM16xYvHKJF8wBfIMZMvGJwYsquwutymlYWLcOm
	 fBQ//MOI0WbHQyPQ/Fjt+8zzH8o1pOFtuJR4F4LUWy4i4BsaH43Rsocp69Ak7B8ZERnfY
	 4DL8TokO/w4Az7Zk6O0tG2OkgcvVqfrDSKeEaaPYf4tEdBHuNlJ6W8Fq+DTW2Bf0ruXwK
	 mXWykvTrICqflO7xqDYGUs8MmZzvLwbPnIjHYbPT+qBoRUyjlinJKguhUzoES/13Y0SYz
	 Y1G1+ibmF4iKGRlzcvrDX1fg9909tsiGT6u4KjJ2LmtRdzLJ0MrRd3prBKmJUw+BEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
	b=PlTP7D96bXH4Du1ZhPTIqEQCwvyRFt+ORtbmjBdUXfW1TKkEPY9AYlLomoZErhWX59NI
	 PxIIzqgC15nHt30JqE2dou4ckdOhjThFg2mBChzC9XDtUDmVcs/tGLYhO1oExtHnyokoc
	 36pDKC6xAN7olj5rA9l4HspAELCrwGE2byJ3CUhfW9bjlw4zLnqFz2lus4Eul2Ufm44lh
	 ZT584Y/qIIfmaLNuJGy9wN2wlNPb/fSWa8LEKb29Mc/UlS8iE/nNq9r3BDtW/UQ5aulYc
	 tnUT4QmDYFpDEXZFNUcpNDcZBnKrVxhbjD2blZrSWv/bc4mLzWHTWuDPdK4y0HKIZkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FtokmDKC;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DC9606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FtokmDKC
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71b16de75bbso133484eaf.2
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287458; x=1797892258; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=FtokmDKC9GOOk4nPlK/24809O8v8SFQNWR51bZWasy+zvxSHodafqrDSNV3m71OSbF
         OGEl1bGhMObknc/5z7RZuNL+dSP6LTGYt5yVEpnVEuMGCxQNLLXBOTD/zH19h5uIFQWR
         m+ctgHO7hmgwge7oFwrR3ihSyaPJOxrItsOcdM8sNbaVBO+i/Xx7th8hPS+DaPYhEra7
         MC50iaXSmbXIARaBoD0KLrjXpSmfcMFstAXc3yT+3TrmEqpbHiXC+wVF8eian6X+OeC8
         Zs+d27Sw3O5IjbDRLhxxB9XQBB328TizimCy00jgmra97jKh8W9+zUIRH0nP7RYn8i9z
         Ic5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287458; x=1797892258;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=emlV+rD0CGARlQEF4t+noH2Ga+5jS1tHM8G5L6Nl+VPUdxeJn6l0VtYR4ymKmTH2zx
         WucAwBhBMZwr0WsTma9UKYu9WTeLB8Hvjx2u0+rAktciCec9ivNAlAGpiF5JOTmbVIFG
         Mj3yK/wNWe1kN7YYHI1pTLTF55CicalLBuLx6mSwFYjhDcI87t1lBvydteXxlqW6ZkSC
         QUOCUfD4K4612cU7j4NYdI6ySZAMM7T1qie1mbV/OpISvnG2BL5wmMLSy8mTUwCa4N1Q
         YuaE2nRo8k7n5qkTiBz+hCp5oHAbk59xSYE8bUfhfXaimlEUdjO35SB9DNpEzCTckghu
         eh9Q==
X-Forwarded-Encrypted: i=1; AL+hErH3fBTRJ9pl1onEc3hbdK+N66FnLHQoQYVzNcBCr8xE58F1Nc0p7DUT+11ZXtloUqpcuVJu@lists.linux.dev
X-Gm-Message-State: APuU4Z+0BJnFI/+qtLyqqSROiWkbWorYoJ/Lw7mz3yiOJlFw6snQEjgn
	0jmBt4FBRnpVZYnloQpjvlHqm975tdDewXoQtNHLe2PeoGvfwgL7JJMvSKNd871jNgLJ61g0gw/
	tVA==
X-Received: from oobcw3.prod.google.com ([2002:a05:6820:1d83:b0:71c:3bb2:2680])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d3:20b0:71b:16dd:fc29
 with SMTP id 006d021491bc7-71dfa1d002amr84093eaf.68.1797287457688; Mon, 14
 Dec 2026 14:30:57 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:53 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222953.2480329-1-elkin@google.com>
Subject: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon lookup
From: Elkin Cruz <elkin@google.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, Rob Herring <robh@kernel.org>, 
	linux-omap@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
optional property is absent (-ENODEV), and returns an ERR_PTR on other
lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
j721e_enable_acspcie_refclk() and regmap_update_bits().

Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
error pointer to regmap operations.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..961674ba3231 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

