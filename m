Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618541;
	b=V/ojrmURx7i/einmYmdb/DrMmYmEFxFCIQZasF5LgghZ/02qMG2y2MUKc5OXstoAAAMN
	 lWKwX1dChbyJCHTgX5XN8mZub3wBdUR5Kq+Ji8McWSDZOBz28hPLFYhWGZbaV0M0CiOfd
	 GmEtQQtVtSlg8jfN9wfkt9bxwEtiBUQBVpm9UZTvwkw1E+vNyrhkPh55iEE3UtvB+NvT2
	 UY9ZVUVURtqoWcS4eThQe9iWbOTReZs/TbV/4HDsoB37L3WO/NZ2Ej9VeXgub1ypaRqSh
	 lC+sC/QpddTzt5cd6CbVeY4pHxciXv8Zwk3vXXB0yvvp2miMf1Xm67L4+lZBeqJHOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618541;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=P6rNn4aFEjEcZ1z3GBKAStHU3x0wgmSWhq3PX6FCzYU=;
	b=5GWAkhfsgPk6pjq4195QKF+szeMq9LOptX0zatIGpCfcHGsLkUzCUYa9LqPRJtOBTO46
	 eXtG2qebt8YJk/VWHMEN/ZxKz72udsIvheHDnZQSzjJfhQ9WB7P7ozYH+YkgLd/lsf0fq
	 lZX50UQ18SbPGyN468BfSvxwmvxDW1i+1tyrG+hQOLHMc8ZAMQILOuElTxCTLAF0ab15Y
	 w7XQEtITwG7oOY1EctLjMcdj7JG0w78l9xFPxjVNqdCSwj6ZR+pYL3d32TmGLgoIPFTpr
	 YTFktIMEZBeMdctNoY9EnhGinnbqU4O/QmmA9igHcR4hf2RHoluOPpLH3UNbgEhKqBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ifnsimHb;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1BD606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ifnsimHb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B05164E41A26;
	Fri, 18 Dec 2026 18:28:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7CA3E6044E;
	Fri, 18 Dec 2026 18:28:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0E406103C1ACF;
	Fri, 18 Dec 2026 19:28:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618537; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=P6rNn4aFEjEcZ1z3GBKAStHU3x0wgmSWhq3PX6FCzYU=;
	b=ifnsimHbzsN1d3xeVl+KGxiytGCzauu1EdHB1bgHG8bx6QGCoMJZecvGpsfZB/QOs8KDmi
	hMvgZ39YMN9kFcyNde0G8SdQLrZeIyASq7F1zb3B34Q2Nx5rRx1Pa9AIVzwWlKPlB9ja0Z
	PwejM6P0PaaZtjIt71TapSJHbZhZq0T8Yhb30lzpwDcgmFsfN8gX5IqP28GNk6JfsC1laV
	aJ4TqSGOkqckLKhFpB4ZuDAV+XaSm996PUdbnGid3Rm3JXerI4ffB3ylgXGg5ykhTDyqtG
	dzekczymPGhuv8AcjS2SvFYHcF/neIgRLK0rjf3Xdw1wZrLpKhMPsjN38myI7Q==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:54 +0100
Subject: [PATCH v8 05/42] drm/tests: Add test cases for DRM rotation name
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
Message-Id: <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3919;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=BXqQFMg6+f/20tauUnvzrXYa5FovSyynRdAwZ/ar0l0=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2NHXgtmq8pynZ/DP2wG8KdKKks+qsSX1Iz
 G4SHXgPn1OJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOIt5A//W1z1AqUEBYuz9z5/Db4qLrwzj4TDDiR
 nD1dMpbx0v45C5jMSbCRnfAuxkIfWRZsQwMaf6Baq5oa33G30lMRdZk+cMhi23wjoZIkGXaxon2
 UEqai+3gqmGiHgoHXIf5CXcKh4fHXieLwIRfPmgDVSe+wFjeknzEEaTwwp++lqjRAEKM8sN9KJX
 w3MYIxQ2J1U0IsAAvIcS9SYHjyP+GLiii4PrHZOu+d/dtDFkUNlNjw9iBEOru/JC840RxhR4/Dw
 LTJohxqMnoapfQoW2R9wThCEoYt71hvbSJmYDPe8cBykUjApEBo5A8OPHgArYzn2RKHaTVF6reW
 ZISV7KasAWwcbeQzVS/NaqlmhndUc1D1Wu279nf19vDK8iZ6inViVN9LGatS+Oi4Ydvp6aK0Q1p
 pFoZvwfPVBkPDQMz8g9rflxWd3oKreG3Qv/LgwhimQ+5K7VoFhwwAOovSD1Pkp+94wpFuxZ4o3G
 VKSs6R9O7bhfFfWZ4FgcXHbzgVuzrb4Cl9d8K41w3hA2RL7KwhBA6ZjmfuwTHRpkmVhFbFbfAzk
 A/RXSNaf7JEV/FHMFcHdXCq1gPdi9EAdZQhFqwYzEKuPxQ2GZ1k/xlhmqp/Sk+PRcxaNIMyWeSC
 3ZJR1so/GYvNEsmf08JhxBpI7Oc/e+Quen5y2Ajjgl7gulTuDM7s=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

Verify the DRM_ROTATION_FMT()/DRM_ROTATION_FMT_ARGS() helpers.

Tested-by: Oarora Etimis <oaroraetimis@gmail.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/tests/Makefile            |  1 +
 drivers/gpu/drm/tests/drm_rotation_test.c | 76 +++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/drivers/gpu/drm/tests/Makefile b/drivers/gpu/drm/tests/Makefile
index 42207df1d1c8..c10bd6a97f5b 100644
--- a/drivers/gpu/drm/tests/Makefile
+++ b/drivers/gpu/drm/tests/Makefile
@@ -24,6 +24,7 @@ obj-$(CONFIG_DRM_KUNIT_TEST) += \
 	drm_plane_helper_test.o \
 	drm_probe_helper_test.o \
 	drm_rect_test.o \
+	drm_rotation_test.o \
 	drm_sysfb_modeset_test.o \
 	drm_fixp_test.o \
 	drm_kunit_edid.o
diff --git a/drivers/gpu/drm/tests/drm_rotation_test.c b/drivers/gpu/drm/tests/drm_rotation_test.c
new file mode 100644
index 000000000000..c537e7ca35b9
--- /dev/null
+++ b/drivers/gpu/drm/tests/drm_rotation_test.c
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test cases for DRM rotation functions and macros
+ *
+ * Tests DRM_ROTATION_FMT_ARGS()
+ */
+
+#include <kunit/test.h>
+#include <drm/drm_blend.h>
+
+static void drm_test_rotation_fmt_args(struct kunit *test)
+{
+	char buf[128];
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(0));
+	KUNIT_EXPECT_STREQ(test, buf, "(0x00000000)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(DRM_MODE_ROTATE_0));
+	KUNIT_EXPECT_STREQ(test, buf, "rotate-0 (0x00000001)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(DRM_MODE_ROTATE_90));
+	KUNIT_EXPECT_STREQ(test, buf, "rotate-90 (0x00000002)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(DRM_MODE_ROTATE_180));
+	KUNIT_EXPECT_STREQ(test, buf, "rotate-180 (0x00000004)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(DRM_MODE_ROTATE_270));
+	KUNIT_EXPECT_STREQ(test, buf, "rotate-270 (0x00000008)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(DRM_MODE_REFLECT_X));
+	KUNIT_EXPECT_STREQ(test, buf, "reflect-x (0x00000010)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(DRM_MODE_REFLECT_Y));
+	KUNIT_EXPECT_STREQ(test, buf, "reflect-y (0x00000020)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT,
+		 DRM_ROTATION_FMT_ARGS(DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90 |
+				       DRM_MODE_REFLECT_X));
+	KUNIT_EXPECT_STREQ(test, buf, "rotate-0 rotate-90 reflect-x (0x00000013)");
+
+	unsigned int all = DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90 | DRM_MODE_ROTATE_180 |
+			   DRM_MODE_ROTATE_270 | DRM_MODE_REFLECT_X | DRM_MODE_REFLECT_Y;
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT, DRM_ROTATION_FMT_ARGS(all));
+	KUNIT_EXPECT_STREQ(test, buf,
+			   "rotate-0 rotate-90 rotate-180 rotate-270 reflect-x reflect-y (0x0000003f)");
+
+	memset(buf, 0, sizeof(buf));
+	snprintf(buf, sizeof(buf), DRM_ROTATION_FMT,
+		 DRM_ROTATION_FMT_ARGS(DRM_MODE_REFLECT_X | DRM_MODE_REFLECT_Y));
+	KUNIT_EXPECT_STREQ(test, buf, "reflect-x reflect-y (0x00000030)");
+}
+
+static struct kunit_case drm_rotation_tests[] = {
+	KUNIT_CASE(drm_test_rotation_fmt_args),
+	{}
+};
+
+static struct kunit_suite drm_rotation_test_suite = {
+	.name = "drm_rotation",
+	.test_cases = drm_rotation_tests,
+};
+
+kunit_test_suite(drm_rotation_test_suite);
+
+MODULE_DESCRIPTION("Test cases for DRM rotation functions and macros");
+MODULE_LICENSE("GPL");

-- 
2.56.0

