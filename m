Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079256;
	b=E3YgrR3dqJkZAmxq7vZNZNw1RY5Vc0V0Ap5WCv5jJbaDNow41ZJFpwriIT6cZ8GSFft0
	 SNz6VqXg5HKiUDqbBjxvLntNlQJ05nbJUSHQ+oH9XL0/EFqid+C/we+b6e/t7za0VJi8L
	 3RQuoLDoO9lgLCaFVGPChky6ewmVCXizm/hLRMysaU71Rf2/eCeWK+eSu4VTkkR0rs705
	 CLoSAxMa4ywl4Kbb77t0H9eDpP2DC9TavSk3fxOBzdvDKa4IFo789UoCOLprO0rKCsypn
	 xXY/iOJRFOySbA3a/j2bQv/z6fp2eZSNiECbo1Lqw62/YHLB5Ic7WyChRXo+Evw6Swg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
	b=X4KEa69C9tzoJNo+bcFMFe6THbL/smy5DMYLxQf1nr35ErXnh9Napfd+s5N+I35dYFSv
	 ZUCwKZ5DOsNIj/RuVerjdQvmLgWD4qypGqbnLYEHIKhPsdulZwabX+8/+3QJKkZ+Y9i1Y
	 pQAO9BVFNo9tLsMDbA4S5z2ixPC3GmSv5JVDv7MLfX0SzCyE0pFZAbtenpUa3tSwoSyV/
	 ps0WDgJ0th3rX1xQNyi5oLd95+nN5pPYMIlhbxadK7zXCNqcMnBLNX1A1Xa7bvhz8xhOP
	 Z26bjhH3imvP09TaYeGMgLLvPebpwLHKG0P/PTaY2mRmtWUDqlrvQxxqNZSvqve4/aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RvdS4nA+;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACC6606A320
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACC6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RvdS4nA+
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-703a37d970eso11842301eaf.1
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079255; x=1796684055; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
        b=RvdS4nA+ZiW2BiA5mS1GCM/6r8f1o1gJILryqppx8BiQ9ZaW/SDlS7OTlnKxCOv7/S
         wkdYd7YOlR/N9ulmPQa4cJ9605q+fvp5inp9lPe1rfWQ8ICvHz5uyHF6wD0mbViaoUTB
         ua5XnD++e4TsbN7wkllJ+v9wsnLZxjpsTDtTtehpi0qC5zo3EJJ7gJ9YPrek+Z+cE/+G
         pMPEPCFKGDU0KQ3dZovDXaZKoxami6z9n/DRKr0El53ln0PhZ/7go55SCP7dKwbZqYzi
         l2Pb3ssxZjlm0vXpAjhWB6nYHXtIa0pZiptPdY+zmNSFkM/Z2FGmkD3OhZX6S1idd7EY
         v5dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079255; x=1796684055;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UCxs/5jF6p5kf2V4cs1Rh46C25rKLVM1ALIu40YuKiI=;
        b=KF33zflSTUZyyWexkAPhQf4lDshg4ENsQ2ztvxgTsiLgJ+mIGPs4PeAqM+5PtNol5H
         HGQA0M8BSC2aoNr/9Y6+J/mxhaaTwsZwkDq8mv44eg4vGzJGFlyMezvfmWyGSene6NAl
         79wmQxKjcl/w41s1TlofWwk7F8fdgImH/n/CmlbXXWV45pztjEYS5H+p6l7lXZcowxGD
         vlIiYGS2oKo9nHcLFA7ZCCfSjTJtsdIGih9LRlb8RfrP2Qv7Nct3NSKAcnDCa8EUw5ld
         in7/L4F5dFZZvzqiu6XSVJWoqS97UfsRgG2oq+Nwlpy18sH6LfgHfVcg7DEU4zOmPRJT
         VeAQ==
X-Forwarded-Encrypted: i=1; AL+hErHjC8oNQmv/RE/fHN+ldmfby3ZAw0Zc///SwxFZTdb7g+SNowvUrW1JnWiFhhRE5z3CQUBm@lists.linux.dev
X-Gm-Message-State: APuU4Z+ccZgzUx6ATZhQ5AtaDmZcTWQITwNQIeSapwjB1PPbnviL23sM
	Wu8L4CkpXLSWw2VS67zSPQvWyyeitSF3DRd0HhrFxNUJRbHSg3XYbLb3Bl+N/zALK25mrZXF8Io
	Tg51Acm3epw==
X-Received: from oobep8.prod.google.com ([2002:a05:6820:f48:b0:71a:e5ef:129])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:418c:b0:71b:36d:65b4
 with SMTP id 006d021491bc7-71b395cbaa7mr26188606eaf.54.1796079254678; Mon, 30
 Nov 2026 14:54:14 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:04 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-1-irogers@google.com>
Subject: [PATCH 0/5] watchdog: Set missing .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) so a modular
watchdog driver cannot be unloaded while /dev/watchdog is open. Five
modular watchdog drivers omit .owner = THIS_MODULE in their const struct
watchdog_ops definitions, leaving wdd->ops->owner NULL.

Split per driver to simplify review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All five drivers were build-tested as
modules (-DMODULE) with LLVM=1.

Ian Rogers (5):
  watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
  watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops

 drivers/watchdog/arm_smc_wdt.c    | 2 ++
 drivers/watchdog/bd96801_wdt.c    | 1 +
 drivers/watchdog/ebc-c384_wdt.c   | 1 +
 drivers/watchdog/max77620_wdt.c   | 1 +
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 5 files changed, 6 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

