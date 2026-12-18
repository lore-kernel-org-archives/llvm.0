Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621537;
	b=Bm/10+dMXiaTaWu45A2P9ggWMBOvan4tjdLR3/XwexTgoOlipvNXC4QmSgOIVoKagjE3
	 T8jfPaDNnvVS5pKBNti+/EIUcchdRnu1i02+MlEzuO23pKHfxJatgyVUPCJZiDV6fXU7C
	 A+KwO+UgCMRslJ87FpLLdPvIbGDMQW6Vx73eIslVTDch6nfXfbyKhEMOaKkpYhy00Kog/
	 vbiynHwosEG9gSvDadVIDYDjdoHnGjE5KVkm7rNd2nEdQJUNKvn4HH90gYfbQtY1QRkzV
	 TY8fLoSHLLdZucDxZnhEhvV3Nut3qIQ/nPay+CzdlLO4Jnhi2qJ4sXG2vo1tHkiKElg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
	b=lEODD7qjld2RcPpkfGpxy36wbe18HPmBiXOXWJ4uMXMVdRc3RjbKIyqpoJsYpixRJbAW
	 lLwUo22nEAz5C4pAMCvHwor3ef3C1+cXrN4E09nT19hUj8jZHzbAuhpSxRaXixiSLwfcS
	 d1vXMftiyasqk7Q9QE/qTG38cDnivj92NOc/JxaVgtCwjaHEiZ/+k7D0suFGB+EA+V8/B
	 PN8vLggI0at4jOPdQQ5L2nSXgyKSUf7PsJ1E57A/S5jQwA+JEh/aThUpLIUAJKCjnwpnR
	 QXpcjPBwV70nw+6K0vO7+QLe/qh+zjsBzkVkxHXdXBk7JP7bjyBMKX1GsmU9NHUZj9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DJ4Oclo7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDDD606A68C
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDDD606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DJ4Oclo7
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5365f9a04c5so27065821cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621536; cv=none;
        d=google.com; s=arc-20260327;
        b=eMMciWguR46OSXUNNDjNWJyZioorXWe7VrlsQkcZqWOXjYIohLBc/wphuEj3ar3cei
         wC+Pu4Y6RegUJCyO2RV4gpJOCACPv9vWIuou2GY29FA2nfcFnCI25WhJSPqQotyxztdl
         a5e4DH9cm3whw+PN9yDZynMd/QtmBGhmz3iwvHSDDAI7ph2h7OapGJqpeI5btY+nVNT2
         wbPwCwegGfZeOco/VYGBnQ9h2TsTmqGU65JlrcDjR0Wrru97qhElKqntKI/SUKjgOe+M
         7Mr+SiiNb8Az6qTgyEed+rAEutD8RsjmlhiRZiUrfoaKI1N5y+DugDp9PrVCkfwB/bOx
         q11g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        fh=KzYx2ImMluAbacoq06R+H8b4pD09dRFD9/gamftY6Kc=;
        b=rRmWDbet5/LvGGA1hIz85zID3hhfPimafBFGJWVkovSGDeRJRPo0Nq+fKqoUMju6Mx
         jwJr5ObyDGyRHA1mUHt3mvFQ1bomACMbLMsJEoI+a0zvlH+xZASEXI0cTKwxlQHi6uJB
         IC5oq92YhJmnaUK0ildemFLWd2x0c+SaJjBr0C8wZ8jocMb1jUES9jnExR2jljcg2o7z
         Sn2DkXdRIiTPK/l7WKb7Ux94WBHQ6jo9PobwZu+4xgZ2Kg2gLaws7B63YkFzHBx0XBQu
         jsdNaiW4oMxkEDA/alFUS1GC8WaEQVkz8DCTWKNcLuunWhDiHP7gue6C82i0umVEJC61
         DqWw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621536; x=1798226336; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        b=DJ4Oclo7X4fYvVx4VjWnmj/wLdBGkZSrWhkNcPjb/HnO8GP1LDq9LPf1+nL4nYDDng
         5TAu2nstH7yrXvvMem0ZeCiRdWYcG9tawAvw/UYHArpYCiFNlScCmZr3zHM6x+rSWNt4
         qHY+Xf6ikUd8XEW+aMBW4rA0IrJv6zuDlczHC3oC5d/WGDy9j0iTk/gAEM0vDLDE+JHB
         8UzifkAxjXT/0CpaR7P8yAABKMYp+E2r0HnNfotJLtYI+Hq30IDVsLsbVzXbYBsPMAE/
         dGMZ3lm0ihpWYKnDR9IfzgaVAYb1X/2XMO4ixpBMxH4lV9BftNJhrKl2GP/iGmDofKJA
         lyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621536; x=1798226336;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
        b=wGd3neokkWruK1v37fksKw5ve9Mv7TTNS21VfzxQxUqiq/1KlHfwt1IH9fg3Br92zx
         kula+xpjG3c05gM+A+ja6Z4rjiiKfvL8FIbWMFDFeDA/XDkubVKiN8ObYAtV5HU+yMsz
         PhsKVHvcB6Ha6sP+Pw/vR+bCxVg+QqkAKwqU/+5/y9+UHSEPteuTxd1Q2MtLH7Ab4YIT
         BAvgM9V30r9fcW7Sdj+mj7WVFWVKlE13EAecQbXLBMhcwmKSX6thr7u6+AG0uDOcRdox
         a4IY8ocBfbQTcVIwyTtqMMrohImCGTORWfZIezyw3vOMEuNmw5ttadQsy8sQY6xa0p4w
         nWEA==
X-Forwarded-Encrypted: i=1; AL+hErH9dNR4QRAbCyMlx10O2czR+pOcPqR/Z1c1L45ouZWQBylDVx2Z3UR4BfPSnY3t6AKxlXrY@lists.linux.dev
X-Gm-Message-State: AB4q+uFbFshfyQLcVM6fbYr7EtkmBRfAit3jHMHcJJTwZjPgX4l3rpI4
	mXOqA+6RCnbngNi20bfVGvso0/f0oRlUoVU6/3Ej6qq7t1TkC276spH+upR0Ba5QlyN1AghH6cS
	UgONfoskvG5DFU7DFzCMITlHG1z5M3KQvGQcxSJVY
X-Gm-Gg: AZFdTZdkDntkTLsaWBjz1/5XMkZlQFn2sKimmElWn0F/jJwNrvsL/HMFEuQbCueqyZj
	mfdTAGH8TES2tnFKvNFyKuoNCf3f20Hs2zCVSSkLGTu30kaXC+T99BYHLHNmORz9RAeVdJRft21
	lOBfKzmznt/kyzQ0F8cJGWwvuQJaPPTtkAF2oyq84yn0sVXGv7dfrhVwuCPbhcauX6Lvj4uwBBl
	gfgiunpL0/WHKzgImwMpK8r1YrxRyEBY2tfI001DM619qF8aCubzHGw4NWYRDl81Q20POb3jdZu
	5FSqy9v9F3ErvKCujtZV8/5RQwGyRAq2uBejpLKKIyMtKxvjxxdiDevUL012HkS83nknKDyZKOj
	qsOET2bQNoiDSc292u40+R92i4hpiAUWms4p9kmtiNrYlJ1uKJxtfHkHGkW2heU8C76gSLKxZFQ
	kuvQK8KSWJvQ==
X-Received: by 2002:ac8:5c8f:0:b0:55d:30e6:8d8e with SMTP id
 d75a77b69052e-56050b36620mr107540091cf.62.1797621535025; Fri, 18 Dec 2026
 11:18:55 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:54 -0800
In-Reply-To: <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:54 -0800
X-Gm-Features: Aa3M54roQLS5nVMuChopT2bwuMwH4GlKqazdzA0Kf82TEV1sQEZNjNcCE5JPSGo
Message-ID: <CAC0gqY6a6kJHaLjE6b=78j6gpvzLJv-aED1YT3=C5k2-TYd2Yw@mail.gmail.com>
Subject: Re: [PATCH v8 41/42] drm/vkms: Add connector parent configuration in vkms_config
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

On Fri, Dec 18, 2026 at 19:28:30 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +					scoped_guard(mutex, &dev->mode_config.mutex)
> +						ret = drm_connector_attach_encoder(
> +							&connector_cfg->connector->base,
> +							possible_encoder->encoder);

1. Even before the device is registered, lockdep tracks lock-class order
   globally: taking `dev->mode_config.mutex` here inside `config->lock`
   registers `config->lock -> mode_config.mutex`, and `drm_client_setup()`
   immediately probes fbdev taking `mode_config.mutex -> config->lock`, so
   `modprobe vkms` will trip lockdep's circular locking detector. Dropping
   `mode_config.mutex` here during pre-registration `vkms_output_init()`
   (just as before) avoids that edge.

>  	ret = drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
>  				       connector);
> +	if (ret) {
> +		/* The release action was not registered: drop the kref here */
> +		connector->cfg = NULL;
> +		vkms_config_connector_put(connector_cfg);
>  		return ERR_PTR(ret);
> +	}

2. When `drmm_add_action_or_reset()` fails, it runs
   `vkms_connector_static_cfg_release()` right away. That callback takes
   `config->lock` (which `vkms_output_init()` already holds, causing a
   self-deadlock) and drops `connector->cfg`'s kref, so the `if (ret)`
   branch also puts `connector_cfg` a second time.
3. Also in `vkms_connector_static_cfg_release()`, unconditionally setting
   `connector->cfg->connector = NULL` can clobber a newer device's
   `connector_cfg->connector` if an old `/dev/dri/cardN` fd stayed open
   across a `1 -> 0 -> 1` toggle and closes later (silently breaking MST
   `PATH` for children of that static root). Checking `if
   (connector->cfg->connector == connector)` and clearing all
   `connector_cfg->connector` pointers in `__vkms_destroy()` fixes both
   (or under the snapshot model, `cfg->connector` goes away).
4. `vkms_output.c` checks raw `connector_cfg->enabled` for static
   connectors while `valid_connector_parents()` checks `(!dynamic ||
   enabled)`; if a static root had `enabled=0`, its MST children pass
   validation with an unset `PATH`.
5. `valid_connector_parents()` allows nesting deeper than 16 connectors,
   then `vkms_connector_build_path_property()` stops at `port_ids[16]`,
   logs `"possible loop"`, and leaves `PATH` empty; enforce the same depth
   cap in `valid_connector_parents()`.

Minor cleanups:
- Check `connector_cfg->config != parent->config` in
  `vkms_config_connector_attach_parent()`.
- In `vkms_config_connector_release()`, drop `parent` before dropping
  `connector_cfg->config`.
- Include `port_id` and `parent` in `vkms_config_show()`.
- Use `%u` instead of `%d` for `root_connector->base.base.id` (`u32`), and
  check the return value of `drm_connector_set_path_property()`.

Thanks,
Mark
