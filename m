Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271941;
	b=st35nwrRAqOU1aVdMR8xEw0dZavqmaDtt7YEfAPHnsaHe3sIQ08x3VOtLFV9iQ1lowzn
	 HVKS/0hLVw+rJ3994IZnA4CY+M8NAs0BPSFGmXUTrjbmNeXWbts73yviYAgbMPW3tZHer
	 CBhDCAD/a4mO8ca4Ueu1HWyPrYnCrURKv9MxieMJ79n+ImaVrgwt90VtSkeUdzHuYn/2X
	 2GCjawkrB0gWqcL1deNSgI7xGUyt+TI+Gxgk2GlamH36vOAHHL089FRAhW1UDLS7uDse8
	 6EqYBYfqOwLG4fp4RfSieC8TS2RD3Q1LreBiFlby3RDtxb238Bcxk7fz1mA99Sd/7bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=MgAMvtKA5cLxAha+nfGsdl47VcnC38ef/Hpl8wRtZNo=;
	b=s27wRgFnD4u/XVMg/5Czola+cp5qVwQ+Nvbs5IVdvBI4DMyyeSe3gWZdadtLWU47IA/8
	 gT0QOIvu/qRS/n9IdP0evmDfzpMNtDHVxPqasL+iXtkodiF85TDqkghsgvqNdghSRL5zE
	 VIaPIt4MPK/ZHUNzxD8jLQKpXNdTwZZNxwk1ct1hFuhZdNW+LfXb5JFgVKCT9O+B3JunB
	 DbXGQUt9+9iwq241x0WC9OyYyQTUSSjNsiws6ucIRLWXMDmw3E2uUMB1IsJ1iDGjzu3AW
	 D7JGpIlW0ctAPhC5X8pHTGLxAjc13lZZDm/ewUqmyPAo8/Hd1kv4eg7ryncqiTpw8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLPn8XPm;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553D9606A31F
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 18:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLPn8XPm
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so6953340eec.0
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 10:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271939; x=1797876739; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MgAMvtKA5cLxAha+nfGsdl47VcnC38ef/Hpl8wRtZNo=;
        b=qLPn8XPmGxDrl1t2OpyNgvtB21mzqe4LlvhiWGGTBBcDA74+b4Y29YaRVWJvz8PPvB
         8sNeRoCLWzbW4nk9O/BOlJ3H/niSGf8AOVlFT8U23w6kBeXzR8oU63un8InVew58O388
         ILs6HmJ814vPk+ZSe1Syp+NQMDyXNBM6dFWcpL6mARRQX4VZAy0fyfh1NuIfKO2qajFa
         TCxR+IhsqKzVnTt2dyh2uHnfpnDDF8NGB2uz3pHJdrHsqa93e1wwV5LXDe0kotvhtl/y
         TFMfO2op7vCUE0EMwXwlysHWE7tJQDbcJNSmo7z2KfqL4OWgi+f+uuc4YuMiITvKHxIF
         GuRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271939; x=1797876739;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgAMvtKA5cLxAha+nfGsdl47VcnC38ef/Hpl8wRtZNo=;
        b=Uu5rp70T47mwjJ4k1kdUl9ELKB6CR/QqGi7HoJzXjTaT0Fh+1G02SxG9+KdjIyCBEB
         EtveQNQ45hw7h5XL180jL1MYYlVrCLeSfsXY+9bJZNSUwmpi9Epg1iNOFXRoxTZc/waQ
         gK8sNrof5p8/f48sRbSf1JsWwhh+BkEk7dWkuM3mSdNGw+d5HX91EHLtxY2DisgOJjM6
         c9k8zz+OGXRvQryhymByd79rYhBDgw4PyXUc2YzVEmnueWeFqLr+YnGXG0mwCcQN8NqR
         q+a+ycvHGsbePQFJSnd/3hgXkZnkoAUXIrxUKpFzN1JTzUSlgzAkmoLmUmEr4G4Ez3YH
         fwHA==
X-Forwarded-Encrypted: i=1; AL+hErE6VLBQGa2UBj3+/bmZnie4UcRcdEHLg4LdUn4wPlWsysuohpm8Qd467rHAzCtVOXy1orGK@lists.linux.dev
X-Gm-Message-State: APuU4Z+a6/PpqbBD4NP088xbBuvhPf/ZkHnBgxSYXegPao4nGiiBLnUg
	X01ChVzp90dwjOTisilnZHXFxgew3eaFLtjzZG7MEswuM9+NPK7652ZNBTDi1Mz5Rmi1hDZ/b81
	eAo1rzDDg0A==
X-Received: from dyu28.prod.google.com ([2002:a05:693c:811c:b0:387:55a8:cf49])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2152:b0:381:a3bb:f945
 with SMTP id 5a478bee46e88-389f63830aamr10851738eec.22.1797271939011; Mon, 14
 Dec 2026 10:12:19 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:11 -0800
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
Message-ID: <20261214181211.524793-1-irogers@google.com>
Subject: [PATCH] ASoC: tlv320aic32x4: Avoid storing stack pointers in static
 clock descriptor table
From: Ian Rogers <irogers@google.com>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
	Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Annaliese McDermond <nh6z@nh6z.net>, llvm@lists.linux.dev, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aic32x4_register_clocks() writes the addresses of automatic-duration
compound literals into the static global `aic32x4_clkdesc_array[0]` and
`aic32x4_clkdesc_array[1]` entries. Once aic32x4_register_clocks()
returns, those static global fields retain dangling pointers to its
stack frame, and concurrent probes of multiple TLV320AIC32x4 codecs
would also race modifying the shared global array.

Make `aic32x4_clkdesc_array` const and pass a local copy of each
descriptor with local `pll_parents` and `clkin_parents` arrays into
aic32x4_register_clk(). The CCF core copies `init.parent_names`
synchronously during devm_clk_register(), so the stack arrays do not
escape.

Fixes: 514b044cba66 ("ASoC: tlv320aic32x4: Model PLL in CCF")
Fixes: fd2df3aeafa4 ("ASoC: tlv320aic32x4: Model CODEC_CLKIN in CCF")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) and Clang
(-Wlifetime-safety-dangling-global) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling aic32x4_register_clocks() with a mock MMIO regmap: before the
patch, aic32x4_clkdesc_array[0..1].parent_names pointed into the dead
stack frame (object_is_on_stack() == true) and was overwritten by
subsequent stack frames; after the patch, the static const table remains
intact with zero KASAN/UBSAN errors.

 sound/soc/codecs/tlv320aic32x4-clk.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/tlv320aic32x4-clk.c b/sound/soc/codecs/tlv320aic32x4-clk.c
index 9ab794de823f..6d82c00cd819 100644
--- a/sound/soc/codecs/tlv320aic32x4-clk.c
+++ b/sound/soc/codecs/tlv320aic32x4-clk.c
@@ -399,7 +399,7 @@ static const struct clk_ops aic32x4_bdiv_ops = {
 	.recalc_rate = clk_aic32x4_div_recalc_rate,
 };
 
-static struct aic32x4_clkdesc aic32x4_clkdesc_array[] = {
+static const struct aic32x4_clkdesc aic32x4_clkdesc_array[] = {
 	{
 		.name = "pll",
 		.parent_names =
@@ -455,7 +455,7 @@ static struct aic32x4_clkdesc aic32x4_clkdesc_array[] = {
 };
 
 static struct clk *aic32x4_register_clk(struct device *dev,
-					struct aic32x4_clkdesc *desc)
+					const struct aic32x4_clkdesc *desc)
 {
 	struct clk_aic32x4 *priv;
 	struct clk_init_data init = {};
@@ -482,6 +482,10 @@ static struct clk *aic32x4_register_clk(struct device *dev,
 
 int aic32x4_register_clocks(struct device *dev, const char *mclk_name)
 {
+	const char * const pll_parents[] = { mclk_name, "bclk", "gpio", "din" };
+	const char * const clkin_parents[] = {
+		mclk_name, "bclk", "gpio", "pll"
+	};
 	int i;
 
 	/*
@@ -490,13 +494,16 @@ int aic32x4_register_clocks(struct device *dev, const char *mclk_name)
 	 * by DT nodes so that the connections can be set up in configuration
 	 * rather than code.
 	 */
-	aic32x4_clkdesc_array[0].parent_names =
-			(const char* []) { mclk_name, "bclk", "gpio", "din" };
-	aic32x4_clkdesc_array[1].parent_names =
-			(const char *[]) { mclk_name, "bclk", "gpio", "pll" };
+	for (i = 0; i < ARRAY_SIZE(aic32x4_clkdesc_array); ++i) {
+		struct aic32x4_clkdesc desc = aic32x4_clkdesc_array[i];
 
-	for (i = 0; i < ARRAY_SIZE(aic32x4_clkdesc_array); ++i)
-		aic32x4_register_clk(dev, &aic32x4_clkdesc_array[i]);
+		if (i == 0)
+			desc.parent_names = pll_parents;
+		else if (i == 1)
+			desc.parent_names = clkin_parents;
+
+		aic32x4_register_clk(dev, &desc);
+	}
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

