Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621534;
	b=Qgv/pI8wSuvZCvXQSw8cof5QzFYf32F0MMpvVgOs21crPY2H5nsS8N/8G8GOGi+vam3C
	 VO3w6PuSNLOXdg0Qlda5E5V6GKeOAPai3lZRamvXOjaV59MbCUs5uY3pQhbo4FpSfP0cr
	 4WDrmBcYBzlmJ6htt2+yuh+nBUOzUmha70kRrbmUQeBqv4KsdDhe40lIVOSnzDTkrGmM4
	 UALYec5XXExwpojF0T0olAcySq27eiE0iZfK82abjfT8Y3zEXKW6nAQO1OgnxdQclEC3n
	 jxj5uikaGiBGjGl+3ONIyV1QnrUmMOC0Kz2fcOEAZIJ+WOxXltKqA2jsbmvo+JEKb2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
	b=fpWxwqal8/VDsIg6tF9yii2X0MhX4qdNwpcFEFqSr/wfpevN2xUp43IjG8zn4bqv1siA
	 BZh7jX265Fg4+7OzhiuZHi/RrOXNcQRJLntIy/OOPvMyORyJDNSnoKwx2CgsqHrhYdyNo
	 /51sH9o7Ec3TgluHwJhBPSlKJyFIypeRuiDVucNpCZMn6at50X4VpXkjSMn97hE9NxWpQ
	 rTiWNDFRJ3tIWy0IJ0MPqyTKL/lRy82AGRQzVdQ5HPjO/BBny+Wl8CM7eaj7q+oLshIDG
	 WY2JxB97HzlMlOIBbk/EFmPwCdSdQozVt0A7g9ekwjtf83xLsZjMXsQVnC/zIgmlSFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EXy79tKE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BAE606A33A
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BAE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EXy79tKE
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53664b4860bso22917491cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621533; cv=none;
        d=google.com; s=arc-20260327;
        b=SeMA2++I+ZeKLjl9/XhbHaJ+KOUbSeRXFPluv4tcwG8RBZfL8oO+N8FuWn+BIzlEch
         17I+QH4KKVu+7PEH3Ft5p5BCKQhHPbibgiASHTTWlcoqNReCH7USQZPE8PMQOxH0BMeF
         Ya1zcC+LnYgkjT2XNZBCDkrAGvj+Z6y1vNxIyBjhoERg0NcwGtG4vLaEKnEaOoY2pScx
         livhrJkHnHmNArMMjIsOBXSX+jeq/YNtu0aH9otk+d1QU8EChCc1BrzP9eYj8ZgunBVH
         QBd/uTJ7HHFZDIqew/3WDnw54QEtvMbngkLTZ0XUDfJTmDHeX/SyXcJ1vbdRa9PGpaap
         Jbqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        fh=ZuMGCQ2h0SHTCWDk6szzrhTmYXZXyZjLlw0vh7pAkbg=;
        b=KCqIjAty5Jl60T5JGj3K7nnTkjkWecDNZfgHNpQlSv8yl2d784nx7+HEKoaoP62+ea
         2jj4fKHuxoorkJQGH/w3ONg8PDeAwo1UkhmgfnrWrvcJxjjdvt7GJpqQN0JRbNJIqqOF
         DeWfr7z9MBafMJMPMl/61U3XeeLodL1+/fRDdUsdRo4mF44X7KF9tbbFKgCSxDl+fRxY
         jaDXp5KcFn5lonkIgcPJFr2nHwYUWtsM6T7r5aO9kcJfFfCBd7IDKn2O6JS4eKQ9PU5J
         CD+w3KmpQT3H66bXqS543Cy0BoSa2uvtoiJhS43bIOFCrtQMDsFI0mshR02bl+FQQJHw
         OMVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621533; x=1798226333; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        b=EXy79tKE3/MAG3EGMGkpmseVamv5kUPh8EjPREIJZejkMu2/gyQUxUWuzRLRH1a/mo
         j2KBErYhxgh6BuWp3XcuZJgi3AqvvgBy6eH5HZDtwfFcH5qNAHK03qixA8bockZ5WDS9
         QtlElWa6+s/51rVbTHs1HoEAxhqGxDOdex0SuiPB8C+P6lQZIl0ftwqtt3+sXRvZIy1Z
         luJsw6MZ5lFF6F5Cx1vNvMt9VfhMVP9qvs9V8jEoTiA48z2NZ6EpHMeaDUa9UGyECYPn
         ef2ZzmSQ/cfK7J2j4boAMJu1CO9xgO6Ngyg5NNLdISj5Jqy/YpOlmU+ObQ2EOtQZPdNk
         nJzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621533; x=1798226333;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        b=TBMZwSStSDf5Vuh+I0w6Nb1L/vt4ESsQ1fpbz5ISPFCwR6YOFE50VAerIMtnXNKVaV
         nBlml6bAgqCwq9wq7ymgVi1Uz/5OaFW7WEP4W+aSLSLC8AOvlCTUHmiiXZTT2AsOoMFV
         zwwCLO+Z5AgWOvdZu4DdrnWK9U5xBi+/sH55LyDjqm8cavWvvzbpU9veJ+qonlvAMExr
         T4Uk+jZk3sGBbRxIN2WAdIZs3h2K8aJcvbcghNWB1+Tq4bDFpctbn/CxXjVxMy2BL4mS
         s8nePjKHXsol92oTCcV5iLxmu9r3hrOzAKOl6mptUJFMn9137cVPpUyet1ighuGO24yp
         PPsA==
X-Forwarded-Encrypted: i=1; AL+hErGTMm6t7hr6srUICP/JLe9oQkaxvKVTW0x6XASH07UnxWwjFMiRDh4nxh1uTErMca37103C@lists.linux.dev
X-Gm-Message-State: AB4q+uGDqvj4wfpOaXOZxF91J7rEzXPg1uThAFOYcA8qg9lBks6SHJ5U
	Tztov2kbwozf6RXfG3dH5LU4bDLWaPyeJJHoVlHYVDg7YEAaqUxxWAVX0snH/F7/QGEdyTA1M9C
	yVqSfQG3BPZ/HcPqU2NJdOQ1FKDNvJXWbQA5FzlhF
X-Gm-Gg: AZFdTZdMYsBy42KCSgoHudPPqTJ/sCCWx48m++ZU2gOs+DRSp7dbG+4NdTXFFfk8b1L
	/iCVwpe8MEzkeTYCqE5zQAjJDdmW/HUsvLP5rCiGhMGHn8PDMSBuONLoLWafXJdrILpBYcfmKh8
	9NDPNFAAuBxO2YnBR8GmDG3v9WGecM5Yp2FRARmDHeArKSJvFanvHrsGS+v5NU95f1vhNav2zSQ
	rW20dG73RDMSyoXxwpjU04hAjucJ59+iVMMsF5u29pQgJM0CDGTVdXXZTlXXDDgnlytevxVPN9h
	w+q2JHcop/LjYx+3dQam7lpKXXLnlQf5zY1nB0u0ytNcwqC335qVQem4AWPEiXMobq6PIFWIUQr
	/u9NrUASzJIAtwpRpm37sG9tWYdy3BH1I4tFlxNpcF8/ZpWWQ+VFD0B4dBFtZk5SAydxCHms8qa
	wYprvZzctBcg==
X-Received: by 2002:ac8:5a48:0:b0:536:97a0:cce1 with SMTP id
 d75a77b69052e-56050af36e8mr111805941cf.52.1797621531356; Fri, 18 Dec 2026
 11:18:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:50 -0800
X-Gm-Features: Aa3M54o0wK1tW2gcJbyEyJ11DeCeGZoSj5e6EKjuJHtGB58KcT4-PJ8x5cKtUEw
Message-ID: <CAC0gqY4bhzJK=bbbX8wAUGGDMsXW62kPxV=hy-LUmE6=aXSDNA@mail.gmail.com>
Subject: Re: [PATCH v8 40/42] drm/vkms: Introduce configfs for dynamic
 connector creation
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

On Fri, Dec 18, 2026 at 19:28:29 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As on patches 02 and 12, please drop this intra-series Fixes tag placed
after Signed-off-by.

> +			if (!connector->dev->enabled) {
> +				vkms_config_connector_set_enabled(connector_cfg, enabled);
> +				return count;
> +			}

While `!connector->dev->enabled`, this lets userspace set `enabled=0` on
a static connector (`dynamic == 0`), which conflicts with
`connector_is_enabled()` (`!dynamic || enabled`) and leaves
`vkms_output_init()` skipping the static connector or creating a
0-connector device. Rejecting `0` when `!connector_cfg->dynamic` (and
resetting `enabled=true` when `dynamic` changes `1 -> 0`) keeps the two
in sync.

A few other edge cases in `vkms_configfs.c`:
- `connector_edid_enabled_store()` was missed when adding
  `connector_is_enabled()` to `trigger_hotplug`, so writing `edid_enabled`
  on a disabled dynamic connector still fires a hotplug uevent.
- In `connector_enabled_store()`, the disable error branch (`if (to_remove)
  { if (!vkmsdev) return -ENODEV; }`) returns without rolling back
  `vkms_config_connector_set_enabled(connector_cfg, was_enabled)`.
- In `connector_status_store()`, status is modified before checking `if
  (!vkmsdev) return -ENODEV;`, changing state and then returning an error.
- Per patch 38, `connector_possible_encoders_allow_link()` should return
  `-EBUSY` whenever `connector->dev->enabled &&
  connector_is_enabled(connector_cfg)`, including for dynamic connectors
  (it also currently checks raw `connector_cfg->enabled` instead of
  `connector_is_enabled()`, letting encoders be linked to static
  connectors while enabled).

Thanks,
Mark
