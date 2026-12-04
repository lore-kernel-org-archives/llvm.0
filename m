Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343419;
	b=w2SMRIhOvIN0R+p7Nty3sYV8W0xQFjct80Gbh9Gqs19C4wrAP2WB2pq2R8JhqIdNfezZ
	 03d3aw046YwHXNbY82rsvyqf7Ffe6V+yVPPH3ncAlF18YWkMrEKWt7PK3ARPs55M7a2qZ
	 vhDIGO8mg0JY5057L219DBkU0KOO9CJQgggn8311sPwuXB7JaApgVeSDbPJbm7+gb3ov/
	 2nIg5M4RRM0kG+neDJcFSlOcSBseR0FLryX92T+6biThqjoflSmxImL0LTXjlnFi+6ogE
	 nU28pRA4nrCvlDxwyGxG0nPKup7rjh2aWB/LcPXlvKJts7gKA9wTo8C8JmXbLtehc/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343419;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=dMYXBwkdvlkbho+CCKxYMUD7CZmtgSmzrUaiOMZpkiE=;
	b=MHyhwL6/W7JcmLzOS/kQvwZafkPtFBNjskgTGBZFJliKnyYI9VdWWAzaD+KmE+ds5lHq
	 rSH3+hS3jN6/8LMWITQXiQQ7yU5zK4QsFNYcyprTcHlACoGYoqFezNLuylKGEuUw8Nj/W
	 eICLf4HBFuEzefDTCt9qiHkConNurEZ/13Nr/B6bgMckGYAEXB69MViKHXDum5xfKDYvz
	 TJPRu3UXNpBaWMBEv9rM7CxVwIHenvIsSGf5Uqe4mcvn6vCyepfav6U4RejevjZkGKXi1
	 zutwyw+F4QGFZVnKCwRLRdDlNzxebpzZCQi8gHU31uYnGTTAlI/Pm7e7maVZm54OhIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=G9xTRM7u;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F65606A32D
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F65606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=G9xTRM7u
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=n8fAEwU/+V0+M4oOQiC6AP5vWDMrNoYiY/0fH+eOEuY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343416; v=1; x=1796948216;
 b=G9xTRM7uTDUn/AISk2qpP1cgSaoSPjqnnC99hB8hi8F6xQHwaLLbFdpBTeRRCHcpo0W0bZwe
 QADVyo5VGc+JPwQAoycRL8CZq8dK3E610qakPK8nlv1I8Fti5bWMQBNxoBJsPqyFMg4LVxT7WPu
 kl46MbPSLhOHM7tAn1/YsxaNYV5FCKI1GJgwDwAKGxN4lUy9ir0Z6+n2wxh0NTINLiIOLjdgLMw
 B4O7awbUgmbBiFQESFSCUx+Njjl9VD1QFh+Ixj+spnhW9bwCn7CLfE2V6W+KE3aLfomfz2YSBm7
 yo+rKKszRDjP1gkalce6D2QGOh0p6tbkxph87tuYh9fsQ==
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1b67959b15b3f755;
	Fri, 04 Dec 2026 00:16:56 +0000
X-Mizu-Trace-ID: 1b67959b15b3f755
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>
X-Mailer: b4 0.15.2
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
Content-Transfer-Encoding: 7bit
Date: Thu, 03 Dec 2026 16:15:39 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
CONFIG_UBSAN_TRAP makes the first one trap during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/anlogic/cru_dr1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
index 478a52d5fa36c..b4ab385455e8b 100644
--- a/drivers/clk/anlogic/cru_dr1.c
+++ b/drivers/clk/anlogic/cru_dr1.c
@@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 	if (!priv)
 		return -ENOMEM;
 
+	priv->num = nr_clks;
+
 	for (i = 0; i < nr_clks; i++) {
 		const struct cru_clk *clk = &clks[i];
 
@@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
 		priv->hws[i] = clk->hw;
 	}
 
-	priv->num = nr_clks;
-
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
 	if (ret)
 		dev_err(dev, "failed to add clock hardware provider\n");

-- 
2.56.0

