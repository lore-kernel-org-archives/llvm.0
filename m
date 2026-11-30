Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079267;
	b=Tc3COxUQx0dDOL5JIBDzYmj3dstS2ZysY8Xj3bMhTeG9HgmGj861VrVWbHA06kderMwJ
	 dhpJslFccxo/sp0uQVTPnzwhM75H+9kEiR0ttKBLhZ1sq0IuPX/hJIwoLXCixtQVxbBJB
	 33TZ9uZbAXO5J4AWTWL387CmVY4HgxN3nVPUvPzGJkyl8rh4THh0CaMGPtCyMKw7fRzF5
	 nbM71ShXuiAEk8UJNw8uXC/HqXIUbhlQTxlCX2QQsPaaZ3Ttk5RqYNFhLjZkG4q6VZtqp
	 neGErNZ8QI16/c650/cGgelZ7wb3VAIUnAxYJCPOrX9g02oRwc+5PDEhf9YYl3s9x5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
	b=461KxoQ3RJ+jPxjLk+ozBr98JLXzJfo8ljSrKCCK/SY1P/fZMmzXvy202gI9H++e2hKa
	 PCtQddf85YVJHPx+vCEkwqoXKfVYlpB5Mk4fun3UP6aHDj1livw5XYudjjXCe4q+jQum3
	 e4LjJv8r/aP53ZNaKI+EYSLwkWS3Xjeu/KMoCDzJ+SziULCfL0JndtoQeWtASSCOk2ATV
	 9peYFIqOrpuHhLEvUNS4FzK+BhCDDUN/kk9x6OImLr3Pd/8EF4pAKHY2CHbvUcUNemAr3
	 0vMddh7db/MS+zHnc98JrSPGFeAxH2aUuweEObijOddkbZ0QjPnQWiRxsOMN4tdnwtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ny9/c6/a";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EF1606A33E
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EF1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ny9/c6/a
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12974016eec.1
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079266; x=1796684066; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
        b=ny9/c6/aD0woUQqnnFSxmUufX6xMuyGEdXIpqkqa75swbb3hYHcHN56O5ODSKK4REW
         a5VZk7a90x5B8rPxjd1aUGbo0Z63QxcMTNWi6X8aB4fP4zxGuwXJKlN4yfE4aAPv5vgu
         OguVQv+Io9uMdAgROH1aUc5x1P6uubrsLRGLsQiT/879PIvEYmeXNjkX/n2rP9FNOx9y
         9QWx6vp1GsLGWgKgrESt5TcNTwgZyh668Oem3eXmHz5oK8Q221fslmd/5DrsLi5r/UUj
         jUy9UATiGtfSbb6O0/Q6908Bze/fJ56ARKLi//UCWaQ84i9dfK5AY/Bqdvzdb21Ir08z
         LBxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079266; x=1796684066;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
        b=0HBYExKzAcAWpPf0GA5h0/BvSYj/gKDxA2HRutKTpkSVPtcpU63vzApIctqIvUMHCe
         1GlkNIJCanQp1M6hQhDmq2FCulGqNHa0W2jXLAw3+VuUgQoUZ2j5zKIeMCMy6Lb8WU2N
         6pygoq2TX42AXyAI9c1M43siSGVKgaulw/XYUzT7l2Y/PclRm7En27/Pi/kCZzlEexjl
         ePRjjSVkl/HJ6iNAki3/tbLR1McxakhTCf9yTASIEcDk/El7oNVDbefGctbWoHT1pwJA
         FPZSQrX1DvRNJUQoeDVMA07M5+b6zln7hptuIX+j31lLmJv+db0kpAZzMIJ839kv5Vfw
         fLhg==
X-Forwarded-Encrypted: i=1; AL+hErEkpAm9YSVaSlgnOBVQuLJ771HcE+3LPcMSdDhMP30HybK6XZCqgdZNkkPi7/s07IJ9urAk@lists.linux.dev
X-Gm-Message-State: APuU4Z+QLz+Uqy53iucEkgopXXR1Ee7z2NCTUwmqTuVn6yGyHDMZ3DGl
	RcrkMJ1fqhh4QKhnvrfzUDL7k/yEzNgnDF1SaycYx0DdIcTYekeamgM2kbRqov42hdAr/SWnUNA
	LiLGmuvbXdQ==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6188:10b0:386:9ba8:2864
 with SMTP id 5a478bee46e88-3869ba82acfmr27930297eec.0.1796079265624; Mon, 30
 Nov 2026 14:54:25 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:09 -0800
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
Message-ID: <20261130225410.98349-6-irogers@google.com>
Subject: [PATCH 5/5] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in meson_gxbb_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 683fa50f0e18 ("watchdog: Add Meson GXBB Watchdog Driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/meson_gxbb_wdt.c b/drivers/watchdog/meson_gxbb_wdt.c
index a88fe8cbeef5..7ee8632eba36 100644
--- a/drivers/watchdog/meson_gxbb_wdt.c
+++ b/drivers/watchdog/meson_gxbb_wdt.c
@@ -108,6 +108,7 @@ static unsigned int meson_gxbb_wdt_get_timeleft(struct watchdog_device *wdt_dev)
 }
 
 static const struct watchdog_ops meson_gxbb_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = meson_gxbb_wdt_start,
 	.stop = meson_gxbb_wdt_stop,
 	.ping = meson_gxbb_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog

