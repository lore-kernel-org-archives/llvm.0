Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955835;
	b=bGc/8SktQxnZhBamfWr3IoQJ0k9rUZ+FsA9zsg2XA7ABu5gHNVI7w0W319QjGaovMPIO
	 NfbNHToZpDtqOcdHObMYafwT7YlDS59VghyEevVxnM2dc5L+5B7UewKbbtYWPUUZKKhfX
	 ObfvMN1kJ24XPu4qiWPyTst3HLIk43Y3cD301t0M0p9fF0zRKAjP3yNkTR159mVTt41lR
	 f6oLVb3KfgoWsEsoEKhMtuY6YRQ5nU2NRRKKkExPk886yDn3tUAQh2z1+z6xNrSRGO2yy
	 03vibReoHMfGzfnhsiIOHWUb1nYJAZPQC31nSauAQJX2kLCA5kG1/E56ii0qJiEHp5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
	b=vTbh/GsWxsH2GTak8nGd79oqOoAI/QlB+EdeaXRuEWDLMYXXKvj7doYChA/iTfE3L1Xn
	 1Q2rUdeMedWdQWqPf1/HqRioNpIVl2/gyzyTeJYqQrCvIm+HF6iDMoa63pAVgw83hvz4i
	 wg58uHvN40Nq5t94MZ+GvpndyE4Ydw3cvREChzsL33pLoDgoq0q8b8Bha5Ltkdlr0GuLM
	 72jxzR62EeBHHlSArdq+ZfNwgu4RAxZ5j20AWG1WoYc2Bx8eEqL5NVNYjCUuEdY+ewopD
	 Y9Th8FTBeLgkbBjlaxKvJpB6QY/DCVjlvOMWrExNEqscmuoSo3hYmfCug1mT9E0hrJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LoE5LgRp;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC416606A327
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 02:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC416606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LoE5LgRp
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso294608c88.0
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 18:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955834; x=1797560634; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=LoE5LgRp1Xltfswo+T09jOqc6n4//0WzeO+vjEcE/hb69I4NUbfWvqodVPmNARbdrE
         U1AdxhGz257tG+bCoMiGx+flSt1QaT+hLe+RAEJLDBNxEL/TqQB9/ZjEG1eqP4s5DW66
         ALh4Eve2X4hw2479RIeKYvGc1VlCortCXAVINBYeMt8QrJfz9oqJ+7gdU4itQZVZDa6p
         fJkAh3F+pJYn7RzTDZDfIkUrUupOA/RxV6ey6iHOOMgaJfqBEkCw6BIXaduecuaa6N9J
         gjBWWx8+0oFoPjkwmvHihcaRfVqj0BPTgl+x70X15UnUdrM/iWlVO31X60w+nA4Dny46
         GOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955834; x=1797560634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqV6kl7X8sAHOjEc99JXvhKILpFNrBOpfNAEY81uDUs=;
        b=a1LXMQcYHewh8PdGB4nd6CseP1ZQnOCV7HzfOmPEO+n63Mob1SOP5wXUYwR8D/pC04
         Ll9DI+zX5hQySKL9IYk7aqEO2fOdFMtIPrSIx9k6dOkcuBHqKyYq/9LtbANi4INGiV6G
         /qlbd2Rcp1JtTFBV2ugtNawJcvmUGX0oucBqftLANOH0ObLNA4bUngalkA/9Qr7c5Hfg
         mrUi3HACsoJKX4UtLqKmg9ghx9d3LGMfZcC79NXt57OZ/irlpYHNLnlKTY1+KlcTccro
         pTRGVa8asw+fRZhq7qEbBdkOq6ar2QGlezp+XENu6Y08OnQ2pPbddxuY4Kx6KGWi3ugZ
         9BmQ==
X-Forwarded-Encrypted: i=1; AL+hErFVPxk5kkMwIdmCaYxhGBMUQAkcw1eTz16K9AVTfkPk1oDYuzcqBionBhHWms5e/hWP/2t1@lists.linux.dev
X-Gm-Message-State: APuU4Z+Ku1zeU//QFTUB3yrUivr5rWu906X1v+GUgHISgGkzsG2k4yf+
	XOJ/INTcONX5GgYDOIHAid5a2DPEyNtHr+nLiQVGJBk9Q+XtaSoLUfMx
X-Gm-Gg: AZFdTZcLCebvqFLE+FMnuiOCbXvQ2oGVHW2i0UBGOtFC8EIdy7ne6dmSoI96dpyxATH
	gv4H5J9wJZF3GbOWCB6SUAL4VNOEGcAGlgUzZFmMnd/Tv9hTfCD1QRD9ZaKRJyBqFMS4+uR5c88
	lHfEZFSdr8DeLpealRCX/0sCVL5AK9zrgjElX+8DAEAmu5EUwXhiDRfBVU35YpGF3bm48LjKxZq
	DHU2O2mxm7BPTylJ795QeQpFZQy+nWcX4QXlexjlPQxBRFMJVX+L3QH0NAPDWBNHnAmgHGhdijz
	xDe6ygZUlJv7uLzqkQ7WIM8JvYhRSiiPpFDU04YWbA7+HEkuJ2wB8167jkV8a2HijwuP1BGPTFR
	nYFyJZ3fMWkxJv7wpbi+zsTq03/5rtZo384nj07vDJvFtwhsv+bSkX2j3CqTKe7e71CLa0eK37t
	Zy2WqoSh7dj0iZ10u6gYro9j9aYXYJgqRvCuRvQqrLn0RP1GxfcdqgH6Gphjoi3/0ZinC41tnlk
	yFDSbimJ0vZD9x/J5VVjtX2is1fan8EQ46ES3XbUYG15Snk1NZDYBM7+9amg/toWEdF85cLERcj
	PvjXtC/FBnWZ3z5PXEuUm/djX1Rih/Hq/YqoPNbrPO8zAUdq
X-Received: by 2002:a05:701b:4189:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b614db0101mr1405580c88.16.1796955833955;
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:23:53 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 0/2] nvmem: aspeed: Add read-only AST2600 OTP support
Date: Fri, 11 Dec 2026 07:52:25 +0530
Message-ID: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This adds a root-only, read-only NVMEM provider for the AST2600 OTP data
region, for BMC bring-up diagnostics. It does not program fuses. The
binding patch also describes the SBC's NVMEM-provider role.

Changes since v4, addressing Andrew's review:
- Use readl_poll_timeout(), delaying 1 us only after issuing a command.
- Reject odd pair addresses and validate spans next to the read loop.
- Take the mutex during init; add __guarded_by()/__must_hold() and opt
  in to context analysis.
- Inline the single-use init helper and check the failure latch before
  every controller operation.
- Use devm_kzalloc_obj(); drop the runtime SEC00 relock readback.
- Replace the per-read SEC54 check with a probe-time NVMEM keepout over
  the larger of the CONF0 and SEC54 prefixes. The binding is unchanged.

The driver never writes SEC54 and assumes it does not change while the
provider is registered. The core returns zeros for the keepout without
reading the controller. I have not measured how the controller responds
to a read inside the protected range.

Two questions:
1. Neal: CONF0[21:16] is in 128-byte units per ASPEED's U-Boot otp.c,
   but I found no source for the unit of SEC54[5:0]. The driver assumes
   the same unit, a prefix starting at offset 0, and no change after
   probe. Is that correct?
2. Neal, Andrew: U-Boot's "otp pb" allows words 0-15 when a secure region
   is set, but this keepout starts at offset 0, so those 64 bytes read
   as zeros. I chose that conservatively. Can the header be read safely,
   and should the keepout start after it?

Testing:
- Both patches apply to the base and reverse cleanly.
- Host tests with simulated MMIO and UBSan passed: 8192 CONF0/SEC54
  cases, keepout filler, boundary splits, invalid spans and timeout
  latching.
- checkpatch: binding clean; driver has the new-file reminder and two
  parser warnings on __guarded_by(), which this checkpatch does not know.
- ARM W=1 zImage build passed. Clang 23.1.8 with context analysis built
  only nvmem-aspeed-otp.o with no warnings; the full kernel was not
  built with Clang.
- On B650D4U (AST2600 A3) v5 passed repeated, cross-pair and final-pair
  reads, 40 concurrent reads, and a 12-byte comparison with a saved
  vendor-derived reference.
- Not tested: nonzero SEC54 at probe, protected-read response, and a
  real controller timeout.

Previous revision and review:
https://lore.kernel.org/all/20261127025817.20090-1-prasanth.padarthi10@gmail.com/

ASPEED hardware clarification:
https://lore.kernel.org/linux-aspeed/KL1PR0601MB3986A356BD06F98D0FF9AD5E80792@KL1PR0601MB3986.apcprd06.prod.outlook.com/

AI assistance was used for driver revisions & validation tooling. Patch
text & Hardware tests were run by the submitter.

Prasanth Kumar Padarthi (2):
  dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
  nvmem: aspeed: Add read-only AST2600 OTP support

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
