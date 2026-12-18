Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618534;
	b=sluXM9nm8E0DBlmEYf4yI3X2s3T/NnA04Rc3uf1utr0vuQ5AZ549JyJsVhRHWbSKSNf5
	 3B7oQsFhuA2xcxe3xNpyOYtqbqVLPdhVDVN8W/qvFE7F8YpOofjBqNmdID6CyvGvUVv2B
	 lTL0m4I59AvV3XodUmuCuUjFCpFV61NmGjFDGfzFIp2d4nY+5uYjF0zJFUUO9dxtiXw72
	 w9nULcRpwRJxA++ZWPSZiUt1k4u/e1VmYydlfMfjxoOsUTGShVb5f2ZauuDGOhDdxIeCY
	 ShnlcH0hWx4vreH5pNyaWx9F0s6mLa9Fa7Uojl5vmmCe7A93/A4KsMSy9PokAoU0QCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618534;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=1VVU48t07NRx/9APZGTFI/XtSeEqhJNKJz6uwdiL7vs=;
	b=snkfZwSnWjneFiGXcnvbwYHmPd7B6MlSGoo2VoHTv+gUy0VY/KWL01v22zJs8isQD4/u
	 CRGbRoncYyYJ+4iuhkMN+HxvLsm38nZHoOkv9EWDVFFwxRgb2m9sI9aJ3WuH+irkxc2mZ
	 c+20nrJ4m+MwPYYBjNUBrqXZUgsTUK+vx9C28zWTtrJkxFfYGUJG/AN4X0bR6qLWzZYHg
	 iTGIw6Kg6ZXzW40XEWkOcvKR0tYm12Nxq/oBZ7/7Z3rgKE0I8R+LfTqjlg7ziWU1sz60z
	 ubyg3QRBD67GmrOJ7TWVzawMybJbvC2Hk9cxTVWUsKuBFCTPMDKDKZity+8gzMGWpgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lTyCSHSf;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098E7606A338
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098E7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lTyCSHSf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B3267C0A2A6;
	Fri, 18 Dec 2026 18:29:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9D9116044E;
	Fri, 18 Dec 2026 18:28:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 11ADD103C1006;
	Fri, 18 Dec 2026 19:28:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618530; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1VVU48t07NRx/9APZGTFI/XtSeEqhJNKJz6uwdiL7vs=;
	b=lTyCSHSfr7vszzPC9tduJiqfIDz4J645SPwsISK7PHZ9BuCwMjjpt1dULDknrH/NlFoibW
	6+VpQmnug7G3uhIuPWWol6oPgAUHmAdMUHuvFztvwVg+NanlcVPvD9sOJQDqLKGLOUC9su
	kXWcqhX5B2wsYmnOb4pv8WRpBIUEa+4a7JlqU4Uw/GrnbvsZCHyxT+tUGanBf81KVnBNQe
	/KXthxaHZij+ZETEvK7rA3Q+Eqp6w1RQyu4Dgq10dZ6Wx+Z34A2e0bw86+tx/9RiZxGKnH
	hcLGDU3DZDnjQ2/wBpkBeQETYcCQdr6FjFWo3Z8wfxV+DA/7ZOC7r2X0xsm7MQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:53 +0100
Subject: [PATCH v8 04/42] drm/blend: Get a rotation name from its bitfield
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
Message-Id: <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2004;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=pbL1bEIHMCIXflB7IgOmfzPAXdSaJsN8AWMc9xUucXM=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2FBZ+o2RbwOdqDgf4BvmyWRZwknBQkR/DP
 80Nni2hqpOJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOIm2g//Ydh/UbbmktbYckzAFF04+xHOFv2415X
 Y70TuAPv8nB7Wfn82Yaf6NnEqMFCo08fizN7z/4SxXD0Cjj0ouqbZnebhv/r4+/cNp535pUt2LR
 hF3vP3meof0LApSFmliL91/oRr1xZrpADSI1T8qoPE57iexE6bAzU0u9qX6nr14cr7TDPsATI8i
 Gt8IxMCbn+S/nPJfYS1RW4rrD69Uy63nAGK1/roeKwBtALLEQbpqSrhmCZ6BnbDZwfy729OGqij
 rfG+Hyrh+kAnMi8a4aMYp5Cdl0Ape38NrUMYlBZ/0brZJ3VRsNiSZNUjIBdFLnbyVxZy7X5EXyu
 YFMpaTZlDgv5rl+gV64KQVz9ksnk6LPHyX9LVGrXHXBMsPPbawjx1kk+MfJ5U68RjHwdo98f+cK
 gmCE2Ofr+udYsyz8l7LpY5wdzLUBs3Ta/VvfOVQzpcOksUdLtICU0UK7YwYbdlC3mSiLfk8MbHE
 Q24hXO04qOrzjAvbkC8VhMZes98TMH1VhEd5JiAFVsITS0Fi4cd4pCNnNn89O6sNn0xfTcfuUMr
 NlaszFndJDgqPATeWCUs/6FMZMkmQimSsqdXmA8DptRy+N+KdMmxLiZlFCSJin3pwa0AmDs9/+b
 wioMtUdCaGeKNnZN95OLiIBKqbkMq3c1mhqKeJr+XPhJGQLH2VmY=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

Create DRM_ROTATION_FMT()/DRM_ROTATION_FMT_ARGS() helpers to print a
human-readable rotation mask.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 include/drm/drm_blend.h | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/include/drm/drm_blend.h b/include/drm/drm_blend.h
index bebbb77a8f21..f000b10a16e7 100644
--- a/include/drm/drm_blend.h
+++ b/include/drm/drm_blend.h
@@ -43,6 +43,40 @@ static inline bool drm_rotation_90_or_270(unsigned int rotation)
 
 #define DRM_BLEND_ALPHA_OPAQUE		0xffff
 
+/**
+ * DRM_ROTATION_FMT - printf format string describing a rotation bitmask
+ *
+ * To be used together with DRM_ROTATION_FMT_ARGS(), e.g.:
+ *
+ *	seq_printf(m, "rotation=" DRM_ROTATION_FMT "\n",
+ *		   DRM_ROTATION_FMT_ARGS(state->rotation));
+ *
+ * The result names every set bit, separated by single spaces, and ends
+ * with the raw value in parentheses, e.g.:
+ *
+ *	rotate-90 reflect-x (0x00000012)
+ *
+ * The trailing raw value ensures the output is never empty and never
+ * ends with a space, even when no bit is set.
+ */
+#define DRM_ROTATION_FMT "%s%s%s%s%s%s(0x%08x)"
+
+/**
+ * DRM_ROTATION_FMT_ARGS - printf arguments for DRM_ROTATION_FMT
+ * @rot: rotation bitmask (DRM_MODE_ROTATE_* | DRM_MODE_REFLECT_*)
+ *
+ * Evaluates @rot several times: only pass a variable or an expression
+ * without side effects.
+ */
+#define DRM_ROTATION_FMT_ARGS(rot) \
+	((rot) & DRM_MODE_ROTATE_0)   ? "rotate-0 "   : "", \
+	((rot) & DRM_MODE_ROTATE_90)  ? "rotate-90 "  : "", \
+	((rot) & DRM_MODE_ROTATE_180) ? "rotate-180 " : "", \
+	((rot) & DRM_MODE_ROTATE_270) ? "rotate-270 " : "", \
+	((rot) & DRM_MODE_REFLECT_X)  ? "reflect-x "  : "", \
+	((rot) & DRM_MODE_REFLECT_Y)  ? "reflect-y "  : "", \
+	(rot)
+
 int drm_plane_create_alpha_property(struct drm_plane *plane);
 int drm_plane_create_rotation_property(struct drm_plane *plane,
 				       unsigned int rotation,

-- 
2.56.0

