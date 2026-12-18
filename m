Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797621426;
	b=XZ1P/z7YydfdCaypWj8SWthU7FDa2z9P9Yr2ddiMQBz/o3ym3fKOFS3X35R4vko326v1
	 YvWw/Taj6028BVoOmHbHm28XgTgeR+9JvKdXh1nHFBgFbdGl+TPPm834axI69qn8cuLwB
	 1aQ9zmAyaibJBpvbfcRvsDbwkzf2g/EJ9IxlmxLsU6R4kieHIM3ys9JBRE5yD1ODd9jmz
	 fs1iPkK3GWxvYVvkgs7WPD5t7f2h6Ulr5G9h2glv18Gh9STk4Y029F//ZjPdaJd9UOXtn
	 G7A3K+5yOlqJaV42EMGsAqlU4V5raKIHPkxw4gQLKHRnLrjTDGeyeluwFGdyoxCnw1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
	b=Z2+cbL3oaRptR1TRcpEuq6TPkpruIYoUne+mISF5D3JWysyIm9PNHIkBN+eFL5sCH2uj
	 4RHaw3qdihZKtkBN6aUFV+SjQfIcV4JhsyvfyQbKwJQmJV/iu/HRxbTHpIPPvRTgXRWu2
	 2My2i8/3FKqm66k1gm6FQ1xhRhWt4qy0qK0CawGICknXjWgbxYAQRsdwwFJY9107G/y8q
	 sNZH/NFPFtm66Msz1oFuU/eOvrNB3ccZo+ZmYvaGrvWMAo1Mn0xahehYN4pRIbnvBSfy0
	 CNoGnHmfMwM6QAiyWYtRrwCuSnLV4SQaWr9mwMhYB8hT4aEQ15u5dUb2ymZJJ0h8mkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m6seybJA;
	arc=fail smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDAD606A333
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDAD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m6seybJA
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5569551d19dso9303291cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621426; cv=none;
        d=google.com; s=arc-20260327;
        b=SRIzbvKCMl5gE+bODBrtrNcmE8efwzJFXwFA2YTriJDREuGxTVClbUOlurcXHrkfX/
         iOj/TJYQ1cVjVF8VG1045MQ+CtPgYwkVe3L/AkUoM4Rp2S5Unp5gRVUJom4DE6+2DA97
         f/X3bnuwLvR3ahROqYvaILz7p8yg04bgVDvEefbRJBq7Hucg+3Gcs2hhdQ3PxUWDKS8S
         aT4X6rWZ9LaAnzKdmRKNRdXMWUC0Aao6/bVe5XR1PiH0p4cRUp1qXa+KcDB/TPlBy+UW
         db+h9MYfOBVeAZDGrc7Pc/s9JQyc0ev+t1K/svJ9FDIgEj/FikaKQIJjtYGDw6PGcpf8
         4CMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        fh=q6ujEflLJE5WASghuIRf2Qd/wvOjPrYrKv55KFCjsgQ=;
        b=kAPVVi3EH2yVEtPS3B+bMj8u5f0kV0mui8BrPM+pdZXmtfvnfNwY5W4KfCKtrNOFrQ
         0jWca50X1Ul1lFf2J8e+maR79I9a1DcP7iHfY4199KTWtt1Hv+5ThvI7LpfxyXMt+vMk
         97Lm09BIxCGo7SU/pRAst9zlSdduO9E3PJok/P+9vvGEnOSlUsEA4gyBg4Mi4T+XayzY
         ITR7FduQih/2y5pem/FOuMBeh70zkSa3VFp7ehAG3OgYxMtt1TaQKE6CD0HzSUbLrMAb
         hJWjy4iI6t/3+QcjaL4NEw8ILVUzki+cPB6S3og4OObrOUmwDAR5XPGi+Ayk02A2fIYh
         8O1w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621426; x=1798226226; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        b=m6seybJAvBTYmbsXPZ6KGOJZDfKGTs3Mqufdvv6CDOOz9d5M3oVjqYUE/XO3UvwXRu
         JfNs/LNM3972oCGsffda5zxig7PUxx4Mtbq5l6nL1LxhGfkX0dg1ouU/FPsWm54RvdDH
         d4VSZ0gTQ8dDI4RXuRhl02YjQsFEfz8uselEu1RfCqKDf5njjSOowc2XnZTtPp+re31t
         EaITLkyxCyxv18ENF8N6XMBPr6fVwFKYr7lmxVE2ejziGEGkNxpOSxIidJZC/5KQ7haG
         /cUGhZ0oAEM3sDGdBFm+1N9XNROdugsNqu+/rn4Fy5FnwgXwI0ZmtYZnz1gDVG6hiOMw
         vY9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621426; x=1798226226;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        b=uIkZBaDiCCocxTaI5tjKV4B8DZ0Hi/90fqcLD1h7EhgizuS2XwPrclSMN2YL5UAu4S
         gQ+xd+Y7N4HMv0zNLnKPmeI1uk2EKbv96Hg9d/y7COx6jGk9AmsZqMwN0bH6SrmZlGd/
         8WvnBOlj+O5OsBRlC9k4dFzop5sII2C5w1in6jJU2FVoMUuL4VA4IcKEipcoDo7CoHS4
         vJQ9hrW4dCpGLKtl+dUo3DMX85fEbJAtjZiGXQ3QfoASt9D6fQM1sC8D7/J+keSq3Cap
         /2lOLx5TcdEMjLU/O245jtUiYcGxXcQFp3LH380H8yN7v5VyDtx7obJqA3QFJFHmUNBA
         Vi+g==
X-Forwarded-Encrypted: i=1; AL+hErHvFp2vxJNsvjLd2A3lzeJN1mURcb8A8SSX7eGo5+Vb/PLbL298Mxs+LxgiRhlkrGnmYsac@lists.linux.dev
X-Gm-Message-State: AB4q+uFB5lb3QqOM95UfTvFyGLQXyRO3cqp70IQ2ZNjvyd6DDLwTMIu0
	Lhy7Hq1jp3uRkOBDpu5Lmhs3Gx4ZfvOY1PXVbhXHmOJUM7e9quO3VoR5I+JESWWBjMUV7b0g/N8
	9mts0uoL8CKQmGq1lkyJgDVoenRlwQCKkME/y0eGX
X-Gm-Gg: AZFdTZc3ugM6I9plC7KMTrlOxk2qu3ufpYoqtl6bSnCx/bt6PphlYJeuz6TQgWkUGqX
	YrVBq47WE6RzfrFnSOyn+O3hsxRH+yGmdYTfjYqDvQgMrnW0Sfqa27MQWjoaf2hy89Ge6x5vNq2
	CO6qWezNULl67IW+IE6yauxAm9npOityB1VuX3yO065TkCgPygT82kHKIr0HdKymPozIcD4Wy5C
	b2HvKXJOhmboGu4iaIOPwrw8UY+Dmh4Kedugt2F4A08wjcy5lMTlxVh2Plq4XNI8msRGf7GeT+X
	q9P0/mF2gFVgZuBsfU0RJob3YyQgiOnLF1+J1/WmWNLSZx21W//Hl2I8fXjM7qM6/WrHFn4/cPj
	43IhJYMaP1QJxbRxSieXtH8Opx9HjS0U/eudle4FprhA5KgMOCcW9k7MkKoEcv6NvO/DSSeUphq
	6C492dKojM4w==
X-Received: by 2002:a05:622a:e4c1:10b0:55f:117d:9988 with SMTP id
 d75a77b69052e-5606691dfedmr12729721cf.16.1797621424981; Fri, 18 Dec 2026
 11:17:04 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:04 -0800
In-Reply-To: <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:04 -0800
X-Gm-Features: Aa3M54pD6vcOicJbo3SJ7qOtF7piBEhtFBuWOJFOo4-q9diBOdyyStSZHqBk2JU
Message-ID: <CAC0gqY5vF5vCBtGDaNnaa-QWGtNhK-on+-X_mpVz91WPOfq6uQ@mail.gmail.com>
Subject: Re: [PATCH v8 19/42] drm/vkms: Introduce config for plane color encoding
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

On Fri, Dec 18, 2026 at 19:28:08 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static __nocfi void show_bitfield(struct seq_file *m, uint32_t value, const char *callback(unsigned int))
> ...
> +			show_bitfield(m, vkms_config_plane_get_supported_color_encodings(plane_cfg),
> +				      drm_get_color_encoding_name);

Passing `const char *(enum drm_color_encoding)` as
`const char *(*)(unsigned int)` fails Clang builds with
`-Werror=incompatible-function-pointer-types-strict` and relies on
`__nocfi` to bypass kCFI (`CONFIG_CFI_CLANG`), which Android GKI kernels
enable. Turning `show_bitfield` into a small macro (or 1-line typed
wrappers) removes both `__nocfi` and the indirect call cleanly.

Two other things in this patch:
- vkms_config_valid_plane_color_encoding() does not reject unknown upper
  bits or check `default_color_encoding < DRM_COLOR_ENCODING_MAX` before
  `BIT(...)` (potential shift UB, and vkms_config_show() passes an
  unchecked default to drm_get_color_encoding_name() when supported == 0).
- vkms_plane_init() still ignores the return value of
  drm_plane_create_color_properties().

Thanks,
Mark
