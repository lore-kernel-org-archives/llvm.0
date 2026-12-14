Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288534;
	b=UGYr5CwhVEAb014p3onv/zmM2XpXqW9r03t7twMF21c7IvPXY4K58usPdfHaGKANl5Gt
	 XlG1L/PbxhfNgCaTEvQOih/+bivEPbmocbNx3uKSWKaDswpbot8hBrPFAfFhKKZaSoNat
	 RukLfua7Z4IFxz6+ufyGLEhT0gq+4mPk8PvdKzNAu/ffEPddCJY6tpoqlLOmf/CySFopT
	 PHJNS0WQDmuNfgboNgIfq3SihAzI3g6tYNYGgHYB+YOQddWXUqATQsotMWPIXmq+eHOOs
	 7tqLoNMkFi/ViL27jY+uQXEENhK8xWMl2beVgbVoDABseivyQ7b1U/hEY37B20FOEYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
	b=nVjKzHJ7uH1oHxyPGJlp7drUplTBIMqE/ynxJdb4CPjKvSXSy+UUuNXBrkalTKhs5dIm
	 /pvDNJgO6Ce5xTO0LJxZG4hqE1QLLPH7+1IHi9z45pYQvWRWrfIFgu5W88Jy2Z8tNV/6U
	 8U9HQDPqMpREsz+scUSsIGj8xLvs0G3QfeORXno5RK4BEeSNJ+L8SHOHJk1zySKiXpl9+
	 rgj3QCWZTbydqHwHHENBOkEpc+bE07bRa8rVHz9B54hugSNG9RnyCsAYYql+kr4ElniO+
	 1ZFPtNlAF6Az8AH4NDy8wQZb1iqynNYIpYguuhCTzTKgiTn5vsTOuIM/+WS9BhrzTsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Igmn/VJO";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83282606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83282606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Igmn/VJO
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-574f8578e48so119126b6e.2
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288532; x=1797893332; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
        b=Igmn/VJObmZcqHQ/vZe0ONnEG3EU24LHR/7FYfx7s3CEuWrTabu0+wQ8iTWxg01f3n
         hW3OSygEJO5Ri/CfKpbowek/NURm2ljO0OILJ+OyXAsaClfdODRZRryg3noJNsIcf5T/
         U8GJnk3TU79iqzCZpp7FlRGCOmcbT5/tp78SbXkSTtlo6k+ZVB3yIhPf1pBDpb/lJj89
         u4LdZWqsR+x7GAnAF+A5GSUS3/zYK8WBpxMk5FT74avbUnWbOGzDEiOItdzvmKRnXZK/
         /3/0ipDKWQoiPLREIGCuXIOShfJjzHkIwMxFxkjTSwZ0E5Izk+ynbc5GdmguZM6B2RXA
         TCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288532; x=1797893332;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twp+AGFOb6zCCDqcHj2xT4IbV28GBNc33PQlRo2JS3Q=;
        b=sUbG6RGENQnUm1hysEhT2PP7Yh0ieHOX3RRUnzedpa/s3x9swtgsqfjkEtImstnMx2
         2z8GDW8DV+sj+1MdP3oZISXnUehGbJRFd8kfy0NWub7VU7jeK+IwyMz8Aq1W2XXU3xwB
         j88IuXKNm+dPCzgjOfib5gVuOA/PczaxoMQgsctFb5IwY2bEcNx0bL0Cl25UoSIKysaL
         6FLZEPpfLNCwXvqnkbBAXY5bYVITz8D9bGwlxyAw+jdPE4tSFHWB3Gdz6GKzTKM6+snl
         /KnLlHsKnKFWtOJMhbAhYriY+/qVMKdllseb2j+xq/UboXtnZ6g/Xbfd6ChdnNUeaekJ
         ssfQ==
X-Forwarded-Encrypted: i=1; AL+hErH5VNzaD3pT1aRj+mCTc0bxqKc0dgMV6WneRrkTs6h+1M6774rG94Dh7IkDikbrn1u6x8qw@lists.linux.dev
X-Gm-Message-State: APuU4Z9y56cwqXPA6heCUgfbbrQyV8BxQfYbQmZvMbP8OKYvwd3oD3oS
	PLUii8o7UD57JbSviYgc3L1yt2U3kucItHHhVxJbSXLVZlaxxzULZOj+dzmDfMOkeW5bttmX44v
	6Kw==
X-Received: from oihw11.prod.google.com ([2002:a05:6808:90b:b0:534:8e05:a76e])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:2227:b0:4e9:7d56:846f
 with SMTP id 5614622812f47-57fedd406f8mr9238584b6e.41.1797288532246; Mon, 14
 Dec 2026 14:48:52 -0800 (PST)
Date: Mon, 14 Dec 2026 22:48:01 +0000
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
Message-ID: <20261214224801.2508494-1-elkin@google.com>
Subject: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: Elkin Cruz <elkin@google.com>
To: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>
Cc: virtualization@lists.linux.dev, linux-can@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

virtio_find_vqs() makes no guarantees about the contents of the vqs[]
array when it fails: transports such as virtio_pci can leave an
ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
failure.

If virtio_can_find_vqs() fails during virtio_can_restore(), the device
remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
subsequent virtio_can_remove() or virtio_can_freeze() calls
virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().

Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
virtio_can_del_vq().

Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
Cc: stable@vger.kernel.org
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/net/can/virtio_can.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
index f67d0bf09681..bcfa53ef0c02 100644
--- a/drivers/net/can/virtio_can.c
+++ b/drivers/net/can/virtio_can.c
@@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
 		{ "can-rx", virtio_can_rx_intr },
 		{ "can-state-ctrl", virtio_can_control_intr },
 	};
+	int err;
 
 	/* Find the queues. */
-	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
-			       vqs_info, NULL);
+	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
+			      vqs_info, NULL);
+	if (err)
+		memset(priv->vqs, 0, sizeof(priv->vqs));
+
+	return err;
 }
 
 /* Function must not be called before virtio_can_find_vqs() has been run */
-- 
2.56.1.987.g2ec0ab4260-goog

