Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417519;
	b=265Uf5HzuWg3so+2uvtqfx2RtYVvzO5g2x73bHnkOQm1hl0XF4YjE//yP9T6oNfY++ua
	 V5+Qen6DWosIt04o75DOw2DBnRDE8hCt26vJob+gmm5KsKleKmR30RaxiTo4xsdDnV/tl
	 g1Ii28kD8pu7xztwlLAiBcPo1sBaY7xJWRka7QhnMKBdoVel814OGixxGs/3SayzddZtO
	 +gy31hCs4t3ihh53x1OEHMJpwu/Uv92BjcE5mUkerbO2Ag9cqAXna2GAWCYQxk7Kx+q7y
	 vIk/yirNJbDB0nb5YxJH19RHD5Z3qgHV9PJVCL+zrQtGiFhjYJ+RYHfoKl+E5sLDtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oP4d1hNVZ5jicqRii3sFxcl7frBLNH+aQRDCI/sThFE=;
	b=UwK2WFFK271uAewoW1e6D4Z8puqnZm+YuplTuV3Vch7biHKaHCcPT+PHgskjrbnetWCz
	 hLYWZzHoI1sFGuAfJcArqjrzhGMOoiCmgeLyXgMjnnazSsEl4hZ4/la2obXoHJEU3874i
	 sODeKeOCzj9ymzORK82RsWHbfMTyKYAHf0ZfV4cZdqBt+S+DFoq4TuHRHxnyN8p2dYh32
	 6J7PzkdYmrVHZlko55eEHL7IBwYzhUsuZOuB5mWm2pKt3ldnrlPqhvPfi4X9Q6zll6QwA
	 TXvPKqoDXKa4fryNBiALttlsmF4i+JyqlwnzjiUjlWGimTEEhEdrOHNtdrFxMJQBK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GhYINBJd;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CCE606A32F
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 20:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CCE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GhYINBJd
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4dab94dc3e7so1874472b6e.0
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 12:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417518; x=1797022318; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oP4d1hNVZ5jicqRii3sFxcl7frBLNH+aQRDCI/sThFE=;
        b=GhYINBJd1JOAH5Yi57ywbxwzyJbloRqLESPy39L1pstXQXqH+2JscNl7QC+9G8c4PK
         Yq939VaSjEJSB/h/P/degzemBzUpxRJdVHNlF4nUaOTuSlKftTBhdJNY0V3sOBjCNsAR
         uJ8FNSBThMsUj1lOQF9cB0HTdkuNpfh9pba5w996egwXZsS+MOV2tHQybA1xI7mY+3wK
         iBot4IxZuZfBhGsQTBxhjPv2TTHB/BRGYwYpcZ5mCVlmDJ7PLj90Rs/c6cgmy9zgccKy
         3iS1g17jmUt8z6WoKfVSlNWRYDIuiiCMQhDbqRGwAbSy93JEUHTQxEvTu/2YsM5+x2/i
         14LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417518; x=1797022318;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oP4d1hNVZ5jicqRii3sFxcl7frBLNH+aQRDCI/sThFE=;
        b=Q1TWGAnpcu6mTYTtSYWoikgTaUk0qVJOjzuSKs6Y4n8GhnS3WQM6yaJBvy0wFk5d0K
         bDXoMgg6847em0Tg/wJV4CyDslzCOz3faSkH5mrOLxrzO5WNrCiybGeh69z/OJPenBK9
         xWBarItNEAzpbybztoB9OTe1HOZGvJxfYIgcrzeq+RAYFx+QQS+uwGIWWt24tJQNQeuj
         OrN0sP79dpHWvYb97Hhkf/IGOnFm9X5LEi+8KKGD42ekBMkQ28JZnMGUPCRr+5tAZai8
         vkM7t2QGfMDKR2OSH1CrKPK1UZwU9QQSzxI+0e7oczBEC1Tnp+/hH4CGBWo8ZO94v5O+
         +emw==
X-Forwarded-Encrypted: i=1; AL+hErG66zH/sAH7RYFJkoI0A7vkMoiO2AbDcR40mePz9kc61eRGQE7vQvMmMkADYmpYeDZXy4T3@lists.linux.dev
X-Gm-Message-State: APuU4Z8VWbS/3VmAB2jLuVgyrRYCCYaAB9Umba29QC8DRUDZMu5Xbh00
	V4w1mi4mq7GdShqE7Ts1r74cJu3GAZlL/zsSenfS6XuVmM8BakmUfAvgHl1HOurA4+sYXRe8Nfy
	L7A==
X-Received: from oixj11-n2.prod.google.com ([2002:a05:6809:8b:20b0:4e8:4d95:8ae8])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1924:b0:4d5:27da:a495
 with SMTP id 5614622812f47-57f207ed10cmr3361901b6e.47.1796417517460; Fri, 04
 Dec 2026 12:51:57 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:36 +0000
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
Message-ID: <20261204205138.874599-1-elkin@google.com>
Subject: [PATCH v2 0/2] usb: misc: usbio: fix fatal URB resubmission and probe
 maxpacket bounds
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Patch 2/2: return -EIO instead of -ENODEV when endpoint maxpacket
  sizes are too small in usbio_probe(), per Sakari Ailus. Unlike
  -ENODEV/-ENXIO, -EIO causes the driver core to log the probe failure
  via dev_err() on a malformed descriptor.
- Patch 1/2: unchanged from v1.

v1: https://lore.kernel.org/r/20261125222828.1452483-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  usb: misc: usbio: stop resubmitting bulk IN URB on fatal status
  usb: misc: usbio: validate endpoint maxpacket sizes in usbio_probe()

 drivers/usb/misc/usbio.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

