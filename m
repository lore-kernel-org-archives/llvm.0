Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621445;
	b=fhtxkHlGJ/UDIivKnbfr82AsaAZnhgzwEOXTP5zbtYMXGixcrkdH8cEbK4OArM2pGMpd
	 CbT9sAWEE0kiEjI1ErOHq1ps0v76m8mKNnkh0qUPQNyZRq44ZOyQd3VmOfRaeHDm+eSnw
	 yK9Iw6GuR+wVcXLr3YpbVdsQttaeYFKGGrqu6hbgebv3stPO993GYInybERo5raMl2Q3j
	 m8AZLKZbLvKHC+fIPmTKMZb6hoHPdIbKfxkWi+JvivHuj3an0tvhGuTK8vZ3Fl6g5Wo7H
	 MyyeooGwtcFYcAsxnr1iDHj1iWdEkT/d5Hqxow0fbuLYmq5LR9goidRB0d1VTHXuJ2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
	b=x3mR2+KIfcTrB9MDFcJnlD/S+c+1DCpY703pRO9HmNHEZrzNbkItetHWyBOHnmQbJ+la
	 IDQ6YjFgqYT+redY8Xni7Dxd7UL6txlXgHSSO7TOIY1QKjMDZKSHBII3UHyicQWjx5iOW
	 VJsV+7908tRSxiri+k7F5JhmFvILpyduS4SQmk7VOkeYk47bidNS9E+LkiVKCaMeMD/Qu
	 vuIdoo07bk3kvyraShS1XCYDbN5I4N3kuW120w+m3/OQO6Js6UuykGTrwija2z4rkEHlM
	 6jWg6H0XK/S/XYSIO2BM0ieWQOCxwL0qglni6l9bNgvXtSP7ktCuPLkGINlIiaeu3wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iq5OJcRW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE7F606A33A
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE7F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iq5OJcRW
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5430f70c827so23600411cf.2
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621444; cv=none;
        d=google.com; s=arc-20260327;
        b=nu2trVVMpmmVp3UrUr6udrE/V/Vs2Ejfiy3CSuHlN43bESvCsb40T52RwdMMN8ypqG
         musYdvaEB6gF7MZXX+lXjSjJfmDSD44/WyKrr/o6fV2h+YpagXQ0n0kyKh1G+DB2BD4l
         MUBhYPa/SfWCBvO80hje7ptx6/Ek8RkJYVs1F1twOQEgTS15syyhqW1G2rtGYhUeiuqO
         CCdQZKjqyFevZTk+IJMTUZsUF7d7bTlzYjWlKy2ZovyjZOUbC2gUmaiZW8Qh7wRCEoFZ
         mdS6OofBvysFHe1+QUNugVeM2wI4bQh2I9NSsKlU5JpZuKlkjy0EhftUHVyK0AlSqOSg
         cAyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        fh=4G2PQoxVyw83NuoLnew89iBYdpDy61vGQQWBfDwBucw=;
        b=jlP+/Zygdw5F6pGqUTtB9aF0oXHiUc0S9tqDA0h1lxoPtfCwLT5FpMjdV+Xc/tHwVt
         wJopKyfzObV2k3kKQX455g4+zixh6hutCqSUW/gDo/hYF0FvxjJjZIPnKOhnZI8ipLlW
         KsiDdSMQUVTbw75iHTVV2+qNVYUzwKqq96qEmvYchIdkmIw/tns1CQFWDtIQVvtJ6m7o
         85JSP6TSwyIKXrAblKBZRB2lYWEqUmIMJ3Q5PePVpIIqVbEEAUL//c00Z3xv8Gxm7uto
         q//n/7XvE7jGqj3kT58wlmP7uGqxUblkd1oQzArWvqLXZBWVfsxLeRWPAMpfiXCeEnBY
         U0dg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621444; x=1798226244; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        b=iq5OJcRWdpmTWzLYroB8Gg/WlNhp0q/Zbw9Mr55u3OcJ2ZKR4QIWcVK/mer8lGrSdX
         n3/HPBHg5LcHptOQgdaGwvt4S0SehPne7FtHP9gfLH77uQEcDUJAbZAPhrw3NTnjBuPK
         dR/extJD+ifkX1CluYIhffR47QwVlR4tgcroTxBnqplh4DT8NsAVikLk4nA/NISVgdDJ
         NEXHQl9nICHWW2i3QdbLkgSrDkmsfqjDhOo4Hug2dqJlRb2no9IZoGVe6sM3UEXv+kxN
         0D0sQhnpicRqO/CJJQtrQ0bEO+K8h3FGoEp4wTgDz7ZHovACdHwqMlFafbq6sp+DBYCb
         hOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621444; x=1798226244;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        b=rFB7Ln/HLlVvntG58s3Smc9HCEijRitpP0FJg2n/NFnQ4RtLuD/XY95uoATdsmO4vo
         cXcdMJ/s85tHf5jv+E/sOFXwoD8lJRu7kEw2zSr0B8TD2yA79OoaX55ZHBwlkIxZWD54
         FUXKkt+mODoiJwaC28fwHVapwJXEOXUBHYlTS8EGMoNBKPpHSz4oDfn40V8LbfTODpaT
         u2VFC6gcl6KocawITYsYMqoQnmlhO8KIHEJWLJba+QdDzyqWUG0GjoSp1sW5BRbICCCo
         EzNIBd2tb6fItCr1O+adySLMLqZPkIhEVHHprldQRV8EwdkwrUO3qfXZZD4zUQb4Tytm
         T8TA==
X-Forwarded-Encrypted: i=1; AL+hErEKhS6jWWCyP0LQgiwAo9obuLF4W/NhFiioRO9dZoYCzZMjxrxboeQoSBqp1dH0s0fiU3/p@lists.linux.dev
X-Gm-Message-State: AB4q+uEyGguwtxlklX3fkAcCvz2+pEOfQaugineAjJNVCwTA2xVoJE2i
	PTIUUD/W1ns/B1Y2i+R50kGLhuxqcDumigKE91za+n6KSJ5hGQUhef+p93RrNjCZN1+49U+2WKO
	TsMdHxTMequwUj712+X1W3PIl9FLhJNf08UGMBont
X-Gm-Gg: AZFdTZcivRDeE5EhxlvM5be12hO05/xAexweTHP5vV9yBcfMN+QpnHBF1B4FPC6+DgV
	vytFE3dwF5Muhzun3HypH2PhLo4digKMOCthKaVXh9YUzs8wuTgRaeSMx8IsFNsW9BJZA6Beeg8
	/oyuQ5JFkfcNLhV8+EK2r2Ivi4yRVKqFrC6IfoIPm6A8VpGVHiORSyOd19ItiAM3hD57HLmmY8D
	Eyk82cbR5e+EQ/CJcrHXlyh+FiOX6DHr6I8wI00BoxYhOAJTIQUYblSQjHBXUW0nU0qavgc1i0u
	dLJw+8bOJcB5Bt7k1Pk6+l6R4H5oEs542pQvGm4SooiEBiBci5RF+Z7UxbtbBTHYKv+eSbE5rxG
	5zjnr2hnVRf/nbm8KvyKbm6ymiQZBaxnnR4hmVo/qzXtRpDXewIFt6jvYCk8vGH6SiJ69CUoWb+
	3hOCXo5UC4EA==
X-Received: by 2002:a05:622a:1b92:b0:55d:1944:a2ab with SMTP id
 d75a77b69052e-560685af264mr1856461cf.49.1797621443359; Fri, 18 Dec 2026
 11:17:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:22 -0800
X-Gm-Features: Aa3M54o7EqFezveotw_9yq6lcTUKjGDVq2GQNm35BgmPVUm0obl6c3UIf3aqP3A
Message-ID: <CAC0gqY7CvUKhr0ZF+OsnmWeZvgs5jcWB=4MFXrs7UNdBb9Qj-A@mail.gmail.com>
Subject: Re: [PATCH v8 24/42] drm/vkms: Introduce configfs for plane format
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

On Fri, Dec 18, 2026 at 19:28:13 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	count = strlen(strim((char *)page));

strim() strips leading spaces by returning a shifted pointer without moving
characters to `page[0]`. Discarding the returned pointer here leaves
`page[0]` pointing at leading whitespace, so inputs like `" +AR24\n"`
fail with -EINVAL. Casting away `const` also mutates the ConfigFS buffer in
place; using `skip_spaces(page)` and trimming trailing whitespace from the
length avoids both issues cleanly.

Two smaller points:
- plane_supported_formats_show() calls `strlen(page)` + `strncat()` on
  every loop iteration; tracking a running offset with `scnprintf()`
  avoids the quadratic scan.
- Writing `-XXXX` with an invalid fourcc silently succeeds while `+XXXX`
  returns -EINVAL; either reject unknown formats on `-` too, or document
  that `-` is idempotent.

Note for Android Cuttlefish: our userspace tooling currently writes
`"ARGB8888"` / `"AR24,AB24,XR24,XB24,RG16"` in one write, which we will
update on our side to `"-*"` + individual `"+XXXX"` writes to match this
ABI.

Nit: it would help `configfs-vkms` to mention that 2-character fourccs
such as `R8` are space-padded on read-back (`"R8  "`).

Thanks,
Mark
