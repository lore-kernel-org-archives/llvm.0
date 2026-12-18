Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618592;
	b=lepRlgijKvdTIvHofk6HBMAolrbNnXsf9OWVzL0xMibkD2E44HHXYsI0mB0XPdVhMTWa
	 YAEmbg1HmM0cleBKQLyRba+jyh7sueRa+suuKa/96LF1Q7rFYyAIVm0LQwjJY7p8G1LKB
	 xtZq9bcllNx9ZFyKZpbdngyF0wBhD0dCR9rStJwJMlxVpIEdL9CLktdACgdVwvn11hhQj
	 79mG9nZKgkCg2WP7cLOFA8Ax/BqrG4igvfFkZYSCpD7CB6FQp6VHFVzoC4X21rnXO2/Tg
	 rYHiJxU+FUUyILg7UXD3mkkktjD39DYTn6D+5DHIHxG3BZ/2fn5X7/UHkMo4a/lmanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618592;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=I6HH6cVx06J36WyK2x6ww3toCzm2i5yLJjtLoDdqjjE=;
	b=HarFT/YvaBu7+K68CwLPqNWwZY1/DoqLon/edUHH8Zocp9K0Zd2oPu91iH6RI3gd4tlt
	 6jSw5Sxm/cI3l5FlBjbcO4BFE5QkZ7V1KuUXszwEB9a9IjA0sA1XvN5aDA78IbBecaQSW
	 5WHynVkOsmeWYYgALom2qjA11VLllJjRoLWGGI15VQFrkZBI4+CC/itKFX1YC0eRwCE1M
	 9X7jG+jiiR8pryGGYucGDTNK5c6FN+KMqbplNj55l/KHtDeWNVtlVWKi96/SLw1V8zY7h
	 aPcoqzVJ/eyw2ldO19vFtAM4xWENL26hkxHNeG3GX4LUmpNqBRL6Bk4GYYQ/9UiSilQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JwMzER7D;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8036606A32E
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8036606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JwMzER7D
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 961A24E41A26;
	Fri, 18 Dec 2026 18:29:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6A05F6044E;
	Fri, 18 Dec 2026 18:29:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D745E103C1B7B;
	Fri, 18 Dec 2026 19:29:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618583; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I6HH6cVx06J36WyK2x6ww3toCzm2i5yLJjtLoDdqjjE=;
	b=JwMzER7DVT36Z/0wgFi9dCCkT6c6eRtYh3o2uW77WYXpQigaAKLVBW+/Gv6/3woy4qzrEa
	gWnKxq7jHup9ZPst58mf8Q7OvTyviqFrjKlVOPJuVORq6YxLw44uDoe3GzJCC5HRXYIQyZ
	ur/k+hLJLXGdokMi2ucizG9+kk2lUlqObyrX4p33YpWBKxIiQikud6mjTaopnurgEH1g7W
	44yK0evKVXg7dlmQO7+a+Eb3N5HYJY4TdaKozRrCCaWg/XenrmNXOpp27ozDgLPo/aAGhQ
	he+vioSiXP9UaJB79BvoW8dEwYglW1LJKFi11WD+ox1wTKbwYs4nLApWyXLwNg==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:00 +0100
Subject: [PATCH v8 11/42] drm/vkms: Use const pointer in
 vkms_config_get_num_crtcs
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
Message-Id: <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=895;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=R4Fr+ovXkE8zsppJC+JqndYrMWoEozf9Id1/OTRnnqs=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs3JJW/w65sD7Sh/fxTvcIX6XKKZqzzRIwQx
 rNSEXRpuA2JAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOIW1Q/+MDql0Zle41ZaO7wpxm1JcK+rACyUMyv
 9xyNfPAYbNgWt7pdFZnqklk6k/7yWwY/6MBuJBcgAbouklwjFmX5MjOsGTpSWP+hVCEr7RvAqbn
 Xkugj+np5VhfJQ3sZItE8i2OXNMOs+tQTuRniBCbeR97+A1kzlNvfByxBA1/ZFgZnJowiA/HqOJ
 rGHVDDBTSwKcPt0Uc7FahYbjycb/K3FJlpERJcBRy5HZ1UupikoUbi5c5tDHpaWWMEuSMSS9Yly
 C4C0rppsnX0oAHZANBVkicGhc/n2mXKa07aPF4rdpimnPRV5YfELj31PWvNyilRByH8/kf8PHqs
 u9sbuihVxPWoKK3f1RQahptp66IMKzFSkl1KtVtf+O9XLln4BmCWouxJ6mkhAsiYaOLTurwHp4/
 j4JNqC88GqKkTGoonv+Y10Gtx46pyGK3caIgZCftTsxIpR0J3l4NhUFPJhtSkEd9dlXa+oTEJD8
 wI2IykaXS7QZ6ny2NkTN5tLMlQ2Jbsz6MkmPru1Fy7GUpFHoB7RYIVxT8uuuQ2a9GIpW7No/3KZ
 bmN5gzr15Ufe8c29/kAEhmfjz97IdC5oLP6ikxdiJYraf5hSj16VHCDGTsa6GSI96tGu8muF8Kj
 4D0N+u/Bz0oZkX2o59js23u3kZYhmz5KD4oqpL4OHveY5vqiaYGI=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

There is no need for a non-const pointer, use a const pointer instead.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_config.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
index bd74a8e27917..f2654457f651 100644
--- a/drivers/gpu/drm/vkms/vkms_config.h
+++ b/drivers/gpu/drm/vkms/vkms_config.h
@@ -250,7 +250,7 @@ vkms_config_get_device_name(struct vkms_config *config)
  * vkms_config_get_num_crtcs() - Return the number of CRTCs in the configuration
  * @config: Configuration to get the number of CRTCs from
  */
-static inline size_t vkms_config_get_num_crtcs(struct vkms_config *config)
+static inline size_t vkms_config_get_num_crtcs(const struct vkms_config *config)
 {
 	return list_count_nodes(&config->crtcs);
 }

-- 
2.56.0

