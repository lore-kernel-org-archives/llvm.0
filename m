Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621334;
	b=z3KrqmtGiqMdsBGpV85A+rW54OeolprZqSCfi2Ho2RLzvWcJBFxh2CPqa9u5UotMxGFE
	 fC9ORm7gvAFPQ1P6W9Kfkyg2LAMiJR/VhUtBIuxs9Aum3BhQVDljOPL9KB3i4vJhr1hAO
	 JQ9zOErPyamrqKe27+Yfc6klgifid3H6/nOGMuadnyqkxUuzxBeX56d2XsvUzbLBaQKRP
	 HtXth0lB0I+P/w0Zg/XBDxdv7VOcUi17XD4nvk6iaPt4nHvizoiKQcfewXmGK/iAIfDRO
	 JH/m6PID53dT2RY2w2eIxNnTCkv/O0xWJdG1fkMRVafkJ6Jn6+j7XYVT5Cye9ZUhnxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
	b=V7zvhJLuPnAjuqokYfLInJZqB7xF7DJJspQ/wtouCm1D4Cdq/2q+mttHH0s48DgtDeuk
	 Uy7AHFWhrT0JfoKKSKX3iqgyb5yPfT+cCO4TUwP3hZRBhDG4paQITWzplqnY/6LevGl05
	 11anXSmWe8asZoewQJY5u/RggxloboZtCZQ5o5/bjd4PoneDwXuPrlrWw+M8CZD74ian1
	 0qSeHkw26Fh/7M/9RtSNwsY7IxZ9PYBep856S30avOrT1MRzNbxovlIQB9iRLHTSItdjB
	 PAm88wi1qyiGFCfXFMx2BiEW6TRszU1ZGjSqCDrJCAzjH4BPkTKrb2ZnWIMFfUI3czw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fIwDK2+H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8E6606A32E
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8E6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fIwDK2+H
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5365d26ccbdso26663251cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621333; cv=none;
        d=google.com; s=arc-20260327;
        b=VLNHgiqiEWAT3NXjSeYfWUMoo75bU/vP7q/A2w1MArS5JUnaKrLrppXNCT9W47b+bb
         3Z5q+rZ8J5OgkJagqmwEmTTCZytBgs0KoNfdh6BpbD7qmwJEoHfLJFOnsc2BTkWGyu92
         SpeO4IO3xWNm2XSY7nM5swiUKMq/cc45j943z0SewcVZbB5ljwuZqDlWacf8cScR4Mfc
         9+XVFATChQPidNqy4Qajl4uF9CEzcVNM50jIsZpAXmIhtfRSOwa+InYxvBEuJvYHDOCV
         RzXaVhUKk+AIkD6/lNa7MGtTPxSS9wVahrLCW8TYIeJwZCZP5GBpm+lxijJb8ofvymHq
         D6+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        fh=JqMoqS19rgHu33IDKp/4kG7nGcdauInoZ1jr05kGdp0=;
        b=cGt4PfwxA7jXp/1CJ1Uh+UHSghNmZ8JdpWtilHslTd+l4dABOyxEsfaZd8zy1PDNB8
         Yf3hlZPGLi1KwI59mAGn0S57CtsYfkV4daE6CBMG0gNtahJCX06eGWSJEqQUR1/YIsm6
         rCCxcfC5ZzSFCFNRG2JT5aeCMhyqxFGMJa5RGTCokSy+aXy2ie0WbxRavU7ag4cvDasf
         +bBLsRZE3/TkB0RUsQ7JrPii1seTDr1atMLD//NCfJda9d6/wDOEvgIlDAgqhxbdSlrR
         GfUzYDCvbAjrwcPxyMk+pO0QKFJBZGcytaXz5jHPJV1VswRWm326Ii2V2CSK0TEJLswO
         SoEQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621333; x=1798226133; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        b=fIwDK2+HP8oK+fyoYCYwl0OpXZUBOJi0X3ms/vZmGDsDblXMtZ7rOoP2yDjkrb/5I+
         l/V84eIwjujLI4J0A/iRsH48txak06aB//mTvi/jENkdlq758WHcrX0q8TDurEvFNjSw
         MJY5miXEkWkQATBX60yTajo7ZpwTu5PiM4gE+ct2RqMTGMpoPbke4nHKQ8unHpyY/j/u
         kI90qK/KheByPrNuMRwIm0UpsNRN69WZ/Haja/JNXMopWGptw2Xph1f53AB+sX9oOxaW
         sAygeZWPQ3RdFiOINmDUwiYgbxnZxYD7mDOx6kERKlE3Cw/OqglapaMqvnRAqp7W+GUs
         +7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621333; x=1798226133;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
        b=uCXJehpbr7ljmd7x7AGO7ycyK3oGgGBQ2SCjzpXWmkSvjPR+X5kZ7DicYz6hu1zTBX
         UK170sE7jPacZVN2jTtju7f03OOHkZm/SR1spmi4V0jssBv5Zh7C6gikrkEK5iv3IWfD
         xHz76RnedTCYJvvm+5j6liW/oIEWhY302VmOSOs12tsT7u3FMQzpMFnCqQB0jjMhJb/Z
         Ey4vGrNpFrScATRkF3ftDV6n9iW1ak1Izks64J+j4cxJV4DljIs/Cq16uK2BsNSwRTWL
         cRVTbySth3v0zsQT7F0icTCNeA6CBz7tMusHJadpdcNx91fUemnDAhPbgSI0VaEqO6eN
         cssw==
X-Forwarded-Encrypted: i=1; AL+hErFCOFTFga01uM2HS/erlLX9rJ5HI7qEmH12iYZg0oDJWw7qexRZJtSgGRK41+e6+TD6XS4S@lists.linux.dev
X-Gm-Message-State: AB4q+uEWD5WQeIa6wuENLeSvA+COQx4+NNZYop/9N8IR205Wh84Y7cbp
	+PrSYUj40pknMZTYWTa0pGZjSN0CpsSi648gzSUsezZX+zLyX7HkwEfWAmk9M8yWKyrcW0YlGjr
	QtcdQPWAWYnFAL5m91jSKG4YYCx5MiVZMVEB5z51I
X-Gm-Gg: AZFdTZch3G5fgNOMbVFyuF3df4nRrzhSZi92NXwKTc3TY7YffVsgwKDoPbsq76bL9Xa
	Pfai6j1F6PrgoLoNJl+THiIm+5Qw3vcJB1/jQzLJ457et3wTakQlacEj8iAUyYfUweEyGesNCro
	QdrM5LX6HAfMlVOx3CQjpu/n6FwrZkzDGHVJzFqBOdpJ4+GTL5aKB3XiNcajo67RDIQnO68jKtD
	WD6c0lO0aduWtd9Eb6JzrVMqqR8PA2dO7mjz3a677Khq4ZKQq0k+4kMZNQHB15ljzp2GtQQE62W
	UdhQJV/TpJa30deu7vxBaNwa/c646FX7+nLXu/VEtP7Wsw3TJxNokdXNDgSjk4kjvRmtx9OKR7K
	6kI7ReDC6nKrM18Py6umQWyg673vptJ1RWEVQFkD9a/RV9iJ5JGL7elajQ7MI71v7XjVnYM9jWz
	f3Sa8R/mjxuQ==
X-Received: by 2002:a05:622a:54f:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-56050a518bamr105772871cf.56.1797621331016; Fri, 18 Dec 2026
 11:15:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:30 -0800
X-Gm-Features: Aa3M54oVjv3oTeO_qFoiAEG1XlbvlNaXLySV3rtojWSZa9FSW8hjDwFdz45puAE
Message-ID: <CAC0gqY4tNobosg=g7Tm8EGGgz0C9itGyOQwc2_oVDK_TF=ikig@mail.gmail.com>
Subject: Re: [PATCH v8 05/42] drm/tests: Add test cases for DRM rotation name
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

On Fri, Dec 18, 2026 at 19:27:54 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Verify the DRM_ROTATION_FMT()/DRM_ROTATION_FMT_ARGS() helpers.

Looks good, covers zero, individual flags, combinations, and the full
mask cleanly.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
