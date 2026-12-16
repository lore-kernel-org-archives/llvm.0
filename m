Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442708;
	b=LDJ+JZ+VZOVaqDFrZum4qb7UT1I/7SYrjpW6szHEU59NZQuMzSOsfR8oA+QlgB1fheXW
	 x0iKxDdl/aRn1enfrpx0Oaho164B7It0AOHxrf8pq7POC5a/80J2A/LtP7p+GrM28vA4h
	 RC5shYyrhitBG9R6on3l2xqaj2LsvvlkH3/Hw2Ip28COR55JsTGypRoY45wc+Ycqq+Gag
	 TVEBcmJ+XUbOO92oJqkRIP4AmYNWHOJtldYZxcOXoLl8s+F78+DjAngdmkI063H6Y/Rmv
	 Wg3EZjifEecW2pfqY/P8QV+ga5/bFtUgY5DvnFOsjlGlsSVbYvoQmvtG/1X4+wZdqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
	b=h34Es9xYzfQM1Y6HBrM+Mp7D54nQGjGD3GG2uX8BPLAFZdWpcTZ9UvSLNCtirhMFwojN
	 zitCbeFLwackZX59O2NUdgguOkMDysU/EpDJR6C8yASpPuH5gYPqVwJTuSXJBZdGpdY7u
	 ZyJPtv6qf/WjlG5sf6xpVg/1HwcEsodqb1i1eaZpxa6bmoJm9WSQFpMfz8G3LwR4dUbX6
	 yhXDm6YoZcs0ssavkexlBkqgjt80e4Zi11YM2ZptgF61e1fWa1hQfOVzSFcgG5ceiwpqw
	 RiWrcw4QLWnZfSiHWiejW2Q6q8Sz+GnrV0+lO9V/3xqqdHB5HAdCyIouUjsBfO4DyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DFUQX9JM;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC49B606A32F
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC49B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DFUQX9JM
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2825142eec.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442707; x=1798047507; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
        b=DFUQX9JMkCC0L0wRP2yL2jjknHnpMJxs0IaZhl+d+d2/nO+3pr0HUYouIprOn680em
         aVbL3aHSOjGluOYwoZ6gQRZMC3yMAdK2LhJOUvyfqbtY6UVLK475EPi4ciyO5tnlc2bl
         7RkrrsWteaQ7YxC+jiD5Vf/NvXs5es2r0hIEDjIOK9pSNvOigj/nz3fr0pV6I1aQsd/u
         CZWqQ+eubs9k3JQ24HdVbq6M0CBYbqd/U2oXYtMUgHxfthIzI/cgPYuCrKpOkYYljolo
         8gtbl1E6ZOTkHwI72b43WJTVnVOYHTfYgtDLB22l5g7Vpq+HrUjWxYImcdkRXcVmXpHM
         ut4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442707; x=1798047507;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lNfUIhJQMtzW70Z3Daf95ESTmLEu6oVzGEUqF0y80cI=;
        b=edSzKaHVR7gxcY3W4ipkVS2yLe/vTY3YBZuUeeISrbXFl4i0N9SaNy5CN13hFSUzLR
         BAG+zi9SBmFBG3Ykc57LHnKFFrW58GRs5cxejUHPF2+7dIzbsnTrfKx6w2d6TyOFg7Ra
         8+nHL4ZEc3sHazoimnySG/Vw3+MiVl3ABhIGWWzjWUl/kMrzL9KCQ0mA90WG9TXvjg2a
         1SXfKWhXcBHXWc0M/4gP+ldakVWtIvnvqxZTn0LYCup2a/OYDJpI5HRdZGHJKe7fG/9L
         4JIvUxrOUH3szQGGMvRhf+m8PKzN/5JdEA8Orh3GFQZ59cyGNNCR4q2iN8InDOGgqN/H
         aRKQ==
X-Forwarded-Encrypted: i=1; AL+hErF0eAxxjoT7XDAA9Pyo/fK9Fioex6sErt/VLYg+9yxhyjhXj1AsTcy4PKisjntRvcazMceA@lists.linux.dev
X-Gm-Message-State: AB4q+uHpuYeC7ZgD8cxtI1uTMT+mXGNKtqwrr1hDeA8klXJJ8QlT9Fum
	W5TEANFQ6uGXsSSN4slDZvyydMXDmbnb9PPC6oOPj869TgLqrZ8ieFuUlnVkvKQasXmjT5OwcSG
	WVg==
X-Received: from dycpz3.prod.google.com ([2002:a05:7300:fe03:b0:387:4a1a:cd69])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1913:b0:386:9ba8:2864
 with SMTP id 5a478bee46e88-38a53bcb67cmr4796591eec.0.1797442706613; Wed, 16
 Dec 2026 09:38:26 -0800 (PST)
Date: Wed, 16 Dec 2026 17:38:19 +0000
In-Reply-To: <20261216173820.59433-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261216173820.59433-1-elkin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173820.59433-3-elkin@google.com>
Subject: [PATCH v2 2/3] media: amlogic: c3-mipi-adap: clear src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

When media_pad_remote_pad_unique() fails in
c3_mipi_adap_enable_streams(), adap->src_pad is left holding an
ERR_PTR() value. Although the V4L2 subdev core currently prevents
c3_mipi_adap_disable_streams() from running when enable_streams() fails
on a single-pad subdev, storing an ERR_PTR() in adap->src_pad leaves a
poisoned pointer in device state where disable_streams() checks
`if (adap->src_pad)`.

Reset adap->src_pad to NULL before returning -EPIPE as defensive cleanup.

Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
index 1ffb54221b5a..ec8d3e7ef967 100644
--- a/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
+++ b/drivers/media/platform/amlogic/c3/mipi-adapter/c3-mipi-adap.c
@@ -450,6 +450,7 @@ static int c3_mipi_adap_enable_streams(struct v4l2_subdev *sd,
 	adap->src_pad = media_pad_remote_pad_unique(sink_pad);
 	if (IS_ERR(adap->src_pad)) {
 		dev_dbg(adap->dev, "Failed to get source pad for MIPI adap\n");
+		adap->src_pad = NULL;
 		return -EPIPE;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

