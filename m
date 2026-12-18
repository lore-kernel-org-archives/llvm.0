Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618626;
	b=wxrukxkMU6FzCK4BXr8NdZtwF3wJiq09OgHKBH0sQs13Vit0Ss40OWSnUH02d4LjYzry
	 Q5IGZ6XLFKmk0/sHQHMitanGew2lz31braSd7MmJcn2vrMPPOJF+YvTUzY+r212KSFd5X
	 LMqQoP8rhUwm4b/DkNNrHZH4a8iVsLppuQPyhFfkRAT40G0FnikGZ0sgehAXHVzCfrTzr
	 +a2zXc33AfKIiDciqe8PmZLkrgq/pJMzQIoh/aGxID5PYwZxY4RYPiRUpUO3YKhAPq4jq
	 10TaupZ816Qes7HpEt9h31b8Hv1OK8TEbbt5MLXo//ia0YL+WMIg0Xx7CAsgAmi8Z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618626;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=Woo0lkhQKtFdIKmt5Js+eEUIgEEDcMmk6vhD+OcIqxM=;
	b=rKPaXpO1n5J+sjnwIJDXLN3CK4gmDnX7GCCaSEbfLShEvqOU/ngPFvfIKwwu+FtQ9mEr
	 BTqMs97iin2BW4s85gmfP4DaEGTDr7DqMntKsR8BQnVqgPlhxPc/+TtDoVJUzVTzXHuoa
	 DYOwoCu93gMR8i63G5z09S2YeIsdIIAmySKQdYA8KIzOJEUfWwvXp0zjFspelFn6+A/MZ
	 eP4hBgSNG+y76QVqTQadb3Nvhu2zKcAqGp6hp1wUZ/NKTlSR58BuDElqPbdz4G1IJ2qz0
	 9OQvLVE88vPtJOj6KgEAmtg10Cg8SZn32d2EGktTYbz/XW9gmfwJIAjZwUI8w5TyFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="X/WXg+v3";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1055A606A331
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1055A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X/WXg+v3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E63BE1A1B3D;
	Fri, 18 Dec 2026 18:30:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BA03F6044E;
	Fri, 18 Dec 2026 18:30:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C61CF103C1945;
	Fri, 18 Dec 2026 19:30:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618622; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Woo0lkhQKtFdIKmt5Js+eEUIgEEDcMmk6vhD+OcIqxM=;
	b=X/WXg+v3Zp5gB2uaRrIt6UX2ktOAh4qEChq9CDL4NYEd5jIra00ua151CcNSFpQa63EqCP
	p6+xzz6ebFZ8n62E0v6kCuZMQnQ7gVUV0wxgAqurCQpH4rrD09MbCrWOPIqEKoJgT4ILOH
	u3Eqz6ESo3xpVb8Ul4XRnUVS/Iqdsgo2+RaHKolZ09LMFYUyYrK+AuOXE6hL6xDr06NjGn
	CiqeMbaLK7QcE2/8cCi7LA5yr2vdzn5KzVGhYD88Aa4jrVqacfhgPBlUB8PU8i0P5DAueW
	rShyiDBapNdkmF0tWRQjKiqw5Bt8/TUFtirFSCCD6H33lv2A8oZyYw52rEMjBA==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:05 +0100
Subject: [PATCH v8 16/42] drm/vkms: Use plane folder name as plane name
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
Message-Id: <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1801;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=FgorVVstLjeAytOwygIw+/ffHu3PlLHhOg0L8Xf+qqk=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs34dOukiddlGzqw6LmuQEKHm5f3UU1Uy6h6
 qiKTR5UxvSJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOI4Jg//VWUREaUF4669834ruCou1hcaxICCMqe
 lDI09+HgkbWT88wITH03Ovgtwm+oIX8hsk5ULwSSwpJ5xiJptWTxgtGNnWRYtC/WVepKC+xdfTa
 D5h1qLNsJBCELsYjoaYai4owsJUqezHVYnxzMRq72jRyYFQLJJ1QgigM9PvS+nys1vNj4L12GZl
 xCrbO6k0ArZCTiNdozMLklRb/SXNu8h5DaOiiNOjcuRJOEidJBHtKBPJftIsA9GkhCqARF/u/0C
 sddONKzqQ7h0HJ1kKstX6w4sZqruOmIdFL9zcVulP+YpHtxJoEDs7ceajLfUwwxKYshP5bQVpaV
 PR0GFKgPMVtyM6Owv9F728+pF7HcMRuwDIz1DXSokjZVQFo3dnmK9uy0pggGYpnlsMrmftrPvkV
 uJHYjlc5W3lQwuh1QiXNePy0OTLR6Rh0WptUISi01DNBYsfDwY7JlleS3nmcyeHYM4APo3hlLKY
 HGgZEugz0IfILcu1cwloj7J+Pzn8qByOka+nCfFDtKZ/9MvkWXDwGxlY6XdiaoNVkkY22v7Hl+j
 84jl/8CYQBZg1Oj0WcJaf0iQCp9vQsZokq8ZunL3m6nSlS5yYvHFUTL7jM1UynN/MvkGn6jJX5/
 ndcE1RMRk0q5oQvyXAmIkquD3oym5Pt5I51+anZicS/Z135hpVdo=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

The plane name is now directly derived from the configfs folder
name. When a plane directory is created under
/config/vkms/<device>/planes/, the folder name is used as the
plane name via vkms_config_plane_set_name.

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 Documentation/ABI/testing/configfs-vkms | 3 ++-
 drivers/gpu/drm/vkms/vkms_configfs.c    | 7 +++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
index 26e7f81b5b7d..55e4183046ec 100644
--- a/Documentation/ABI/testing/configfs-vkms
+++ b/Documentation/ABI/testing/configfs-vkms
@@ -98,7 +98,8 @@ Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
 Description:
 	This group contains attributes corresponding to the
-	plane <plane> of the VKMS device <device>.
+	plane <plane> of the VKMS device <device>. The name of
+	the directory becomes the name of the DRM plane.
 
 What:		/sys/kernel/config/vkms/<device>/planes/<plane>/type
 Date:		Nov 2025
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index 73b43acb3a5b..858038768830 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -375,6 +375,13 @@ static struct config_group *make_plane_group(struct config_group *group,
 			return ERR_PTR(ret);
 		}
 
+		ret = vkms_config_plane_set_name(plane->config, name, strlen(name));
+		if (ret) {
+			vkms_config_destroy_plane(plane->config);
+			kfree(plane);
+			return ERR_PTR(ret);
+		}
+
 		config_group_init_type_name(&plane->group, name, &plane_item_type);
 
 		config_group_init_type_name(&plane->possible_crtcs_group,

-- 
2.56.0

