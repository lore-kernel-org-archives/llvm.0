Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343433;
	b=GSQCNQlCmlnhKp6DwB9AiMgn+4TUQVIPZDiiAUln53Eky+qhCMYgzBG7SIDtOTd1i/Oi
	 R03VRGJoeiZ/ITHP/4vspjM3C8FB6LbbeguASab6dHkvwD0Ki3Eh4Be3NPhE9qd8Gg4Ci
	 Pc4Y/pGQcH5IkyZn85FHA2e6Eck7IyI6+728nCIXGG6d18Hwpn4s0xuS37OtftSmuuaJL
	 2+Lf7Y7ykUQLpaGFebG1M1UQJMuTp9KUQg0lO6MCpINcySfwfzbp5O84IKWN4Ia97UNGm
	 Gc9FSAB9KLwpFpjtl90D+nxZPUMHp0lnLi+qfYnc9MhF8m27ylkocupqEWqBXupTXjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343433;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=k0ERjbySl1rpZJmxmzQMVKhaZj99ztIy06CbadqNmmk=;
	b=PbZUxiGiAwKlMN9VE9yOVIEm25b8XnjHooC04VHO3q6+LM3nUEFSPm3/LS4O01ts8hIH
	 Jdjz6xh6Bt+HyI4LbYbhmxPjQGrH7z4NEJXMxsODBslGlXEbm0O71dQIy090MSYJ5FcLS
	 Ow3Bx1OplV8e10gytbsJikFO8onA+Y4tHTozWZ/qL8c6ncGXdiPfd834CoDBPSIPbqEP/
	 tageIAlxu4NSujcq8t48Qr7rMz4wFgzUx6btIPcD3nLQQkhM0MO++Mz2JIHvrEDYRx17c
	 /LCsuEYEWkHcin48NxDZlDD/gpUpijTem0bl1Srjn9/NeyqFtaNbtuPc7KyJpQmlr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=S661rHdX;
	arc=none smtp.remote-ip=95.215.58.235
Received: from mta1.migadu.com (out-235.mta1.migadu.com [95.215.58.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16D2606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 00:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=S661rHdX
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=plaSZPz4gmfUf5+sIpO5/g5EKaqwuJUcuCcgMHUkzKI=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343431; v=1; x=1796948231;
 b=S661rHdXe25e8z+g24ZkVZ9vbZGCWvtjpiM+wH9Swf+vimU8FS7cY6xHjt18t5z33qdVr+s8
 kGxyXfrJUGl/hcBEtycGgJWQ+RTKoUgmiOCT5RKWi+7ECDJEgTZyTXvj8b5rkpt6kXurGd2cV1a
 rDmBA/QVVgmzHKGR1cs8MSg14j7+0eUEd3wrQGqYqhCygafirbhIIwmKiYx4x7FNO3vLNVJppY2
 ilbIwSVzKIEctAMwA9JrfCvYIvcjX/v8vd5GT0eanypgd3Np1JFV5uEGn5L55nDIggCNY26dYwP
 hiJgxTsVjkGVAEmMjUlqoeKFzqXoyce9mm3jeSR1iLY2Q==
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 12d2d10f5d005853;
	Fri, 04 Dec 2026 00:17:11 +0000
X-Mizu-Trace-ID: 12d2d10f5d005853
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 03/11] clk: mmp: audio: Assign .num before accessing .hws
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
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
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
Date: Thu, 03 Dec 2026 16:15:41 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-3-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but register_clocks() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/mmp/clk-audio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mmp/clk-audio.c b/drivers/clk/mmp/clk-audio.c
index 19233684fbf9b..6b74aaed64b41 100644
--- a/drivers/clk/mmp/clk-audio.c
+++ b/drivers/clk/mmp/clk-audio.c
@@ -340,7 +340,6 @@ static int register_clocks(struct mmp2_audio_clk *priv, struct device *dev)
 	priv->clk_data.hws[MMP2_CLK_AUDIO_SYSCLK] = &priv->sysclk_gate.hw;
 	priv->clk_data.hws[MMP2_CLK_AUDIO_SSPA0] = &priv->sspa0_gate.hw;
 	priv->clk_data.hws[MMP2_CLK_AUDIO_SSPA1] = &priv->sspa1_gate.hw;
-	priv->clk_data.num = CLK_AUDIO_NR_CLKS;
 
 	return of_clk_add_hw_provider(dev->of_node, of_clk_hw_onecell_get,
 				      &priv->clk_data);
@@ -356,6 +355,7 @@ static int mmp2_audio_clk_probe(struct platform_device *pdev)
 	if (!priv)
 		return -ENOMEM;
 
+	priv->clk_data.num = CLK_AUDIO_NR_CLKS;
 	spin_lock_init(&priv->lock);
 	platform_set_drvdata(pdev, priv);
 

-- 
2.56.0

