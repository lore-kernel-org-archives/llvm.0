Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621385;
	b=oypFgf/ux01Pc3M5KlQo1HKc+tLhye3sP1LlBX6yMlSubHPoh0y8vJFquYmmbA2++Z0Q
	 4gCS10rjajVXtvQ2yR+c0wkzZwgt04+WLje9fagu0jCPYPJvVTALb31i924A594Eb8wUk
	 qyvNYd7LQskuund1oBIZr41lTNmKoiyEMbfFoy7RevQXApVm6cnb5rUqlRM40riZF9axu
	 V6u9kK0NJNPFZFjtB3uHd51jIwWd9NyLY6hojsm7Zr12gI7GSxEWDt0PiM8y+vYQB6+3e
	 wlilwtkYS+x6Rt8E8MDh1o+yBBdwrSfLZKssjXy22OZxFdMi32E8omkM1j68PAzDOMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
	b=G+pyScehnV8RDLSaQFA/76/x6Vz3dpMoeJgMy0jwGkHCzyGhr5cX4hjdTnhmKS1QXetq
	 O94TI2vb53YaeQ0AvB4yvrGVk3NqE3D0yAAN7rcaxlHUr/ubmVHwvBGTFEkPU+gY0cvns
	 l4fHy/ajbeNDOdnvTjjeG4o3ZPmAIeqo/8kYXojADVaXeREkLpHQRp2L4fDeBJ9M6cBd0
	 VTsm2/+7ag6Zme0e0WGA5k78+MARJWsBUKKVU/iVyam5EhWbbpJ8gFyPJUmVvshBNhpx5
	 tZ0S2huEYSwnHpxEWZYn+cr5irek7iGZsLngRbEBSe8WLR8xEv9BKE6u6GjJ1BmzSVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RMkzAZxo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CA3606A33C
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CA3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RMkzAZxo
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e717f7c9fso24782451cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621384; cv=none;
        d=google.com; s=arc-20260327;
        b=LJqHoDq+JInar9yfg8YYa+OoZOztCk3jTmezvSxdIZ2xybvfS0a01nN9ZQWHFQQYM/
         R1iAdIToQri0lFF1D6Xh/BHXNmwBkSMNdV06xX6MsYilgOu7wLlXLKOl7prvj4AfmFXq
         9A+euI8kRiF15rmgya7FaQQgd63BDgzUSLijMdmotCE2UX9Cu+bXmbQops95ZQttPbxt
         qw1EAF3wcDfvku9HKTdnOWbIxMW0UREPNJ0EyWKmIUi9TKBeCPHvfMupg2b+LOxsm6lc
         nr/2KD1d8acG1nHg3IaARjQiNVG6vtL/wugatjjMXmtzGooYZ/ETXPCqbeg/BswNePSM
         Y8GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        fh=4lbuKEc3Z3wCCTYxT5sa3pK7grsvhaI6aqnCn/7Fzik=;
        b=clDCwEzHQIXSVNwGxowpqnVkLzSu1YdalvfQzEZQN9iUD+gLkNHZZRZpZjReRg0b0k
         UGQzOT9/+yDfTU3H/24VVDGHdBvw8t1D0BrDsRNMcnJSayRyHQbT3pMMX6l7OMAsoqoc
         BLPsHzPIRiyE2bDifqZDnus/fxXPKVBJcE1UcI66q0mb+S3LP62h7lFibM+Ev/CdRgmS
         r1amcc60y1RuzHm8mt9EtnBqc5/eYOhDlssEsqRCtdsi7thJy06qRGe8iQ0bNGGgj55E
         zQ4QLIqYnO6ZNxvX6snTVvDbVKzaHDZYAXZ1NA/RBK6Per5ALfj6qX42TVx4eeJwTc04
         qDoA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621384; x=1798226184; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        b=RMkzAZxosQ1KHxKXTbmxnxVKpkmzLstPfnOAv5mCn0zevHLXA9f2duVUbU0a8iIK2V
         bOYxeINeI2PFJkSacusjSRvnVaJiz20g0SbDepEpoJD9GjXGnHn+seZZ+XEIc0E+NFfg
         bl3/YuKTtPAvrxY0pyu3EVHSr1dndM3jt4frmth6pml/jI/TBbg6A7oi3egPdclM5nhV
         KmdNkODeuuDjkZr9kZuayKYINkfKk+bgoXBRWBNyY3lot7Hy8zQ2orOzv7jJiNKkVUeJ
         3FXUw4CZynZq4aGu4DgkCARBdqs8lTCbKqHVto/pmk2kd+TZHA3VXpWrQz2JteH+0Obp
         otkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621384; x=1798226184;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        b=RWL5NWgCAIAyD8xRrC/V46WKrV381+t0+QCpt/Td23sXmANZIIYgwGD0RHlkB/BO5B
         3IM/dZoewO+Zz94eSaVktF4UU6eQoUdtUX8b8+qeiOq3j5i9lDTLsNrX0fRL5y87SMUo
         wY76O3pLFLzP95US7LAASw3FKudsEJdUt6G9aeDg3TNKfXYH8WsTvDDKtOdOiDZOs0Ux
         c0JKRGKcRFyaZXaabr9GbK+/I7TViooNDujJptm1xBe4rnLZwYsMXpwozOD4o5s821qq
         pJD0lCg/nHIOPifq4qVIMQwB96Zeawukfqi8TS/5kBQVR1QH9xZ54htG/QwTp1lxQFPc
         vXDg==
X-Forwarded-Encrypted: i=1; AL+hErHQzxBTO/CM6CahT8j91sN5U7ICJ7THN9gTchNuguw78D68d66bIrOXTw04FYUrWxmqYewR@lists.linux.dev
X-Gm-Message-State: AB4q+uELCi+7zb1wvr5s9Q1eDrqDcXW416WrkWAuiKLP/DHC0O5yrTB3
	foJESal3RqSHqHVx62JAy5Xc45cItV+6M3xX+99h9x9eh0clZd09tDVm6L6jvCz2HTlz6kLqoil
	wpevt+7FRAhKDeccwXCxDazkSmR5HAqnl8I0AaETZ
X-Gm-Gg: AZFdTZdw4ToaStXPQ0XUDrBvNJsniGM4O2R22ULxbXm1aqOsckICs4gcPS7ZsoyvpIm
	G5+uYsBVSC29WT09SFKp0KsFjU3me/awHup7cBIS3QbAFo9p3BcmCMVQQP4sQWW4k36nwwSCw/2
	WmDJq7BPHHnlezRA/HJE2p8akVOOLaJ4y23e7byQRCh4Ax8PqnNQjh1raaOJJrVESy0JLWgV6iK
	yE/Ie+DhXtN0N/vHdUK8NSr4P6I/VLbWAyu8EfwubdcxUSqmO946rF+17hzE2yXh6Ywzf9lmPYL
	cILEF4iNDSt+4cq4UUrIRRKJtTYDOP+KWWv4c/03/rEm8ewY0EZuZnPuu14euQAoQuJvtkOF+I8
	p3b5OH+mkr7x40u2SNRYS7GDokyJzMDhj9MTqYpLf9IzdBbBxmsfFHztRXhHWTSvXqtK+tEsXMs
	jF/qfAHFkcEw==
X-Received: by 2002:a05:622b:287:10b0:55d:2d38:b08 with SMTP id
 d75a77b69052e-56050aba0e4mr81639701cf.29.1797621383481; Fri, 18 Dec 2026
 11:16:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:23 -0800
In-Reply-To: <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:23 -0800
X-Gm-Features: Aa3M54p-kjk-chmryVYA79NGc9pJdwginbQ9AW9cYwYF6BApiQEud1BrbZjbdVY
Message-ID: <CAC0gqY6ptKahXtLr3E=-+qSWXBxUSfcUnjPWviDR1J2ZRL_JyQ@mail.gmail.com>
Subject: Re: [PATCH v8 12/42] drm/vkms: Reference-count vkms_config and vkms_config_connector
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

On Fri, Dec 18, 2026 at 19:28:01 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As in patch 02, please drop this intra-series Fixes tag placed after
Signed-off-by.

> +	/* refcnt starts at 1: this reference is owned by config->connectors */
> +	kref_init(&connector_cfg->refcnt);
>
> +	vkms_config_get(config);
>  	list_add_tail_rcu(&connector_cfg->link, &config->connectors);

This vkms_config_get(config) contradicts the commit message ("A connector
does not take a reference on its configuration at creation time... would
create a cycle"). Because config->connectors owns each connector and each
connector pins config, vkms_config_release() never runs, leaking every
vkms_config and all of its objects (including the default device and every
ConfigFS device).

In addition, vkms_config_destroy_connector() takes a second
vkms_config_get(connector_cfg->config), while
vkms_config_connector_release() only drops one reference. Simply removing
the get here would then underflow config->refcnt when
vkms_config_release() runs with connectors still attached, so
vkms_config_connector_release() would need to put config only when
`connector_cfg->unlinked` is true.

> +	vkms_device->config = no_free_ptr(cfg);
> +	scoped_guard(mutex, &config->lock)
> +		config->dev = vkms_device;

If anything after this point in __vkms_create() jumps to `out_devres`,
no_free_ptr(cfg) already disarmed the __free guard, so that device
reference on config leaks.

Two smaller things:
- `if (!connector_cfg->unlinked)` in vkms_config_connector_release() uses
  `list_del_init()` on an RCU list instead of `list_del_rcu()`.
- `DEFINE_FREE(...);` has a trailing semicolon that fails checkpatch.

Note that switching to the snapshot-at-enable model from the cover letter
removes the need for vkms_config and vkms_config_connector refcounting
altogether.

Thanks,
Mark
