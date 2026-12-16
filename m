Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443715;
	b=Ur496hyPH8oD0ZSloPX1XvKf84J2xMxr4mNk51w6TDtXP7B7tJRHLY5FfPwVBM0XyGp6
	 V3KJn/Sfq/aVSBURWQFrkiYcNkCAoG2yx4WRxXcGwmyNo+oR5xLgC+K16A0rOPeP8DgvN
	 8upDb4GLJUuFVOectuwxl583Sp0/MU+zogNIIrw+AziQ9cmIM0s9RJT8SD3cT60ZPI/PK
	 zmDU5pRUlbzA2tp0WyNljKuYu+wc/Xlu6n4NP6rI7bR4FV+JoIoGR3vWROXaxQJDlzqVq
	 DTcCVncq5nAvF+hyJOwuOdF6Y9wHC7guHErNlSMggQ0CwjU3CSsGMsjJWxm0pPAgCOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
	b=AchLzEPDjo6ZFCY7Quvh+eQlXgIg7d7QsaJADVGIrT77X1+izbjJNYtSfVqGhg9C1j2x
	 e+G4RVgqfDNaj1T202cpUTwICGBCCsLIKSsOQPvFD1ze9HghbwLEB3y0Ma9cqmSrqM81E
	 MbNmT984mumQf/waMkNelDuF/d9oIJLFGbdWENEiFMBnUzVMQ1qspFcsRr0jtq5v3kcSM
	 pwz6s2aQmqYG3QDlpdlIiSyT0tz8TD57SpleFXECqRHSI4zLerfvp7vZ6mH5TAwi9NGSw
	 pcp4gQ2OxfidVNqvBe4xhESyoq95TfA0Lji0e8skfMxNk22JA4CuO+rT09PvUuT+f3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBjHodRj;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB91606A326
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB91606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBjHodRj
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1728627b3a.2
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443715; x=1798048515; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=VBjHodRjvhyxl0SyKowj1ZNZWF+m5oILK9R/NXDoWLYi4qZoXa6excVdDOmft5D34A
         Mc+S3KvgYMqWXedUjWOgTZ5roL4dnofbudPWMToB9fi23vtut4z/C6ozt0rIjYGI0OHj
         IwZXo6XuB0WVbFSZFmJNT7D/jBCctcOcdwBouKOSYnqwAUw8O3vdNS4J9/DvxDW5MaOu
         ckEeHzquegjyvKc9oIqHLpdeygPTaAYCGhU251GY6qCDwKQWJdWLBbTr6n/w6DMYfrJm
         u5CSU+o/A/sxOlnY75eq27t/QGyDjNtY3BKqlvszqswjZotKBoC4lU1fNvGzT0h5QZP3
         xxLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443715; x=1798048515;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wH4HxGo4yemG57rqDwEr2R4XkO50+PrKTh6xi0WcW4o=;
        b=LHgGBabCluFJUONJ/vYehNVnHsrMcmSNUin63mX6e9//o2fDHbihZJkjCT6YpH1Zum
         IwP9fBKnC0LABIAubqLlzeCCTHxJbUMkrw8cX4pLwHLPlQRQYOfUSDewkmg0YZTF/ri/
         UABwoRYfYxOtqGqVlFKFYOwRNGBdU4IirQjKpAp+mb2yk/Wijki2aync7qLI8fbn+IRj
         NVpW2plU8ik6UIxBH9P/cf3eSIpUMHiDCCqun7ipvtk7a+loVvCAmY5RWfW/8DJbU6ER
         zRYVSDSSue0u6g+XCwn3ih9Iddy5qOnHTxmVjTJQufRGMukFU0KppAJKSzC8ZRFP3nNu
         T1Gg==
X-Forwarded-Encrypted: i=1; AL+hErHR6nKkcQm/MTxhVH27KyU+OwqD4AVNA9ciR3V3gLI4hx5ZG9E0R9uQwtc0nJe4EudR/LJN@lists.linux.dev
X-Gm-Message-State: AB4q+uGCmJ9YvV8LM8SnIQayc4a/Z+L/T1rIuz5vAT97WGIbNvehDLOz
	XHKJNdDcAzRZqlhE7R43n/fILeJkGKSrPlBKgQ7IpoG7xAmxv3u942YuLT/u4o26/x08OUC0S/g
	XTQ==
X-Received: from pgam10.prod.google.com ([2002:a05:6a02:2b4a:b0:cda:d173:c131])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:a46:b0:41d:a2ac:2773
 with SMTP id adf61e73a8af0-428310d4efdmr3596316637.66.1797443714412; Wed, 16
 Dec 2026 09:55:14 -0800 (PST)
Date: Wed, 16 Dec 2026 17:55:10 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175511.99239-1-elkin@google.com>
Subject: [PATCH v2] can: virtio: clear vqs[] on error and reset device in del_vq()
From: Elkin Cruz <elkin@google.com>
To: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>
Cc: virtualization@lists.linux.dev, linux-can@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, kuba@kernel.org, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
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
virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
`if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
or virtio_can_open(), after virtio_device_restore_priv() sets
VIRTIO_CONFIG_S_FAILED) still resets the device before
virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).

Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
Cc: stable@vger.kernel.org
Suggested-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
  virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
  devm_krealloc, or virtio_can_open) resets the device before
  virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
  per netdev Sashiko+Claude review.
- Rebase onto next-20261215.

v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/net/can/virtio_can.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
index f67d0bf09681..2326b9bf4813 100644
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
@@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
 	struct virtio_can_tx *can_tx_msg;
 	int q;
 
-	if (!vq)
-		return;
-
 	/* Reset the device */
 	virtio_reset_device(vdev);
 
+	if (!vq)
+		return;
+
 	/* From here we have dead silence from the device side so no locks
 	 * are needed to protect against device side events.
 	 */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

