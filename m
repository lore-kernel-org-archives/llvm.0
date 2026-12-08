Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772778;
	b=Km3uFk0roJIdGnt87Zvu5j/uhShDWAOptGncW589dxrTeGiLDSthYf863kQDOTHSGGD2
	 tq+uMNrK1rzf0my5V2PKVUUniIb2ay9TlP/KKYPrR4DrTzRZ5Ob7l6h2Th5DROs3sOcSl
	 Hz0dPsup+yMM0aLW8V2mdHDytCxbBSC0UXmr6Qry07q1hudrMN7AAVgxAOeSBNbLEzoCX
	 5mX5ZjlIUrb9uXpvNwJmS+Jco/CBI8T+n0rr2fVCLDYA2+xpZqZcm8Oc/tlrDO9m4CBBZ
	 zB8hkcWnFVTBlvMT+WkTF264OqYOLJtrV7f92YZ+RlCY6d3GyCLi4b2zM3mlokmoQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
	b=3Fpd8pyZEm9QftjILHixI8UU9LcH0vOBhhSErZIgWVf6e3Yy62rhP/LmGH2dpm1dTYaz
	 tvGWarge1EhlasMHHBYqEGx2ErTqnOeFGAzq4QnjGCUO085W6gwdVx+nBjoluRC2CUUZE
	 IUUNaoI8+J9k70sDYwD51zgMZ8n1s4MFLsX15jsShdOq8uWi6A5BTHQz+Ihtonpjs13Uq
	 8WAs0CaJDuhtjY/gZBCgim0gB9AlvEVS0bXVuGpmCceCiZ4G5T2WmM/y1R7lccrHu795w
	 dhzIRACmzntHSoDLQMhIN4yKoZXKYFlO35SvTQKdvnKZNg76ayg3T+jykCln46Y7P9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWGOQzjc;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7491F606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7491F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWGOQzjc
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-46ac13882ccso327035fac.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772777; x=1797377577; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
        b=AWGOQzjc4R7ZG8Qogcp/F2PMd8cSmqUxJFdiHRtapIPMOE+TVi0mwVqNTCvoBndNQX
         QyI1wcE1asU+nnesyvB5WcsIHMQ/Z9L1152cBA4TmCbqIsbJMWgdrgUHiDDOJIX1+J/L
         UOE/yVstPwpZ9VQ/U6dEGYRHC8hVYNoIzy9uR9UnC+F4OM7pmIorj1TLBNLnjnT7R7WU
         Iqg2iwICG4e90RPcnUAC2AMR59sFz7JOWz/YheY4aiDV1SQxkiYy1GOJBP+2FXxTyYgj
         WxsNnm9B2eltqkTE5cMPokVeXGAy3TKzyx36/Z6YflzHLzA6WtJm0rfBhKvKifGDUZ73
         oImQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772777; x=1797377577;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
        b=MNigBf/GofsRBL/s7Tha+x3wwuDq1fKxr2BFolnBjBkXdBT4ath3643h9AGMPcpwAX
         HiW1qY7+cIb+Q9K3J23AyVQKeQ9jeKS1oJwR2T668/nz/muWu8MCrgv6iFsZy+bn4wuu
         DpiZfuoUAUTUMmDYziq0nqIMXdHaHhUucen60pqlarUVD7PixrZGQD0M7sHWIeAsEgPX
         hoz506NPOlSlRTy6Dom6o8gU7SwOKbZ1m09jyb+mYHlxX3qLOQvBlFZMGHnn62KO+SuU
         /Oj36qI9qc/6KVnmuBmL2Ch5DwkiWRPTNsFOyDiQYUs3Ad/K8ocJInGYTqXAoQjTvBVk
         g5RA==
X-Forwarded-Encrypted: i=1; AL+hErGF7vJQFInU7QC5nE+ofn55Enll4DL8C3jcal6mwCUuGHai6mTUiGgHkU7F4EWn/hgIOD/+@lists.linux.dev
X-Gm-Message-State: APuU4Z9Ibg+Qdu/s8CXsHq0mQdp1IIaNpzqaI6XEeDgcXeoyQwIb+ctC
	x3/C2wFWumvUOG8d7AXyiqNMLzNL5AmJuDEWnREp5fa9kmyrNP3k6W+Lk3kilqOzVzkr0Yj/CIY
	Tmg==
X-Received: from oacgd24-n2.prod.google.com ([2002:a05:687c:22d8:20b0:4ad:864c:9c16])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:b4a6:b0:4a6:d647:9bb3
 with SMTP id 586e51a60fabf-4f516215b31mr453604fac.57.1796772777098; Tue, 08
 Dec 2026 15:32:57 -0800 (PST)
Date: Tue,  8 Dec 2026 23:32:52 +0000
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
Message-ID: <20261208233254.1891985-1-elkin@google.com>
Subject: [PATCH v2 0/2] media: s2255: fix marker scan and bounds checks in save_frame
From: Elkin Cruz <elkin@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Patch 1/2: define S2255_MARKER_HDR_SIZE (5 * sizeof(__le32)) with a
  comment explaining the 5 header words read by save_frame(), replacing
  the magic value 20 across the series, per Hans Verkuil.
- Rebased cleanly onto next-20261208.

v1: https://lore.kernel.org/r/20261125222102.1430675-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  media: s2255: validate transfer size, payload, and offset in
    save_frame
  media: s2255: advance marker pointer and use unaligned reads in
    save_frame

 drivers/media/usb/s2255/s2255drv.c | 84 +++++++++++++++++++-----------
 1 file changed, 55 insertions(+), 29 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

