Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621541;
	b=M+x5j6MnCAzO0TXx/sTSwdONPgj1beCH8F/034azbVISGodP633RfHC3HE9AH0Q/dCWU
	 bj07QDF7g4g4rEclTdUkEqKRE38BCh6y3RibPGLQW/26ynhwzJGKciRTHtvjS9c0fh2kw
	 SyNujyjmjlxMa1+uLm8yyf5JCLso7S5TyoAKFuIt2gXxL3e6AfqViGPfnPo5UpvQ3vSLt
	 JKCNyffEDd50VBfh9DGummtTkmfE1NhsBzwRESDO56cRoMMQtWySiuvKJjvkaqwwBK5/7
	 yKYoEWtKIl/poUbcboTGTO+iVeGPWGpuazAw83pv7APlUKLqabMSNHxhAkq0Hbcmw8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
	b=MhCXSLlwxDp9pBMB/MQc0qYh+2M+r73sm4c15QyAvBrzOEBB1BtnYPIyZ5zD8cUZHoyL
	 oxnAPW5VTK0w3/vPZF3/y349cThpC6CBl7hObFYO3A6/QGg0RIx/CPErvbprVg2puC7BL
	 N9BgzaTJDJHy9LdKMiAKjpMvHXzmpHgvuBHh37Zr7Gs9rSaRPblkYd/9yO128YFSRYn1O
	 alzK85x9yeLDPQQAXcaFo5Xlsa3yYNdZ+n7H25TkhhRXxGPEN+A6Rvfnni3x3UhwWItp8
	 kZ0BZyWPcQRBbmb0OvzoZSVeeoCCFyl1qXMk3Gmt36bRIUKHJx4JqdwEip2O1J8DRSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=II2E2gWT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D94606A32F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D94606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=II2E2gWT
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5364d86f7f0so28024861cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:19:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621540; cv=none;
        d=google.com; s=arc-20260327;
        b=AnuM7RfcysncqzQlXhiANXrtCChWTFG8geAKJlkS5i0La4V7VTo5uS5TiZfYzSk/i5
         nDFzSm3z4sBuxEcHtx14onDB8Cti3T+OrqdO+rUOr5dCLWb6eaJAF6mJwpSNSzp//kjY
         s670YuuQ8R8V8AS46Y4ZE6wNIIZgVzJfG9IELAkAvLD0lt5E1QhvdO8wKnBXYj4BhV4l
         KKrh9oxLflMsWuAbKuW/BTsBu/NVDZGjNaJH7fP9/CM9/UY6IGW0Eaf3cl/2sWHhlgZX
         B6oJRZB374DAeR/GOqtaIm0nr2Ti6ZW+lL4LsZV416OHMtZLtEJCIcB77Y5MQOijcBH2
         E80A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        fh=HhozWveMxSVLmVIoY2KCIJOHSHbkztPxhO1hjZj1PZc=;
        b=R8Z9Tj4fHgrRDl/baHDf3e6KVXQ27HABeiDPxwVo/tJ4/mq54Dgo9YdFdmB4LYYmLl
         aCqSy24pEbrpSTempwG1KtZ97acJmitP43SFuZfQ6tyMdLFK2xlTbq0l+RJHKGLVxLUt
         lLPcCHtiMON7w14dWD58Qw8Yo/P464v1EUiJkjIzgKqowXEUeZt+3eM7tk7YOwu6gG+N
         QV13ZJ30DATy8TtQ5AQglDyZBGpzfRrkOMUTFnO1pJGDpki+50NWBsXJj4uwjx4m4US1
         /oh8eNBZAdgZOzL9nlZ/ECp9prM0hoHH0WHHZNqJeC+RwZmzbiRTz2cLLicEuqnJ0mYB
         aeSQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621540; x=1798226340; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        b=II2E2gWTJwXGkOICQfCo78qfJVk5jz50eAn8ErKtstvNiSZ9IFQ7Mf+SMVeUFd58J3
         AffCzftYdvlEe1ZiMUlcOu6+/jwi5sH5txk9HwfMmcXO6bGkzPGQbH5RM7eXIBc2MmtC
         vtZSct+OScc7Lp1WST0HcU/TTxoxD0gXIC2iSapvZpITt68ZoS8Ojd1YNCmXMcCBKE12
         w2tcOUP99fkn8cA0RWbMbkWdeOSvfNS+Z7GKjP00V28gL+he75a7R0kk4cEbZKRkx0G/
         WDSAHQkmUWO8XaX2hlun82hMd7rkZ/aN4rW/zxmwVIQGs5xvlthMZo1F/FAJlgY+/zwY
         IxLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621540; x=1798226340;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        b=Phfb+SuFZphSBdS98LxItj7wecPK8CLln6bAxHfPJgiWDMKZ8LbBAqp42/X2btoXzH
         CNxvysji/RJCvt1J3eYOjBjGZ9pv9rrRd4Bqpg9DIvxBkkyTSDB9f6+BFBwfIaSO/7Kj
         +lpq6mvYoAhX9MnazHqInFNhkJdjl1U4dQ+FEuS849JFFFt54gxTMqkEYVsJzfUwz9HY
         6wGJIUJbUKpqZp5PLsCHNdISVuHbSl4v+yamiC+Gop6QnbS8qGOT/x9GzlG05jeG66cF
         kZ154hY8ykJELdCYteI5xYfZS2RectGVIm23gc6Rb32sV8DcXkXJT6BPi/xDKJXMEF2l
         aHDg==
X-Forwarded-Encrypted: i=1; AL+hErFDpFU4281ok8MZAHH3DBlZ3FcCwODly2sxcLDdCMEMs89zlbJMany0WWYXKG7wlIoRvh9e@lists.linux.dev
X-Gm-Message-State: AB4q+uHdM3L15VdI3gIGARIYIEE8qt4xA305M2IxtUYsSDKxGZ05rTgB
	X1KrKqLhdFxyXZPkUc/CtChyKv/NHbXFgva6DSN2se8A8b6pQa6UgowLqC1xy2LPBTzHLQz6OZF
	8qK6eicLBGI7S+tarrSsAJtkJ47KH+sadChTLYWNG
X-Gm-Gg: AZFdTZcO6FPfZ/u3vZMYNiYq4EusRuFDdoJH2+EtuLVmR0XmiP9AYhkAH+fSEOwUYu+
	LLANf/Ixc7bWSCEpTeMgZethvI+aeRzD7BZHn/+pGGXWmho1wNOAtWhKpXJrBUSwq24Hpl5lz20
	NNtcixNN1ZyR7jyojVUNyZnhBjxbSV9sYVlqLRq7bti9kprj8N4vph9GeWZpOkcsnl9xtRes3FO
	ykvSnw5X41/6jwZyKn/MBEynsa6W37saBUXTRLOpqFi53aA69YCodpNlciIyEYUcBsSVkinL/nD
	foxW0/RhC6+QjzLqLbPrntcajNufM+x76K2ANVVzgZJs4BCnXSwJp4x3baLmqkwoFSwuEUeuRhq
	9HL/cu6lHVfm3+FrUDnag/P572WgilXyxLS6bhR8TQv2efUNPd+ZEzGoWrTNz4LQbmIBE7qYx9/
	XDtc5SVwZUSw==
X-Received: by 2002:a05:622a:5448:b0:560:513b:454e with SMTP id
 d75a77b69052e-560513b48a6mr103046031cf.5.1797621538865; Fri, 18 Dec 2026
 11:18:58 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:58 -0800
X-Gm-Features: Aa3M54peKigPpTfkHMEe7tb8qsbQKG7uey2T6uZ3R6jgfsGtR3E-8oxkStwRekU
Message-ID: <CAC0gqY7Ds86a6KEbz8zK0k7Bjtn=U_X_RitA-D8cpoOZfznYcQ@mail.gmail.com>
Subject: Re: [PATCH v8 42/42] drm/vkms: Add ConfigFS interface for connector
 parent and port_id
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

On Fri, Dec 18, 2026 at 19:28:31 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: bc4d0b3bfa75d35d1588cce1378e32ed416a0211 ("drm/vkms: Introduce configfs for dynamic connector creation")

As on patches 02, 12, and 40, please drop this intra-series Fixes tag
after Signed-off-by.

> +	Creating a link that forms a parent cycle (A becoming the
> +	parent of B while B is already the parent of A) is accepted,
> +	but such a cycle is rejected when the device is enabled,
> +	during configuration validation (-EINVAL).

This contradicts `connector_parent_connector_allow_link()` below, which
calls `vkms_config_connector_parent_cycle()` and rejects self-links and
parent cycles immediately with `-EINVAL` (the comment in patch 41's
`vkms_config_destroy_connector()` says the same). Please update the ABI
doc (and patch 41's comment) to reflect the link-time `-EINVAL` check.

One more edge case: `allow_link` and `port_id_store` return `-EBUSY` while
a connector is enabled, whereas ConfigFS `drop_link()` returns `void` and
detaches `parent` on live connectors. After that, the live DRM `PATH`
property still points at the old root ID while `valid_connector_parents()`
allows disabling or removing the parent. Documenting that `drop_link()`
limitation in `configfs-vkms` (or updating/clearing `PATH` on detach) would
keep userspace expectations clear.

Thanks,
Mark
