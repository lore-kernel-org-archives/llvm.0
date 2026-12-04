Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343467;
	b=CJIn158PN/UWpQZg0MQpED7KWziwKBGeSvf47WAQOQ4s/ku9rnBdaecuPyvSZCc88Jnj
	 A0I/z0qcWrIs0i/oI/SbQLYBnl7g4spmZgDI5OtguK4I5Gk1Pv8/V8EEYHFjcqn4adClH
	 Offgk+PmGf2NxSAaddgNhCdq4lf6FCqhnqzw4hB97hKuzIaqMwFz7AX4AyrnSpV1ZhQya
	 bcV5NYC0T6k2CAc290FgDhHZDju3UaWrf8f+W5tKTI8GV4lZvAiDblFO4uiPpBov3PMj2
	 7GQRcrbUqpcErWDSa/QmJ6PnQOqUH0YY2iwdqUIiKhIThwwnT+yoxwUvtO51Wsz+fVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343467;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=9UFWeAKRx4/gnJQmPei9RWS7t6vaDuHcaYJmIs+UTEE=;
	b=r/6ShfkAglYT/+HNyxqdYEld+0O3FeYv9hoD0edWrCWjV1asPHI/UvmiwQn8DxoafqFn
	 xHNJ44vMSqzDmMceGbwg/S/AIhQSO0kJ8p2CRNcGuYOgeXrkxir6OADhXMJrpBtYnHxoV
	 Qtl4Sw4x4jOnLfUYSPiDTGZ47ngxa7q7vEU7VrpwbRUMOCv612Dq+EfDzuv8MvivW17OI
	 ejmijcMhfr8rk6n5G3YpMVYcK3/SFhA2TxFHRu73Jz/MpYdiaTq54x+tisgxUhwGRCoiL
	 7bNp93D/FV0gNWiwyTCBb4EYn7jTy/bSEds62bZLZ9zn3nHlzEgrT4tVqJYZtB60nYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=bJcu4OIw;
	arc=none smtp.remote-ip=91.218.175.247
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FB7606A32C
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 00:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34FB7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=bJcu4OIw
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=LfSV0qQNija+3fqtwhEPvv8ZI6hksmeMy+jN+qOHhPc=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343465; v=1; x=1796948265;
 b=bJcu4OIwSqD1DvXwu3/+dVpvvaSEF8/609/3IvYKGd9GMW5nvWAgNl7rEXY9a50P1Z1k5HW8
 5FLPBWYt50wzocyKQ2hsU00pvSSQA+Tm/VU3VLovNN8INNlLyldeOyxUTl+sBBt6lQCp0I1cHdD
 1i9rWFMoggveglamn63fc6C6Z37vFu1K65htynZCkquow2sA2fv6+dxjWJNcp/XKHVJ3/B/3Hnx
 sRFDCGLmIx0m6aan+MdUaChUfBQbgiLbW2sXr8lvhsuw1zTah+aqrVS04acrmUwc8wkiQzr1U7t
 MbCXuWmGGwPcYvG1owJ1b21MUZhJO3R1jjRLqPofuAX+g==
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 63d03206d27dac6b;
	Fri, 04 Dec 2026 00:17:45 +0000
X-Mizu-Trace-ID: 63d03206d27dac6b
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 08/11] clk: starfive: jh7100: Assign .num_reg before
 accessing .reg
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
Date: Thu, 03 Dec 2026 16:15:46 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-8-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

reg[] is annotated with __counted_by(num_reg), but
clk_starfive_jh7100_probe() does not set num_reg. The count stays zero
with Clang 20 and 21, where devm_kzalloc_flex() does not set it, and on
v6.14 to v7.3, which use devm_kzalloc(). With __counted_by enabled,
CONFIG_UBSAN_BOUNDS reports the accesses and CONFIG_UBSAN_TRAP makes the
probe trap.

Set num_reg as the other jh71x0 drivers do.

Found by an LLM-assisted check of __counted_by users.

Fixes: 838c0a41d7ed ("clk: starfive: Make _clk_get become a common helper function")
Cc: <stable@vger.kernel.org> # 6.14.x
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/starfive/clk-starfive-jh7100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/starfive/clk-starfive-jh7100.c b/drivers/clk/starfive/clk-starfive-jh7100.c
index 079da88ec66cf..c16343a41b21c 100644
--- a/drivers/clk/starfive/clk-starfive-jh7100.c
+++ b/drivers/clk/starfive/clk-starfive-jh7100.c
@@ -291,6 +291,7 @@ static int __init clk_starfive_jh7100_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	spin_lock_init(&priv->rmw_lock);
+	priv->num_reg = JH7100_CLK_PLL0_OUT;
 	priv->dev = &pdev->dev;
 	priv->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(priv->base))

-- 
2.56.0

