Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621508;
	b=xcBhuejZ9LIq+Fp10Btb2bnvDmFfMUXYLbqirYArNpTMwLlGw3bWHDq7u68QbkXddHRu
	 fvu64Wh49/9LHyOXA39IHvYktFkcON2FqE44xIR/0tvJqUGpxOcW/2HCjR8VKIB8mCw19
	 w5fpz/XyDCc5PhjtCH3mwF2/nslVm1Tu8Oeqlh0sJ4m+c8cPEc399aV4dIAmoD4BcGdII
	 U+Jt9Fsm+MPf6qtj0BQr+lNZqO1yZD3ru9ehKm25m9/2hC1ffg1RbSN+Mo8AIPITcOVgo
	 IS0WIanefNAZyLLJped1HS2pBA89rZzSlYR+epmvdMmNB3muxOONI3n1ranAsKzB2vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
	b=43+FFUytzfYywOsj6SS0hT/Z5bJsSyvlJ7waxyOo+bG0IawQQzxoLpVYFxAfFHYEHtea
	 UlA1ojuZewu7HsaMJIcqiFbVQtJOJZ2zy6sGO8mdzp6ITINzOsnEiSSpewMttdmXGjzbZ
	 GripVopowBh6dO9nOuY93qQOyed+lAThHpGhHo+UM8Ffiwm+ad+TfcvkJNrhNF/pxKSfG
	 vbpysd0BakFIId20i3Ov0MBkBToKZ1xRBnQe9os8uGw/ZXJYQ/9RsQKlgkAiRrRpA/JKX
	 pjd+h0pPxuorFRFBG2Q0oYth6Yh8vPUuClbDvODM0kbYz3/aWmlGjR7H+/IKHn6+KxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p5+zA352;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F01606A338
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F01606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p5+zA352
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ece5e9717so12159651cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621506; cv=none;
        d=google.com; s=arc-20260327;
        b=V2pol3lqa3IyAvVxnXZanTgPw+qT8YPJHpND2PBGM6lr7YayyTcw16EnQRoiKbMryB
         CCIzxumRFjF4I5s9wIek3YelUfYcZA4Pu2mpeiToJmAChhOBtKty+keHxbAaONWatFOa
         amPBw+/vowAVHYZhwhJRysPxK0NOz55i/nu/9N4htERAURWmZGQgcZ85SOiQnq2NEsxv
         Oe7ApKxnZ9Xc/4+XOWfYQ54AH7oeF/ajthreFcuVBLXGGmv8VxaQXTqEOrVpuMMIQwZN
         WV6vRbmQjw65yAR8ZXkughSC5RgRwj7susKgbmzp6Q4C+thp/vH89oBtua/1zyoM9RFH
         yzUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        fh=h+0SIw69vv4Lhf1STDwH1+Lo0XpxBVF5Sfc491PVSEM=;
        b=bR2poQDP7X0QXjHjVoCLRbW0kCiW8isX8J5D5MrRoyWkV5/0IOikOE32SNrDCPMUkA
         EhkajlK+g7wgSg9f9Ho6i+iV8lyxm8Z8NSbOV3hjYG5qEZGxYZxRGoheKpDbLHvRrFlM
         jKX52r3To6VbjGvsuHBfQFJsedwhF5+W0F3niS8AASE4zftMJaqurhDzHHzw0tB3RvNi
         Zpr8Cs0I0U6MDu/gaQvtQ1f6dOElM2aMXdfgkqwO9BCb3UoQLm7wt97H7IQNWnQCv0hW
         XRY+zsyAz0kDJx4Ay8kbATmjakYwINTd5SMxabZ0lIHOeGuIYSuRwm4rJqcf+Bc5Xd3m
         iRUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621506; x=1798226306; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        b=p5+zA352OLC1JaHTZ1g0Qzfe+x2KXlItJX7ZxMvDERWt/TNOoImjPTmGHUmBjXehVS
         SHwmZSB/eil9yObWTEOCatJCmQPGculmWGzUVp3g2lAQ9YBq/Lxg8eAmmUSXcmRbrBrd
         JEydTdMKxgjEpjTrRw2RSAQrE0qRiS0ucvHy0ALxNd7OwNaxt0fRQ7sdBdlsHc8UGteZ
         ZGfP0NUurhyXUNtCW6mGbo13ZAR21SK3c+k2GoArJfBzKfBF/Gf2CdU3LtTxslrBGM2Y
         8u0xK7QGwOa4sGhfLIGaPvEQp7TQOEV4p2nS+2yf4KToHWyOMvjSQt4y8TRRHtma+ZeA
         vrMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621506; x=1798226306;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        b=WaiZOlolwdwtvUJevI6dvZTnlgJ/TJ/7hcefNLZ9fU9LN0O7x/f85R85ORp1nGJO6t
         w5D1TQTvVq31kzEx3ZvmWdGXqAPS4p7jeIXWseIONYprPutcrbo4GvmaQ4m5yJ5YmfvX
         bFSA05V8ruiG2egWWcofYGZH6ercaqFHU4TLk1uxgV8ineij2LQAZuUm8ISRpt2viWpD
         +qmcWJaaxB9IovGDD3N5ngxSO/BUJ6ZjtA5jFjuaWVUoS5GIHpa3Hb2I5An9M+oDo98b
         /yEXZhI6QZ0VKzuFX+E7yaZ7fv/kFaGiJtjYsWllP/8VpzlCxpDQUJWWbYEh3g0CwqAt
         pnow==
X-Forwarded-Encrypted: i=1; AL+hErHjHW1F4tZc+AppjCL45AUGVMGmHn+Qs2JUm+WIcEEdNooRNR2CkZN9YZXrbWakBfj5KDYI@lists.linux.dev
X-Gm-Message-State: AB4q+uHjH6aBmXBXs0v5l0FYi5Bs+7ot9rbqV3RXsxDNa4pc2xqNVey2
	OeyBXi2TAuEaSOYroYVGoF7stqsgh0NAo/eYWXsNpGaiWo/sMNfQZ+3DN6vp/fgWtmIdM9J1n8E
	IHcofdVldbKQyYP8yLciPpLZsOg1cNVvzJMb0y3hO
X-Gm-Gg: AZFdTZc6UaiqwRdqDRgJwILIL+dJUBfC70djGAIbsRmOO3gzALTVjxT2D9gPn6CgvC9
	1kXh0t7ii8/o13/citdBS9oNo+QRhkjmzH61+GSR8OZINJzR/CDtZlIeH+uIoR0jgve/974WrGV
	vBRaLKTwg7HXeyHv8KMdcejOy4fs65qDuIcl5vHkuQgni4wJcXAvPO1YDRq/GOAAfwAntTq1Bqj
	VBVXEj4+hRhPWcX2eIVIGmBTl8XT+CWGdVwwqhm8qbtNdAjk2ckbU1Zq3bJZqAkdbjhkxenI772
	nhutdA6hA0hfkw2xSVCWqplMFUuBMwxz674HknXSnT767ecrostORnQOMY7vhXbvANgM/dyH944
	vLFhdnLbTRZUzFOLPJBh9qRffIjEy13a2XnDCMFNbI8P03iZZegSxZ9faDGLloCVdatKz1IcmvO
	E0WCuBB8PEcbs=
X-Received: by 2002:a05:622a:1c15:b0:55e:b0c7:532 with SMTP id
 d75a77b69052e-560669b9626mr16914111cf.22.1797621505611; Fri, 18 Dec 2026
 11:18:25 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:25 -0800
In-Reply-To: <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:25 -0800
X-Gm-Features: Aa3M54qFBfqBB07uLkBIoT9N4KkYYBp2P6oylpmPsQtH392QJX_OtoGFuS_lozw
Message-ID: <CAC0gqY7O1QkJv2gzp331O1SA7Jtyk9V8ZHvX8YRfCqRfU51uVQ@mail.gmail.com>
Subject: Re: [PATCH v8 33/42] drm/vkms: Introduce config for connector
 supported colorspace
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

On Fri, Dec 18, 2026 at 19:28:22 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	vkms_device->hdmi_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +						DRM_MODE_HDMI_COLORSPACES);
> +	vkms_device->dp_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +					      DRM_MODE_DP_COLORSPACES);

These two properties are created in `__vkms_create()` after
`vkms_modeset_init()` has already run. Inside `vkms_modeset_init()` ->
`vkms_output_init()` -> `vkms_connector_init()`, any HDMI-A, HDMI-B, DP,
or eDP connector reads `vkmsdev->hdmi_colorspace_property` or
`vkmsdev->dp_colorspace_property` (both still NULL) and passes it to
drm_connector_attach_colorspace_property() -> drm_object_attach_property(),
which dereferences `property->dev` and oopses immediately.

KUnit only misses this because the default device uses
DRM_MODE_CONNECTOR_VIRTUAL (`supported_colorspaces == 0`). Android
Cuttlefish configures eDP/DP/HDMI-A connectors, so it hits this on every
device enable. Creating both properties inside `vkms_modeset_init()` right
after `drmm_mode_config_init()` and before `vkms_output_init()` fixes it.

One smaller design note: vkms_config_connector_set_supported_colorspaces()
and valid_connector_colorspaces() allow subset bitmasks via the C API, but
vkms_connector_init() only checks `!= 0` and always attaches the full shared
HDMI or DP property. Either drop the writable C setter if subsets aren't
needed, or create per-subset properties when requested.

Thanks,
Mark
