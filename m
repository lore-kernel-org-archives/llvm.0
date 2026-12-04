Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343481;
	b=GIk7VNzo6/rg05S0yCWJZwz2eCPIUxjcuj3fu83XSGD8DRb9oZnu+zakJQCRfgCRHQLP
	 Fou/yZR+WlZ6wvAUtMGnOjZ9ZuqBKk2+6gaTWY8Tm8sUAYet0323wrSp1Wx1R4ZUItDmr
	 q11X0L/AWmpIh7PJnkdiJoaCicIxnLKXDDJn2uD1CCkeA/4o+EoM2uUwrZuT5i5pYkPpP
	 i83+naSBaVZyqWZLcdyjFyu5coU3H4KMGPPaBFn8hUDiVB0+MrnIWlmA7Bu5ybI00OX9B
	 9ZJ18QDjn1/kZwVm6UiWp3Yl+AP7Ea7ALypsqFFdu8NcR5smvKD925XUkluAnoMls6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343481;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=O2K/A8mvQTc62hkuCTON0P5FcW0uRfySVvnM6wyXdqM=;
	b=1TQ7m40ZZKN1xGEx3YhDLDyhQHX2QLQ6/o3FX8Zz09fiInw+8g2Cur8gedA0DxjDhaau
	 1BSFnuOOkJ3BEQ1M+gJeDNSZp1T2FlvfBYjuJKjNLjGGaCCX9rTYx7URNqIGpDw5HXCvK
	 8Rg1MSyjL0UKTql2QYGEBVRFDPtMUBOeZlfNsTK8klh/4j5TGUhDOfUpoBfHSGh5SfVQm
	 njF7ewgVPdhzgb+lgFpyjJMlIpJskJAEqA4D8nw+Utpitu386XEpQRLOCOYF3aj3lFFmQ
	 oJoEZEpu20gL7bks12SSq1x86tMhLb2tmRGTFkxcmjGkIDR/zhn1x27zt1GQsPJO02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz;
	arc=none smtp.remote-ip=91.218.175.17
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F4F606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 00:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F4F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=IR+OcPVz
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=yWPjGqK6by/9xduL1Bx+Br/dtCg1VI+8REo/r3pYBOE=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343479; v=1; x=1796948279;
 b=IR+OcPVz+YN10ht5hS7cHutFULu+BW8E4IxPZfvQamJZjF7YuA/AVuaZ3+oB35faXwjQFnaQ
 D1LN3IppRBKmUD6C/wtXnbr/5KRgX3H20G1u49NchSLnQpvwpvdtEVhrpruhKq/embJLzOPhRVa
 t7UkgD9oJXtuq2tnVSiJKDxfGxDglbEA/hBF68sIPA/hcFFbCiI+NUs2TQ2YjjJRfIb4mIXj5zh
 z7/YJnk1VfoSm8lE6PVGaFwDBHUjC8juLXr5CpDxEf9o7i1nv46qGSrmb2CnC3AYCa1XQfigjL/
 uxaul0htDXWjhvcJOu2BrMnreDlfu1PQQbRGuyfKPNjXg==
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c609a6034af4ef88;
	Fri, 04 Dec 2026 00:17:59 +0000
X-Mizu-Trace-ID: c609a6034af4ef88
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 10/11] clk: bm1880: Assign .num before accessing .hws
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
Date: Thu, 03 Dec 2026 16:15:48 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-10-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but bm1880_clk_probe() fills
it before it sets num. The count is still zero with Clang 20 and 21,
where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
during probe.

Set num before the loop that fills hws[].

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/clk-bm1880.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index dc13d90bdd919..e2511991eeea2 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -893,12 +893,11 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->pll_base = pll_base;
 	clk_data->sys_base = sys_base;
+	clk_data->hw_data.num = num_clks;
 
 	for (i = 0; i < num_clks; i++)
 		clk_data->hw_data.hws[i] = ERR_PTR(-ENOENT);
 
-	clk_data->hw_data.num = num_clks;
-
 	bm1880_clk_register_plls(bm1880_pll_clks,
 				 ARRAY_SIZE(bm1880_pll_clks),
 				 clk_data);

-- 
2.56.0

