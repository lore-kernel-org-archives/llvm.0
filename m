Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618715;
	b=tr+TJhX4VfNuRVEKaJAzZemduNzykuAm1RjLBuPK6Y8tYnEqMnKb1W+4erLqAWx+JynP
	 545ietdC+5WgGG5HZCJdrq2KHno559fXU7rFFbfq33xDSWimPwbzdbkETYRyvzmINpjJn
	 8QNDQy4n/Ril6+Ojm9jpgHLgaNZLkcp6pTcU9SJpmsyHKoIEWADzfaa+04+3H9T9ZLhiD
	 79MH2qVrCHq6kHVEXHuaCJEF57uW+hfadRCYIYjFQFB/Ix8LWYBSCXj4p16/DQUWE9vv1
	 vPzM/1pWCC6Bve99hlU5Cc+T3xFSRPBaEcRcq75U7emXZVSX9M596Xom6cBBZQUdTaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618715;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=0cY7v4KYJFpJ0GuGklrHJHYfRwro4+/reu4jGXMpI+Q=;
	b=Oe8sKxThu8CV5TGR14384PGVFNOmR3AgfdUi1HMyxcdr0pd7v+ED7cLH4sMo3Fu0wZDO
	 KiNA5ONEnGVPD6lSqffJV9aF0OwOP7Mim+IAM7B6UVd5Fi1XEVe6qilCrDeidasbjkoVu
	 EuMiJRMNJx5DKugJyHhVaYK9z55pE5eYL+HB3iT+H+TBTXaL9dbeEytUVbhrz7Ej3fzLG
	 sLQdgc5AmyQSCBnHtkXhei0IvYmlGj7hbyUjEj2qHo7GnuqmSWru2ki5rg322pUIzcj0k
	 A6Gzy+7qDomhIScwyswCSW6kVh5iuhHdGQUe3U6o2HKkxtGRjUgVvwARLboCbclrTmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=l+KFv1jg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA11606A693
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA11606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=l+KFv1jg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4FA2E1A1B3C;
	Fri, 18 Dec 2026 18:31:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1BD9E6044E;
	Fri, 18 Dec 2026 18:31:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8103C103C1ACF;
	Fri, 18 Dec 2026 19:31:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618711; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0cY7v4KYJFpJ0GuGklrHJHYfRwro4+/reu4jGXMpI+Q=;
	b=l+KFv1jgQLbIHzO/ZvxA07jBnpcs/rEBHWHnIAbJ1gqsxGW6R77+0mqyS2iomCOh7xNDaJ
	daHEjZZZ1ISgLFZ6CaAOgK7EdCjHScJey1fqYO+ZFOHs8i3gxwQHKuMpXm35eujCUBqJ54
	EwBwjSogfBL2mKeENZ+xasT0TWeQlZviJHa2GXsYI8SvZSJu3VKy8voHP7Au9fhae3uSzb
	D7qiDJMwJZM5eVa25nEzP4EJxXaQbPZGXfuUJRV9KB3kymNuNkVpCM5U0msL01gNVk1gxx
	oYMD2oUO8QFKwX1rLxC4QgYPwhxintkWoVc4h/Wnfw/6928/sTn+wMphi7dh4A==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:18 +0100
Subject: [PATCH v8 29/42] drm/vkms: Introduce connector type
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
Message-Id: <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4906;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=61srsubCFEzMAcFqpHPc5eG9dmBPiUwL0VCNEi32f4Y=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs5VIRbRyQF9P7i6JdwPkYy1p4+I8vV3ZrzC
 slrJ3vG6nOJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7ORsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKC6RAAqVWjCz8+MjYBMm/4CxQKVhGh/BM0ZSm
 Ox+5014lJ0qrzIAoD3N24eXYokiBdnONjxxlFqtSVolj49hBy31fxjpgknaOn2Y4fUcSyU2Y3nW
 nIcFwMxuYpU42sSJyO4skeraZVMXnceg6V5R9MuI0g/5vX6cD1XZY7xJrej+SOO2oMGykJdTkWK
 Y2xY1byk5h/JRckuQ7IvIM7NWyNbm+hauXgpvvvHd8I7blkhUxyJ9j2HMqdreNvSKTyoODBiLS6
 4Y62MzPPQgwN+OBM9XPf9cI9TN6B8V77uYxmLRh8QFkDbqWRBNLOdX4nMph5OLNeOnQyfdpCJ2o
 QzTd30/7++SvGe/BNJR9cJnJYS2cQgyZ8kFUX0lDYtecrz21UBx8b9F2WAnnEd/WO3fXKJ+QMho
 pQiBuWiN0OteBk5VEnEzFzVhV8IQmdbfLZee9m6jdX0EGOPqKTSkpEvM7OIW2EifCfWPjDQjk+7
 QDduL12u71eY39XGzGXYb04xdaWtZj1SQrein6EU8OolBuE00yEokCDt0+FXaBWYVmthXaOEhY0
 ZmN2s5yKWSvIapZrlvBftEyD0IsA0Agh+ItSuLu3IBUUTP1ZCwkSMD8ReYXE52Owk2XG2Kz39Xi
 zO/V6tQOIAuelksMe+hLioYWjXGO9Zd1RWvFNxLFTw2TRGGpVgnM=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

In order to emulate connector-specific behavior, add the connector type
to the connector configuration.

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/tests/vkms_config_test.c |  7 +++++++
 drivers/gpu/drm/vkms/vkms_config.c            |  3 +++
 drivers/gpu/drm/vkms/vkms_config.h            | 24 ++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_connector.c         |  2 +-
 4 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
index 837a6dc266ff..656135973fac 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
@@ -155,6 +155,7 @@ static void vkms_config_test_default_config(struct kunit *test)
 	struct vkms_config *config;
 	struct vkms_config_plane *plane_cfg;
 	struct vkms_config_crtc *crtc_cfg;
+	struct vkms_config_connector *connector_cfg;
 	int n_primaries = 0;
 	int n_cursors = 0;
 	int n_overlays = 0;
@@ -233,6 +234,12 @@ static void vkms_config_test_default_config(struct kunit *test)
 
 	/* Connectors */
 	KUNIT_EXPECT_EQ(test, vkms_config_get_num_connectors(config), 1);
+	scoped_guard(rcu) {
+		vkms_config_for_each_connector(config, connector_cfg) {
+			KUNIT_EXPECT_EQ(test, vkms_config_connector_get_type(connector_cfg),
+					DRM_MODE_CONNECTOR_VIRTUAL);
+		}
+	}
 
 	scoped_guard(rcu) {
 		KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index 6f32fab309da..41e69d6502b1 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -645,6 +645,8 @@ static int vkms_config_show(struct seq_file *m, void *data)
 			seq_puts(m, "connector:\n");
 			seq_printf(m, "\tstatus=%s\n",
 				   drm_get_connector_status_name(vkms_config_connector_get_status(connector_cfg)));
+			seq_printf(m, "\ttype=%s\n",
+				   drm_get_connector_type_name(vkms_config_connector_get_type(connector_cfg)));
 		}
 	}
 
@@ -1003,6 +1005,7 @@ struct vkms_config_connector *vkms_config_create_connector(struct vkms_config *c
 
 	connector_cfg->config = config;
 	connector_cfg->status = connector_status_connected;
+	vkms_config_connector_set_type(connector_cfg, DRM_MODE_CONNECTOR_VIRTUAL);
 	xa_init_flags(&connector_cfg->possible_encoders, XA_FLAGS_ALLOC);
 	/* refcnt starts at 1: this reference is owned by config->connectors */
 	kref_init(&connector_cfg->refcnt);
diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index 8231d61c3574..9cf643875820 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -152,6 +152,7 @@ struct vkms_config_encoder {
  *
  * @link: Link to the others connector in vkms_config
  * @rcu: RCU head for deferred freeing of this object
+ * @type: Store the type of connector using DRM_MODE_CONNECTOR_* values
  * @config: The vkms_config this connector belongs to
  * @status: Status (connected, disconnected...) of the connector
  * @possible_encoders: Array of encoders that can be used with this connector
@@ -169,6 +170,7 @@ struct vkms_config_connector {
 	struct rcu_head rcu;
 	struct vkms_config *config;
 
+	int type;
 	enum drm_connector_status status;
 	struct xarray possible_encoders;
 	bool unlinked;
@@ -395,6 +397,28 @@ vkms_config_plane_set_default_pipeline(struct vkms_config_plane *plane_cfg,
 }
 
 /**
+ * vkms_config_connector_get_type() - Return the connector type
+ * @connector_cfg: Connector to get the type from
+ */
+static inline int
+vkms_config_connector_get_type(const struct vkms_config_connector *connector_cfg)
+{
+	return connector_cfg->type;
+}
+
+/**
+ * vkms_config_connector_set_type() - Set the connector type
+ * @connector_cfg: Connector to set the type to
+ * @type: New connector type
+ */
+static inline void
+vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
+			       int type)
+{
+	connector_cfg->type = type;
+}
+
+/*
  * vkms_config_plane_get_default_rotation() - Get the default rotation for a plane
  * @plane_cfg: Plane to get the default rotation from
  *
diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index bb023b5af4e4..84c49915ed44 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -89,7 +89,7 @@ struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
 		return ERR_PTR(-ENOMEM);
 
 	ret = drmm_connector_init(dev, &connector->base, &vkms_connector_funcs,
-				  DRM_MODE_CONNECTOR_VIRTUAL, NULL);
+				  vkms_config_connector_get_type(connector_cfg), NULL);
 	if (ret)
 		return ERR_PTR(ret);
 

-- 
2.56.0

