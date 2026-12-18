Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621523;
	b=fxngMW+6JEC8Apu2/XrCw4ZSV5yHjelMAdvElOR6OEO3BXg8rVoPOwAMni4a/2sTTdd6
	 m58Sb/NvfRx33dDLh8iaRoaJf/hVPvQ0VCoUf2dPTkEPhzOWVDcihumzKYxU+h/weZto+
	 86BUouoSt8iGXi80PbA2+/7ID9XX1B4zl5L87m2g/LP405nr1awokOmKJ+93WfnnQWh7n
	 HiwYRHIJev+R8XZ5kJLtxE5e+h7jL4wkIA+cWUD1RGnDXn6VaBSRS1XelaoboNFfTzkTX
	 hvig9erohNYjjrmsOW8gXllbDN8WeO95wi1QO29nyaA3PHTJzpnuVBiroqQ0Si5+Oxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
	b=sX4p+AswVZgERfO67S5WOBd5anbtYKewSGvCMa1SwGSXHadaQhVYqEFnX8OJLgGXY1p4
	 JwIOmmUO7Mv5STTzc7DYRNsVhe+q9FpiNKVT+2/l1Casr8x0I33c+DPmQI1UdAMEgWLgh
	 8z4Xd4nw68k99HUqi2PmwghDZLtccbflsS21flf1XRL3ho3PYQV2tNHZtHiQw03IaPkHY
	 JPc9wsHFfakPz+zOu8Dk56iOd8U/jxY1qf98PlqmFvZ+OM2Q1ESPzjSgpj98ZXVjiw+jE
	 oc9hNCc0mktN8f68IMEC2GpQFsX8z5H9TXIQSe2yQfriBe7cWp73MVQXZ/KnXLDo8Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kGhLKvob;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127AB606A334
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127AB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kGhLKvob
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56031b4d70eso18661071cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621522; cv=none;
        d=google.com; s=arc-20260327;
        b=CQaHdfex0G0qTNtDu2s1Lniwfg18bbc2NOvxlYYuUgKc35VC9hoZdXMhGrHPmmrF9h
         8fp6bj3wSZD8yOb1Hzawn2A96fQMmgsRiAVG9qkBZVFViJkDYVkPFXdKbMPKBjGWoows
         AghEZJ8Pc5aNH4ChSxPLP+V44kGjwjqJd5VGbBoqLCbZS0AIxzPirtWtyn6ntOp+sZEh
         NTApFhHFK+KQSiFNkDFXFC+ZBMnS4d0Wd4xOpqdpfzNbWxPfdx4gjR+Slf4A+s6FTTgQ
         A4Z03i6+7XlqVbOcoRY1y0xjs8DnDsAQqXa7rnEJLeyxU010xzvwDIPKaZ5GJSHDqhK2
         KtGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
        fh=mySJ8bN9BzD11Pd+Cb6fdvYBR9IWH1qAPgaVz15JljM=;
        b=sCKeZYvamGose2aOMiHcoLK9R4O3NMEeR6TObD9Yz6mCmyg7QjxbByb23kdTeg7+7g
         2oxxcC5AqEK+o9fjlYhLbp+DxKaG/j8gGrATL1NVO6meOdOsaxjt9WrQMAnMYaKP875w
         VucsgHJJbZbpoAdAhHG7LGVpC8nFXgh/pnOyoflZwz7hElwb2QonCIfRQsM9iMZ3b3PJ
         S5Uos9PiFywUvjS2JZQpg6xWTwfjPbTdV7mBRgACF8i4NZghFwPbDYYqBd4deewAwPaz
         0lWi7M5ardjQSTz602ljzvsuGX3183y7HeCFT7FGs/Pr8ehSEiGxizjjlEIAZkJBtaXS
         I90A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621522; x=1798226322; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
        b=kGhLKvobY8TyH4eCFh+6Q3+mhIi/kBjLn20aptxhL6ifSo+50hT+XUy6r9BeVu7yCl
         H6yq07BCNo3pbaziG0dlzDRZT+BaX7KLh1F+XvN+NblXY37dkgHAhFAj4eNrtnVe4uW1
         wVUyLXamVwnVKMst4fUUB+Tr2uro3lmDQ8CGuJZ6Hu/OVi46U3RPdld5/91QrpFYtf86
         DfBRcDUPxf8XTxeJhLgGFqjbF3oi9c5KurzdvjHnsuJzt78txapiBWPlCOyieAWTWMx+
         oF4aW7abiLENcxEHXBwPrsC35FAfIR9cj0ZAdTHyf32EVwKEmJasH7IRHwQVrW1uVZgm
         S9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621522; x=1798226322;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
        b=Wgqvh2tBvwJedjs6H58DpPYdssqmosqQ6EUJOT2KGZYRLmlnFjhFlb6+DBTO2di7LJ
         m5eKqD4067nYCZUkSv7upq09iEeeLwbuQFGTJxwHIKdq9XuZEFD5Cq/uAeDclMhwx97Z
         14oDMB270+V2rsHsOXzVA6Xul5Qc+6WSHTTdb5MartFy5b5nmBv2pnNzVW/R/9GlIfOV
         9cvLk6x8CGR6i4a8CYyieBfGMYf9Dkjoce0707qcNGXb2Df97Z74n0J4SpgKy7t0Vx/J
         nGlQlbuepaXRsTkv/wuD3e7f9J0M+FfXxQfvAVuTKynRl3P8VwsFmdXpHkdqNvkgbSXG
         5n9g==
X-Forwarded-Encrypted: i=1; AL+hErG8LVS06VWGzXf+RtH/v8ifwBALZ0naori7LA8VJPnb4IWrKBdRb2TmijERtGpfBQ/M/C48@lists.linux.dev
X-Gm-Message-State: AB4q+uH+5p671KmXPawhS/dT7kADbVN77WtaSy4PsXy95mFYMlIhV+zi
	dmbdgkvpeo3reknfUZElMSsGAF3ulsMYo7KiPPgzfV8rbWIHo5fG5JRqhNujaPFGNfm1kXuk+ne
	9d1NW/0A4UTctetcoXPk0gAxXig5MqVHGlOtHUdR9
X-Gm-Gg: AZFdTZeFr4TTzXSqhOQIZT0Ufbt4GnPnTX1v3DF+i6RpUqoOLaYUxa8011uI3tEKJWM
	ZFmOaC1h8mP0LeQqiL32zC57C2VgmMpGxhD+7aIssGZ4mxIAuHHuQODmqN++/qv+jeeGmNphnQ5
	yphAun683cNm4XDoHdWIxjv6fuCUhZ3y08puxtqXHw92YOF74Z8p9bipwPObkzGpDO4+8NP/7mz
	lsY+Li/Gie1uMd2yRfR+Ooj42jWhoaFuYEvXe4/Noiwc21ABeLzuvvzQw1m+5Syy8lKGKISkiVG
	gOgOBZ/O/l51zXHERQcfwNJqkI3WRaXmBO7ekvPZ5hq0Fxu658VOrid7z74TAIs2OIV5uBxDvCc
	66fhkfMSuE7dklJmLcGgn5mGiLwDoleozexE2jk/Aeqwm74nPXlnP0jQ7jFROiqtcA1rEKlTGEp
	8fUkel0cs5fA==
X-Received: by 2002:ac8:5e0a:0:b0:55e:b046:c6a9 with SMTP id
 d75a77b69052e-56050b270dfmr110280171cf.77.1797621520937; Fri, 18 Dec 2026
 11:18:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:39 -0800
In-Reply-To: <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:39 -0800
X-Gm-Features: Aa3M54r4mp33SvQ_3F1AjxqFzFv06lK5FV2ww5FRH7obl3t4lZD_UuYPsMDzvJE
Message-ID: <CAC0gqY4UTu-8tnRA+T39RLC=qh-VPYVW8mdr=VHhdhnrDAgrNg@mail.gmail.com>
Subject: Re: [PATCH v8 37/42] drm/vkms: Store the enabled/disabled status for connector
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:26 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static inline bool
> +vkms_config_connector_is_enabled(const struct vkms_config_connector *connector_cfg)
> +{
> +	return connector_cfg->enabled;
> +}

Notice that patch 40 adds a separate `connector_is_enabled()` helper
returning `!dynamic || (dynamic && enabled)`, because static connectors are
supposed to always be enabled, while other callers still check raw
`connector_cfg->enabled` or `vkms_config_connector_is_enabled()`.

Defining `vkms_config_connector_is_enabled()` itself as
`!connector_cfg->dynamic || connector_cfg->enabled` (or forbidding
`enabled=0` when `!dynamic`) prevents those two meanings from drifting
apart in patches 40 and 41.

Thanks,
Mark
