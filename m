Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621390;
	b=begmp0lnvxZgyvW1zEDrzTQmwSn1OXY7HC7Q8LjEZmlL2Et6traZ/p6x2NFSvfmAC2bX
	 f+u6jHo4YpLdlL+tnoC1Ei2WY8CCnCg51WUMkg1ZcXxKuzs4ie2/gdOF8CqXetKv7a0X2
	 XSdniH0okxcYlLTdWsl9gFEuf5zf7RTLsXklfExpvKn/yvrMSoyYPL/Dy6zQMv5Z/u4cu
	 RO7C77xQZXDf9+ovR2q9uSTuqU/zC/pegVkeLO92qKW97Nyx/WUFAlWlMjjrxeqd+6d5z
	 9/eBJTFHoPsjI+aIUQNhhnQJmqkTT5QHZvvX8vehpRASlgAi/L+UyQx83vTE4uSkNnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
	b=t0fWuk8gOF+SIq8nRGsESkBWpynVkOcP41xb4WDkYJSH4xYBoTpacDObdKsjC6iBw/V6
	 jTQetXbe9Ft/QIGHAzMQ2SC9LFrVCZM63iob/4hvpwFtGHalJn5lFvk+aRX32eix3M2KW
	 kq+4wSO6SKeewc0WO0lX4nNr+pvPNR6ODH7Y78bi9HddpV1oW18iMrf3iJtsgxQbdZ/a5
	 LR6Wqllq9u0Ub6DVr8Sy/GKCdUqdMQckX3IKI74rKJXn6C0o+PS8STdZ+a7v+DmkrDqeT
	 HEEYHvePI/3cGfGbHOmTE5qE6POfRFg2vWyFUI5lKeGxtm1OGghvX9JOUM+sNYcRxhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Nmk/mEqQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45721606A332
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45721606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nmk/mEqQ
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-930c0f9c1b1so306126285a.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621389; cv=none;
        d=google.com; s=arc-20260327;
        b=WBjASjdS1m8EYlvFUhjpV/rzPBbndw7Y+0T7G/YkM9kAnjZav0i4oE97N4Rv7ae9OH
         VnF4qYUWXkN3RqR53EkksZOh6ETJ7NVU2B8V3Cqr0NLI3YwAmCbjrWIJugUWq/6hQX8y
         Odtd8Yu9hrF26XlcSTPfv3jnufs32X8/X0ouq+ERj6x3gb4AzAun5bvq1gAwmEKi9uhj
         Hoy2Smnng95rFkwep+x5xp4ALGsWI6p6APR8uhihQsYTkAgFqfvYil/GC1xwLTUGi/Qu
         P7tFxhTwYVsbOnYBuMPlGfrBCHUF6PLvEu3TfGM37vMW0OvylRC+i0vPZM/jwm3Y68CN
         wq4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        fh=SrEKuvVyiAc7edrWYsLk6mfhjYzZB0bSYyD+rW523r0=;
        b=D4rIUvjZV3w18iYuJEAlDpWcPaW0b88cSnDCozR1uVIq5vZ+/DXCsNTW9G0lKlONTg
         +wcHIGfji3jlmo4SLI2YUXOgFvelJlCSuylp4T1J0N9QOWAg+vhUuC0JLeLxQ+GgV3F4
         JwzFjodwjfQO6jePQyFZ6VqrL9W7wCyMdGbTB2HOfo0wN/g1ASkr1SWCX8SFpLSMbY0W
         9GTZxpfaE5a1NcDBzsllctvf/Cwyc5qYPdQAM/A3bMoaVPeEKQJA7o8L2XorlaPvwFJf
         081LVzLymHRuk+3/FIlHepxSLAUBf1kyW/hptdCJ9/4G/hKuSPgguh7nyy+6fMa8hTfw
         pFtA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621389; x=1798226189; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        b=Nmk/mEqQDeJLpSiedQDbAtzEvKljpebtaxfGQ+172Bswv4pv0mcfDkEHxvJ7bzH+sd
         gUt0OAJYc0H2dSjSVpfCuat67rFkbd9SXBAOt3uIWHMWYW84jJxPV525s/kEjydqZuDj
         v9Kn6jrZ+Kx3vhNpOcMc6GHkUiq3lJosnIDWDQuAj8FbwHWE8KRpu27E7XOu44ltinJF
         bjvxaIZ/YDt4eUo4O11BVWBL2EoIyyiWq+C27Qx9pIZghoaCuPwbs3khrxBXdiSwGXhH
         nUyqGsA9IAeYHsSe25xQe+ZU9VKFWiqjHyRnicvc19tSNnSSJiuOLBk+Tr0eygAIwuDs
         SOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621389; x=1798226189;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yZ4zzaWuHJe3WmiGk3qD730iFjFszt38dQxEaIr3/0U=;
        b=MNSONX4PrUIshKnADMSS+cbBSdYziqdHlURgjYn9eKiBKUt5lIC0A1tSzcxRMFXRq1
         /JHyqz50xO2Sp9BTnC4h9R3p6AOIASAQuohVg9sYjNtKlpED1yvyUcalHcYhr5PiER3D
         NkXxER/4BbDil7soWYIspy699tPjiOogNHmsOJvRFmNaX7PIhwVS/e8MdSb8uGH6jqH7
         mOvwaUwxwVXyqJDLkyQfxSnwu/T235ig9g++O7SkXxDFdeQrXF8NkA2nKB1bE/CKD7Dr
         6uEhoFbC4amtTeAW7dM0GzVR4op5BW5PShKToeBFYakOeL6OJH9oay8Fou737IdfRak9
         k3EA==
X-Forwarded-Encrypted: i=1; AL+hErHJWTrB6dLN0vBuSK1b+m8xS6q/tGvjs5TPsqTcRyxgyOfTlCP8iDjvr4WOb6jQ0duh4Axj@lists.linux.dev
X-Gm-Message-State: AB4q+uEf9cIa/g5rJvu5FnB7aTnwxv4QRzrPD1bk9i/5Jq5GjaSKmsEs
	G8uT5rCClHTkl1G778i4CDRfDSfrau/EIDsFzTKCuWrFJWI4u+o/SR9ssfquL6iqv6hlSPP1yKr
	eg7hT/u64GgpxrxsMupG53miPRYaOi8u6uLgQeLJw
X-Gm-Gg: AZFdTZd4mLqJ7ZbNHIXKKtkBW/mskhhPkDfOppjRolskO0CUWxx7IiPdPppEulfh/X1
	HsKxzhrvUl234gNEbOmAlLoNmkuxF+snjWXjrwBjr9Z/FIeJsDfLtPvuqfJhOkDjpl1U7cxAXQk
	DvDp1/MKV5Nij2LgdZmGC6d+fXnRnsyRGnBBBXqaM+ZI43D5yDBl//QYR+7SG322g5Kw+/aNEMW
	wXSDJcawqyjVHQO09ZV//W3k/hhTkT10IeJ3QvyZOUybBKYma0kMYsOWfTWeA7MKVHoi6OGDU2H
	uQW69GTXl7bc6aLj6lAvrhDBSKW0V2mM7j91AYY/MzykpJL5H02iKOPaNdZCr+OGH1vYI307HYe
	Np6g4Kd1Rh3NfXs1GDLVhrnC7rkPh6KkSzHR+bzgW7KsgB9GMg7Cmc8XDG87/R9WYwUymh6aVEo
	grJr71dG+T2g==
X-Received: by 2002:a05:620a:298f:b0:94a:d8ed:ad7f with SMTP id
 af79cd13be357-94f13849be7mr1059105485a.70.1797621388463; Fri, 18 Dec 2026
 11:16:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-13-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:26 -0800
X-Gm-Features: Aa3M54qEMfR3Fd4GYDMDrqEzaeWSlMlcEWK0WCgWWuDrYx5X1nwewxeHXJTSzKE
Message-ID: <CAC0gqY5px8GEuqogy_=QA++faCAvUU=51Eo9QrNMKKLiZY3fxg@mail.gmail.com>
Subject: Re: [PATCH v8 13/42] drm/vkms: Add KUnit test for device lifecycle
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

On Fri, Dec 18, 2026 at 19:28:02 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static void vkms_lifecycle_test_double_destroy(struct kunit *test)
> +{
> ...
> +	vkms_destroy(config);
> +	KUNIT_ASSERT_NULL(test, config->dev);
> +
> +	vkms_config_destroy(config);
> +}

vkms_lifecycle_test_double_destroy() only calls vkms_destroy(config) once,
so it never tests calling vkms_destroy() twice.

> +	/* Last reference: connector and configuration are freed here. */
> +	vkms_config_connector_put(connector_cfg);

With the refcount cycle in patch 12, this test passes while leaking
config (nothing asserts that config was actually freed). Also, none of the
tests exercise concurrent threads (for instance, toggling `enabled` while
reading debugfs or running connector probes), which is where the locking
races live.

Nit: EXPORT_SYMBOL_IF_KUNIT(vkms_create/vkms_destroy) in vkms_drv.c are
placed above the function definitions of vkms_create() and vkms_destroy()
rather than below them.

Thanks,
Mark
