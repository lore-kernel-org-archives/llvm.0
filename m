Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079260;
	b=ht4fBQYHIIbCmfjfMD9EOVHI2UOGu6zO6NwIZnChKJLv41DBdZuc/hZpL+7GChP2hM+G
	 wjhASFUO2zdX5f1ZEXtiPwWoUAse7Tr8iUD1V8Uh5eEcly34zeF6Ahrsv0s+mISg0Mn0l
	 sz0QcRPTsANQQc4xNnPDQuFB2ZPZg4s+iXB/w9q/iV3yeD//+V7aZbXyj1NPmFW+SG9jP
	 Q4sgnIw7TcLrZmfGQo949vilfNOIxLSI6P3TslcyDPu07E4br5AmCP9opEnfeGm8mVaQ7
	 JySvcw5skR54crn6qGOitvXwv9Xb2HlBPTm3Dhb2BeRo34C0Gu6KZ2SF3zKRVIFT0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
	b=NthNLrNjBchVWXl4whmuZNvmd/wboDFF2F1ZwJ0GW0mnbFQgikdNkrTiz+2076Liv1vt
	 d3RhnEO17zFLO5SPahwa3Xhb0HFtHSxpXu2cyJ0VlGC5SnyEiWUpAd9FHjsRX094j+4qX
	 cXN4IlsFqy+QgAQWJiqoyc+rliQj/vjG7ntdIfrWBzR4zp9zClJxTeN3HM++TXds+qTQe
	 E346KU2Wf43bNsfLKarJ03Jdknv/jS350WLMcPTwk1kCPzGjHZrk2QW+7oVgde21kx4F+
	 v3sCH1VidZvvrPgSJ8PHMCt1wf7vMzSdqLeI7/W0lTEqFjsNvEeEIrtuljHqHTsvWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BrwIDB8m;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FDE606A32F
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FDE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BrwIDB8m
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so11942044eec.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079259; x=1796684059; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
        b=BrwIDB8mbCE0vQBBI+NJY9v5JWyqsT1Tg+w9S+yTAxPJkLayRlCbrodSGGyL0Asj6b
         hAcgd0hNL1UFtZVCzqQ0gkOcz0mQlo7UjhUTF+XXHezBXmJS9+u7RReHr1NQgh+/6+Ln
         8C5r6+o23Ngf4d0FTJQ+1aqXL9tPPpUXkxRJeVHfnK1kYLmE+2pp2bpW6ROQEToXaOn5
         syHeZaHyh1JShY3KVaPr+g8XALx2juVw8kb6bvV9zFAx9PMpZ1qVlyvCSe2nBSRCmgrR
         /ioq+jKftsfcGPumyumrSi2EBdTS3C7rQ/2bZJChFMOL1f6eU5eNp2UoEzUVOtXhPgvJ
         K1Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079259; x=1796684059;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlG8AIZAWRukcBJO3tGSMFh93CCV+EbMJEvh7mcy16k=;
        b=gpqsGucwYVi62EmhKPiCgGgmp2etmN41qoV6dSap6Ahk3hXk6T5xaQETTV6nmZnt+p
         U4POxvp/KueCuqkdyYXZuT0arIHv/KaeEDyYkGNxT86PQ43MvgQr4VQymL6NnxG4XS3V
         kbR3Sfoo2X6ZXMIcYaObzwDFIjKpMzpivkUZ7BXTVICvgg1E35UjJkudNa1+ar7F/pBk
         rTFJbGuoPa7pa4CNCCSap80PhLFTPlf2JpZtBaamfIi2zq7Fv6yINAqh8s3IVaqUQlqJ
         fEBv91x45KTMAcJOZm/+awmqdo8KwddaS2L3+KoLZdoKkuIAFU3bz0izPncatIrarzgA
         LFnQ==
X-Forwarded-Encrypted: i=1; AL+hErGgLRtSPpbnFV5u9aURkmcQSMjkwpcv1vqwGLtBGpTtIpnV7/5FLDlpyQsAo8MgaKpzig0a@lists.linux.dev
X-Gm-Message-State: APuU4Z/ET2Eey/7pYQR6GTwsseN09EgwJz2klFbpbbHDDpUL6v9P2xA1
	CSvDMxS4fFKwiFMd2nUD7mn/XG8/QE7aq8baIrpTnQ6DVtyg+uIEYpnLXqLlkX4na1YxNNgQQkp
	y0dsAuIIO9A==
X-Received: from dycnn7.prod.google.com ([2002:a05:7301:1407:b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5994:b0:386:a915:8b97
 with SMTP id 5a478bee46e88-386a9158dcamr33170425eec.27.1796079259012; Mon, 30
 Nov 2026 14:54:19 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:06 -0800
In-Reply-To: <20261130225410.98349-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-3-irogers@google.com>
Subject: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/bd96801_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/bd96801_wdt.c b/drivers/watchdog/bd96801_wdt.c
index ce93a900b0be..38d14b22b09d 100644
--- a/drivers/watchdog/bd96801_wdt.c
+++ b/drivers/watchdog/bd96801_wdt.c
@@ -94,6 +94,7 @@ static const struct watchdog_info bd96801_wdt_info = {
 };
 
 static const struct watchdog_ops bd96801_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= bd96801_wdt_start,
 	.stop		= bd96801_wdt_stop,
 	.ping		= bd96801_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog

