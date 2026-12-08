Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771869;
	b=T/1oIPnL6fdYBQzPku29qAurSi3QVkSdBZzo3TJqKGrPMjaJJt1bwHzUI+o148W1Z602
	 8HmrIk5by5jrzlpPnbAR5ler+4di9r6iNQHV46jbCc0NBewnAa/i7LZIuJhhUqpPdomFr
	 FwoykRYNY4pEMf+X1agtqQHaWn0cF8IidutZcCt0K3ibrVOfJXBO2ntEP88hkB29Oe/3N
	 vL20cQ8YK+2GJbUAYijEFPA0ulFvFU4Jq3YH/eOVsiugvtHARtEJjXMt+0VGj5d5l5BiW
	 uZrvcDfdNBKycAf7pG4Bm8BI38nW7wP5cFwG7QCJZe+/QV/mRFMwV8tQxlbZ61N/IhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6uDpWoOyo1IA1dgFkBWfyDuw/oTcDmDiOX4xSVol7jk=;
	b=roPNJIxT3U7f/gwkwdou6FfBroow6/QF3v1bTyms9+juNFOxYjxlGmACUdpe5hn5U8uA
	 1uNGhJ6vG5/bEiNqLlWIC6zagmZ1tzw9rMiaWzR+cMwPys5esJiKauSbU7HsoCdPQfd6c
	 MJEKvrSiW3s/eSw6+nnTmzDd2l4vwCUiDXNsdjFaZJXHCQ4eHTgOjKYHKxlAVKGhAu2WD
	 GkBCvny/C4H9m54IvnjuWj0sXjFS4hh8GkpZEUGQPYGY4uaLdPNR+YlbUa6wQR6lSx1aV
	 uIJTCJ6VlQGaghgIY46LznfGXkyI27AmBx0Hoc5aHwfa1CWwMTRVrhM7kApWKKDteyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tg+kzOD+;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE4D606A32D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE4D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tg+kzOD+
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ea02bd004so319353b6e.0
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771867; x=1797376667; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6uDpWoOyo1IA1dgFkBWfyDuw/oTcDmDiOX4xSVol7jk=;
        b=Tg+kzOD+w9J1Ye23g7W7UVpcV9M+xym1tU8RNid9KTHNM/YTebxayne7YdBs5xWP2w
         KvMO37Y/XbvxkI8ox0dPjTwS5U6xgQw4axocDSpQr7WsUt9/t2omUHI0lAYgapFMospF
         ASGtFJ6/bCwXPFTFbJOPfxuc0cO6SiZlotv+HYja8f+cH7ajYV1Vpx8NFXzautOKzs62
         cO2fu20Sd4OiqrBVHHF9m41U/C247ZOprfkltJ6esOL1S0KROoQCURf6xycQxN19757r
         y2zG4CaReRL8bJl6jKHurXtPgzdIHcI9LtT12P167JWak94OUwIXpozLAgvY7n4Sko/g
         gCZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771867; x=1797376667;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uDpWoOyo1IA1dgFkBWfyDuw/oTcDmDiOX4xSVol7jk=;
        b=eyZnuEyjPg9N2vjWAvCpOGvGMXXSqC3plWXTkfqpV73uYDfXcgPGNtpWwdx1forv0Y
         fSKOKAcEUihnY5qsN+6ZIBcDr45rOUODuaTCk+TpJM3fEagOBOoA/D1vOaUmAuwL273m
         ZlLhOx4+VnRr4skPpyDLRrQRoFP6gfz5xV/e+5X5N6mz9ufipvquDfDqp8v4fH5F1Qiu
         iqCG+oUSaWsDdO+uPrSYUGNXA1xyA7OChHvEhN8GBUHa3pRHxVTb+P/xQjQSuO315o+k
         9LJT3H5YKRSio7cdc8vqwN2f1EkvxY2lGq/SbwCZX+XweUqV/uOERomiAQtHOxTAcVXC
         NLpQ==
X-Forwarded-Encrypted: i=1; AL+hErFw8UbUA909ITsgLWrMs1ptATwxN6vy5qRvTum8wlbrHLRvmD55hmObEfAbJj4HrV6ugrgI@lists.linux.dev
X-Gm-Message-State: APuU4Z9EPynZtMHf7fZ6ZTzeFoVvvyguypYFpYnmDavNR0dXj1KR5tBP
	Ka9A+WeAmohdVTUNvcWu2xpj3oEgpBpilw1yD5OGNvcJdXXigbSb/AWuppGe4dxZbLQt+FM66Ov
	vmg==
X-Received: from oiup1-n2.prod.google.com ([2002:a05:6808:e301:20b0:4f5:9441:17f1])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5388:b0:564:3fe1:2f87
 with SMTP id 5614622812f47-57f93b4b569mr846034b6e.4.1796771867237; Tue, 08
 Dec 2026 15:17:47 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:39 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208231741.1857255-1-elkin@google.com>
Subject: [PATCH v2 0/2] usb: chipidea: udc: fix enqueue error cleanup and
 deduplicate TD freeing
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Patch 1/2: drop unnecessary hw_ep_flush(), TD_TERMINATE writes,
  prevlastnode hoist, and wmb() on hw_ep_prime() failure, and return 0
  directly at the done label, per Xu Yang.
- Patch 2/2: (new) factor the repeated TD-freeing loop across
  multiple functions into free_req_tds() as a separate non-stable
  cleanup patch, per Xu Yang.

v1: https://lore.kernel.org/r/20261125222212.1434148-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue
    error
  usb: chipidea: udc: factor out free_req_tds() helper

 drivers/usb/chipidea/udc.c | 50 +++++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

