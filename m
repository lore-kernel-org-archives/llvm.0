Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146639;
	b=QDTyKgO6I1TizaSyit0in9biP6bbtv7tcYUbCJy95o725WHHTBgpEoHQPPbARzdR4BdZ
	 3wnjY6/gcv20oF3gyBURixm054wn7te1NOwzjJD7BJZt+dzFxMPN2X0dsVF4HqYh7Ybvt
	 gLTRuRxKbjrNTRod0q0qubicJxF/fljDnoKx3Qqpt+TGASDfGJKgyyd/ur4TYvrDqTlGn
	 VqHR9vLdoPjHsrUKS8WNdlDInFmSbdFuCY8MJKn6bJLZDUtz3hIePI3a/CMjUHBvGc6Lw
	 VXB/i7ZzzyzjhTPcBrTqV3+2vzYAMZukbLE9OcPua+6l13pEHCgXe5rFoVpv0Jc4k6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
	b=4b78/6SFBif+Auk3hdEoIZiNVESHdsID1z+QQQXGy/WZTKIEtaB9wuuCMJlJ1q13Cp5y
	 CpLO6nAGVZfoMmiMVuMV8X+bw2+s1NY/Nv5ck9KCqnLhSpRHnvZYLDcJuCW9w29CLaOpu
	 7sF2HfCIHLmnnGx/CbgSK4TJ7MVIMZfSrGbcwoCx5Ck257UBSiEnmi1IOSVXGFYoMju+c
	 Yv4hzOOgR/CWjTsy9hNi2l5g96pG9vUIlXnU1TnOgWjmAlTj19s6Q7wnin5hlVXbG3sCS
	 MLCOWxyWjZWG6K3X3TIB3aCHCyBqvoBPXuINAsoambW3KLQiPaSyg6NkR3it9CE+r4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lEusewmM;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E335E606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E335E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lEusewmM
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5bbedcdafso3471039c88.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146638; x=1796751438; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
        b=lEusewmMK1Mw8sPNYb7mtQRt9K+W32PHtWT3cHyAtHoRnSE8wUVs86FPXYGROCv/2j
         SSj7eTq08lB5uA7O32NccfCYdHoQwL5rjooRjvgZ87EjEcn+RUp0tnhu1LkBJe5FtwAo
         zneFTrmFTbBUoXiKHSaZsA95mThp9JWlMi2SusVvneek+Y25R6e+OQ7RiMsfZ3Y1c3je
         xv+pqD6PCx8/JatC19DW7wxQM74HsJHvWSaC0eIPfsppHSk4hxnKkD07jlKziMEriWOF
         kJs/D4SlDO+mzFraCnk2TqDe3jfSN+tB8d598eVxz9sjslTiLRNGqq1MhmF8Vzxc62ti
         IjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146638; x=1796751438;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
        b=YJTZbfnsXYsGZBwu+sdOsPvLLJjFkRkMZg/xMCoKM4MFz8IS/SG00A3yI4nUdSYPQW
         4u+2ArmoUqR4B+5BHzQUqoU4UtFzFvtT+s22eWYiAUZQX96XvJFC667LaiieqQdM9XR8
         yCGAztCJpbLZ7RTBqu0CusHyzTY9lyzRvRyJECM3nE1u5jvd9Nr2ZyYziG1JhBzPx19P
         2x98sbOIWDtlrdzJQ9t7zEeZQ1MMGsaVr02cO3xqCtYezzPzay8LDwzSRMPWaKskgNWy
         CBENc7vHDBtaDtIT9r30kwVTo9eve347e5GekkODzsrfJjIbChQyNlT5FBXso63v3hKm
         WFKQ==
X-Forwarded-Encrypted: i=1; AL+hErF5JaOVdTdUwd3fq2THA266wvxLoz9KJISuiSvE4jqh6SWsdT3pB5jFCtn+b9SQCP1h2119@lists.linux.dev
X-Gm-Message-State: APuU4Z9uq9s6Cy/GqLzHWWr3jNfuxXJo3zJC7Myfiq5GeeNvJ35wSvas
	DVTLylvFbt0TcwlIcOGrUnSs85oie5T7Mi6re0jg7U33MFfS64lLBrTwF1tipGR2Kaxwo5OGOVI
	BIFWkCGmi8Q==
X-Received: from dldyr19-n1.prod.google.com ([2002:a05:701b:4513:10b0:1b2:375c:827])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7f12:b0:1b5:b713:5e09
 with SMTP id a92af1059eb24-1b5b7135fccmr5028194c88.26.1796146637733; Tue, 01
 Dec 2026 09:37:17 -0800 (PST)
Date: Tue,  1 Dec 2026 09:37:16 -0800
In-Reply-To: <179591373694.3135.13755573347057829013@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125004231.1007868-1-irogers@google.com> <179591373694.3135.13755573347057829013@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201173716.1421652-1-irogers@google.com>
Subject: Re: [PATCH net-next v3] tg3: Avoid writing uninitialized MII_CTRL1000
 in tg3_phy_reset_5703_4_5()
From: Ian Rogers <irogers@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: pavan.chebbi@broadcom.com, michael.chan@broadcom.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, elkin@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 12:55 AM <netdev-bot+sashiko@kernel.org> wrote:
>
> [Severity: Medium]
> Can this still write 0 to MII_CTRL1000 when phy9_orig_set is true?
>
> Once phy9_orig_set is set it stays set. But every pass of the retry loop
> reads MII_CTRL1000 straight into phy9_orig. __tg3_readphy() clears the
> output before the MDIO transaction and only fills it in on success:

Good catch -- __tg3_readphy() clears *val before the MDIO read, so a
later timeout would overwrite phy9_orig with 0.

Since this is 20-year-old BCM5703/5704/5705 PHY reset code that I don't
have hardware to test, and it has already taken three revisions without
a clean fix, I'm going to drop this patch rather than add further churn.

Thanks,
Ian

pw-bot: cr
