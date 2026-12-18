Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621530;
	b=M1rWjcCfSt6TUHy5PnH9koacmhA6lpGEs2/lF1YWV8HVLmDgnwNf64Fs6twQ00e8c8+z
	 iEnSREhkD/bEjubXbKp72Ql+ODJ7Mo4Trh2GtYnBJq76pm/1vsrVyDtICAlLzKU16kcnA
	 pgbOeeBC1G8QBZqAcKNDb4/2kq2I4+1sNcz56PqJZyZziJ76eqZn6yJ+ZfXXFtEvf5Uz7
	 b9D9LyYnkRxCcRy5e206IL/6YI6C0BFcTJ1By9fQPa6QtVgrPJUIuyD3ztH++PqD/hZXW
	 CL7wBhC6t0ytkdA7tyNgqEf0TlqLvzuwUBVUHTXfJdCvvEXUXQqKjtIPmG/AY8JYAOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
	b=bHPocjCikLAxn9ODpCkMr//2QWH08tPzKv1jAOqVA2YZPM8wA8DeMKMQH09J54SJRM2W
	 pGOVpZCGt0tYcnjWfJSaouO/WxcNJlnyaPLSTLm+GdOcgXtckUBV71GhIp6xpulV3tRMD
	 JXVuteOaMEHLlVsgrxl8PkSlOJBtg/x78L1IdXftnLu7wXsurFSrbC5RXHX6QFcKAhjX+
	 0AVhOuYv7lOpUD8/58u8aHluj2vbjfpV7HEaPk7QfwrEeXkLIsc1vtjIFIY6h2xA8HyhT
	 1nX8u/nf69PFZe+32HMmZYKr7zaSODRBVI1fE9R/vxyA/BxxiEZXk6cfVr1CMh5SC2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Senilt2U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E04606A331
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E04606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Senilt2U
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5364d86f7f0so28022601cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621529; cv=none;
        d=google.com; s=arc-20260327;
        b=Bbg5hLtPxbcWtOcQVG/B010HAaTCt0ugEtuqZ8DL3jNB+1YOq3W6NjSUYLPksZQYKX
         njbvbBSdTSCMzmexCbA7/y0o++lwq8LXTuf91WhzRQ7dxdtgNW9AlbWQ1U03pMamc7Ao
         FxN1pPEi4eseOh5DVbO+v3MrU1FC/OG5yS7LRWFQYvHoGCt3gl3wiWzwwWSrfD0NOxpY
         MvyymuPj50lZWjAbGupV4Y29hJUy8cufagxsV0QFYkhJMrmgowHEjdOCIQkF4aSh1JZA
         oC0srvaPUqgljOvPJUs8NQUhRo2VSj6u44ffpEvFcfU1nh3EBdyeBFsVFX2itm/kZqmp
         9Efw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        fh=vAaG3AT4XXIR7gpvf3Ds56/DuR7RbOzu3dvjTnGkR4A=;
        b=F2ZgHHXNPU4tiffbddXYxHerKK9o3exFUsvs453wDmBnlJkxFX3pOf08J7an3pA4Lu
         5T8s0VzO2SJXO0lxjc6U1KtAF98TAC61BnXttp0b+chUU/ZGL2y0sPKatC8HSLmb/jek
         sfDDwpe/onGSBJFlLty6iWHLr+4NHMozjhg+DrQGwwjoaVGTDthbBQjWlZYujOHj0Pl3
         hU/aZqJiWno941f3J29L0Fi4mM+72uCl+rXtcIH72B+RNdj235XpoTP6GpnIuj98VB2r
         exfLH4HrEPHIHlxPfI7VSEf+6O1lPqf+qxBSI6Ap7P5jo3ZML/5uoeuqSvHPO9xx4YwZ
         5LFA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621529; x=1798226329; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        b=Senilt2Un+tlYixCYntXSpBuMkj7DjrvPESACvVm7w9D9SABhu76W9syX1kaCdZy0h
         YTUJhuQMgvW9bom/HdLLtyU1YGvoF9V7MNnZT70F82pdIWvKAx1DOlxTi9dCkRRs9QgO
         FWRj4uXbaw8sIXZGPH1On5OkfmuORvePU+9QRdU5igdRuQx84AihTO2KqsNH+VryyI+2
         GwGxsSVw/QzqT26vEqI+P2OmWqXKUWhM9WdCfZUV0GK6YEZxQ1DS0UKfeg2mGZt78yr4
         QEhOqojpO72F5oYGVPcxHi6dS0X8tXEvhje/Qm6xCa8nvD2nlHsCQfH3RCSnaZb7ooDk
         z9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621529; x=1798226329;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
        b=2A6RfKT6buRnmHSw+oEZlCvlf/1e1CndXVTijng+/mCXtX92mZ4CwgbC4GNJnmMoux
         iWsKyHsYmiJ0BCkGgfEXCH4lWsYVlppqQuUxItr/aOnGwmuRfQqgFi0fCqS4uUAyLZ7T
         9htvq8gxRizfBcdOH+/Vds1uWY/bJ9NGmYHu6kSbUGYCzkd5kf+g6PTpV7qwF7hSttjt
         0qg7Uk11qzy8pcMNPO06hPHh+j7N67LPd3SYQd4iogS+ZB9esFUH++nll9HSlqxYLfpx
         XHa+TAj60uzEXpozAXTeSocqP/wRMVoGRIyoV3CTDP8dpJi/RF474BLsb9iLzyGVKtla
         7ehg==
X-Forwarded-Encrypted: i=1; AL+hErGugs1dxgim0dMG8Y2Q8P9axZyfq28tRFNZrQChL4gwZy56GX01hsOiKOc6mNvnBJzZlDdo@lists.linux.dev
X-Gm-Message-State: AB4q+uEWIUibw0xasHxZOFpv4G+3ruymsidBr9cy4lF8IYKH9rcYD7fD
	ruxr2xLfnNM8g1DbTKKPxEYLp8HhXIYLrEq+Eeg1rKn1yAUo7V3afcCh4FmAN1DuWMar7LHgwvw
	WNHPUDNARjpm/DQATQIpIwDXz244j77TrM6J2q6Ts
X-Gm-Gg: AZFdTZfAdW4Ihak1JZFhyRyCZO814BeDO0MQIHCkgVC7qDoe3mdRXN8PDeYuw8/BNRb
	hoBee/Q8qh76QjI/Hc5kURGeDGQ3v4dqkO6o4ugRIH9yDHkgTn9OvTqjbymd2DhpDMdms71q04O
	KCBMOUrB4sO6D7V0tCkAId3pNDE4LRZXQvxWhapxjdy2W0OR0y82kVXheLFLKG8PG/5ggTXcCBF
	RHxGSsl/1jBC+RdRAbevTOpaWWrWzXVH0US8hpK+/2kJB8FUcSuhXPL1Bp7h3AZDMvSHxnVhZgt
	JAWgUnr/UBbtNh+4QO6VlxoktXU1E4WaGoRbwaWfHUkoDjIfmE71wDpEJBgXdv2/0uaIvg/o1ci
	GLMN0UstV8YHGgWfnds0ir4xvOnD9c3WPuC/bSukn7Fbkwkn+8ct52FD2VSijKrH3Zx+K+B1pJ0
	c6nPmH0Xh9fN4=
X-Received: by 2002:a05:622a:34f:b0:55f:4ae0:e06d with SMTP id
 d75a77b69052e-56050a51608mr104998221cf.53.1797621528408; Fri, 18 Dec 2026
 11:18:48 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:47 -0800
In-Reply-To: <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:47 -0800
X-Gm-Features: Aa3M54oZWyxpDeyb4Q61oRxSR7ZVHB2wUEDVVoECuS3wtJWHzAAtUhf6kYA_0s4
Message-ID: <CAC0gqY41SBrzUXRsecdK90skeL2tj6ZnJ4XfEjHasF+tAmY0QQ@mail.gmail.com>
Subject: Re: [PATCH v8 39/42] drm/vkms: Allow to hot-add connectors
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

On Fri, Dec 18, 2026 at 19:28:28 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
> +		ret = drm_connector_dynamic_register(&connector->base);

There are several locking and lifecycle issues here:

1. Holding `mode_config.mutex` around `drm_connector_dynamic_register()`
   creates a 3-lock cycle with `connector->mutex` and sysfs/kernfs:
   `vkms_connector_hot_add()` takes `mode_config.mutex -> connector->mutex
   -> sysfs`, `drm_connector_unregister()` takes `connector->mutex ->
   kernfs_drain`, and DRM sysfs `modes_show()`/`status_store()` take
   `kernfs -> mode_config.mutex`. Since `drm_connector_dynamic_init()` does
   not expose the connector in `connector_list` or the mode-object IDR until
   `drm_connector_dynamic_register()`, dropping the `mode_config.mutex`
   guard around registration is safe and avoids the cycle.
2. `vkms_output_init()` holds `config->lock` while calling
   `vkms_connector_hot_add()`, which takes `mode_config.mutex`. That
   inverts the `mode_config.mutex -> config->lock` order taken in
   `detect()`, `get_modes()`, and `vkms_connector_hot_remove()`. Snapshot
   or collect dynamic connectors under `config->lock`, release it, and then
   call `vkms_connector_hot_add()`.
3. `vkms_connector_hot_remove()` does not call
   `drm_kms_helper_hotplug_event(dev)`. When a compositor holds an active
   atomic state referencing the connector, `drm_connector_put()` will not
   drop the refcount to 0, so `drm_connector_cleanup()` never emits a
   hotplug uevent and userspace never tears down the dead connector
   (compare `drm_dp_delayed_destroy_work()`). Also worth calling
   `drm_kms_helper_hotplug_event()` after `vkms_connector_hot_add()` so
   DRM clients like fbdev get notified.
4. `vkms_connector_dynamic_destroy()` frees `vkms_connector` without
   clearing `vkms_connector->cfg->connector = NULL`. Toggling device
   `enabled` 1 -> 0 -> 1 leaves a stale `cfg->connector` pointer (which
   becomes a UAF in patch 41's `vkms_connector_update_path_properties()`).
5. Per patch 38, please drop `vkms_connector_hot_attach_encoder()` and
   `vkms_connector_hot_detach_encoder()` (note also that the hunk in
   `vkms_configfs.c` here calls `hot_detach_encoder()` while holding
   `config->lock`, breaking bisection until patch 40).

Nit: lines 147-153 of `vkms_connector.c` in this diff accidentally
re-indent the `drm_connector_attach_colorspace_property()` error block.

Thanks,
Mark
