Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138414;
	b=1Q4T2hgiz3Vgzf7EWZ1D/aUyjNkMRcBhVvOnh7FIR+s8HzZLOsjo0LGxhzNaTIOV0MpW
	 6sIQR2mg+g0DeuJs5KV5akpqUffmetVFO58f3bBBPOldHLvxrSqmXQn+MtV+tfy+6/yY6
	 3WNgtxfMkmfOnjh53mZC2qpSrnVFyCgDBeHNgVPoa5aEq7cyMBPaL8mgHLLcMd+GvxI4x
	 uwthq44iUNwkB1IE2NJk1yzg4Wc+eINhgH+hMDCw5Y1MSn3BHR2LUpqfr5QcoYcAwxjmq
	 Am1ivQg+vDcgi+hbo8eo3fO+VsIdM+Pbnv+KqGJE1jywK1ygShDe6o5gl3J3BAaTj9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
	b=QFlGO/ACCU0ZC6FLwcvz8oaKRY9AUpLoulIxK6w82pr6/ME4iK5sG9S0UoRkL1Rkqgxc
	 3WSMQGrV5W1E/WxlIsPFkPNO6WDXmJ2stpg0EWNkH++NcEJ+Z6cWBcNobNdMMvZa4rpPk
	 uG3Yt11fN5h9JPPeVitTWG0Lv3ZL/Bi8x33GwaM2u6K6aKMqKn+jUm/RJqa5ULzGVMSPx
	 8mWcuj8LuzkuDMvkjQFfUQoQBMPcA6DmuYmvrACGTpcMydLyR00q6mzktl6dl+XgFVbCr
	 8wIW4nnI4JO0vRXv5aiM+TyaV77MWJL/zXXhqBAIGmavE2K+XzUyPzXjsZdJMetOuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/d6LAt9";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9C9606A325
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 15:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/d6LAt9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so101026575e9.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 07:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138411; x=1796743211; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
        b=f/d6LAt9ClDhednM1eAwS1kHg4GuCfkZ6VCugTZYRWSClNiGqTD4n4lFIwkfz/bBEe
         AhsiuTd5LrFamnd6myvBNV8t6LrjCUgyn12hc1tlssZX9uUZM7jgPdLbiIsp4e3gxad7
         rNBYostuOf/3rpBm2/IUZoTjV73Ci+KanvbhXMjnlKo6TjnZVIB0u/FjnBoBMvM7RqKr
         g8HzNN+ZtW5DGLJHjJopmK5B6jnLgf7UhyDwPqD9rydM55ydGUVECZUFYw0c4QHOX/yy
         3YvmrftfxDrcDy/BeM3QLmFek0NVzik+ySGwUPP5NqzfVnobSmFSHk44lK1v3z9Rk3mg
         shig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138411; x=1796743211;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEXrq6msW196zvMirb+n60+9HDPkczBvX/vtNOyWnCk=;
        b=KDyTDk3sivgXbae7/+7vReHrkprNGDnE5lgLuYpRQIY7Yq1IEqLtqNOJt8+6D8AHTW
         hwgeiYAQ3QSGIR23ZiV/VRKAx2EI8Wz0waShjFhqHTkszKvF3pAkIXN0z54PqJ02bnVG
         wu1OqnWtaEYa7jBNQWvlnM1WnHucAv6JDpXWKt6lekAlx4T3F6l1JffamU1S/OqAJ9EC
         /Z/ticxCXwoofK9qzfUO8xcSyyw31OJFDQAXvvz5yKn2ASfLLAe5K9PTFgQ14DwXjPtZ
         JcJ37ZmQFQXh5fAqFBB6m1KEc06T4Pl8mUQKsAz/sKTOy1REVlFcjOVF5KPvoN4INEAM
         qRLA==
X-Forwarded-Encrypted: i=1; AL+hErEPiIQaF4D+bH2bsrA9WZlqA2lJ859d4SJLrfLxpF+URS1A1kpAeLfDli023Qfh+GZZdzot@lists.linux.dev
X-Gm-Message-State: APuU4Z9iRYV7OW3w2qnoes0HdB2avH0nRtfpLIz8+LPL2y7tS/qldJOr
	B6zjY7V5fDxyZtuVHY+9uQqKE1CGtcrYXgL9SOJjDZJSNdKem3h3G6Cg
X-Gm-Gg: AZFdTZe/QOjmjwLzzigef/VHxT7NUjZD3fIdPch7uWWu7Aywsv53omVFZVI67r7Uu9l
	elNo5gkyMR5seYzObMh7WHYlXx+YMqKyDeLkY/cv+PyRXy/yzvMkFQd9Rk8+SiuzeOtuUUaw6br
	VoZFNLg82QdaoIW8Ig+C1+65lCr7zeMLfU5mH0mJrSjY4ZxogtVrsO9jWVDy1CkhniVCmcCrQqc
	RlbA2SMsg17CfhNcNRSnGySxOFfq/K3eBi8D7SCQCu7EfpPkMlPi10inzPfMDMehBlbRBz3Lntp
	M1vMbjyDylDOiqyQqB3kSgHBmu8Li6v+Fl9tYvXHscHadw1e1C9QeUc65sA2b+ba8yr/5+tmuOy
	nwvV6LkL3Z9lRhPnYmPhZYau5fJx83t+Fvj5MqwjCzaabYsVi1ZaD3LJgoJKeKl3tM7xjAZ+YLs
	RH5rflAnitUWbPLfX3rBYEU/PiKWDAyDbfI4Jyl5VUdm1yQA4HTADMK73xKaSA1PCGbZuMGyPQh
	oHiFN0BG8TrYuxarlaJAOP82GaZkaq+swtf/mOqt49hvR8zk6ncv1JTU74XS0g5YQZ+H4ert+oP
	5U8XufPbzxPm6PcLq4f3akIHZj/qWBM=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr681796765e9.9.1796138411183;
        Tue, 01 Dec 2026 07:20:11 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70217302f8f.49.2026.12.01.07.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:20:10 -0800 (PST)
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
Subject: Re: [PATCH v7 19/43] drm/vkms: Introduce config for plane rotation
Date: Tue,  1 Dec 2026 16:19:58 +0100
Message-ID: <aw7lkngdWehz4NzB@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-19-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:02PM +0100, Louis Chauvet wrote:
> VKMS driver supports all the rotation on planes, but for testing it can be
> useful to only advertise few of them. This new configuration interface
> will allow configuring the rotation per planes.
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/tests/vkms_config_test.c | 53 ++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.c            | 46 +++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_config.h            | 59 +++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_plane.c             |  5 ++-
>  4 files changed, 161 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/tests/vkms_config_test.c b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> index 1e4ea1863420..dcb29ed8ac4a 100644
> --- a/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> +++ b/drivers/gpu/drm/vkms/tests/vkms_config_test.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
> +#include <drm/drm_mode.h>
>  #include <kunit/test.h>
>  
>  #include "../vkms_config.h"
> @@ -185,6 +186,12 @@ static void vkms_config_test_default_config(struct kunit *test)
>  			n_possible_crtcs++;
>  		}
>  		KUNIT_EXPECT_EQ(test, n_possible_crtcs, 1);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_supported_rotations(plane_cfg),
> +				DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +		KUNIT_EXPECT_EQ(test,
> +				vkms_config_plane_get_default_rotation(plane_cfg),
> +				DRM_MODE_ROTATE_0);
>  	}
>  
>  	/* Encoders */
> @@ -481,6 +488,51 @@ static void vkms_config_test_valid_plane_type(struct kunit *test)
>  	vkms_config_destroy(config);
>  }
>  
> +static void vkms_config_test_valid_plane_rotations(struct kunit *test)
> +{
> +	struct vkms_config *config;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	config = vkms_config_default_create(false, false, false, false);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, config);
> +
> +	plane_cfg = get_first_plane(config);
> +
> +	/* Valid, no rotation, no reflection */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_TRUE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_TRUE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation is not supported */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, supported rotations must contain at least one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg, DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X | DRM_MODE_ROTATE_0);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, default rotation must contain exactly one base rotation angle */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_0);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_REFLECT_X);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	/* Invalid, multiple rotation bits in default_rotation */
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_REFLECT_MASK | DRM_MODE_ROTATE_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90);
> +	KUNIT_EXPECT_FALSE(test, vkms_config_valid_plane_rotation(config, plane_cfg));
> +	KUNIT_EXPECT_FALSE(test, vkms_config_is_valid(config));
> +
> +	vkms_config_destroy(config);
> +}
> +
>  static void vkms_config_test_valid_plane_possible_crtcs(struct kunit *test)
>  {
>  	struct vkms_config *config;
> @@ -1003,6 +1055,7 @@ static struct kunit_case vkms_config_test_cases[] = {
>  	KUNIT_CASE(vkms_config_test_get_connectors),
>  	KUNIT_CASE(vkms_config_test_invalid_plane_number),
>  	KUNIT_CASE(vkms_config_test_valid_plane_type),
> +	KUNIT_CASE(vkms_config_test_valid_plane_rotations),
>  	KUNIT_CASE(vkms_config_test_valid_plane_possible_crtcs),
>  	KUNIT_CASE(vkms_config_test_invalid_crtc_number),
>  	KUNIT_CASE(vkms_config_test_invalid_encoder_number),
> diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
> index 56ab9ea6e141..d4f15f1c53b0 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.c
> +++ b/drivers/gpu/drm/vkms/vkms_config.c
> @@ -2,8 +2,11 @@
>  
>  #include <linux/slab.h>
>  #include <linux/string_choices.h>
> +#include <linux/log2.h>
>  
> +#include <drm/drm_blend.h>
>  #include <drm/drm_connector.h>
> +#include <drm/drm_mode.h>
>  #include <drm/drm_print.h>
>  #include <drm/drm_debugfs.h>
>  #include <kunit/visibility.h>
> @@ -176,6 +179,35 @@ static bool valid_plane_number(const struct vkms_config *config)
>  	return true;
>  }
>  
> +VISIBLE_IF_KUNIT
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {
> +		drm_info(dev, "Configured supported rotations must contain at least one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if (!is_power_of_2(vkms_config_plane_get_default_rotation(plane_cfg) &
> +			   DRM_MODE_ROTATE_MASK)) {
> +		drm_info(dev, "Configured default rotation must contain exactly one base rotation angle\n");
> +		return false;
> +	}
> +
> +	if ((vkms_config_plane_get_default_rotation(plane_cfg) &
> +	     vkms_config_plane_get_supported_rotations(plane_cfg)) !=
> +	    vkms_config_plane_get_default_rotation(plane_cfg)) {
> +		drm_info(dev, "Configured default rotation is not supported by the plane\n");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(vkms_config_valid_plane_rotation);
> +
>  static bool valid_planes_for_crtc(const struct vkms_config *config,
>  				  struct vkms_config_crtc *crtc_cfg)
>  {
> @@ -333,6 +365,12 @@ static bool valid_connector_possible_encoders(const struct vkms_config *config)
>  bool vkms_config_is_valid(const struct vkms_config *config)
>  {
>  	struct vkms_config_crtc *crtc_cfg;
> +	struct vkms_config_plane *plane_cfg;
> +
> +	vkms_config_for_each_plane(config, plane_cfg) {
> +		if (!vkms_config_valid_plane_rotation(config, plane_cfg))
> +			return false;
> +	}
>  
>  	if (!valid_plane_number(config))
>  		return false;
> @@ -394,6 +432,10 @@ static int vkms_config_show(struct seq_file *m, void *data)
>  			seq_printf(m, "\tname=%s\n",
>  				   vkms_config_plane_get_name(plane_cfg) ?
>  				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));
> +			seq_printf(m, "\tdefault rotation=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_default_rotation(plane_cfg)));
>  		}
>  
>  		vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
> @@ -444,6 +486,10 @@ struct vkms_config_plane __must_check *vkms_config_create_plane(struct vkms_conf
>  	if (ret)
>  		goto cleanup_plane_cfg;
>  
> +	vkms_config_plane_set_supported_rotations(plane_cfg,
> +						  DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	vkms_config_plane_set_default_rotation(plane_cfg, DRM_MODE_ROTATE_0);
> +
>  	xa_init_flags(&plane_cfg->possible_crtcs, XA_FLAGS_ALLOC);
>  
>  	list_add_tail_rcu(&plane_cfg->link, &config->planes);
> diff --git a/drivers/gpu/drm/vkms/vkms_config.h b/drivers/gpu/drm/vkms/vkms_config.h
> index e428946cb70e..8587a4a28b19 100644
> --- a/drivers/gpu/drm/vkms/vkms_config.h
> +++ b/drivers/gpu/drm/vkms/vkms_config.h
> @@ -54,6 +54,8 @@ struct vkms_config {
>   * @type: Type of the plane. The creator of configuration needs to ensures that
>   *        at least one primary plane is present.
>   * @possible_crtcs: Array of CRTCs that can be used with this plane
> + * @default_rotation: Default rotation that should be used by this plane
> + * @supported_rotation: Rotation that this plane will support
>   * @plane: Internal usage. This pointer should never be considered as valid.
>   *         It can be used to store a temporary reference to a VKMS plane during
>   *         device creation. This pointer is not managed by the configuration and
> @@ -66,6 +68,8 @@ struct vkms_config_plane {
>  
>  	const char *name;
>  	enum drm_plane_type type;
> +	unsigned int default_rotation;
> +	unsigned int supported_rotations;
>  	struct xarray possible_crtcs;
>  	bool default_pipeline;
>  
> @@ -370,6 +374,61 @@ vkms_config_plane_set_default_pipeline(struct vkms_config_plane *plane_cfg,
>  	plane_cfg->default_pipeline = default_pipeline;
>  }
>  
> +/**
> + * vkms_config_plane_get_default_rotation() - Get the default rotation for a plane
> + * @plane_cfg: Plane to get the default rotation from
> + *
> + * Returns:
> + * The default rotation for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_default_rotation(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_set_default_rotation() - Set the default rotation for a plane
> + * @plane_cfg: Plane to set the default rotation to
> + * @default_rotation: New default rotation for the plane
> + */
> +static inline void
> +vkms_config_plane_set_default_rotation(struct vkms_config_plane *plane_cfg,
> +				       unsigned int default_rotation)
> +{
> +	plane_cfg->default_rotation = default_rotation;
> +}
> +
> +/**
> + * vkms_config_plane_get_supported_rotations() - Get the supported rotations for a plane
> + * @plane_cfg: Plane to get the supported rotations from
> + *
> + * Returns:
> + * The supported rotations for the plane.
> + */
> +static inline unsigned int
> +vkms_config_plane_get_supported_rotations(const struct vkms_config_plane *plane_cfg)
> +{
> +	return plane_cfg->supported_rotations;
> +}
> +
> +/**
> + * vkms_config_plane_set_supported_rotations() - Set the supported rotations for a plane
> + * @plane_cfg: Plane to set the supported rotations to
> + * @supported_rotations: New supported rotations for the plane
> + */
> +static inline void
> +vkms_config_plane_set_supported_rotations(struct vkms_config_plane *plane_cfg,
> +					  unsigned int supported_rotations)
> +{
> +	plane_cfg->supported_rotations = supported_rotations;
> +}
> +
> +#if IS_ENABLED(CONFIG_KUNIT)
> +bool vkms_config_valid_plane_rotation(const struct vkms_config *config,
> +				      const struct vkms_config_plane *plane_cfg);
> +#endif
> +
>  /**
>   * vkms_config_plane_set_name() - Set the plane name
>   * @plane_cfg: Plane to set the name to
> diff --git a/drivers/gpu/drm/vkms/vkms_plane.c b/drivers/gpu/drm/vkms/vkms_plane.c
> index 35aabec85b33..9545bbd1744f 100644
> --- a/drivers/gpu/drm/vkms/vkms_plane.c
> +++ b/drivers/gpu/drm/vkms/vkms_plane.c
> @@ -277,8 +277,9 @@ struct vkms_plane *vkms_plane_init(struct vkms_device *vkmsdev,
>  
>  	drm_plane_helper_add(&plane->base, &vkms_plane_helper_funcs);
>  
> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));
>  
>  	drm_plane_create_color_properties(&plane->base,
>  					  BIT(DRM_COLOR_YCBCR_BT601) |
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
