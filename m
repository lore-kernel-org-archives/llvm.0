Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621396;
	b=eeo5vZizyst8b2dREPP1R5YGXCSku/OQZ4j+SPrVIhHWCyX3LmIqGzRDevBONdawYKdh
	 BKa4NAA834HRsYzCLIFHVggLzhtyc6ZtG/skjngMXuw83+CUebUY7eksIHoUqRe7pD8N5
	 mrXnPGaZJs81yQpWGotA2gBtaQ8lj2EQweYtJrFz3pZ9xQXLIhgVnBONmVMcx3c8tCXEk
	 e2nmBNYyvUoDFnI/BDEBL8iHQEf7efnPnUM9bcJt+2pB4BdgYyQcAYcXzcEc5DqDdOiNQ
	 C07TmlWqNqPncOixFFelofG8FPKhaJRdQhKReeoAPk0WUhtFsb1rqDWndQ+GjDg8thQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
	b=J0ppr0MOQ4nrJyb9s0ZZ0lvgoLGjwE04sMDuVm219CGa/6SoPxZs5r5wq11WhWCwYBu/
	 KPtT8ryHCoZFITPV+GUBqfHILbHw4rNtKMk7MKItyG3nL42hOKRBeE1rrDnxVXVjokVQQ
	 BDh9kbS68cMaI4R+R17P6koxo26II5IhsN6tOedNumExrqcU55yE0V/i/HMUJPP5EbCsz
	 5lNr24Sh0QlxntY4OlPopTZY+qZKm4CMksaH80Z+ZaUdqci+zwH/4q0ubnpfQhdIqPgx/
	 tCTVuaFqUOXLso9CspSKSJlJr/owyvcdqQWvmHdOrClbNUESq2mhzpn3u2OTt6gb2yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o3TXHkbt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2C3606A334
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2C3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o3TXHkbt
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94bc68130cfso203906585a.2
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621395; cv=none;
        d=google.com; s=arc-20260327;
        b=p2JRzknTwLPlCWaZUx+sU3fBxkt7xhuVyawAmvpDHkTyMOy677VUbEfxJcSMcz+6bi
         ZjT+ItITv5IZQnl2/HoeBV1htQVIBipsLNiXR4/rgrmtcWVy+HLqKWMPozFpcNM+9VQT
         SEDn3+6EMjNr+pJA+sCN6bLzvbLNVVl45c2qOpmJVnwBnv/sYoUlqbI4DDVEKQzihX37
         kGRdWBpn/HLCvuu9e8cExvJ8L50rvuG0iP9bzi9jAJq93G/6kMSmjnce+/5aVcQqmEEW
         WBZhgq3aAoYijHd9JfoP+ZCUACRzBju1dBVP291j3hHARv/7BpqAfSyIavOZdCf+J56F
         /YQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        fh=+HlwjI2tVxlYX5BeeWU1IuOJ1bH5+QcMTTh6MR/SPKo=;
        b=f8nsoo6TXjz6AMjArwP3bJHYhAiO8PXTLh+s/RPeyFcq9ygEV45UFWXeyCiwiLcYyE
         2SHHtOF6koqCJVxvaVZiyZkqM0zMmpoFXiAdJJ9QLe0tRJ46p39W0YDN/wDzyHhFbMkY
         n+Bzy9eaOWJm6BBKDcWcx67+pQ8rr9556rkZdpMurhmdSCFyN+vf/lnSQV32lDHc6wr/
         kF7DmW0pdLQS/tdiIWHyrSZYGUdHDyoBfM+M/z9wKafy3blFdAZIVy6GCAbw/KXKGNkQ
         Ca/A4ppx3iM/S6dfnYbWSHCMli6Pj+uBvWH0JXvdiaobOSj/eMHa5KUttnNXCEakky0h
         P6cg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621395; x=1798226195; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        b=o3TXHkbt53dxGX32hpUCoc/uO+dn7Mq0h+Z5epFyqQ5FNkc88xR/4jbBdeUqXo+/aQ
         Smtxn9Ao3iC9EVRF9S4LtAyiuiNNBtr0U5dAEUmAYth7FtMjv3dABwvzUbnAEXWU18Bh
         oiRfLglY3nnbzB7fM6QYnJP4VK+HsElXWTcBLxXRFqjFHdFNgpeOJskwJb3WbutyfvdI
         9ngWrsp/3KcsJF6Lh8B87xxT6vymG8zhXmo83/BV7QTImmv+VNznj1tVbOXbyvfqufiD
         3NRm65uHFT9nnhNfaZTySSGO2ZQs256YZdUkbAOD1/moXWKOI+IZI0yT6wZ8A6eSvLkK
         d36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621395; x=1798226195;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        b=tbrBketXrmf6wN8b6Jevh7K+n6FzkzNtbvpHi4urI2KD35KbF56wlo8PWPIgTNCH1P
         pRSmdegzDP8af3xtAtW2ugzHRlQWVgCu8b/9ndQr3kh+HHEnnfzax/jlq8upwdsuFkNC
         Ci5zC8JlEFBrmGZXXnJONY4CmmxT3cd54KbeLpxFnFd5r9/JQY0Q/f0GCd11ZswlXJ9k
         cA3j82GS5IWzmZ+L+0txoZZDAQWBfC+/cbJqUTdhSQbtc15o9ErFTHQVnVVMKrfkKxvE
         SjxcBjoVK0nSbjdmhMTSBsHJhd9AsiWYBHmV4arx79EL0xBMkb3iuCdmSddi4PWXqnOx
         jouA==
X-Forwarded-Encrypted: i=1; AL+hErFAX28a3iXBUONrRpaqeFRq1pSErnEb5Avxl5aG2ocx5Illyxiq2SDiHnLavr3zw/UF0EU7@lists.linux.dev
X-Gm-Message-State: AB4q+uGuGa0mEolsNdHD6KPt/0IdMggT/LhyDlUDDoliqWW0NtVastVb
	M1hRZ9vleHS35WZdStYUOPEzMyUNhJ11c4sjdsnyPGVv0n5Pp21QxwOnhNHFA9tKaqEsUEC1OEY
	rhY2+Gzdw3OrO5Rza5cX1SAri6mcoz9D1FqPm58oj
X-Gm-Gg: AZFdTZdQV2i2cFWyhqHd2PoGKWFM8GYSOSvDnp3RHybgVYRHdno3U7rjkRcJ+iyBOQw
	qp+c7sv7zvmr1ac3n8LLzYeHM7NO+yZnel3+g2jtyJ8N/l54RhxFB5bGQ1Eingkd7Pq15I39sOT
	IMH+jXAi2+g379MUUiERVe9cMQGJGLdr2I3l28FUhiGC6kLMEUrxzBCrbuwKYUpZPCSiLBuGM8k
	7zIZu4P/whnSWvPhpTq8qV2CtuuaEbfNSm43ovCg7L86Kmn9eozbvltXz3B/SMRJAP+5cFtxYhk
	EEu3oTQnRbr67Q/FaDE/yMeuHI9zkeYStYg7qUQb6guiFvadv4xHBWqGBUfvpuUnvaclU6fQEww
	Q0jaZ7j7IN88VtMm6hYlOwP/4c9Qct1NRyVQ1pevIksFbwUXaGFUR5Nr/xMygMRr7fL6hXWxcgE
	15fsvlaQMgkfA=
X-Received: by 2002:a05:620a:a90c:b0:94c:a02e:77c6 with SMTP id
 af79cd13be357-94f11d04dfemr940338985a.32.1797621394789; Fri, 18 Dec 2026
 11:16:34 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:34 -0800
In-Reply-To: <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:34 -0800
X-Gm-Features: Aa3M54pXmj8Ol_Y1A48vp9t2dnIjK7LLZ8MG95QWMriJVIWdvbhiz0A6HfgPKZQ
Message-ID: <CAC0gqY6JPYHtDKR_pRS7rq0WWTZ2SguCqEQMkKqBR_i0DiSFSg@mail.gmail.com>
Subject: Re: [PATCH v8 15/42] drm/vkms: Introduce config for plane name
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

On Fri, Dec 18, 2026 at 19:28:04 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			seq_printf(m, "\tname=%s\n",
> +				   vkms_config_plane_get_name(plane_cfg) ?
> +				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> ...
> +	kfree(plane_cfg->name);
> +	plane_cfg->name = new_name;

vkms_config_show() walks planes under rcu_read_lock() without config->lock,
while vkms_config_plane_set_name() frees the old name immediately with
kfree(). If a plane name changes while debugfs reads it, the reader hits a
use-after-free, and evaluating vkms_config_plane_get_name() twice can also
see non-NULL then NULL. (Under the snapshot design this goes away
completely; with RCU, name needs rcu_replace_pointer()/kfree_rcu and a
single rcu_dereference() load in vkms_config_show().)

Also, could we add a KUnit test covering vkms_config_plane_set_name() and
vkms_config_plane_get_name() (including NULL and replacing an existing
name)?

Nit: `Lenght` typo in vkms_config.h kerneldoc, and calling
vkms_config_plane_set_name(plane_cfg, NULL, 0) in create_plane() on a
zero-initialized struct is redundant.

Thanks,
Mark
