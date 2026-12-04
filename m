Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343439;
	b=duOEacdpP8hSt/u6ddPjQHkg5HfudYvMHxfX+200Jm0yAmhD0PIM4OgQyJwQAriiRUvT
	 pGe5Ma+ldzOqr4ZzYvewFwXOW4hgovNAgzB72U3ccFe3WD/v43GwXFTOcKXEZFAmFsuEv
	 /Kg8ZB4Yf/PyC9y+xBncXTZGKD5RKh8NycIcaApWC1azKgBs2P6BkBig32u+/ibjOKAz5
	 uDvxyICgv6ULlzBRQkfO4AsRZBiMOZNlR27dcSzzzKc9sVC3upcHePL8+YaKQW97taAQt
	 fK9CLE5irrT7We72dKzFtFpe+2TBf6U3+qvfGz4voyn+UYCOejdTixoMYeFoZSKt4hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343439;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=20YPoHwmb9K1AsTFI3uvI4oVZX9+UK0czJuzPJ6SkJ0=;
	b=NTS4putoc3ZdWuBdkXT+UEkHj0ml0095LIgJ4uqMssgUrEZybsFcPs5nRKwOC0YIgVrz
	 /sqVBQRerJJr0Kio4Kc4lq5t3RHBktSTRPjC1fEBcAKh9d3VfCaIpOGcIupPJ6/NZBmFW
	 sNKLPik/YHQypB+45+ZGNx6sZ7hvvEecbmnRXC22YM1JwIqfIKOQgZ6tM8RLUZa/JVhn8
	 22ydKu5kAayVhUkhD4Ff73Iq5ZbMgi0772VxP2gMEdkECGTIANpPudn9LL2YFz6Vh8WeA
	 BxlcIY7FTrpGxypV1LLj804ij1As7uJlWUAGCUvjVaSj2Z8skdNiT+qiebTks7OUohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=Pj3ckMTp;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F07C606A32D
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 00:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F07C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=Pj3ckMTp
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=RFL2x/fEHtePrYr+Y6U0sbcSgD+MqTN4MlZySYNgca4=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343436; v=1; x=1796948236;
 b=Pj3ckMTpX/V1NCsf4EZsXJxS/fZkIpsQmwDq1WJ5jKgPPG99pnfRMBXzLyZ8iD0buOKM35q7
 vqLByQ8FZ9QtG0TAt5MClO5n9gLKjuPVh+oCyAhtJe0UzAPc8v0mzV86qS0xd7UwVVrol9xOcf5
 xNtzHdFMSl92krIj+JrlvAq2j66aB7RWpv6cGAun//+XNsaU208vBKFiifL5UBTMBzNNi3Xfa0W
 fKGCZVv13aTlW6z1oYjRKKpGdytNaSDKattUyJnVNwoKPYSlbqPrRtBgQoy9DkV0uqkf9z9Mn1/
 U1tZn8/0szMnXZhPRNPPSPkxPIubdFOnxErboqtxKodgA==
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2000eaff4a8a27c6;
	Fri, 04 Dec 2026 00:17:16 +0000
X-Mizu-Trace-ID: 2000eaff4a8a27c6
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 04/11] clk: sifive: prci: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:42 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-4-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but __prci_register_clocks()
fills it before it sets num. The count is still zero with Clang 20 and
21, where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3,
which use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/sifive/sifive-prci.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sifive/sifive-prci.c b/drivers/clk/sifive/sifive-prci.c
index 402b905d010ed..b4544d024dd88 100644
--- a/drivers/clk/sifive/sifive-prci.c
+++ b/drivers/clk/sifive/sifive-prci.c
@@ -540,8 +540,6 @@ static int __prci_register_clocks(struct device *dev, struct __prci_data *pd,
 		pd->hw_clks.hws[i] = &pic->hw;
 	}
 
-	pd->hw_clks.num = i;
-
 	r = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
 					&pd->hw_clks);
 	if (r) {
@@ -571,6 +569,8 @@ static int sifive_prci_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->hw_clks.num = desc->num_clks;
+
 	pd->va = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pd->va))
 		return PTR_ERR(pd->va);

-- 
2.56.0

