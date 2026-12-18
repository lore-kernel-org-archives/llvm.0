Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618781;
	b=mK7IGti2CoQiwT+6oWD2GTFcdIv74LnvfNHqJw0vEDEDVtuENjGDRPMjmLUHi/jaA6Fw
	 xZYx5CCWmRIUfw9akRo/vT/9+7pXw6TPMUw4rpRTtHNhMhnLKkYdRwpjPe9haLdajG0Hm
	 sHE8Jr/BlhhEylqwP9IACCtCUWpEmugTD1kmx776hJquq1RFhQXgTmWdalrhfQAjZOz15
	 RPW5S4E1ctlvROrjB+as9JNoi8Y1yKJ2EK+hVEz6YT2bn4rR7T2MCzpbsMz/60u2p6Z8K
	 JVNbGDWbApNG+O49JqzD0JZ0TOAMSUrckNAJlbsD15TRhcvPkXT9rmGRrs69tFtAR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618781;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=IjbAjAqRi++N85DHf+4zva3LL1x2fEkc/9DRuotRjvc=;
	b=vULshI+b1psDdulCx4iQmys3mcbHfoTyIxOoSgjKgZpZjUoijIoL6arQJGP8cI1wdlev
	 kha25C+UW4fgAB323D7nfoI/WR9P9jDcmrCslFJoXxg3Y9lZEKmOAvdZkDVxkcgSQNfFt
	 Y55mbaPt5NH3c8VoFa7IXrjoJSQOlcTaAB1UYkE3KMjwRrl5DS1NCkkPblJ4gN3fSM+uF
	 dl+xDg4QP/nojt8sG8H2bdlzr4aMjC/aa8qR75yxVR04pDGoMf9osvwAi58DXkCUpQNjn
	 w5aMOV8awfaXmpB9k3Zs+9QGh4F9yC0or8ksJ4Cvmz+FexwKoWK96lee67itpgR/ZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YEyzc0Pw;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3C6606A32E
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3C6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YEyzc0Pw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 6BFBD1A1B3C;
	Fri, 18 Dec 2026 18:32:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3904A6044E;
	Fri, 18 Dec 2026 18:32:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3EC53103C1AEC;
	Fri, 18 Dec 2026 19:32:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618777; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IjbAjAqRi++N85DHf+4zva3LL1x2fEkc/9DRuotRjvc=;
	b=YEyzc0Pwf9vuFYY/G2YwEYTmFQRw0/hZMsVbO8DpC/zmVmaQkjbFOxZSdmHx5orB9kN4y2
	L/8mjqlnbsu55BzC9ZokJTXqW455NRYt/5Kj2/I+gEhZQHjOH+ZZWLW0RxJaWnxz+1lcmm
	dFjFpIuho/b0cPbkyF7NSirMVBo3dRqPA7WYyz3GuOOYEU5dhNO8+hR39siYSuh0PbQUC/
	1GgoMLtNYblnb0n/J8JXQtQQYUJU7Aeel1zurl4ATz6p9YXj84hzAzLq+5pI8e6P0SY3Zx
	wmW32l267LhpT12Hl/ReMLQdeKGgwWu7Q+TViPjHInGXAsBUsDhrbvq8r3XUkg==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:27 +0100
Subject: [PATCH v8 38/42] drm/connector: Add a way to detach encoders
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3681;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=1V2nntdtxDknXdEiHmgcVf35W0flYRB4QW2p2857XgI=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs6wg6le8YSphWTEV5JRXKkycyu84yWhT0ry
 eGxPHT5gYeJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKoexAAsrzfXFkWAYCTYqargCZY9LNCRFwtCTx
 8m1o43VjNEFVoTyJyMhx/Cpp83YheHjznVIYymsF+VPoltPl6CqnxX0SlONK7DoLxqID1uQewYI
 c9oJ/TX/lAiKf8xAX9jnUVevfbzpQc5Pa5JIPMcyY7D7RYvzRvIvOLs4u/rVMqUt0v1u2fnw51G
 1X1FHYyQYgZAJOnC7XjNw6gKjzc1/kaHCd7QsfNd2rFijppXCHlLrQ1TbDV+2WqkmZxuXnD6pGx
 9zN2u9JsfcdQJ+KH1Hhikclh/upLQwK+rNaZSqGtGZ/nZE5i+uD8v0PvFJl/H5d3JUGytEiH6r/
 M1y99jIIXDVlsBXv0SxvTU5M5vo245fcUcjgS+wMgp3utq3KG7x/3GiBG+88ovoqnlf6WdKBngF
 2ditU9Z3R2qYoF+uhHVtk2wX3UPPg7/qcnKvhwViDLhalRPZNYz58FPMkOrHbumLecvx0O4RLy/
 0eCGO8aUhJ6/eFMHFPqWJjwaRsqcbN+9Rws1X365dKU/jdKWV3gX9KRbkMDS6TYP0PTPt+k2a5A
 AVaOYcm9aSFr3Dn2Th1ax/96pq8m1v4A0Afn4aDVa28gGLxfGI2YIxFVwDmBjBirVVTGsnGEDWc
 M56lJ5odjSUTNJyCfST9UfgNTxH1jw54gpAm1ghSWF3iYil8cD1g=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

As vkms can fully configure dynamic connectors at runtime, add a clean way
to detach encoder from a connector.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_connector.c | 45 +++++++++++++++++++++++++++++++++++++++++
 include/drm/drm_connector.h     |  2 ++
 2 files changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 8a0967f3daf6..e6598c8b9e1d 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -811,6 +811,13 @@ EXPORT_SYMBOL(drm_connector_attach_edid_property);
  * restrictions between encoders and crtcs are exposed to userspace through the
  * possible_clones and possible_crtcs bitmasks.
  *
+ * When called at runtime, i.e. after the device has been registered and can
+ * race with a modeset, the caller must hold dev->mode_config.mutex: the
+ * WARN_ON below reads connector->encoder, which the atomic commit path writes
+ * under that lock (drm_atomic_helper_update_legacy_modeset_state()). Calls
+ * made during device initialization, before the device is registered, need no
+ * lock as no modeset can be in flight.
+ *
  * Returns:
  * Zero on success, negative errno on failure.
  */
@@ -837,6 +844,44 @@ int drm_connector_attach_encoder(struct drm_connector *connector,
 }
 EXPORT_SYMBOL(drm_connector_attach_encoder);
 
+/**
+ * drm_connector_detach_encoder - detach an encoder from a connector
+ * @connector: connector to detach
+ * @encoder: encoder to detach @connector from
+ *
+ * If @encoder is the encoder currently bound to @connector (connector->encoder,
+ * set by the atomic commit path), the binding is cleared as well, so that a
+ * later drm_connector_attach_encoder() does not hit the WARN_ON there.
+ *
+ * The caller must hold dev->mode_config.mutex when calling this at runtime:
+ * connector->encoder and connector->possible_encoders are also accessed by the
+ * atomic commit path under that lock
+ * (drm_atomic_helper_update_legacy_modeset_state()). Calling this during
+ * device initialization, before the device is registered, requires no lock as
+ * no modeset can be in flight.
+ *
+ * Returns:
+ * Zero on success, negative errno on failure.
+ */
+int drm_connector_detach_encoder(struct drm_connector *connector,
+				 struct drm_encoder *encoder)
+{
+	connector->possible_encoders &= ~drm_encoder_mask(encoder);
+
+	/*
+	 * The caller must hold dev->mode_config.mutex (or run before the
+	 * device is registered, when no modeset can be in flight):
+	 * connector->encoder is written by the atomic path under the same
+	 * lock (drm_atomic_helper_update_legacy_modeset_state()), so these
+	 * plain accesses are serialized against it.
+	 */
+	if (connector->encoder == encoder)
+		connector->encoder = NULL;
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_connector_detach_encoder);
+
 /**
  * drm_connector_has_possible_encoder - check if the connector and encoder are
  * associated with each other
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 753e082ce6a5..fdc5da33cc28 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -2856,6 +2856,8 @@ int drm_connector_dynamic_register(struct drm_connector *connector);
 void drm_connector_unregister(struct drm_connector *connector);
 int drm_connector_attach_encoder(struct drm_connector *connector,
 				      struct drm_encoder *encoder);
+int drm_connector_detach_encoder(struct drm_connector *connector,
+				 struct drm_encoder *encoder);
 
 void drm_connector_cleanup(struct drm_connector *connector);
 

-- 
2.56.0

