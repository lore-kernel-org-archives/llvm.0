Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621435;
	b=5K0jd9kKlyPDFUIiJhP1YsttcCAEBLQfFw4x5nrld9tb35w/IkrBSieR8qTv5P0f8rin
	 ZUh8zpLK48IUJ8pEgQ+/s90g6oat5d2PyBixVOoB15V2Tz81PibP/5xBxY7qGe90KEoxj
	 MI4iVM/I7aLcLiErNh26yRQhyiJ/h8bFGSW1IlNydbNCcEXraPB8ob8siB/fht+hr7ZF2
	 AGQ1W/OnP6W3sUuUYR1ehEhUfacwwfrrPdHXJF9I51Ef0t8F2NVIxu3GrkoPspwI+CF4u
	 VTib0PjAzSMIWaKMwmGrQ+imIZ59UQLUNzGEA4P7oet+mLjcMbvGLXbsjT6/kCkLZLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
	b=psojW8Fir0ssWCWVUmgje3JHDSyaQhf53xsZILFvz4BmxPMC2MicaOn5AUKnjt/JfIiR
	 qZYFBGmrHo3b7ed4q9rZ8PfbOFBZclW3uz0too/zbNTfcZ7L+fMweubUkQMCvcVQyExZc
	 LD/cN5K0uxbltn6l0E3/GEfnDAl3VuYJJvxvQ4hY136f+C/3Mr9rGSfIO2uTAsxDtOZAU
	 ZzILj9cD80HlM6BoXwwagQmjvwoZOtL7lybhQCaEaRY6cuEFWpQa+B3PNiuiWSlT2EVuu
	 yIuOE8mMoBDJibdeTsaj5Ry4Y/B2lygg32YN1xzUMbXArWcdJWfegQE6mKZ4D3k3bNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GaQbhp3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BCD606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BCD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GaQbhp3U
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eafee7931so31855971cf.3
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621434; cv=none;
        d=google.com; s=arc-20260327;
        b=AGgysGLEtrDGacecDdrzTtNaqT+4xh7uptK2j0N10p+RRab5YLmGo/YnV1RTxjZa+5
         Dp6462Ut/grfOhdFVkSmDIZlhlhxj3leNBZos0SfXG4U/6xHXz4xjfP73y10FVqhCy4p
         9sy0qwq9MadLrcBjc51RD4MqmfBBZ+BCw9F0/k9hEOxc7PRi7RbL+pG26tiXWYRDHTzH
         g2IRfooW/IM4j84yoKkOyBqE0tt3J7KOpTphmh76tw8WCXYiafWVYiawlsl1gWFD/G4G
         5Btq9hp/Md4yGhs09CKo+ZptHU9l1o2PY9TggVQI79Y1o0DYcw98GXeYA3aehtVTLSE6
         kLxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        fh=AR1fWAxCJ9x10FrSsnsbnl9YTTkx7k10/GxUC9tTwNw=;
        b=swFi2EEyW4azZgNHOhOSPvPczxNFPG2J8p1Z49GqZI2xKXFWEsn0vORPL5m9gIkqyz
         P6xSViI3GPPhc+r8uKt4KJ3KiMcEtEyyFiAp4FgSswJLYNAA7RjYAiGN4p4zRn8f0Utb
         YvLC4mqkrbBTHVBTgqFbsvQeecybzAF4BJOVmuRspVoCCf7nKPSor6VfK+N0Idc+jYJZ
         3qkK6qEbUzKdN3JOYbI/MoQ8tmJMqo3I4qT8U6Wm++boBEBR6kdg/quLDA5GHD2wXwCH
         yMlWEpz1Yjlw15z0LiBtbQU5cc9xiLx7T2vJzO+UOvG5U6txh45DXNpLRxjah6Giw19K
         5Ysw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621434; x=1798226234; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        b=GaQbhp3UNRoakdoKwC/TybPA+7QhCS6+//nzeFEdcvlLUiVRcNLsbc9UgvibmeouGd
         sn+4zCdoqIjL/Xm3hs8XANzFju89W1jhvockEB9ffR4Wt9bC9qecDtPeR9MkwHTcY37k
         4Py4pSg7UhVsWdYrufIrIolAUuS5LdYgFReS+bThfoMa4xFZJtXdP3ljUGf/sTEHXNZM
         kZ1+E8flmdD/HzbUuWvAGGQ170R+i2DmZMnL69yPZAKKcd/aH7r8gHtYeirBzGDnDfAQ
         BY9yupqSFBpaOICF6pfeTg2U13wrC+V0ME6Cu0rZH0fBrJEpuAtrzpkCBKQLI1ygLvTy
         U2Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621434; x=1798226234;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HXxH/A6ptD+8A1QQGammAgEjLfbiZuNd/Sx7OJu/cbk=;
        b=qtHTdPpqnro3zR52kZjTlUNV3o2nmpfKrZPyU0zfKCcnNgtvtp+NZwqwkyR4Nf8SfM
         Q0a24GshwKOgk0RaFRoccuCMlIyOrlRzRcACpRhitJCNILq3QKdsD7Iytfgs+I3a8egf
         gjc2Ek80fWJmeq80bY7rpIlJNqGjdjUf7EoSHvbc7SJwZTptM/ljy+NnT+OgXNhNs6Yd
         ky5NB2SxwniNE1qvLbgm1/5il5xItHxL8mn0nM8guuFkv/c8WfLmNwZ7NElAPpZu26I4
         OOQytsMRyIh4lcotcnrVFbJdkXPpmnU/Q+L3shqj1CO/CvvCwH6BoGrtRACu5penCeGT
         y9gg==
X-Forwarded-Encrypted: i=1; AL+hErFII+d6R/Q+Lo+KBH7ed20eo012LZb8j9UHy3SCvyeuz05Yk6DgxP+bdPb/f3riVjFr0aN8@lists.linux.dev
X-Gm-Message-State: AB4q+uENmWKdA9CX3olcq86hQ8xtEWVjDz6WjlK06+7wSu5ee1bHhyvw
	7DHJd7i8OjCA3DA5LSRcog2XAogsqHfIFneSBIB+/ryJ4prvzIZsdONSK46s2jJiGS62vC79kvn
	It9/gA2DoL9AWiT80epxaMGBaSCU00uae3b5rb+fX
X-Gm-Gg: AZFdTZfcCTT4zGyNNhjltFamhxQX/y55vP5AiDCB2BtyXY7TRDqnXIRV254aWQ6nTWq
	jvSRDdBfYFjEJeIVDL2CHaPnpprZsfY9d3TMyloU9AOuLnjNNExMvDnEXhqiDmvNl3eOl87PD31
	izbSf1xYdEwRaefykYqdVoJth2P6E7OwaVdn5idPqX7SOHOQ9Fa5yj1pZwJDPUTeIEUDjFjq1qZ
	N9olH9EnCIXxPHr7HoDdQKqG/DUBpW3ExdugGFbozkySUawMhnpTMVls4M6qyg/nbuBQgKnBdY1
	Ow4MFio9WSZznpERKkc1G4gYrnwKfGgKXFIVWfEZ5dIW055FxfRorb4h7WR7IC4uo3kLwXPsEoD
	55gpCtsDjGgUBP6KRlo4PbgOLTHER44SHJcaYQM9NcuqzZwMKXUkh6Hm6HoSPSyMZiv/jg2J/6u
	Vhmq8dP9Wex+anlRY+wk0X0gwFfiyKWxw=
X-Received: by 2002:ac8:5e0d:0:b0:560:52f3:4896 with SMTP id
 d75a77b69052e-56052f362a9mr105899581cf.18.1797621432621; Fri, 18 Dec 2026
 11:17:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-21-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:11 -0800
X-Gm-Features: Aa3M54rJEtOxIORyELmpfY8SqH-C-cRbSkeI_4ZF9M14r4zukzxQcJYQW_bv62A
Message-ID: <CAC0gqY6bKx1cKgLnsAi70yi-uAaPZFvMook-wSoW=3G4na8qvQ@mail.gmail.com>
Subject: Re: [PATCH v8 21/42] drm/vkms: Introduce config for plane color range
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

On Fri, Dec 18, 2026 at 19:28:10 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +bool vkms_config_valid_plane_color_range(const struct vkms_config *config,
> +					 const struct vkms_config_plane *plane_cfg)
> +{
> +	struct drm_device *dev = config->dev ? &config->dev->drm : NULL;
> +
> +	if (vkms_config_plane_get_supported_color_ranges(plane_cfg)) {
> +		if ((BIT(vkms_config_plane_get_default_color_range(plane_cfg)) &
> +		     vkms_config_plane_get_supported_color_ranges(plane_cfg)) !=
> +		    BIT(vkms_config_plane_get_default_color_range(plane_cfg))) {

Same validation and error-handling points as on patch 19: reject unknown
upper bits and check `default_color_range < DRM_COLOR_RANGE_MAX` before
`BIT(...)`, and check the return value of drm_plane_create_color_properties()
in vkms_plane_init().

Also, could we assert the default color range values in
vkms_config_test_default_config() alongside color encoding and rotation?

Nit: the four new getters/setters in vkms_config.h are missing kerneldoc
comments.

Thanks,
Mark
