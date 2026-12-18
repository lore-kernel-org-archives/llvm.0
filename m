Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618547;
	b=vfI4jCmdiiMy1XWigO1VrgpL230qkdzcLHBR+lx4yEnREtRrNzn3mUM3WHkQrjCU9c/s
	 5W5ZXS2zyKn5nxnE+8UlxJGE4Lahy28GeYMS2/HYGvxDm5kBy1SiEuz/AyguMx3yFD0ou
	 fyIafO7kGd9YE/yj2F0TJLY/O7J0wlj5U8z3/zmJk/9N25Oa4oaDumIVKH/22Mi85Sl5Y
	 5czLa0Zg8nvoiGYN9VkOFHlSpV8QGzEhMkxeH3UreiMbwWOUKIGBHI9f20i02DIGaVAXN
	 QL0gFdlFi5J3nl8zRnGknHQEetNe5JcunPwgZ8G8mpycUPSFKQSdnUafBcGwn9cL8+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618547;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=rZSkzkpoAYEQzNR03LeGNBwix6txHfxvHkvo1VKqHVY=;
	b=bROd1tLMR22NM5pWdZa143SdpjtI+Lw2WYCLYjQNA/jwOWC5SoUkWc+liWUNziBLdPDl
	 43MpvmZwBWKloOLc4PYLFJRkj4P9rjU7Z0BvrostpSJctPxFd2YirUIpAIkTdep5qjKJU
	 2fceLkSZxei+cXQ0fkZnikIswY8/za7yhh5VOkWDXvuXpiJVmo0NDNAcDTeowVKatxHsn
	 HwkIqr8Z8n+5rGY/wCslchdf/IIxGeYilXCsBXgr5/gauAwsSiMRTJFFl5Hl7dHTNj9rh
	 B/BczMoNvW+I8SjR0VgA/dh4nU3noOgDuiGaAyHwMDQl3JgH708aqLtIdK0sdRYcbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMjnSbmR;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37552606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37552606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMjnSbmR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D33C64E41A26;
	Fri, 18 Dec 2026 18:29:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9F9D06044E;
	Fri, 18 Dec 2026 18:29:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C4718103C1455;
	Fri, 18 Dec 2026 19:28:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618543; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=rZSkzkpoAYEQzNR03LeGNBwix6txHfxvHkvo1VKqHVY=;
	b=vMjnSbmRL71MwbRRY6OY9Wvz1Y6cBKkmJ+BQnqu+OhUm4NrWPVYRNv1ZVhSAMlStrrFmH8
	5NJwsYoHP2/5UMh5fZUqpMzyvw87BrLh/IzRi+EI0ASkT54LAgHKleq/Dx/xL0EiwGYO2l
	1/5IFj48a/anR+jhyY/u2Zien53j0MxLNfxgq3yqmQvZXfmNpJa45OZUqwMtMu36SPHuHq
	e+bzrbvF6i29j1NQ+tqYr9v1Abyl7zlyOZj0eX0jWyeIqY6eK161WwysLDxMWK0QCoTAPJ
	4ZaOolcsk5xl6M5+lCI3X1mGpydTJCUWOlXfCYNTrguCu/dnbTnGyUxtC9igOQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:55 +0100
Subject: [PATCH v8 06/42] drm/color-mgmt: Expose
 drm_get_color_encoding_name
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
Message-Id: <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2213;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=Htkj7Um0NT352fStqd7nvQCxvzaVat8jyPgoWShBjIM=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2jhK+lQ0wpcY2SPYaNKVi47KRQvAkuNM5E
 pQ9jBKPcf+JAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOL26BAAsUZwNBzfb5ID0mVm2c2hnMogjrwUzFh
 eMtAjRryinIlRBDRAZm7ynadNDDsZRjm82YLCah6NQCLlfFQspfUDS2ylo8amjFSAJVPEgn8lyV
 PzG/cLL4kf8RqgRvwk+cwugR0Md9ylOG+YzoLCXsvUNrnrGwNZxEpFNkpaQ3pITXqXb+c8Iqelc
 57G7ZQGa9g6IpQXjYN1fIsUbFUfsqhdiKurQ8OaYVTfIdvhCzLbuLe5tJYZPJVAhd3n1FTnIxhn
 boLBUxa9+kbtyQh0XsLSV0dQPgqLCuFIiQNWokOQ7Wv9VtaYFfBvztgWDB3tS5RP+uHow1s/G+G
 hc4SQn4VmHy2c7xtVce5sRJ5dhVBDMZFgrK9jeC+ruTUhhbaaAirSYXLJkGp5IpR3J+95BwTCTh
 QwXvaiPASxSh9PQj49lcTx6S8GO780ZDikjVq+NprQPB0nm8I1UkVHlprBIJVkkDenddjFJnk02
 VpSZIFCatLcqAaX5QUf5fJzIL+wepeOto58hi1FuQpZOHSb/v+wtCKz8WQf0SUjqeuNHA7Tfrzf
 CQeTgf50ozpd/oED+SH0JFUHNwUimPddZeHTP/A5WY6xUd+iGMUO1WAUO9/VXu2E9Z9B0mlZIxR
 Yz/ycQDL/9vQ2l5bStIVmwMpQ6F5M2iuQMGkVYWdGXu7Z9ziui2I=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

drm_get_color_encoding_name can be useful to display debug information
outside drm core. Export it so it could be used for VKMS

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_color_mgmt.c    | 2 +-
 drivers/gpu/drm/drm_crtc_internal.h | 2 --
 include/drm/drm_color_mgmt.h        | 2 ++
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_color_mgmt.c b/drivers/gpu/drm/drm_color_mgmt.c
index e4e31bc0153e..de219c23322f 100644
--- a/drivers/gpu/drm/drm_color_mgmt.c
+++ b/drivers/gpu/drm/drm_color_mgmt.c
@@ -496,7 +496,7 @@ const char *drm_get_color_encoding_name(enum drm_color_encoding encoding)
 
 	return color_encoding_name[encoding];
 }
-EXPORT_SYMBOL_IF_KUNIT(drm_get_color_encoding_name);
+EXPORT_SYMBOL(drm_get_color_encoding_name);
 
 /**
  * drm_get_color_range_name - return a string for color range
diff --git a/drivers/gpu/drm/drm_crtc_internal.h b/drivers/gpu/drm/drm_crtc_internal.h
index f60216adcd31..c7aeb69b54c9 100644
--- a/drivers/gpu/drm/drm_crtc_internal.h
+++ b/drivers/gpu/drm/drm_crtc_internal.h
@@ -38,7 +38,6 @@
 #include <linux/err.h>
 #include <linux/types.h>
 
-enum drm_color_encoding;
 enum drm_color_range;
 enum drm_connector_force;
 enum drm_mode_status;
@@ -121,7 +120,6 @@ int drm_mode_destroy_dumb_ioctl(struct drm_device *dev,
 				void *data, struct drm_file *file_priv);
 
 /* drm_color_mgmt.c */
-const char *drm_get_color_encoding_name(enum drm_color_encoding encoding);
 const char *drm_get_color_range_name(enum drm_color_range range);
 
 /* IOCTLs */
diff --git a/include/drm/drm_color_mgmt.h b/include/drm/drm_color_mgmt.h
index 5140691f476a..133ca77d91c7 100644
--- a/include/drm/drm_color_mgmt.h
+++ b/include/drm/drm_color_mgmt.h
@@ -113,6 +113,8 @@ enum drm_color_range {
 	DRM_COLOR_RANGE_MAX,
 };
 
+const char *drm_get_color_encoding_name(enum drm_color_encoding encoding);
+
 int drm_plane_create_color_properties(struct drm_plane *plane,
 				      u32 supported_encodings,
 				      u32 supported_ranges,

-- 
2.56.0

