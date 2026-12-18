Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588708;
	b=w6/pPjAgeQpji4ZsP4E34Sc4BoZngy1EkMujhxotQvSLyB1PMz5MP1O4F23MfGz+D7EK
	 g4z/ocwF8/Rr/0d76dPFcUUqE2uM9M8IhGkf9zkOgO9MMC16yAt400ArOy5kbCyEfEtT9
	 e8byTgd7AXi5vu25zaRNJRyX5XSXxQfaLOw0dnlKPj6Ogxy7Rpv/T92+iFebSLqtKZ0sC
	 TpU/zgJv692fl+ZGioiQUaIT9B0ZB0z8iI4pXu90MpiYj7BEgAH4GZwYkWZwCMvep5GOl
	 PmHkKiPX1hErRU73HcfUfV2cEWiFqkMilo1UPZKZC1iglFllg2joLz3n0/J2NiX2mhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
	b=hs3MX0yANoZaLhGKxwE8g9bjHf4DorenQZoeeAM/f5dEWgMuiVBPgMubrbMoDudUNQwL
	 9wN0yHJGSgSa4ETqBb5UKp8iMlgl+E9LK+m1yvR0fq+xtROoDDpM6F2xpQloQfwLqT+Dr
	 TNFH93rQyXmtLN0ASlh52s4+c+nQvkzRNmJc/CFvGhHTu//iJGIqzb19C+DOQs5FOfeDx
	 v8yN3lrAZ05K/UrL8KbXhiT0egwBvzcSoaIsK6mXV4Layo8M05AjKiPZwNEAkO6GuYMq8
	 T9gq/C5c2SOWkgezOqreF+fPweQcAYNy+6bcV1wLUit8ldp+Q/XZGt49pBUVO7PvL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rcf10oae;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1D5606A68F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 10:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1D5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rcf10oae
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2425225a12.3
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 02:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588705; x=1798193505; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=rcf10oaeSnzeQqEOQbozH5c5Gm3R91LsMkRGxRWGZX38XwJkgJhmaU9qNoMwV/iioJ
         J/KIUzFxopiAVHwAMjFDUk2/XT1nAU+AWXCEh9G9xB/5SmSVOFQbMqjob2qfoN97g4Qd
         lcBs2jFRopKHpBfU+AlG5foKxFWrgCFG+Px5Jkc39C3oJ1aqtkNxrwH9k+OMMsf6T9Na
         Yg6u1ll8rl6ShhbYT6Y2I3K2LD1V8/vOjFLaKHnEdN8YWTkyubm5iZiouDLhgt1w3uI3
         NGuGo7pCbqU3nxAZchEsMQX9capFHbr1jSVgERLmhDnqAwGUlMKtUkU0EF3JWCOL4zkp
         5+Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588705; x=1798193505;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=lUHidFTHs9qv6DecLvHgP9qnjpbBjvmxq+lsBykbRq/qH0YGI+U92ap4VZGUAQsYT0
         /V+BarB6afTA9/sJAOQJ+KJ11oejI/BXtQuNDnSFsBqslZX5OVT9tBv47SW5nTeJwgy6
         tlWzuOPdSz6xm3gChmC8wg4PT8oha2qPoZABMC/CVkNW3dQbyJFJ2govr6PBUc6awyz9
         k9RyHKzIIcvjjDOOYNd4dSgVO6kVHThsZ5idWO8mQTqu9Z+Qd8uli3qF2SWAlYm19a8k
         3H4RY8ghTfDm9tawrBL+0MXTxoo58GBLyRbWgTWQPkkXRaQlTIKnDKsqt0miIuQ6sZEw
         6OUQ==
X-Forwarded-Encrypted: i=1; AL+hErEM2T5iLq5CgTBnqgc8rq7pa0PFHCXJV3ZS/q/KvD1jp3ieRsOJdX0tXoyvVeWT2oz1zpBh@lists.linux.dev
X-Gm-Message-State: AB4q+uGiSGBgCE6qDlRwHnmpPSiP+HcLNOSTIHOjc7xHoLcNTQNIML/y
	gUw+c/nQayAsXDqSlIGmxTBqaGwn8R4+hSIMauZ8au7lwhirKfLsQjoGxu5FKud7RRs=
X-Gm-Gg: AZFdTZczC3SJ6tQ6QSbVyxnwR7+9tDLK3dwKToMPMbAlKD3un7lQdotY5GhzaWrSO4u
	KBtp+m0k3SDXmJYGvZlchXplxQAO7BtAQieVFYvKpE2/bGuv67i19113DZLz/hV+FCSyrb5OFPP
	NshAqSh14fCR+YX7v2JaQ5vOO5aClS1UddFOjY9BqkzTlWNALhgdArHvtz6oySbG52RpXlpl8oT
	LncT3Moam5BqAQpWf2akbOfVu45X42ozq0u7tl5SF08Km6l11FrsRzQMcOZrEdGBX0XvxJUHAQI
	jrbWyK3uaBEwAwoVIJ0esbtV4pSWV+K06RA4Cgzx+SSlOiI8vcKGQJHKWwUaecfvNb3PQnKOMTt
	s90o0rE4/MmLWAtvMic8ICoJbgO8VpgKCCb9qBe31PkowQa5syzPK81Ki0VQ/BLlS9Il23MdTcG
	0OujN48OYo7imco8fWW4LjD+p0Ck0Twan4t038s3YjQfRDAeAKoUE8ZyxZw/4jjCP8q0sudQpK6
	AVtfq1UW0rYGtk1XL5RwIhQuNaEf77x32FM1hzm1Sf+Elf41gOnrBcvyORPTvUbHV2YlCZ9u+Fa
	WeKJfVGkcKv5gn77ou2Px1Ogc80FerGadtMjmKlcWSRUVMeBkSJfeo3osra9xIj5KmZNLJlagmB
	FY6HiejM53e0vO69Wr10DSKtUSVy5jfrFwrBlT74=
X-Received: by 2002:a05:6402:c4c8:20b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6cb35d3f3efmr2072459a12.16.1797588705220;
        Fri, 18 Dec 2026 02:11:45 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:44 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH RESEND v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Fri, 18 Dec 2026 10:11:37 +0000
Message-Id: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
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
Content-Transfer-Encoding: 8bit
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

Booting a gs101 platform with generic KASAN enabled triggers a
global-out-of-bounds read during UFS PHY calibration because
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel.

This series starts with the minimal fix suitable for backporting to
stable kernels, followed by two hardening patches to prevent missing
sentinels and out-of-bounds config table accesses in the future:

- Fix the global-out-of-bounds read on gs101 by adding the missing
  END_UFS_PHY_CFG terminator (tagged for stable).
- Embed the per-SoC config pointer arrays in struct
  samsung_ufs_phy_drvdata with fixed bounds and move them to .rodata.
- Replace END_UFS_PHY_CFG sentinel iteration with ARRAY_SIZE()-counted
  tables annotated with __counted_by_ptr().

On arm64 (non-debug build), the two refactor patches shrink
phy-exynos-ufs.o by 144 bytes overall (.text -160, .data -176,
.rodata +192).

Note that exynosautov9_ufs_phy.wait_for_cdr is never called (before or
after this series), because exynosautov9 defines neither a
CFG_POST_PWR_HS table nor hibern8 tables - this series preserves the
existing wait_for_cdr behaviour.

Tested on Pixel 6 (gs101) with generic KASAN and UBSAN_BOUNDS enabled,
including UFS hibern8 enter/exit cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- commit message typo in patch 3/3
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org

---
André Draszik (3):
      phy: samsung: gs101-ufs: terminate pre_pwr_hs config
      phy: samsung-ufs: embed cfgs arrays in drvdata
      phy: samsung-ufs: use counted config tables

 drivers/phy/samsung/phy-exynos7-ufs.c        | 17 ++++------
 drivers/phy/samsung/phy-exynosautov9-ufs.c   | 14 +++-----
 drivers/phy/samsung/phy-exynosautov920-ufs.c | 25 +++++++--------
 drivers/phy/samsung/phy-fsd-ufs.c            | 23 ++++++-------
 drivers/phy/samsung/phy-gs101-ufs.c          | 26 ++++++---------
 drivers/phy/samsung/phy-samsung-ufs.c        | 48 ++++++++++++++--------------
 drivers/phy/samsung/phy-samsung-ufs.h        | 26 ++++++++++++---
 7 files changed, 87 insertions(+), 92 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261125-gs101-ufs-phy-oob-80303a651f4b

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

