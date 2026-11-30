Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079262;
	b=oiOnD7dOv+75yoCsO13Q26mBHiHhzRisNYQpBJa5jyGnAvSgRM1cHYHrWNCLkUXKuTPM
	 KNEPtt1wo8SxTXgDEDag8Hj7IlwyUnOd+qN3FWYNw8vTfVRnjs+oD1Do1F6fht2JZ28Ja
	 ZZteNzHGQEszdEa+eNFsnm4r0Vp3w6RWaPhhvclW9nMPTy5vZo84wswtekCZnybiI9UEo
	 FIrmElafjVLahFeUy+LjCADUos7SXF/jt3B9xpdG5ixuG6JOYtPGp4/8+yhCtmGTK1w0v
	 OE74Z2x97NHscGFqBbq+9uD9JXnu13SM9TOUpGqFay8LtwRgPWiy9W2UWThGBwLkYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
	b=owEKVJKJq/pJO3Us20+4uPP0g+7RHemDMrX67v1hXcebG2S+ddqATWpztKMlSNMLOvX+
	 FXE93qSZVOtMNP6FPs0AWJINxMu21zO0GlcZcfm8f+Jk0NnMUPwwggFtoRghKDehtCfs/
	 XNdfu0K/Dg57NF2le06yx2iit1PFyo3VJk9VH7qTCUHYYpfNWVjvLRi0bIBzY5lVbTKZu
	 HxsKlNga2d6xVYAgmWQ6MTDEjGNqiEErwBLwdXMyGC+npP0/e5nYHW6JFawyMbDT8p0/j
	 n+vcC2Knl1qJ3h+aTecVYjbyOrIOzYctVHAC1g09JxoWSSmb6j3jBngXCYjWTKYpPoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIwQFFZK;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643C4606A686
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643C4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIwQFFZK
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13535785eec.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079261; x=1796684061; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
        b=YIwQFFZKDVvDCFvCA572MMlAYYdnW6XaisEciUeHSZ+Hi70bUaF7a0ZZZ0iuI0qRTo
         vyUJEXF3cDrXhCoXtbpU+Ch8h/mNDHP+qFqA1bXFNHZCUtJQrhy2oj9lV8F2oMGq01Kq
         p3xWjupShm0vJKbtbJDJ94nMS/2I17K/YZKNe3BxcTV1MV/CZRfhn927jZ5c2lc63KTW
         2fuIHHy5D0VS7nL0CfpVm56qBmlDimBM+P4mpjxjkHklu8/WS2dtKIFIfDB+DOK9jxV3
         rocmiih8AYxRqA/jvmTXUqnVufAq+g+WoNox443UE1gd3TRKas9qcpdKuBFOJf9rRwRB
         2C+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079261; x=1796684061;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
        b=tbD1U2zHwbTmlgDcWRF6QG/NPPzKoeYr7LqxD6sMJDyTfTG2bQc0x+cEWvXDbQouIE
         d1OPyQ9o3yDay96y2btiSnPz0vsph3zPRtsSjw41cEtB5ZNH8nje0Y1YezySXhjCkCEI
         vQxeSnjOeC+qyNSRkzRKVhZ1qNS76XUmeqO4hhs20rl1burb0AljyXSUfx7Cw7DuizrE
         /EByUe14WvwA1IUAQY9DPeybsCgE+iX4tolV9yNX8CM0wTKGxkdaYwqBhYsaY1A15Sia
         WjGMB1P+XrTzYmPuQoZ1ciIOTfGcnb0KtHxnSkOeMiZSlD9TkSVA0x+ZO/y3cVCEkxj8
         Pz7Q==
X-Forwarded-Encrypted: i=1; AL+hErEV3GdDJ9ytcqRwxFW7AKRhrSrUTQzc8RzwK0dzIqZas+LId+vImpLEAQ/q6ce5RLiTcL87@lists.linux.dev
X-Gm-Message-State: APuU4Z+KIL8gBKjni4mWny92cp9JvhB0tMqxkw83Xnl2hU31HOZWEFBU
	G4bWWJGRsfSIInuCsqI0KTuX2+g4sIkmdvYb3OHPP3IAJmbgPWfXAQXLZ2Hggy51VJaBZlQtw5i
	uaWBFVxdLCg==
X-Received: from dydd28.prod.google.com ([2002:a05:693c:61dc:b0:380:d132:ca9a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f14e:b0:386:d917:8d8a
 with SMTP id 5a478bee46e88-386d91794ecmr15639567eec.27.1796079261083; Mon, 30
 Nov 2026 14:54:21 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:07 -0800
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
Message-ID: <20261130225410.98349-4-irogers@google.com>
Subject: [PATCH 3/5] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	William Breathitt Gray <vilhelm.gray@gmail.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in ebc_c384_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: c36a483d8007 ("watchdog: Add watchdog timer support for the WinSystems EBC-C384")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/ebc-c384_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/ebc-c384_wdt.c b/drivers/watchdog/ebc-c384_wdt.c
index c80a28b09de0..e931f43bcc3f 100644
--- a/drivers/watchdog/ebc-c384_wdt.c
+++ b/drivers/watchdog/ebc-c384_wdt.c
@@ -78,6 +78,7 @@ static int ebc_c384_wdt_set_timeout(struct watchdog_device *wdev, unsigned t)
 }
 
 static const struct watchdog_ops ebc_c384_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = ebc_c384_wdt_start,
 	.stop = ebc_c384_wdt_stop,
 	.set_timeout = ebc_c384_wdt_set_timeout
-- 
2.56.1.839.g22a8290db9-goog

