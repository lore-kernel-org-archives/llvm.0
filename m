Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145828;
	b=M96omXkZXNEc9GWP/eN/yykIcJ5vFyYcyjfVugNihYViaFxNBrwJtk3jpBVUqg87wpZc
	 W6k0OqzagDN1KZ30TCdOx65mmR+aX4ej4tIHdbHBjUkmtJ59t8Y1AdfAWkcFuVTKROCkY
	 3sasyDY3I+9x3W4RD8f11tNsIsi0sim4S8BngeRs7tXObIQ6LIK15mQ7r0DWhOEuI5NsQ
	 RUHA+5B2KQkw/hS18W4BrnksdHYV7edkjqH6QFCKm7BQU0kiNWAbodWWlIKemWCYo720j
	 99TE51dBix8y7Z+KXkMHf1gyV3/golhPwTJNqMr4qqU6fIYmHvghvKXqLjgXxbjZKPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
	b=4s+G4OpvZUxx0QRxo+xXayDsWdRnXZGT4raMYaZZUnmEb+37NWYFythizTy/FHaYlLyV
	 X8TwzzW1uhZ1gSkFCTsZrodxqeo/YPKJ55RRBtiunwUWaMrOQvx+McwLnAszBd3VN764w
	 ey6GZgWhXcTYOWd3MJi8jel/R7LVV953JljdnlcHHAu0pwOAKVLt89auZn/o7kNnjl8ls
	 kUqkRnptGgCJBBbaXz9hjK6tGU5/8bCVXQdlnLN0VXYNhD1SMAETdPcr+sYfC041Zj4Fu
	 0JO4ORjQ5d6ib6fPldVHOOOE9mivQorv0tvsx/9lZGakuldLiIviKBYN2fISzSuaGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZdGH0hs;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DCD606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DCD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZdGH0hs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8150991f8f.3
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796145826; x=1796750626; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
        b=KZdGH0hsDggr6f26+5Wbm3ap1BBPYv+/jIx2sv2U+6ijDxtAPU30gwGDDRv2cN5gYq
         ZrIen1JUYrxz4s+53FhIrboNLUWaiQi3XrofNm6FmTk5pZ81cAqjDGkcqkTveM6JEq2B
         fSa1QPrP03iwMavH068g2ZET2kMesgDc9B0NTUfZ+3ozlv0USKJtk+pxDJwyXPs/kSU+
         e1ZV1tCNK3qYMtQMuqbNIyQHlA/1cQAvLRhfH4oGv8xx3X0sesq5TMoNn9SXRDoO5QA6
         qtgwCcxEqdbNuFsoqh7TCxZu6io71I46mR7qDkgO/NaaMdU0PMDo5BbVlHA3Kt2ppjfu
         A9fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145826; x=1796750626;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ob6MqaiijXECCS7ckQZVTDfXkoEoyknelg1l+pL/WY=;
        b=JMnpzxU3eiTXCuaIiZsn2wK2Vrm7yzRlEib9Cf19NoBX12S8FJO1anGKrpJ1/En3y9
         Cn29xPOi/ReCDWAaHV386dQu2TXn3DhFPIR+6v1igWY2/zk6bWYLO1FFirOTwJWMzpVj
         ruxnHroANAzeZPK7InSnM4oSmJJYCkkQe2W6kRsd3fxL7+UFSen+eYW/UE+DLFyeZB3I
         rti+OkvOk83fTXb0fx8ttSlaho1ybqUV9gbC4Fs0HKMBLIODnDx5DBF0wPtyKNDdLun3
         KC/OHWKph2kgNW/DaWod6dl+SiJAfAoQDoIDt4yZUs2r4QVHk9jjZzFlwZ69eyxNshvO
         VXcw==
X-Forwarded-Encrypted: i=1; AL+hErHWXleFo+8UW4edEiXpoiTB7Y+47UVHZGZMw+9pvCDJJ/OMeqrvrU+nFfunt2UuUVrsHJ13@lists.linux.dev
X-Gm-Message-State: APuU4Z+bekZPSw3nr0m4XzHcJnOYJIouSMiXQ74x3vPY8BfUrgebrHUQ
	CCnyQtfa6rmQsiVhgkipQyzHbNkLbJG7YnQqq4qoQkvEx3hzChML/oNy
X-Gm-Gg: AZFdTZdWTJJEhlLCGoYgxy020wS+rLScjMKIGGsaN6M6rFW4ndYcWpcvVjKk0l7Rkmc
	9DtGZJ4RGQjItWu0+bnDmuIrLZ+fBjt/VubocWAzy1bOLya/OpC8uKLwXSZTYNry2NcxD6u/sdm
	2TvKTvxCDxAsjjUAkzrFxXk1LMdXizO4o3VHu/2H9dEzoTSZFPVCko+kwM5ueOjSKnJX5ngIwXA
	LkwnzHcuHDaeXxqBJ0Omflq2c3yNQ2hygywN7vAbWoyoFYUR0zcWW+cNYNbcNxfQBawO071+UOU
	w7omym42sXRSrIVc+N/BzxH9BAYO/du9TKkSoYA47l62NsffmkXW7xv4qeX2gr3QyE/uqDlkeAA
	N2SaQohQCX496c6wSLvbXYiNI5tg92ZXskWYlldeHcNrIBoPP0zk6MFF5mJLbWoHTzlvHmKVgxb
	nKL4n5lLxlpbWlRJkV8sMK43/Nu/BkzqzT6YMPgJ1pb+m9jMBofDBvPUn1kAONYSn36vbI716p0
	H2UL/QKcLbg3LV8Js9lQ60zODwQPmEYoKSlVnhrBOKteTv8FM4dOCpQfopBi3ZRGm2vA7P5609Y
	IkCOTuEmSIlWPx4ZFoIhit8OtdZ5QvU=
X-Received: by 2002:a05:6000:26ca:b0:48d:f14a:9188 with SMTP id ffacd0b85a97d-4abb0f3c225mr69860417f8f.17.1796145826444;
        Tue, 01 Dec 2026 09:23:46 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm82592970f8f.14.2026.12.01.09.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:45 -0800 (PST)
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
Subject: Re: [PATCH v7 27/43] drm/vkms: Properly render plane using their zpos
Date: Tue,  1 Dec 2026 18:23:31 +0100
Message-ID: <aw8CiCRgYd-KVyL9@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-27-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-27-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:10PM +0100, Louis Chauvet wrote:
> Currently planes are rendered in creation order. This is not an issue, but
> with the introduction of new zpos configuration, it is required to
> properly render planes.
> 
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  drivers/gpu/drm/vkms/vkms_composer.c | 15 ++++++++++++---
>  drivers/gpu/drm/vkms/vkms_crtc.c     | 16 ++++++++--------
>  drivers/gpu/drm/vkms/vkms_drv.c      |  2 ++
>  3 files changed, 22 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
> index 7a6a7875520c..4ccca8bd0c5c 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -592,7 +592,8 @@ static void blend(struct vkms_writeback_job *wb,
>  
>  		/* The active planes are composed associatively in z-order. */
>  		for (size_t i = 0; i < n_active_planes; i++) {
> -			blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
> +			if (plane[i])
> +				blend_line(plane[i], y, crtc_x_limit, stage_buffer, output_buffer);
>  		}
>  
>  		apply_lut(crtc_state, output_buffer);
> @@ -610,9 +611,13 @@ static int check_format_funcs(struct vkms_crtc_state *crtc_state,
>  	struct vkms_plane_state **planes = crtc_state->active_planes;
>  	u32 n_active_planes = crtc_state->num_active_planes;
>  
> -	for (size_t i = 0; i < n_active_planes; i++)
> +	for (size_t i = 0; i < n_active_planes; i++) {
> +		/* Invisible planes are stored as NULL entries */
> +		if (!planes[i])
> +			continue;
>  		if (!planes[i]->pixel_read_line)
>  			return -1;
> +	}
>  
>  	if (active_wb && !active_wb->pixel_write)
>  		return -1;
> @@ -625,9 +630,13 @@ static int check_iosys_map(struct vkms_crtc_state *crtc_state)
>  	struct vkms_plane_state **plane_state = crtc_state->active_planes;
>  	u32 n_active_planes = crtc_state->num_active_planes;
>  
> -	for (size_t i = 0; i < n_active_planes; i++)
> +	for (size_t i = 0; i < n_active_planes; i++) {
> +		/* Invisible planes are stored as NULL entries */
> +		if (!plane_state[i])
> +			continue;
>  		if (iosys_map_is_null(&plane_state[i]->frame_info.map[0]))
>  			return -1;
> +	}
>  
>  	return 0;
>  }
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
> index 019d7bc90cdc..eaddd8b70494 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -133,9 +133,6 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
>  		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
>  		WARN_ON(!plane_state);
>  
> -		if (!plane_state->visible)
> -			continue;
> -
>  		i++;
>  	}
>  
> @@ -144,15 +141,18 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
>  		return -ENOMEM;
>  	vkms_state->num_active_planes = i;
>  
> -	i = 0;
>  	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
>  		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
>  
> +		/*
> +		 * normalized_zpos is computed by the DRM core and is unique
> +		 * in the range 0..n_planes-1: use it to index the array.
> +		 */
>  		if (!plane_state->visible)
> -			continue;
> -
> -		vkms_state->active_planes[i++] =
> -			to_vkms_plane_state(plane_state);
> +			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
> +		else
> +			vkms_state->active_planes[plane_state->normalized_zpos] =
> +				to_vkms_plane_state(plane_state);
>  	}
>  
>  	return 0;
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f73f136e5588..6c88e2a6a890 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -155,6 +155,8 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
>  	dev->mode_config.preferred_depth = 0;
>  	dev->mode_config.helper_private = &vkms_mode_config_helpers;
>  
> +	dev->mode_config.normalize_zpos = true;
> +
>  	return vkms_output_init(vkmsdev);
>  }
>  
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
