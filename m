Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815679;
	b=R4e5WMtiWtvesiJ6WmsF5kuKvJa9N7HT3byHaftVek+2LXPpHQLGflUA9Lr6oWBMzbqa
	 +NGgRKnKo+4UzRtJmuqDjmTxyUkqb0/gcS1FM51NFuVhijfKF0WXk1cDgAZMZ5uxi0go7
	 r5QJz9kDCgSt/nhb8q1zcWEXh+pXkLE+EevxmqyiyB/uYa+rdzluFvxuAfBsZAawmQSh9
	 91Lrt9CkBTGZODsfKINwmv77pZW77SeMQVRrAxHbTPNI9rrr7lRVe4TAMCr9g+bhHa105
	 hDPE7OXftjWdvidkSNJcv8jj92q80KZMvqT9iAy9o0r6EykALArpncDugS8SHRyCmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
	b=kjLIvuC78wDLbmThmdQyA43h++hpKAd0293gBgYeMjPhR5kZokMyz4U3/IU+L79JTMJ1
	 jFQjQi9fORT7zbQyZ7vfIbUaZIXTvLhNf4Fh8xuJbd1qa4UGv6c53mW7kBtjsFxOWM31Z
	 c6Lgj1YhrfuFhvMi7RSrUikTp5SYa2vMGnRFgCE45jB9RkRXsudKQbv2fazd9uVEgHdbB
	 T5oDCKY+zujBdSW8Psa8ZVx2/6fMr2MHyHnF/PXxp54R7gT7Rd86mM7zuLg6yc3NNv4UN
	 tvTzhoM7WndHn2q+RXZU0+RcC0Z7mUR0ZQKVsqFJhJ1PFuXi2TamdDccO8UN+SkkLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R2B0o+B1;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2002C606A32F
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 11:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2002C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R2B0o+B1
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1030882a12.0
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 03:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815677; x=1797420477; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=R2B0o+B17NnFVsRrFLT7gF6jjy3UL7KKPEjKtf2vu47j6NCDnP5jHi2ORL+TmOMxvg
         7HIfuUnRDsYMtPqpzczJ1a713jC6WxwLUj4/dVGivfEqIDDz1umV71p6fUMr/nGGMVhJ
         5WANyHCFoeU5ixNliSUZF739nm0XeMBbp8myJKdLA+qAtFJH7ABnSz+8vA6Udycsid2C
         tStpkCc7QJDX6KeMPxUhe3H5U7Y4ewpxljvXxlxw/7cPpAiSqPGCPMfDP+CQ3EfDo1Wa
         FiRyDTedR9qRRQCQrLlVs1ZPf+EX9j4jgEGpfnP4ASMom/3OHMHW0K90Ux6WspEyV8py
         3VHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815677; x=1797420477;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=Zwg4VI1n11wLYiSFD9MY0gNQlw0Z7MG5E1q90yrtBBx/1Pqp9+tVYuPyeVnx1Ooyln
         KZ+U1LNHzuKvuSn7QTX74oNNzubwiWoqm5j3lpDeJPwk3os+mTdKFeYUG72ZuC9m5TRn
         tKXT1or4W7sfK7T7wX8KOWEzukrjeM/xNBFiqUMBRdpmKKPYRjRm/k8YzNwno1TJndeU
         OpZ4Ah1vjB+Hfc7v8BbXQ1YSkPtmMyjchkXNYCc3M2jEtdtzfDYKjBQy/Vln5MGH3mmP
         fZO7NOpQ3xkeUuXZo7QHIrAwKmIjZjTaJY7IRfKVCYmoDwCqxLTiy8F+sC6ye8hnPYZC
         Wohg==
X-Forwarded-Encrypted: i=1; AL+hErE34ithzNgIVKozvEB+9Vc9lRorguM7iqfraXT7nn/fGnzrp81ddrYlpSlX1cDwnS28iVGP@lists.linux.dev
X-Gm-Message-State: AB4q+uFTePRQiVXIRyf0Tbcfumu3qoOk5dTplQydZuWIKj+JLV23NfYl
	cAcUKZP55S4oEH3LjkCpLfYJJQHXanxqiXs+x6OqZgrXQ7qOhJp7dD8yWoRtktPnbEk=
X-Gm-Gg: AZFdTZfKVQBxGcTVWFtLJBVGLT4LXsvwW6AHeeW+hYtD9QaEEeKp88Lp8J+k2+Lip4B
	JMg5ZwKPFgGTVpnIkKyNANcdG6Uux2x/Bj+duEKo35XyocnxVgDg6bSZ05sdhMIN4gcLv8R9r0j
	5v+HDiMfHUBV0VT5qs1KhmVJWILIQlM+9yJi6awMQQVl6SDo9lNofzvz09ZzuqNejcQFF8F5taW
	vwXG0Na/PksnRVjrctThqd77NLLVwqcW54pibW6hwcHENNkn2KUKjIRZV1VX+Ohu3VLLWsCZsR7
	w5vHcthDs/Q0XHwMBkpKX/AS0nrcWW+FQ28tDpz+bGiAhWIvQ2Hn4e4wOQYWfDJwHEd09X75Wq8
	a2uV/Sf7uiv0sGduK2gnJKOA9apuWpPtDjVdBiWSHp13kVcY/DMoIGtMt6n8KmUTkDdfMVDGfrw
	9nh9XbRQhjMwMD9QU/CvLIrvTQ/46a5fpdyFzqq/S1dt+oklBtjNwPWnEdOLBCBU1AZ3T+F460x
	C4EAFq+d74UoVOCEcYTB4hvSH1r6dTTJInY2zgVwvVUd+QstdCcFXnuTHCfQfkNmahwDdnpEyQ5
	uFRNYQw2I7BYXEneqJx5rJMeo7Inbosnd4+s/G/5hqgN7DvUdId+cuhn7bZ97KMjDZndClMxV58
	vPxdNTfIS9wS4csqCZDQBlQ8U1EFqAhT6Aqs9MXs=
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1415924a12.43.1796815677478;
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:57 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Wed, 09 Dec 2026 11:27:51 +0000
Message-Id: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIADc7GWsC/22NQQqDMBBFryKz7pSZJFrpynsUF9FGHShGklYqk
 rs3Fbrr8j347+8QXRAX4VrsENwqUfycQZ0K6Cc7jw7lnhkUqYpZlThGJsbXEHGZNvS+w5o0aVu
 VPJgO8m4JbpD30by1mSeJTx+242Llr/3VLn9qKyMhG9ORI9NrWzcPmW3wZx9GaFNKH3yIyIWzA
 AAA
X-Change-ID: 20261125-gs101-ufs-phy-oob-80303a651f4b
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
X-Mailer: b4 0.14.3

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

