Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493245;
	b=I+iT16QHUKFRnpDYz+CyELCB0hq10FVN8BPBEB+1BAu9TGBbTS2HT9RMv5ifn31TWVMW
	 gCyHobVPkY7GDgls1dG11fbjcQEPi0vXoPUmE2B4jDddiUVo974ZiZ1m77By5qlh5NIUm
	 bF96hkbmumAjKSjlGHuHgL8qqNs8q7jG8X92WKepce8ydGHcSKj/kxwEJqaJMx79Ug/3l
	 uJYuyyaDi/GAfwSYKhl9NgUpinNfpXJ82Eb82Yoe74XGcAkwRnaKOn31kRFQ671P49K+S
	 2SyfopdT3EjZoCkgx1pJFdKlHv0HWYP41uUJqY89oW9Ltu2wJp9M0f9NtxYfOxxkaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
	b=0XKCYTjHOZHmgu1tL4sskPK8nNRhaet5L9bW16MfpHWQ2m1ugXWTkLRqK+rxo+U+K2n+
	 O8BaugpxOzshcDMEWj0l5R7EJjYRwA/hAWLHc0sM5Ud2RxXBiqgqPEpb0hkLpYM4q3eUf
	 SRCNdw5+rnW2yU9QEy/ULIpbf+podPqgEGijbef5ymmR9K794V4qmiiHIuD7p7RHfuS8x
	 FL61HUHisH1GsgH9sKvUeKy5g13mWRoi4kj2vXKMbO/9ufnEAS5EJdThw1b6KhLMcfius
	 Wwl9fxegcLpVYlBHgHZTANsVULq/1DklHr/jIBSt6PzvPKUzjl1yJ9FsZyxOiMsTOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QInxYTve;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C16C606A32C
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 07:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C16C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QInxYTve
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so253133a91.2
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 23:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493244; x=1798098044; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
        b=QInxYTve4lk2uoC7kjMslD5avmPEsQItXYOoexUruOv/mXWHv7mbzYsJFBoB3fmPrH
         AjJc3MGq/waQsoNRhXIImilU5hKTlvFFUNnXdJKkdzZrth69gVO3ZqmyuiJ0JRRCPRVg
         K82gjKtSUzfOenXqvfu5ZheNwsAjIP6b8n6JgIfBV8qrj6atol/Nms9imlgFMbHtmf6x
         TGSxRcpHpDzIIrFvpq2zcSC5dbZa/nrsuI/SNhzhd9HzN2/7H4qBwiJAFtypFpPq9416
         eNkxoHY2XGDsk0oTJw74EYiTEIAICypXSwKLeok/jZSYQBKz5QiOzAp4x8wseYkk0G85
         blSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493244; x=1798098044;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rv+tKufIQxR0NDTZD/hsQ//laBqMZmDKAH6+5MPNBAI=;
        b=DvbT3xDu5X4Ei2SEw4eohgss0X6pnhkNnHPf2hsBQ1nd5WEgy0dDbjosWvaeiIY+3/
         DfUNxGEvCvmKgSV3I9G7j+HC1lV6rwTLrjzs1vaiSdExJyYMWFZokhWuyukADjNIoUzA
         f/+hQoy9u/mrpK2ndzVA/n/EDsCIXuCo6cZB5sSH3r7Zjy5hNqNLktqG8+yBNNm7D4Mc
         19cLpTZ540FZGQzUz/hi6tG4kNFhgXjfOJPTgtqnuy9B46eJvTjypLcj65ZiXzBfJZq4
         f0OTJPL66VAoahVXFL3k9nOXDIOVl6xrjaATOi2eeo/wuY9nubUPc/ICiYW7wH0f7cJF
         Ky5w==
X-Forwarded-Encrypted: i=1; AL+hErFzVg9RSbnEl1hmzjQccxUgs0L2r0arNJY5VhKed6UPAVR08CxHDFCuaCHeG53crH0njqVY@lists.linux.dev
X-Gm-Message-State: AB4q+uEUEbEEaOpJJrzPdUJoGiS3yn3pdr3coBtTAaOgr0ujmM1iMlyk
	/6HLs7W6GziX5DaBQa7/Yw1B98nIpwfjYdHSY1vRyARrg4hu0UEdcZQN
X-Gm-Gg: AZFdTZfNd0l0tam3MLAnQsekaqOFOn65QW4vmYKIqVWXtybVrIWUrZMWtYo2PZj9K9Q
	4kzG4VjiH8QeSMZOTaZqu9ZBP/aEkR2rFwFEq+28Alet/7MvbBNAdrP1Y71dh2k5AAIeRRitXPR
	99tVVr3ClgB+RcFdaA6ycM5R14HkFrOzFoSASa+SY0kPBM7j0vpLiiNsaKdbyU1hBZdRLj/ej3r
	pJ1/YDPyiNdhLOzsapmNEHlxN21ZcbYIRZwj6QzDGc38tAwLWHXYr/FiicGm3DcKUOs94C43JKB
	T4MJ5dPN80AEx7/babwHTNVm0I0xuI+/sVZz6sVdD7ZX6rhwrT7L6dYzAsSo+rl7O7TSHRl0l0A
	fGT0YtA0lJUYycNicy1/ykVpAC/N8TyZirgtutF1ah6JIKcR2qAjnNF32dnANGq/zTB7kATUdZx
	IXWQnShZn892GiT87Ll9aIQuaFAcJ4DDLOflRYJ2oEvVduVQhyGUZyNBRztCk+AQ+2fPwgljvhb
	x9R9cgugP1xbL+FudKJtP8iUEA3TCemh5OJoJ3+9S36XnvutiMkBKS+DqEv4d49DGlcTHkSMzoG
	C3Ok6Kc0CJ4OSNwV6aQmCtr5qhBYyrJFqa5qd9HoAoaQh9czm0BF5/6GI01kMTUafy3yGA+ICOP
	v0PakPDdF/vVNkwMxat5VWxSgTEhTf9PPruuUdxob8Wk0WvI=
X-Received: by 2002:a17:90b:3c44:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b96fe3ad4cmr777789a91.19.1797493244415;
        Wed, 16 Dec 2026 23:40:44 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e2adsm7269819b3a.48.2026.12.16.23.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:43 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Trevor Gross <tmgross@umich.edu>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Cc: netdev@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] net: phy: qt2025: request firmware before starting the MCU
Date: Thu, 17 Dec 2026 15:40:28 +0800
Message-ID: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261217-batch4-work-978e25cf7392
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

probe() starts the 8051 boot ROM before requesting and checking the
firmware image. A missing image or an image larger than the 24 KiB program
memory therefore leaves the micro-controller running after probe fails.

Request and validate the image before the first register write. The
successful initialization sequence is unchanged, while these firmware
errors leave the hardware untouched.

Fixes: fd3eaad826da ("net: phy: add Applied Micro QT2025 PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Build-tested on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for
rust/kernel.o and drivers/net/phy/qt2025.o. A source-order check
confirmed that firmware requests and size validation precede the first
MDIO write. The exported patch email passes git am --whitespace=error
on a clean v7.4-rc5 base.
---
 drivers/net/phy/qt2025.rs | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/qt2025.rs b/drivers/net/phy/qt2025.rs
index 470d89a0ac00..8bee36c31f87 100644
--- a/drivers/net/phy/qt2025.rs
+++ b/drivers/net/phy/qt2025.rs
@@ -48,6 +48,14 @@ fn probe(dev: &mut phy::Device) -> Result<()> {
             return Err(code::ENODEV);
         }
 
+        // Request the firmware before touching the micro-controller. If the image is
+        // missing or too large, probe fails without leaving the 8051 running from its
+        // boot ROM with an incomplete configuration.
+        let fw = Firmware::request(c"qt2025-2.0.3.3.fw", dev.as_ref())?;
+        if fw.data().len() > SZ_16K + SZ_8K {
+            return Err(code::EFBIG);
+        }
+
         // `MICRO_RESETN`: hold the micro-controller in reset while configuring.
         dev.write(C45::new(Mmd::PMAPMD, 0xc300), 0x0000)?;
         // `SREFCLK_FREQ`: configure clock frequency of the micro-controller.
@@ -70,11 +78,6 @@ fn probe(dev: &mut phy::Device) -> Result<()> {
         // The micro-controller will start running from the boot ROM.
         dev.write(C45::new(Mmd::PCS, 0xe854), 0x00c0)?;
 
-        let fw = Firmware::request(c"qt2025-2.0.3.3.fw", dev.as_ref())?;
-        if fw.data().len() > SZ_16K + SZ_8K {
-            return Err(code::EFBIG);
-        }
-
         // The 24kB of program memory space is accessible by MDIO.
         // The first 16kB of memory is located in the address range 3.8000h - 3.BFFFh.
         // The next 8kB of memory is located at 4.8000h - 4.9FFFh.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-978e25cf7392

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

