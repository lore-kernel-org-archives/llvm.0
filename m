Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621517;
	b=qoP94MD/XIf1EtWmqfVLWGtF5vSPmPWq5tO3Zma42yCLn8KDSMDiZSOrxKHp8Lbgzo07
	 IJO49vVAz50EQNJt6WMUGcFOVDOPdN/x3/g7NzpDK6oWnmXxvkXL7cyIjspiNqtsB/GvH
	 WK59YxnCvH42FtG/DfbcQBXmN82EpJXdVA89iP6c2OM0+LIlRLNkp+4XZYKG05bV2jsKr
	 9wy1ROdTCuDWwbt8JeJqcEjHTp/7fq6EbnRaAWXERu11XNFGwUX6CCu46VhQ2py60FqyL
	 sGc9/LdfsKuPv8PZciMArqGIfB4Pyl+o3Gx9BX1TgHjyG333Gdf39coQQASC99UunHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
	b=OrnBPgvMhyTbV2EVY4DWlPs4ltGYmotTRUdsykXOuJO48UaKuxd/hJ0yPI+vemPHlBa1
	 +MoL25kyBQUQVK441o+nGXzoC4T5w0fUrA7tmJz68D/UN5j6pM/3ztLOIwyORKU0Kz1Ew
	 t9L6LWlUCKuB/lrHURsIP/rOLl28MuBzwgDlm85q2kV7vnIpjoTbvHUta2HkJ68JrFhbs
	 5MGgSNJtJj2qz+Y1aEkVVbN6EgbpWs3TIqZlTajTzypOKYZGTJhwyuPeLRgMH4zMdq9Zp
	 A4jvISk+aCVd8cVCeFKPyYwqEDxK/HsyjWPtvMcd7yTWdrRQKXESWXcLm40t/7OQVxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVEHhUDX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE95C606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE95C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AVEHhUDX
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fd7f75ff2so26302821cf.2
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621515; cv=none;
        d=google.com; s=arc-20260327;
        b=OeUiMuLA1YsaLDeBigIfCfCf2pdilCqXbG8H5o0tb3yNUNb/oUiexmOalSnlVhQGO/
         WZPyzENfPmrJrECiCy6fe7Sv7KE1/tEDRpsM5ft/uWvgqEVfIo/q2JmJDeSx5UvY9HkJ
         fHAUBvX6zYhNEyStrJmhXVA4AW1KAlQq5a+3QLE9NEviCzJoS90LnJ0sNl/1YQ6x16rX
         nxm+WDLY1wXyu4XVkzo/ZefPo8EApPRxIUXvgmUDfXo2NV4EgQBd1duqWwjD+aut/QX4
         hJrLzhNUlZBLlHMQIFGrlvh5Kbn8FArjKLoQdxzsVn9D/u09L0NSBOyf50p1xvaF8hN2
         R7NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        fh=JWTmn5OaCAW1OT+2oQiny/R2MvOZR0CN8rIARrjoKtw=;
        b=Hba+AJ3IAvTqYRL/jDwI1rVueoAttddi9sO9yIkkMF+UWCygtErzBABV4/2EVvEsIP
         GnPNZNWHHrEHLkGH6Q2HEkyiKv+fmtTgdq4jLJPyrAP2uEUMYuRHpYGd2J4REeNA2PZ7
         Ycu0rDgOetR4jugIHAsepi4u891tAlcU6zsFtNIMr21XF8nrfe7bz5fIsyM9NofRRwGP
         Hv6u7qap7rWvfyeYh0RemP2Fb3ES36ye/n45jXD+gKZ5YBpp428/rokXSDcYqwAFC43w
         SFWTgu44gc6ERpl5IEO/hEcCq3QHctrT5g+7vm9SpeJGJ5L+0oVr23fjEHfhdrORQEJ5
         aetw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621515; x=1798226315; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        b=AVEHhUDXdvO9Mb9oX1aFalZc8SSJpTwBVTd1wPcpMrrqxbB6l4N8soghLXbgSxmiQI
         qKzFiewt3tUz3fznYeBH8E3BI0+GZjwRF7iCoLtn15bgX1oPXQW6zH2oLl9SlOvy0OOs
         CQXDTybFXY+DfR3jUp5B3UE4gOHCp0uQ732k+eTI1+qtP9acsKaAQuMyzhWmevZEIAtg
         SYzScvhJzcbWVpJVsfw/6HXhid6PF9LRHFAo9J35ChI9ydi6FRWEfJAvmx9d9QTIDZbo
         A9WBNZDuYwPRtVeycV0pADWnWFSy/leSIWInLVDaV6liWOYtee70ENTUfaRMCP97+LbT
         5wYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621515; x=1798226315;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
        b=bCbL/aGjOh51C7IcHe475BW0/dOSkfxGgf9hUUhxGdkmpwoWOMeh8M4AjdATi6Xe2h
         xQ5zbSW4/QUhOEoPrTG17xdNBgDyYX+Ps+cEkqe523+Aqc22YvGF1kdKpncu5GCkCo4Z
         hITCTx8WIarBLGS7XP/1xbpLAZC7/o4yFVJeL6XUIzfQ5yFrRScXjjZXde+y15Yy9xxy
         e2UmFceXV7Cy6IQywGeGw6tB+nUFXck6trUkQYaZibhBTwhE0ZBdY7cZEB49VnPioSgq
         gCnTsRvY6BVr3hCX3egfzbsSdS8gM9bna0kzKcsawJbv5TExqVHYZg2uTEk2lLiKkPaZ
         cPMA==
X-Forwarded-Encrypted: i=1; AL+hErGOrEIGHJHEwn74Wath0PaeBcmyUCTcPVwN9lYqiqcwi3f8g9ByABs8Ekp10jG7O8IgCRJK@lists.linux.dev
X-Gm-Message-State: AB4q+uHrpjVj3hqJEc0JUMZ1QAqgLPcocc3sOg7Chk6MHnIwHwaxurpb
	4bEnRMlLI9RHlY+eE84e+ctopHkykhrOK1+NVUWVeQs/bhN7n56M+JViYX7DJduSKw67u+9QXoh
	JaVTQVd3kfX/zHB5oJt6H/k3Fwt5b518gDu0Vl4Er
X-Gm-Gg: AZFdTZetnBdj5HIe+zG/wp+OCdNrJNjomZo5ya8SzimgEWTBaN7RszmhcG0Ce6VCNnt
	6zDwgTKAbp3q5Ln5wPqlQlljjMcl+H4oFPKTKg5vb3KvqSoztOHZP+EOpqyrGMx/ubuJbybJYH5
	bWQpGXQO8ayn2Fqa1rxFc1lG2R9RZBoGGkaOBFeuZui3PpvkZEubyFhGDRAHeDoyqVqogHPMO7c
	S202xtlljAHtuJ9BXS2QpDMZtI8EfKkH7DTcw9+qDde38bxt+iHI0QUswLprQwVqXAEHlIW/nlt
	sPoTRghDZowUOsrwQ2oMq+dA4+Ko8NIEqWIsSqBS4lx7QhVLc0Hr04KndbOXFGxTrcIMHSKT7Ak
	TEdAS8LaNfaeR5ljynS5+Mxes/WQeqzmAnxjrdyO6CdE9eP5kR93QSYiHZ14JhqC/8Zwv42Eveq
	5cnPO0B/j/kg==
X-Received: by 2002:ac8:5dd1:0:b0:560:288f:bacd with SMTP id
 d75a77b69052e-56050b125eamr117821971cf.61.1797621513951; Fri, 18 Dec 2026
 11:18:33 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:32 -0800
In-Reply-To: <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:32 -0800
X-Gm-Features: Aa3M54p1LbgZfx5qT2--85gKgYcz5jhMwYT44pBBSFUvgUqNZBYDyNzHQyphY34
Message-ID: <CAC0gqY6hXx+4LfvH91_ZPQ0SWOGDbFs+p7ctxA=E7jv_PxZMpw@mail.gmail.com>
Subject: Re: [PATCH v8 35/42] drm/vkms: Introduce config for connector EDID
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

On Fri, Dec 18, 2026 at 19:28:24 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (connector_cfg->edid)
> +		call_rcu(&rcu_dereference_protected(connector_cfg->edid, true)->rcu, vkms_config_edid_rcu_cb);

A few things to flag here:
1. Queueing `call_rcu(..., vkms_config_edid_rcu_cb)` from ConfigFS
   depends on `rcu_barrier()` in `vkms_exit()`, which is currently skipped
   when `create_default_dev=0` (see patch 03).
2. `if (connector_cfg->edid)` accesses an `__rcu` pointer directly, which
   will trigger a sparse warning; use `rcu_access_pointer()` or assign
   `rcu_dereference_protected()` once before the `if`.
3. `vkms_conn_get_modes()` takes an extra `vkms_config_connector_get(cfg)`/
   `put(cfg)` even though `vkms_connector` already holds a reference for
   its entire lifetime.
4. The commit message still describes the previous raw-RCU design
   ("readers must hold rcu_read_lock() while using the returned pointer"),
   whereas the v8 code pins the blob with a `kref`.

Nit: in `vkms_config_show()`, `(int)edid->edid_len` with `%d` can be `%u`
with `edid->edid_len`. Also, under the snapshot-at-enable model,
`vkms_connector` could just own a `const struct drm_edid *` under
`mode_config.mutex` with no RCU or `kref`.

Thanks,
Mark
