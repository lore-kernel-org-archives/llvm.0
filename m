Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138844;
	b=Wu5t0SjyY9CzP5ALKHlGDHFi59sfFCAnG+QnBGgh0uCNQNQT5XGEFsdvm9s+FuE6aQcb
	 ++l3Zy5mWITD+9ss3CC5d2UcRcIDHVsNOYZD+6WKmY4pDhJ418i9L2idETj52IrP5J+Of
	 ijWQ+pKeNKAuukacxiX+y/mgruD842Q+2PWZKjeIKnBXg15mwrLEvh4x0S2IT7SMKzj6a
	 xqmVFPYfmUe5sosU368HcRDNsfgeNxOj95gpxKFUKkdnJmTCkWRYXsIB1YD2THV9ctday
	 iEouyC/w3p26McLL+lIfzR3+C0es81+upvxUg76FOtTAlL17d0JRLe/9MVU4gLVuT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
	b=2RAQgV9Z1i+r8TpPeZXO1siecyL37JXoY1aR6bqp0g6mk1/j76bt1T0jUVnVEgbEhlXz
	 MDUOeFZiz3ThJuqCFn+WLTgD93qLVA0savnhZ8RKvnIv9o9YKUdaqE+IQGIqYkgOyUU7H
	 RbqvPKK+GKgU2xiIbGyZCT56iJ6O6q1Ax3ADYGvfAecD9Yea0GWhnqGb1xibHK5alc1bQ
	 ZfMCPgUIayRe8azby9OARtOWswIwDnGeVirzAgnR6YMHXCoWzYfF2Ojj+NZnW7IrmihoB
	 dusASwa0SCvpIoP9jdDex34o2/CbmI9JTMrJ2iX03DlBRFdNUsCOXKF2svDNdnPUTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xME2BMX1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C65606A684
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 15:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C65606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xME2BMX1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso146828925e9.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 07:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138843; x=1796743643; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
        b=xME2BMX1L7bnukLdg+PCCxINeM24VEz9tXYUYFsDXGU+J2kYBKmmSGx77iQnQuxMsB
         +rX8yBzVqBMXMO4LiPs9EY9qXC6EnSY7XqUHaPH7B0Niha/yInKy5fh1iLTLmxwxsoHx
         2Y8FFwiXt6FZ5FD4OjUfijcyucKXtKdzKEEs0smKNKW7SmqO2sXjvLMrjUPJ8lKW+qEV
         sP72YxTUdCjhfUjGbnx/fNwytbDNOpe/lei5hJgG2mnvSjBv9Gf0Uehm+kYdQnJU36Pn
         gh1Hj6EyHY8KVJnsblZer/+KQCvJniwG+HKU6hnlM8FtjMtzC7kLxP15TbqCjSOPt4pF
         d/OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138843; x=1796743643;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g9EsOtK6FZkC6gV8rd00/FvsyB8EgIOdF3tbQT6i/+o=;
        b=e3nJLZTZXynQmUWg9QXrcMcS0QHyPsaDdvR1h0cOTGKYsBu44ADVybqRYJUTY/V3p4
         mz7oDVz5z4fdzt6d0xHa8xTvj64Jt/UGFIjrjZ4Qhoqs/Q6D80KdO0Zl8K9wZIdcujIu
         8WhuoOQ5sYl36q49qYadkk3vs9BWA4SwHjVoTFhL5SAdJ7rlJ/0+lFcntyxnX9rvP4Mk
         vX5ru7Mlo0F+EcoQj7VTKMizw9tprfImX98wEaSRiUIK5g/WgIglEyCEHJPExJL+CO1j
         w94HetD4plOUzI4QFK8u/hXZutfAsosEW6kq/nrmp1yPWXAEsBorEcKHahuqOwkezTx3
         tH/A==
X-Forwarded-Encrypted: i=1; AL+hErGVfS7po52DW8cYQ8hTSO90uFgneh0SWab2uMdb+0+vSNNxW27jWIl9a81emKfFWC4q44FS@lists.linux.dev
X-Gm-Message-State: APuU4Z+EssD3d+D/CeNhkulfrQ4c+6C/e/Py/LQS19jNCI6vHN7p5d1f
	Ki0J5Nv13TX9++4g2p8LnDmFs2zg9Pz+tp/SMSt7Cct0ds8U5ERantF6
X-Gm-Gg: AZFdTZcf+JAhKHRB6I9QfKjON4uJk1mxEhOeF6juqcqbY2eBTrurwxKSDeoic0Im41/
	rKMxHicjmlaAxJjVwJE5WJDPqKebVtVVg3M60pKY6AjFngvM1U1hDYpiOKgkL5AaXwt89RFVX9U
	qena+kbkN3tbhL9v9ISdJU5KK9GbxQloY6/O8DJCY71F19ECBTn5ToY9vme1AirDeJiNb07zFsE
	bvKXi+mO8IPBSPwtP/Wecd5hatCWKRUgMH2Zkw/W39uid4NI3ilJO3PtN4uNtWXFKt1Rx+3X6tp
	6vxueohWaCdAPRwjf71dmkecbhCWXW2KuzTEXqtzzssmBMYnQBKORLaIvJ/jhyhmeDhs7Aimvht
	ElkVGKrVf851U+hcegPe/42/Y7ao18BC+jE7z51ew8A0iWNapmNG6kIwMPp45lUn2sMsQenDFJc
	gqAE1PvE5jVAqadOhOXTWkhGarFR0NynGRy6a/mY1ls8m+H1xewb7fPTlqUwaBerUnBsPcvUZeB
	LxQbXIKzQ0dCI7thCYYFV+otIz4mvWNkPNE0Oy2InPIBVp1d8dOgCSYP2NZb8a2gMfLrNPxMgQz
	imD8CQnWk/ffcc1QqUstWyOxUJZfr2A=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bb88819940mr872827585e9.30.1796138842849;
        Tue, 01 Dec 2026 07:27:22 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1366540335e9.0.2026.12.01.07.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:27:22 -0800 (PST)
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
Subject: Re: [PATCH v7 20/43] drm/vkms: Introduce configfs for plane rotation
Date: Tue,  1 Dec 2026 16:27:10 +0100
Message-ID: <aw7nQu7k8VyF426n@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-20-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com> <20261126-vkms-all-config-v7-20-21194cda2468@bootlin.com>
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

On Thu, Nov 26, 2026 at 12:29:03PM +0100, Louis Chauvet wrote:
> To allows the userspace to test many hardware configurations, introduce a
> new interface to configure the available rotation per planes. VKMS
> supports any rotation and reflection, so the userspace can choose any
> combination.
> 
> The supported rotations are configured by writing a rotation bitmask to
> the file `supported_rotations` and the default rotation is chosen by
> writing a rotation bitmask to `default_rotation`.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  Documentation/ABI/testing/configfs-vkms | 19 ++++++++
>  Documentation/gpu/vkms.rst              |  7 ++-
>  drivers/gpu/drm/vkms/vkms_configfs.c    | 84 +++++++++++++++++++++++++++++++++
>  3 files changed, 109 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
> index 55e4183046ec..07ebb797617d 100644
> --- a/Documentation/ABI/testing/configfs-vkms
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -108,6 +108,25 @@ Description:
>  	Plane type. Possible values: 0 - overlay, 1 - primary,
>  	2 - cursor.
>  
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/supported_rotations
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Available rotations for the plane, as a bitmask:
> +	0x01 - no rotation, 0x02 - rotate 90°, 0x04 - rotate 180°,
> +	0x08 - rotate 270°, 0x10 - reflect x, 0x20 - reflect y.
> +	The value may be written in decimal or hexadecimal (with
> +	a 0x prefix) and is read back as a decimal number.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/default_rotation
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Default rotation presented to userspace, using the same
> +	bit values as supported_rotations. The value must contain
> +	exactly one rotation bit; reflection bits may be set in
> +	addition.
> +
>  What:		/sys/kernel/config/vkms/<device>/planes/<plane>/possible_crtcs
>  Date:		Nov 2025
>  Contact:	dri-devel@lists.freedesktop.org
> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index 1e79e62a6bc4..610305483716 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst
> @@ -87,10 +87,15 @@ Start by creating one or more planes::
>  
>    sudo mkdir /config/vkms/my-vkms/planes/plane0
>  
> -Planes have 1 configurable attribute:
> +Planes have 3 configurable attributes:
>  
>  - type: Plane type: 0 overlay, 1 primary, 2 cursor (same values as those
>    exposed by the "type" property of a plane)
> +- supported_rotations: Available rotation for a plane, as a bitmask: 0x01 no rotation,
> +  0x02 rotate 90°, 0x04 rotate 180°, 0x08 rotate 270°, 0x10 reflect x, 0x20 reflect y
> +  (same values as those exposed by the "rotation" property of a plane)
> +- default_rotation: Default rotation presented to the userspace, same values as
> +  supported_rotations.
>  
>  Continue by creating one or more CRTCs::
>  
> diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
> index bbfc0c8a922c..5c62797627c1 100644
> --- a/drivers/gpu/drm/vkms/vkms_configfs.c
> +++ b/drivers/gpu/drm/vkms/vkms_configfs.c
> @@ -322,10 +322,94 @@ static ssize_t plane_type_store(struct config_item *item, const char *page,
>  	return (ssize_t)count;
>  }
>  
> +static ssize_t plane_supported_rotations_show(struct config_item *item, char *page)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	unsigned int plane_supported_rotations;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock)
> +		plane_supported_rotations = vkms_config_plane_get_supported_rotations(plane->config);
> +
> +	return sprintf(page, "%u\n", plane_supported_rotations);
> +}
> +
> +static ssize_t plane_supported_rotations_store(struct config_item *item,
> +					       const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	int ret;
> +	unsigned int val = 0;
> +
> +	ret = kstrtouint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	/* Should be a supported value */
> +	if (val & ~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK))
> +		return -EINVAL;
> +	/* Should at least provide one rotation */
> +	if (!(val & DRM_MODE_ROTATE_MASK))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_supported_rotations(plane->config, val);
> +	}
> +
> +	return count;
> +}
> +
> +static ssize_t plane_default_rotation_show(struct config_item *item, char *page)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	unsigned int plane_default_rotation;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		plane_default_rotation = vkms_config_plane_get_default_rotation(plane->config);
> +	}
> +
> +	return sprintf(page, "%u\n", plane_default_rotation);
> +}
> +
> +static ssize_t plane_default_rotation_store(struct config_item *item,
> +					    const char *page, size_t count)
> +{
> +	struct vkms_configfs_plane *plane = plane_item_to_vkms_configfs_plane(item);
> +	int ret;
> +	unsigned int val = 0;
> +
> +	ret = kstrtouint(page, 0, &val);
> +	if (ret)
> +		return ret;
> +
> +	/* Should be a supported value */
> +	if (val & ~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK))
> +		return -EINVAL;
> +
> +	/* Should contain exactly one rotation */
> +	if (!is_power_of_2(val & DRM_MODE_ROTATE_MASK))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &plane->dev->config->lock) {
> +		if (plane->dev->enabled)
> +			return -EBUSY;
> +
> +		vkms_config_plane_set_default_rotation(plane->config, val);
> +	}
> +
> +	return count;
> +}
> +
>  CONFIGFS_ATTR(plane_, type);
> +CONFIGFS_ATTR(plane_, supported_rotations);
> +CONFIGFS_ATTR(plane_, default_rotation);
>  
>  static struct configfs_attribute *plane_item_attrs[] = {
>  	&plane_attr_type,
> +	&plane_attr_supported_rotations,
> +	&plane_attr_default_rotation,
>  	NULL,
>  };
>  
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
