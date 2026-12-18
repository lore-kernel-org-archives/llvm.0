Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621420;
	b=amnnihpKTdhl6zFEhIXtdLPkK/rAcn2UKhkPuebLoXgVqgqDXQ+4r/Moudl+jZuDxOOW
	 TnIHG/fNOzoHV1Q81apd2JFSxOuu0mTIEazNcu6FjEhNYijty92I6wH/DKwVXut1OSZ57
	 YoshxakeQXvdvQ0Nx10NbPHgmJn1/sGZZukFTN2SBC6mv1FjINhoyc1zFO24cIH8r5PTB
	 Ytnvx7+uuVMjo7+76fK7Ryi0sNLWsn9IOK6AACry9RV9Wao7k1U9SwH/kz6f1+BbWc00e
	 s/RgqJ+ss78CI4cFyDimgOI2eSDCQl93bnZa87/2QlE0CZ3mE3r9GJpAbAL3E0gzKcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
	b=ym8lxXcj16cNtTt39FaNGfmQLD9rSfLeLQoLG9JoEaIOgg6mPRJNhQr5QMVfQDaGKPog
	 7oJztn7z1S6yVDL4dauMzSVXsCPFnrmDLASbzksymOdxMWuqt23aJIVkZvIfHhTItjKYy
	 vhasGj/trDpTqinCW8h2NPI+cZXpn78Ihrr3qWZCnnKM6wT/lw5LBgf47JsokvAsr5uq8
	 D8bqNGXgvu1aXqW9+Vj25mKDu5bVz2IQkuZEqnIVFfmUiISSshJPwCD/96nuylTdkjMY4
	 KdCTcwYndnJ4YaPl0+rtFphdraGLPNnc0sraZ6VTmiLvG1wQwMD4qUm5NOBho6ezLRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4x0cRWq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A50C606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A50C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4x0cRWq
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5603e0fe3bcso24046701cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621418; cv=none;
        d=google.com; s=arc-20260327;
        b=jmbWwqWExN3BHRSCioBx007Me6deYxX9oosj1Nxm1Pkl6C9mLgtMcBPsIdz5f1y+Jp
         0y2P08lKJYxtheO7XVkODwBd5X0DPAuFfCUF3ylD8TOvht0e+23sDrLjhG81keV2gnPh
         pq9ZJDKGC8FJozYblLH1FN63fjB586uVAU2FG5B/ocuk77u4D57+Nn5hl5IdaivxYRHy
         MwExqZOCcw3ZnHSDOfbgOoPLOBYYU1KSfHZI8JurLgvokJ/t10ImRJ0SeIQU6zn3PCuu
         Ziath2jsWyKvZlMnltqebVNThIrIHlBdkPFj083Gn5UVuw6kueYnezmQCBWDY9aTE8F1
         wY4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        fh=PfCXsMopgJPtuSzj2y0itSkkyuS4fZlv5m8AIFoy8TI=;
        b=iiNYBgbqrKyD2apJDoD97NRnm7Uyiek/HBAo3HJK35qLUovJASaJQJLsUCIvAnnLhx
         ZNHDN4IVGw+WW7gzbHBUcU6/K7BmQtKTkebn6EEuFEFmgzvdaswacprD8Jh/I+Sxi+jU
         CLeK9Zz5OYnj6RKNzZSnh2KBtUDCeaTquvH3FXw2zEJaEpt1sgINiq+ZGwBmJb6TFjjG
         p2juPkEOsaiR5uOp5jUuR4I6MGGG71wpAFpDVHc//tLUuj3/VhMRlqeLyJ24bnnRRPgS
         n/KeyDbnduUQE4IbSMmYOJgyUpcyT0dGHB49jbX6YJxbS9r6qIKhWuJ+W+2PhfsMfVoQ
         Kq9Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621418; x=1798226218; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        b=R4x0cRWq9c+T3TPawTTD4/efJ0/WVh2+gkkyIKQI3NndgaCE1KiRt9XDF5eX5NMp6G
         7+NtUG4iVIhYCPpmgSTsNzDzpud5KKYyEa0cgm6ygu4ufLN8KnxqsZV24KAOnz8PbaU1
         R3Y7jGpvXqtkEtczv5XIghNnPseDMcDGksV9K6Bs5WQjGYvr7kOasyb1dRpL/xZMzXQC
         LK+FOmHwOk1XrLYnVfKpEzbh/ZBdi8e3RHzbSaGEjHbKmONma9jQCF+nkf4uz1gvVlGr
         DT4ZyqKkqYQsunt2qRvCTX2seZfhL0bWBuPmbLAsIe4C8F3qCZBZAHOQhR/nzn+P2BTG
         r83A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621418; x=1798226218;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        b=TUSq8LnU5VoP8qixuyeMWhwKjVv+9O+eoaruRSPZcZIcHEUUV+uYYzmVgbMZiKqdfZ
         ZFZpGQmGNkxvhV5W8LoVO5ZKpjQG0HL9caR8RJoVR51Vv9Q2OgDUa44CnbmVfvGL7tnx
         +Ir3R1O1lvw3fpkbOC03Z3ginAoTKDnbMHwVvglZ9eHdcAwpnDhPgeZbdoveOMSci7Ra
         LAt/8sLxrbuscvgkjZW/KI9k5XBXf86SpRrAa1eK8h+whKeOgUMbPoUcpsva+6Rh/jtC
         Y2n5h7kpTS5h927FbhWStLWT2aAw6ft+keH42kPle8a8Mj6DuwdVPgkQgFE4UtfO/32N
         SH+A==
X-Forwarded-Encrypted: i=1; AL+hErFKSucutYmiQkl9pq2Bkalma0uyAoVsveIifSmR9Zg/cxSy0qN9/OSJ1fOZd706jBsNfWFS@lists.linux.dev
X-Gm-Message-State: AB4q+uFOMq6nqP5QfyRpdVJFgQJ6rVKSzFjAwFkooOY6qEee2igED3T0
	mmXlzA4FT3HtJ1WaWwVJfeuuAYcKums7IaXpgH2gHt9IbStt+e+ih3d9TQnMM9IaERRCBrzx/ut
	JvsrqG1FDYMJrRb0vNZkzZ4we/A4/k1rtyZXflVuw
X-Gm-Gg: AZFdTZeB0dwwJU0HIHlFFCtMEcmyyZe3P0OCNt0+RuL42tW3hpIqlqSabBTZRaJONcq
	GNJ/cPVMZU37CpF7IdVUDKg4E0Kx76o2Hrv8y1/1g7+DDsg7Nce7iSqmpKtkRYdBbjro4mRIDen
	nYdlZuzl3053LjAIjM6bPwqXuOHwTSiG1cOkbuPWz5sblGxWtlkTj5mGMp8qtwf73625/KJxjsk
	n9ZYp3bw1RIe2Q9hA2TIfZ/HGtKQ7lqtHP3xaffFaMON/ZQBacdgIIJzDdeg7PkU3f1ac5MSIxL
	ojRcDNc90j+rBJnlUI+gKCSzs9KsktGr59dVpYbTk4fqQ5DamQLpquYIGWUeNYzh/F5c+OXW37P
	wgq1Rfhy68LaJY+e686X9eQSsEfArNookaI2u4M31hEYufIMVNpJcGsjstWQ0dHgk6/NQZGYTAV
	JuxwpoyMXP0A==
X-Received: by 2002:a05:622a:313:b0:55b:90c0:69f4 with SMTP id
 d75a77b69052e-5605d04b90bmr52664641cf.65.1797621417968; Fri, 18 Dec 2026
 11:16:57 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:56 -0800
In-Reply-To: <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:56 -0800
X-Gm-Features: Aa3M54rP3SZwdsao0YfnYabRF405i_aLh8SqOGTq8iOe_7fStgkEt7_yI3Dj8zk
Message-ID: <CAC0gqY4w_uVyfXBUW97pPYi8nWw7uw3FxSmBQtA5-b4PPMQe4g@mail.gmail.com>
Subject: Re: [PATCH v8 17/42] drm/vkms: Introduce config for plane rotation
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

On Fri, Dec 18, 2026 at 19:28:06 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {

vkms_config_valid_plane_rotation() does not reject unknown upper bits
(`~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK)`), so C API callers can
pass validation with invalid bits set and then fail inside
drm_plane_create_rotation_property().

> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));

Please check and propagate the return value of
drm_plane_create_rotation_property().

> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));

DRM_ROTATION_FMT_ARGS() evaluates its argument 7 times; if
vkms_config_show() stays under RCU without config->lock, load each mask
into a local variable once first.

Nit: adding a case with reflection bits set in default_rotation (such as
DRM_MODE_ROTATE_90 | DRM_MODE_REFLECT_X) to
vkms_config_test_valid_plane_rotations() would cover that path too.

Thanks,
Mark
