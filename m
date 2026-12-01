Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144375;
	b=zRhEqVnM4tmQKW/IRu8bBYv2w9RWdxveZwDgGeuNGNBE6PjgKDfPtH/Rjw7ROHOL0To1
	 tnw91oqsCUCad1gla6uzHKxy94siTYC46ABdGBgUnZ3iINuyED3xANrdTC+ObdBOO0V/k
	 ca07BQR7CxCwMqhq+bA/miKlPsMZutAUKDNN7GQhw+rU7f1b804A9tAkUc9nIzHLJD0E2
	 q9vuS+ax8Q+1z/kG81JpBdvbkhRIdP6s3MOe9dKc9sJpU2tLoSy3r0Xht7rNuxcJSnxRK
	 S2zmi2DMlSfLXhqBUpZeReku69P0FA13Qq0wm/m3rJEJGVky4jRqmLB6mgFvvdy1x3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=t5gJl3i0yE4i1g+Ew6xzh7hXE3fWU8xPhxmhz2gDKW4=;
	b=Y2/jLJfeh2VWFUMptcsRl5N1d6fJGutjCKHqlrNR5pZFIGL74S6g5AHA4fcw5ljz3vAY
	 r3Gw0m1Mm6wwyvaCUFfbeS1i5zt4OvnGdiC47a4FM9ryX6Gn0MQTItSxd4wzfSv2mhaWd
	 vRygcYN9k+vis9D57+N0704dLjpIHBaZoWkUuQmjOatV8th1NaBXWwt7JuF2I+zXz24p9
	 hubGgauT8ZUq/WbuBIYkj5dLK2f47IZX5EvS6zTWYfc5YZEwWQmzpUNgRC1t9FCH+Glb+
	 2nS0fIk9Kp3eXlAq/yYjJ6Pf8/4oPXpm/VworixVQjerWW35aZ92BJ941UMz/8+a+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F/oxg1Hf";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961D7606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 16:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 961D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/oxg1Hf
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5562512f8f.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 08:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144373; x=1796749173; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5gJl3i0yE4i1g+Ew6xzh7hXE3fWU8xPhxmhz2gDKW4=;
        b=F/oxg1HfqZ9fMY4UQEY/DU5oAgd1nNYDYOTwKfFguXJDNTjtsiznJSnr3hYBoNyn+d
         g59xGklemzXbqkQiWxIM8kVbb/N4OeUtdHJVxHk4P21c3N/F+9QhekabQZzRE1jBUzA0
         pZVjdp+g4XEXw++CSj6CKrY9ZYMtTcjRqnXW1zSfwM/YtNqRadeZplx4j/t/aJIw623s
         mKwL+cBIikXcwfiP9Ni2IkTYzczaVRnxK1qhyjpW7RN4FYPVRvQTHfw4GW5igvCCbxn0
         TTqiL6l3hL/ku4WtfWxHFv9Qo6KbtXJ95mfGeap1jjFepMxtf9faLm3eSxauze8BMaSf
         iqlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144373; x=1796749173;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t5gJl3i0yE4i1g+Ew6xzh7hXE3fWU8xPhxmhz2gDKW4=;
        b=Td9DtureHLolEDKuQDYL4jFLYsXRMZrRsT0Au9SlOAJpqPjEv3MNANNUzAVIIKOLi4
         1JvDdW10aUwuAMqor73GvsSvU5o0W8ltqdU51t0zZy/5SfBd8R78G9JOCw10IqkjPlyt
         vjl5/7H0eeBk+W2/vWxTCs3JzwSYrxpM0KTv8YdxM+o9YDAlTQIdebMUfXD9ubogMT2I
         By4VniUc0H/YNIoxum5+zDDo3gAutUS2QC2xOEZD7/kc/f54iHEh9DqXFY4J+w9R2iIv
         uvpIrH+r9KU0FddL3xzXPLqSoPTS7S4czDFetrEw6psig35dfEAiOPaDRDENHODxl4M9
         mmfg==
X-Forwarded-Encrypted: i=1; AL+hErHcMMnWqtkkQPyLUUU7Gz0w6r9DR5/n7Uqcvz/z26Ls1mxmyBStY9/3IoOjb7sm22KtOo0l@lists.linux.dev
X-Gm-Message-State: APuU4Z87lNN63UaaFjQzcy5lA0Q36fNkDAKF1bcwSGRairDWT9ClR+nb
	rQO9XiI7apED7s76h0EmCpw2J2z8q8P8fKJJ94P8z1/RApbtUkIEKweK
X-Gm-Gg: AZFdTZcnCJ7eL69jBed20vJ4S39POkd7m04W13rK1PL7t9nGntyjJQWsFP5x76B+hm9
	InVtl2WFM/OnO/imC0YpC/9qMHTU0/cUNq9XoiLYPiBRgYN7kcqtwX7dKUaGF13wBg3fPCU3Wep
	xXCfgQK8hY2kcfqIGUEX6g0Xc0HZUMyvz+mzzi7gNSU6N9uxf6F59ZoBit6TRPGZqNVCDKo6agk
	rFbpHsuUkdOJAL5v8kqahMp18y+ECCvlAWvoqejPg/cmzFpXIaf8OGN/xbIh/ZlES7O3xdLPhlD
	9ypubFxeeMTtJydsOvekdGuvZTdgEJE+ARDrY/GKCVwfk18IugiXeOKarde5yMWhtxhJQfx/4jI
	n0LBI7OiOMjnfyT2VwZKol3uHxxuDclcrEaAk4FhggV5VTyKhUBQj66U9WNS6wmL6iswaG5d8z4
	CzaCyqUwkKIPKaC2O113LGzCSyyrzoVsUa4zPEaALmaBSr//WI0H/Z2fdQ6Mk28ycR9r/OmsNOR
	6AGshrziUw8wwaGa1HU2xuQSFc8RvqKRDuISyPlnleLGM1oTZhbKOHljuwT1aPLkEM7slQH/vxA
	ah5rH6WVNOE8Bv1jZJ7lMWJ+a9hvz7w=
X-Received: by 2002:a05:600c:3b8a:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bb8880f0e0mr748682165e9.5.1796144372653;
        Tue, 01 Dec 2026 08:59:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm943650525e9.1.2026.12.01.08.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:59:32 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH v7 21/43] drm/vkms: Introduce config for plane color encoding
Date: Tue,  1 Dec 2026 17:59:19 +0100
Message-ID: <aw75c0nICM7WEiik@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-21-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-21-21194cda2468@bootlin.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 12:29:04PM +0100, Louis Chauvet wrote:
> VKMS driver supports all the color encoding on planes, but for testing it
> can be useful to only advertise few of them. This new configuration
> interface will allow configuring the color encoding per planes.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_config_test.c | 51 +++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.c            | 48 ++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.h            | 64 +++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_plane.c             | 15 +++----
>  4 files changed, 170 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> index dcb29ed8ac4a..0254268da6a2 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> @@ -192,6 +192,14 @@ static void vkms_config_test_default_config(struct kunit *test)
>  		KUNIT_EXPECT_EQ(test,
>  				vkms_config_plane_get_default_rotation(plane_cfg),
>  				DRM_MODE_ROTATE_0);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_supported_color_encodings(plane_cfg),
> +				BIT(DRM_COLOR_YCBCR_BT601) |
> +				BIT(DRM_COLOR_YCBCR_BT709) |
> +				BIT(DRM_COLOR_YCBCR_BT2020));
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_default_color_encoding(plane_cfg),
> +				DRM_COLOR_YCBCR_BT601);
>  	}
>  
>  	/* Encoders */
> @@ -533,6 +541,48 @@ static void vkms_config_test_valid_plane_rotations(struct kunit *test)
>  	vkms_config_destroy(config);
>  }
>  
> +static void vkms_config_test_valid_plane_color_encoding(struct kunit *test)
> +{
> +	struct vkms_config *config;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	config = vkms_config_default_create(false, false, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +
> +	plane_cfg = get_first_plane(config);
> +
> +	/* Valid, all color encoding supported */
> +	vkms_config_plane_set_supported_color_encodings(plane_cfg,
> +							BIT(DRM_COLOR_YCBCR_BT601) |
> +							BIT(DRM_COLOR_YCBCR_BT709) |
> +							BIT(DRM_COLOR_YCBCR_BT2020));
> +	vkms_config_plane_set_default_color_encoding(plane_cfg, DRM_COLOR_YCBCR_BT601);
> +	KUNIT_EXPECT_TRUE(test, vkms_config_valid_plane_color_encoding(config, plane_cfg));
> +	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default color encoding is not supported */
> +	vkms_config_plane_set_supported_color_encodings(plane_cfg,
> +							BIT(DRM_COLOR_YCBCR_BT601) |
> +							BIT(DRM_COLOR_YCBCR_BT2020));
> +	vkms_config_plane_set_default_color_encoding(plane_cfg, DRM_COLOR_YCBCR_BT709);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_color_encoding(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Valid, no supported or color encoding */
> +	vkms_config_plane_set_supported_color_encodings(plane_cfg, 0);
> +	vkms_config_plane_set_default_color_encoding(plane_cfg, 0);
> +	KUNIT_EXPECT_TRUE(test, vkms_config_valid_plane_color_encoding(config, plane_cfg));
> +	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
> +
> +	/* Valid, if no supported color encoding, default is ignored */
> +	vkms_config_plane_set_supported_color_encodings(plane_cfg, 0);
> +	vkms_config_plane_set_default_color_encoding(plane_cfg, DRM_COLOR_YCBCR_BT601);
> +	KUNIT_EXPECT_TRUE(test, vkms_config_valid_plane_color_encoding(config, plane_cfg));
> +	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
> +
> +	vkms_config_destroy(config);
> +}
> +
>  static void vkms_config_test_valid_plane_possible_crtcs(struct kunit *test)
>  {
>  	struct vkms_config *config;
> @@ -1056,6 +1106,7 @@ static struct kunit_case vkms_config_test_cases[] = {
>  	KUNIT_CASE(vkms_config_test_invalid_plane_number),
>  	KUNIT_CASE(vkms_config_test_valid_plane_type),
>  	KUNIT_CASE(vkms_config_test_valid_plane_rotations),
> +	KUNIT_CASE(vkms_config_test_valid_plane_color_encoding),
>  	KUNIT_CASE(vkms_config_test_valid_plane_possible_crtcs),
>  	KUNIT_CASE(vkms_config_test_invalid_crtc_number),
>  	KUNIT_CASE(vkms_config_test_invalid_encoder_number),
> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
> index d4f15f1c53b0..90cc28f3d386 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c
> @@ -208,6 +208,25 @@ bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_rotation);
>  
> +VISIBLE_IF_KUNIT
> +bool vkms_config_valid_plane_color_encoding(const struct vkms_config *config,
> +					    const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if (vkms_config_plane_get_supported_color_encodings(plane_cfg)) {
> +		if ((BIT(vkms_config_plane_get_default_color_encoding(plane_cfg)) &
> +		     vkms_config_plane_get_supported_color_encodings(plane_cfg)) !=
> +		    BIT(vkms_config_plane_get_default_color_encoding(plane_cfg))) {
> +			drm_info(dev, "Configured default color encoding is not supported by the plane\n");
> +			return false;
> +		}
> +	}
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_color_encoding);
> +
>  static bool valid_planes_for_crtc(const struct vkms_config *config,
>  				  struct vkms_config_crtc *crtc_cfg)
>  {
> @@ -370,6 +389,9 @@ bool vkms_config_is_valid(const struct vkms_config *config)
>  	vkms_config_for_each_plane(config, plane_cfg) {
>  		if (!vkms_config_valid_plane_rotation(config, plane_cfg))
>  			return false;
> +
> +		if (!vkms_config_valid_plane_color_encoding(config, plane_cfg))
> +			return false;
>  	}
>  
>  	if (!valid_plane_number(config))
> @@ -402,6 +424,22 @@ bool vkms_config_is_valid(const struct vkms_config *config)
>  }
>  EXPORT_SYMBOL_IF_KUNIT(vkms_config_is_valid);
  
> +static __nocfi void show_bitfield(struct seq_file *m, uint32_t value, const char *callback(unsigned int))
> +{
> +	u32 offset = 0;
> +	bool first = true;
> +
> +	while (value >= BIT(offset) && offset < 32) {
> +		if (value & BIT(offset)) {

Offset reaches 32 when bit 31 is set. BIT(32) is 1UL << 32, which UBSAN
reports as shift-out-of-bounds on 32-bit.

> +			if (!first)
> +				seq_puts(m, ",");
> +			seq_printf(m, "%s", callback(offset));
> +			first = false;
> +		}
> +		offset += 1;
> +	}
> +}
> +


>  static int vkms_config_show(struct seq_file *m, void *data)
>  {
>  	struct drm_debugfs_entry *entry = m->private;
> @@ -436,6 +474,12 @@ static int vkms_config_show(struct seq_file *m, void *data)
>  				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));
>  			seq_printf(m, "\tdefault rotation=" DRM_ROTATION_FMT "\n",
>  				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_default_rotation(plane_cfg)));
> +			seq_puts(m, "\tsupported color encoding=");
> +			show_bitfield(m, vkms_config_plane_get_supported_color_encodings(plane_cfg),
> +				      drm_get_color_encoding_name);
> +			seq_puts(m, "\n");
> +			seq_printf(m, "\tdefault color encoding=%s\n",
> +				   drm_get_color_encoding_name(vkms_config_plane_get_default_color_encoding(plane_cfg)));
>  		}
>  
>  		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
> @@ -489,6 +533,10 @@ struct vkms_config_plane __must_check *vkms_config_create_plane(struct vkms_conf
>  	vkms_config_plane_set_supported_rotations(plane_cfg,
>  						  DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
>  	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_supported_color_encodings(plane_cfg, BIT(DRM_COLOR_YCBCR_BT601) |
> +							BIT(DRM_COLOR_YCBCR_BT709) |
> +							BIT(DRM_COLOR_YCBCR_BT2020));
> +	vkms_config_plane_set_default_color_encoding(plane_cfg, DRM_COLOR_YCBCR_BT601);
>  
>  	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);
>  
> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
> index 8587a4a28b19..11457213a551 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h
> @@ -60,6 +60,8 @@ struct vkms_config {
>   *         It can be used to store a temporary reference to a VKMS plane during
>   *         device creation. This pointer is not managed by the configuration and
>   *         must be managed by other means.
> + * @default_color_encoding: Default color encoding that should be used by this plane
> + * @supported_color_encodings: Color encodings that this plane will support
>   */
>  struct vkms_config_plane {
>  	struct list_head link;
> @@ -70,6 +72,8 @@ struct vkms_config_plane {
>  	enum drm_plane_type type;
>  	unsigned int default_rotation;
>  	unsigned int supported_rotations;
> +	enum drm_color_encoding default_color_encoding;
> +	unsigned int supported_color_encodings;
>  	struct xarray possible_crtcs;
>  	bool default_pipeline;
>  
> @@ -429,6 +433,66 @@ bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
>  				      const struct vkms_config_plane *plane_cfg);
>  #endif
>  
> +/**
> + * vkms_config_plane_get_default_color_encoding() - Get the default color encoding for a plane
> + * @plane_cfg: Plane to get the default color encoding from
> + *
> + * Returns:
> + * The default color encoding for the plane
> + */
> +static inline enum drm_color_encoding
> +vkms_config_plane_get_default_color_encoding(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->default_color_encoding;
> +}
> +
> +/**
> + * vkms_config_plane_set_default_color_encoding() - Set the default color encoding for a plane
> + * @plane_cfg: Plane to set the default color encoding to
> + * @default_color_encoding: New default color encoding for the plane
> + */
> +static inline void
> +vkms_config_plane_set_default_color_encoding(struct vkms_config_plane *plane_cfg,
> +					     enum drm_color_encoding default_color_encoding)
> +{
> +	plane_cfg->default_color_encoding = default_color_encoding;
> +}
> +
> +/**
> + * vkms_config_plane_get_supported_color_encodings() - Get the supported color encodings for a plane
> + * @plane_cfg: Plane to get the supported color encodings from
> + *
> + * Returns:
> + * The supported color encodings for the plane. Each set bit correspond to a value of enum
> + * drm_color_encoding: BIT(DRM_COLOR_YCBCR_BT601) | BIT(DRM_COLOR_YCBCR_BT709) means that
> + * DRM_COLOR_YCBCR_BT601 and DRM_COLOR_YCBCR_BT709 are supported.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_supported_color_encodings(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->supported_color_encodings;
> +}
> +
> +/**
> + * vkms_config_plane_set_supported_color_encodings() - Set the supported color encodings for a plane
> + * @plane_cfg: Plane to set the supported color encodings to
> + * @supported_color_encodings: New supported color encodings for the plane. Each set bit corresponds
> + *                            to a value of enum drm_color_encoding:
> + *                            BIT(DRM_COLOR_YCBCR_BT601) | BIT(DRM_COLOR_YCBCR_BT709) means that
> + *                            DRM_COLOR_YCBCR_BT601 and DRM_COLOR_YCBCR_BT709 are supported.
> + */
> +static inline void
> +vkms_config_plane_set_supported_color_encodings(struct vkms_config_plane *plane_cfg,
> +						unsigned int supported_color_encodings)
> +{
> +	plane_cfg->supported_color_encodings = supported_color_encodings;
> +}
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +bool vkms_config_valid_plane_color_encoding(const struct vkms_config *config,
> +					    const struct vkms_config_plane *plane_cfg);
> +#endif
> +
>  /**
>   * vkms_config_plane_set_name() - Set the plane name
>   * @plane_cfg: Plane to set the name to
> diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkms_plane.c
> index 9545bbd1744f..92018e5b7a56 100644
> --- a/drivers/gpu/drm/vkms/vkms_plane.c
> +++ b/drivers/gpu/drm/vkms/vkms_plane.c
> @@ -281,14 +281,13 @@ struct vkms_plane *vkms_plane_init(struct vkms_device *vkmsdev,
>  					   vkms_config_plane_get_default_rotation(plane_cfg),
>  					   vkms_config_plane_get_supported_rotations(plane_cfg));
>  
> -	drm_plane_create_color_properties(&plane->base,
> -					  BIT(DRM_COLOR_YCBCR_BT601) |
> -					  BIT(DRM_COLOR_YCBCR_BT709) |
> -					  BIT(DRM_COLOR_YCBCR_BT2020),
> -					  BIT(DRM_COLOR_YCBCR_LIMITED_RANGE) |
> -					  BIT(DRM_COLOR_YCBCR_FULL_RANGE),
> -					  DRM_COLOR_YCBCR_BT601,
> -					  DRM_COLOR_YCBCR_FULL_RANGE);
> +	if (vkms_config_plane_get_supported_color_encodings(plane_cfg) != 0)
> +		drm_plane_create_color_properties(&plane->base,
> +						  vkms_config_plane_get_supported_color_encodings(plane_cfg),
> +						  BIT(DRM_COLOR_YCBCR_LIMITED_RANGE) |
> +						  BIT(DRM_COLOR_YCBCR_FULL_RANGE),
> +						  vkms_config_plane_get_default_color_encoding(plane_cfg),
> +						  DRM_COLOR_YCBCR_FULL_RANGE);
>  
>  	if (vkms_config_plane_get_default_pipeline(plane_cfg))
>  		vkms_initialize_colorops(&plane->base);
> 
> -- 
> 2.56.0
> 
