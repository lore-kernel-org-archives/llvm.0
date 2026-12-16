Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442704;
	b=DxqwKKfVte3wawo/ztXdlSHkHYQa4ftFBkhIv49KlzBDUu7Wi7wknszog3Hey5XMyYCF
	 IVfGSrjUg4euWzcTjADYiMddOG+ccjBJICxytojQqDtRfUwrWGDPfEr1QgZQfdPDDC0fE
	 16m4k1tMkZGgxMlhM+j33GFhcZ2dErPGpZIY7F8k4dovz9uXDlCb6voDnPJ8lw5swms5s
	 5IKBtlKBPIyGAO4KNW928Bitd2Po/wU8HD/iv3jZFF2krFftn5f90G5g7lHWYHBAbLuJU
	 5Ys+zpumDOtMwCSy3qjGfTtNBoIjQvkQ9OrHZTR8JCsPacFdNuCclErKCPs7X2b/qWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
	b=FB0/bBlaupStE7rYQpR5JH3DS9U3uw+uu1eqaumV+IpdyJnqsRREB0N9GAxi/DMrbRUW
	 QaLeezTfPdHtpnY9opUuthVyYjf6qlpr1o9Cmg0zbfBmUbbUtdgMUo7SVB1m+boWjc697
	 ODQeJ7BVijpptjvlBTlxMqzw9dz/W5g4tkfUHGAa3KgDn/jA9+E19Ke2yursi0iwfgqOq
	 p8QV7reoB7IryjUzRT+8qh9SY+NpqSTSl9mf9P2xdnMMTWgjknpfmtlI5ocpKo48P3JJr
	 rXM4WKhCOSiQi4OeFilD0e0LMycenSXnK92MQH4RSCCjhlOQmcZoRK/G7luY64goiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Su0f0rYP;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03160606A324
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03160606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Su0f0rYP
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1703341c88.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442703; x=1798047503; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
        b=Su0f0rYPyyFLn4M4ATPHDAEYc39TnYIwSNFJDPO22kjjset6/4FZ7X4GKNi2JxXDjj
         C64JECyFr0Y3wnOPNTLbQzOrUId7fNTdWQji5V/cwJhHWjImdBPLPoqp/ZWSascQL3JC
         v/eg/bpKM5WsFe0RBRJxVUpPI3iirdCBmVjuUQz/LiMyk2QhikyQG3VphLaQUfEuz1db
         t/lQ/B0yHx/UjMQ5nxXEkiHDahaXFO+O40w1gn6NyECF7assPsJHQGvQ871XkxHOScXo
         BgTxBgzI+5eZRh3KrXLu3DlwfsIpCkPGMtilNd3+z43vgYjNhvSgwdsKYUZB1sweuAoJ
         8Osg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442703; x=1798047503;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XEBi3eWcw91pzVzXvNIf/DWfZ2XqRDhIFlPZH20oSwY=;
        b=RZF48A6gr0nFy73Hl/D/ac6QRM6ZvgsZPou41NZoPNp+NCnDs1MtliXa9IktCe+Ayu
         1tXsyBuFlxzaMBWlpymrVP1wDYZ8M17p8Tpvz+tBhCs7U2FWPi+QtwaPgjCHHShPc439
         +xUDLEYd51wh62qKfAtjb3BbEb9alBPcFISiZBPG1+nIxo9u+jmsSzm9vfJLtUb8UacQ
         OrkvqRx/NQ0AWAFEjPpXs+m05iTVR+KRP88TndIm1jknfLHqeCtn729zcdSFP0egAJrc
         /wZCqGr4uj6QbgwmPRFWkcG12ThPBo7tUsLIUa+v8XQ8RrR+t2/GsgSpuTzrFJJL3ccc
         vt8A==
X-Forwarded-Encrypted: i=1; AL+hErHWRO4j3bATIEjD8LjoTOJld5HLd1ASEJutlBxOE+sWNOT48O5DahIOM1X72rKVSs2eTxad@lists.linux.dev
X-Gm-Message-State: AB4q+uEjVtHdFWLok19qhCsWGCqr8OuDpj6g02OaHfhEutZ3T96x3fzM
	OGUiQNwjO+eqXTsThVxPIzUjK7pzfjtwtxsHvUqr4+YULq3Bw8HVrHkSDYCOrfHWMGdAkF+Wjpx
	B9g==
X-Received: from dlbro10.prod.google.com ([2002:a05:7022:158a:b0:1b2:4b00:1331])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc19:20b0:1b7:7e58:2643
 with SMTP id a92af1059eb24-1b858f4d6f1mr3446693c88.14.1797442702801; Wed, 16
 Dec 2026 09:38:22 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:17 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173820.59433-1-elkin@google.com>
Subject: [PATCH v2 0/3] media: amlogic: c3: clear src_pad on error in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Expanded into 3 patches: c3-mipi-adap (2/3) and c3-isp-core (3/3) after checking all other C3 device nodes as requested by Keke Li.
- Patch 1/3 (c3-mipi-csi2): carried Keke Li's Reviewed-by (code unchanged) and shortened subject to <= 75 chars.
- Patches 1/3 and 2/3: clarified commit messages as defensive cleanup and dropped Fixes: since the V4L2 subdev core currently guards .disable_streams() via sd->enabled_pads on single-pad subdevs.
- Patch 3/3 (c3-isp-core): cleared core->src_pad and called c3_isp_core_disable() on media_pad_remote_pad_unique() failure (reachable via multi-pad pipe.start_count teardown; keeps Fixes:).
- Rebased onto next-20261215.

v1: https://lore.kernel.org/r/20261120192432.2873409-1-elkin@google.com

These were originally flagged through a new Clang static analysis checks
for kernel bug classes I am developing, and they flagged this code as
possibly buggy. The findings were triaged/fixed and commit descriptions
were drafted with help of AI, then checked against linux-next (not
runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (3):
  media: amlogic: c3-mipi-csi2: clear src_pad on error in
    enable_streams()
  media: amlogic: c3-mipi-adap: clear src_pad on error in
    enable_streams()
  media: amlogic: c3-isp-core: clear src_pad and disable on error

 drivers/media/platform/amlogic/c3/isp/c3-isp-core.c           | 2 ++
 drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c | 1 +
 drivers/media/platform/amlogic/c3/mipi-csi2/c3-mipi-csi2.c    | 1 +
 3 files changed, 4 insertions(+)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

