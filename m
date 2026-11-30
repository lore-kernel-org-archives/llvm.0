Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079264;
	b=goPgCRRGjUpC6oPMvGMnznNPXB3PT3eIXtcDEamvISfwaZyZEhSCjBuwqTNNH9QfItXo
	 ewJq3+3SKKyIAVB04r1GvvoD/XXOFdhwEnou0VavM3Kb+S65vU53iq344yIi0ZueFbRCL
	 2C5gR2qUXWOrvu9P4X01g+2rTh7dn79FS1PhSoDIONPJRiJrZ/3jiiGS4TWBYoL8sireT
	 NhaD402wxf5a2cg6w9JAFC+vz0/t/2Q7iP8rLUG33a9IbP9RrK8dDUBKuzyUM5PQ/hP1L
	 sqlgcsXYPqCzcytm61V0qoY9ZsksVPx2bRhN8+vRzqR3IS/g/L4sbpJ+YVLULCFzTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aE7l6UviEwmPxXNbjUYBQ9ZvvssSu/JhhGpC2vyLRQE=;
	b=hzmH1bDcOEh0PRKK29I823A3o9GsY0T/4VCS0AwL3AGGN25DytBNebWc58ZdfdhOSW+x
	 Sk2fUvctCiyFloyTNF4diBVrQe2jI2Vyqm2iqL0LkZ0y1+Sax3gAcrgBGMez/B0AVIj9Q
	 325ARJ4lfqdkQBHHkFoBLNmTDdXELlpaDVqyG1bxJ9/ruT7KoobqSaK5O9OJXC+Qyv0iw
	 NrFvt32miv3/Nn/LsvSfsFN4TQJ/ZbC6xTfDx4G4wUit1/SGOij88Vk1zIMyxHQyTEMzS
	 OdCZ9ZgfuFixZbxyD66Y6t3fjityK32J6oBlPHb9Kj+BTKCXUx6NaikeduslXL/bO9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TbGXkXu9;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B0F606A681
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B0F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TbGXkXu9
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so14209775eec.1
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079263; x=1796684063; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aE7l6UviEwmPxXNbjUYBQ9ZvvssSu/JhhGpC2vyLRQE=;
        b=TbGXkXu9r+vMgqRpg1pRbwe+1kXOGrPivXOluzBA8ysemlFWz/T5NDrVonOhYD2zfC
         PA4TgsaOhX2sB68V3nlwi80RjFroRqDFh7oQYgHrp4cm5E1yVbjGB2yInDQQGBCn4bgz
         gj3hYmLOZ3K7AfEQWUf+jSLBmmOFGPkcZHJ8IT517UzgswE/JxpED7RG7qZopKVSEVQX
         enAqrSTlGghHQmOEullLipG6mTnhEqeg/ME6Dcc0xgmOjlBDXzUuNivzz9A/cUe4MR8B
         i1iqUd9ReqgZIKuc6wIeYEGo2TFWhhpXrImZ9fd5C+MH7SF+1M6D84oGJvBMq2i33mV9
         W9rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079263; x=1796684063;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aE7l6UviEwmPxXNbjUYBQ9ZvvssSu/JhhGpC2vyLRQE=;
        b=Ruh6YzdFIzA8KPfTiISt1kwVPMfHyGLX+FXvPWoncQih+41ujh5f9Y+XJ7mtdrs1DA
         ljCqKfHRB9ORCJIG8wJcMczXfoaiRRIeZXrXapBbdRZcMyPb98x70Q+LjwvAV1CyHYBS
         GDIjxhpobm0QwM316cfeC3xOj8FuKsli2EyfAdN1HXkv6pexG3gRt+k7HJrKWbDza9TQ
         2CnJqXma41XEWPmA7KTUj4Zw9vogPJBgxg88i/nVdxa37zEYMvoUkNay8MC2nCKMgzYo
         rtV8Itu2g1x6fh7Ds9ShdNQ2inVQ0MInWUA97Y5n/exiFSKjOYV/p4Bu12l1i/OFK6lO
         X7UQ==
X-Forwarded-Encrypted: i=1; AL+hErEBOyzDLDk7RjNAQIjp5xjmbpzMFXUsGoPZ2QuvD9AdSXIsOPmEMaDiXcU7CXU59O5NWRoL@lists.linux.dev
X-Gm-Message-State: APuU4Z87C4f8+qDECJRIC7iLC9JwK0PAUsDuWdikhm5RsusAAh7wkpi0
	wCnRmkrzGmFM90i/0KHj2+50t6G4YiHVeXMb8f/FH8KaroquPnYnfEV+RbdhxnwEvNeT0xO3mM1
	tBTzdZBSEMg==
X-Received: from dybla7.prod.google.com ([2002:a05:7301:1a87:b0:381:610e:404b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e9d9:10b0:386:ce20:31c6
 with SMTP id 5a478bee46e88-386ce20334emr21675448eec.29.1796079263142; Mon, 30
 Nov 2026 14:54:23 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:08 -0800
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
Message-ID: <20261130225410.98349-5-irogers@google.com>
Subject: [PATCH 4/5] watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Laxman Dewangan <ldewangan@nvidia.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in max77620_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: ff3bb2f5c3cd ("watchdog: max77620: Add support for watchdog timer")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/max77620_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/max77620_wdt.c b/drivers/watchdog/max77620_wdt.c
index 4fc8a858d221..ad2b497f7c9a 100644
--- a/drivers/watchdog/max77620_wdt.c
+++ b/drivers/watchdog/max77620_wdt.c
@@ -148,6 +148,7 @@ static const struct watchdog_info max77620_wdt_info = {
 };
 
 static const struct watchdog_ops max77620_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= max77620_wdt_start,
 	.stop		= max77620_wdt_stop,
 	.ping		= max77620_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog

