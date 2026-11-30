Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079258;
	b=QtgfewlET67Jbp3zihC/j26XHcz5yVK4WL3UpzKzIrQJFCt8YFoslnqWltWm5w3L7y4E
	 zt4kWqu5/kWTJ8dvZSps5T9Ej5nQFRmWgTtlmmdsli3maPeCUnSqP4AXR1K+UjheknyNM
	 sDyyZyCVkxLvMvn4a8z+p35atutejneKVHa40K+xTApb92qQkjmbeDtThZZHf0GnUuzC3
	 +/V3wEFIdji+JEOc14aFeLrt5ZNyjLq0IxSwrlRHBMOc2t9T8ub9MuCE3pPNLEm0LO2T7
	 mJskq7QjrI3g9cZILyklVW/IghzDKU+lA5k6tskh2rVnZG/5k/b24uQPFnZjJuTjb5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sMhFnRnpZm8BNiXanwO7e9eiVIpyjCLLIIHzOZEi7fQ=;
	b=WIxX7Fi6igG1gsqQirHKpqJuEp9CkYKA/T9X7VVJPvUzfK6v7TWp3rK52xQvQFCoWlmB
	 /iCoUo+G9eOwEjai3Ng0tr0Dd0IE5/2oEo0gufkGglxG/3tebm210PPLdAnN20BX1bKND
	 AFBegzKJKfimybL40JI3ETCSgix+wuh3m6Vbt0Jw44Fw3ugx02XJvRNQ49bJKthetCg6a
	 c8L9PlJpqQbeNPkfGdst8mWHSiQNX/vgIfT/66aAnJpjkiNk1fXYPL4sw2HKXhGlSe6Uq
	 qb5SXsh64Qo5xPTkoZtzeEwg5/ShZY0LRa88G1F4fdeZySVta/QBy+5oLEw4DoZtsGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1OSnCkY;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047F0606A33A
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047F0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1OSnCkY
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so14023980c88.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079257; x=1796684057; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMhFnRnpZm8BNiXanwO7e9eiVIpyjCLLIIHzOZEi7fQ=;
        b=l1OSnCkYGpHYAn49LRSFa5M0xVLuqBZp7IGA5VcfV1L66rCIdzIraWOrXK39Qq7pl9
         rOGNQjdp8C8Qj21bEgcHO0j3l++J8WuWeuUsJkhWqjB3iCePsr3EyC/9e70KtnOjKTvG
         DlS+sVGCLXLA1zgrkGBe0EhRTdk4653Y13fSwcgJtuNRkDKjn/BXv5jbAtyx+jsXbEqY
         r9PBv9xyBqCy8gEEgqIxnDsSv52u8sWFKW/70mRm/2tI6Fm56AXGZYFLlzbMqCQ3s2LT
         G4U+oXi/YzJCrTQmTRvql/Lf52y/G9EKSdHB556TqCgUAOrJxH+y5i+NWdBpGq9ctHDz
         yBZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079257; x=1796684057;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMhFnRnpZm8BNiXanwO7e9eiVIpyjCLLIIHzOZEi7fQ=;
        b=c//OJboPlqeOccYLsdAg/QkXrQpS8Vt9riC5K1ObZCgSg5kLSxy9NTvgGlVyduXNTX
         u91dATf7jXBukHHNoumhqttbvFCC0BNlQ4VNGAul9ocEyDbnI58MZWZuvzyAIkUFdGXB
         H6rGqrxAVw2GpsjFBD6P9qFmvAQQwKZRC+6lj0y1n4pNV2IdP37olmHPvg72LFLWuniP
         tTbj/hQr+oihaL8o1ZuWb2XC6XSuENY0KoYbnCOeranKxZvd81PGytducDb6CZqQ/9yA
         Z295VUVoEkY9NViNBlCn19z+4grYK5Xf2CTY02J4RNzQ2vbdz9KIy5rp9Wv8VVJgJpSY
         dRNQ==
X-Forwarded-Encrypted: i=1; AL+hErFsimReW/1hkwqD+6+DwraGKWSumfoysmKkn2JfGf0ef/2J5tq9pVhx9D7xcdfZfOx+SO9A@lists.linux.dev
X-Gm-Message-State: APuU4Z9dhygfqY8kjyADZ2Xbw57Rtm/oeyz4Rfr63+bu8pAppu1FtHoD
	8lY/XqtGTyFa/ZxFt0huPd6Mg3G5qRfFrmVGS64LBK7z1hqqUGisVtcdmoZgBwaMdnvG5sIJ4Mk
	8E3p5Apkzaw==
X-Received: from dlfz24-n1.prod.google.com ([2002:a05:701a:8458:10b0:1b5:b752:2531])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2202:b0:1b5:b713:5863
 with SMTP id a92af1059eb24-1b5b7135915mr2084703c88.20.1796079256822; Mon, 30
 Nov 2026 14:54:16 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:05 -0800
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
Message-ID: <20261130225410.98349-2-irogers@google.com>
Subject: [PATCH 1/5] watchdog: arm_smc_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Julius Werner <jwerner@chromium.org>, Evan Benn <evanbenn@chromium.org>, 
	Antonio Borneo <antonio.borneo@foss.st.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in smcwd_ops and smcwd_timeleft_ops, found with
Clang's require_explicit_initialization attribute.

Fixes: 72a9e7fea586 ("watchdog: Add new arm_smc_wdt watchdog driver")
Fixes: cc0df5eba1b3 ("watchdog: arm_smc_wdt: get wdt status through SMCWD_GET_TIMELEFT")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/arm_smc_wdt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/watchdog/arm_smc_wdt.c b/drivers/watchdog/arm_smc_wdt.c
index 479863450a9c..e593ee8f23c0 100644
--- a/drivers/watchdog/arm_smc_wdt.c
+++ b/drivers/watchdog/arm_smc_wdt.c
@@ -97,6 +97,7 @@ static const struct watchdog_info smcwd_info = {
 };
 
 static const struct watchdog_ops smcwd_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
@@ -104,6 +105,7 @@ static const struct watchdog_ops smcwd_ops = {
 };
 
 static const struct watchdog_ops smcwd_timeleft_ops = {
+	.owner		= THIS_MODULE,
 	.start		= smcwd_start,
 	.stop		= smcwd_stop,
 	.ping		= smcwd_ping,
-- 
2.56.1.839.g22a8290db9-goog

