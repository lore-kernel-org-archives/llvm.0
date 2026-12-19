Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797665086;
	b=Mum7ulw+huUAlojnez4Wpzwi2OaWwstUa7Wffc7SKV9z4hjfNh5LJY3Gx6tChTXf36By
	 kl0T/55q3+r8+WsjHauptemvlZyMK0uV34yN5eDacdt/0c7NTLfs60uQ9uQdiVSsXtFxE
	 anlr35RgRNkA4/amiP1PH8dOg2M8K6Axd/9qKfp4a050nn8vKWV5fikHyFqgCzdYVcXtx
	 IL244/edQW70ODKY4g0MGNxhi3O46Yh7wKB0mHHm0sBGUAYUQL3Da3CTjzlOkbM7HPhsW
	 ik0MP+JNFPy1y9yBmjSxbHvtRMusMYnRQMY3ZfVqceeqAbkEobW87kiNd1gjg+QhyFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
	b=q+yJ78soca6YvHq7tmSSDSglg5Y3BMv1mCaprGa25g/k0VHV49/hr82mUlpF5YSaYX42
	 2kigSqMRuB+vV/ZXjKTLYqiETJDeIpwldwrL5bYCx/LOMIGX9HCd0JKJHI7D0+LrEjYlA
	 DZyThg4w6PRwnDoRJr0YavR+uKeeEmWSKujmet5GpSFT52CJmB3Wjxd1TPWaxsm9KOVvL
	 Y97aFudPZh0zvNj+pMhsj7wSF57AEmX9b9ip+z/GmLk5RsvL0/u1sHXe3fI9DUlp8RDzs
	 bGy5jaqjw6g42asyczPGSMQObiGTqSImKsP+64FfaIgvZOidFH/SAXo33kWO5nSKzng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XzO3OBJN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E70B606A331
	for <llvm@lists.linux.dev>; Sat, 19 Dec 2026 07:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E70B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XzO3OBJN
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5606ff21b94so86821cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 23:24:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797665085; cv=none;
        d=google.com; s=arc-20260327;
        b=L/y5SYCiH3Jw4nhMA9fKvjEl/cCZZjq3BbNoiBTRCzLEKMSJQpUf0UGqzPqaRrGP2V
         GhS/WPvtVxw6hgPL38I31V12SUWtXOwAin/e76R7EUvsZ8ATU98vIktqCc4MegwAvaOc
         uaOMvA5oOkJzpAEMIdSCcml/59aKepIvO0loUI9x9EiSDbEFYoxvC8BjBT5FjhZkDLhr
         O16/CI0LlO20byCSxiDGxnm1+hG/qido0SuXQJx8tLjLb3dkjlCfcrCW9bYzi+kD9vvi
         CgYq21VyJNTH7B2fiDZWGLtKpLtLSNMLEHPvYFssSqjmWpelupqUhLVvXvI6kziM/hqy
         CXeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        fh=98eqbrZKzJxINKlYjI8+U3PneUK59PJwIVtnnvvATsE=;
        b=UXioY0V2eYo1fGNL4gYPEVVwITMtlbXWCRJB4475PligUIRPD+WlRa08B/qgvz8DbC
         n83ra0DSQtmDYWcIha2aPrlZrP4syBcGmbZKuVdF3VtrV+52NvD3ofTO13LZFH24FelO
         tPHel7Cc0Wa8veDzeLLCtO8BL0yEoiGRZntobfsUXEnUssrE6nX0f4M2AsI2jaF7nReJ
         tp7E3ByUbBmnSk+jQWrUb1sEZZGt092ObHWHLQm8JT/MMmM4lQ0XMNl5q/PC1vncOceT
         9ZUPeFZ9LKdYnmFerJvzyQAZYWWPqY5g2RsaFA6CgjUYjw5qEnlsj9J4r+JS1/9s85DY
         48AA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797665085; x=1798269885; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        b=XzO3OBJNA6ErkW5sN0rgvcuaKwqgJbudHBzFpT9GjhPWNukBeUvDs21D44LZfwSZVE
         Xlu+AQavrQ5CC6L743InXUXNDyM+WtkbUjvsgUjW14pRtter7lo8xCcQaAEw5WT/98gl
         P0+pft4a2aMAFtqfDEkRhigph67+fPioP4PrfeIq1SyzmhFCkNBkA4/A5hnBPM0yOsRI
         CIKnFd+BapBSyvpykbjjgXPqEQe3dglmlNdtc1Zioe6QBZXNGJq+U8vk8lHvkxK/mfDY
         mlLeyHxRHQOUG3YEC2U6BvrP6JOz05ndiAu/wMFDhojx0BSQadeUP6sKQwcV+SrGstx+
         RXAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665085; x=1798269885;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
        b=Wfxp4zxSddLn/IP4NYzs2VpOoIQwb8Ck8C/zhXsjA9Rfijs7bG/lTRn/O/X8iU9VVm
         oaAX/FncsIf3VBMiskmcsTpMnz4i890gwwLWh5bb9WeBxN8OSjGWhD8fMQPNa/xqvJhD
         da8s1+f/k9Vkh64WbI5V77fSji3/cNR1jwjngztzLET3R7LitPtuprxR9nP3GAZQcnZn
         V/8odqaY2dczLXKj0TdPS668ibqQMjmQexL1zl5vGJuYgexk/AzWCPiVkvW52Q+7LWBD
         bRdtsi5CwqTbPPPy5Vn31QKDL52QcioNSlN5ubpcMHtvrfVn0hRsf9IQ4LbrRw9KWbJq
         s7Cw==
X-Forwarded-Encrypted: i=1; AL+hErHUMPbKvlzZxJA4ghfn4+myeRV/zg6BLFGkXYSQNmkB6tQKgBjZMCVaK1j3UlL8KxUyzvu8@lists.linux.dev
X-Gm-Message-State: AB4q+uG5wP1AmXWEZwOddGUrZUqjv/zw4yNlUwKTc3aIwRW+HTdzekiU
	pOC2Z/zvUQMI9uI9rFxpVQxhrW7Yg404FTbNmIc1W96ChIKHyivsxrLuSFfv6ZD5ingq+HjxLcK
	ObVz7c8MWacy1vkpQ3/om9vFqiTqt6FqcEnKaTPlg
X-Gm-Gg: AZFdTZeIrjj0+CUgX8pEYb4uwW9oytWLhm8aZwL839TKQ70k9Cy7mX68Rp3aNKxOPKO
	uh9sTgIUAdPGv+ErWhnRh4Lw6tD7bBLUE9hdJIOFwtnypk+rNGt+PpsygEiVNZFb3/ZFF+VvDBM
	qsMuBRPMfiuMfmgfCK9sY8pjMkbw7W53Zo83UWZrx81pyq21hiBI2ERS8S5vADISRux/oSvz6yu
	ezLcYp5dMzXNPmNp3AJi+AkPB68AJUM4EKxJd++BTbW2TFRYrIqrsq4UGdL6qy7N0f8StytaaaE
	ZGBA8RkatoVCYjMhWdYKKpmqYekGAVEXDI8Rmq6sw9pdc8UvkF6WMFinXLwdzcxeu3klaJ7JXgW
	rMNpJvwNv9ucMax6ecRc2482R3avSK73bWVV9CkfycFyeD6q+jJdUZjlaQ7SFxsVGEp0htIM/7x
	dWAD81hN1YKw==
X-Received: by 2002:a05:622a:1baa:b0:560:2430:f975 with SMTP id
 d75a77b69052e-5606c4a8b84mr9223071cf.69.1797665084795; Fri, 18 Dec 2026
 23:24:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 23:24:42 -0800
In-Reply-To: <ayYItNsuTvvbVrTa@Oarora>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com> <ayYItNsuTvvbVrTa@Oarora>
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
Date: Fri, 18 Dec 2026 23:24:42 -0800
X-Gm-Features: Aa3M54odxvKwC4uu55GzDfJV7IXEZDTL-ly_iXUsEoY471BWZ2qKSv_605p-of0
Message-ID: <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>, Haneen Mohammed <hamohammed.sa@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Harry Wentland <harry.wentland@amd.com>, 
	Lucas De Marchi <demarchi@kernel.org>, =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Oarora, Louis,

On Sat, Dec 19, 2026 at 05:47:21 +0100 Oarora Etimis
<oaroraetimis@gmail.com> wrote:
> I'd like us to start by laying the foundation for VKMS: separate the
> ConfigFS lifetime from the drm_device lifetime. The device owns its
> runtime state, ConfigFS only builds the configuration, and ownership is
> handed over once at the enable boundary.

That is a fair point on avoiding two mutable copies of the same fields.
Having the drm_device be the single owner of runtime state once enabled is
cleaner.

Two questions on how you picture that working with VKMS's runtime paths:

1. Runtime ConfigFS updates: `connectors/<c>/status` is already upstream
   ConfigFS ABI while the device is enabled, and live EDID swaps plus
   dynamic connector hot-add/remove are core use cases for us. If
   ownership moves to drm_device at enable, would ConfigFS forward those
   stores directly into the running drm_device (guarded by
   drm_dev_enter()/drm_dev_exit()) without keeping a duplicate runtime
   copy, or did you have a different interface in mind?
2. Teardown with an open fd: even with one-time handoff at enable,
   `echo 0 > enabled` or `rmdir` still has to tear down a live device
   while userspace may hold `/dev/dri/cardN` open. Holding a standard
   drm_dev_get() reference from ConfigFS and calling drm_dev_unplug() +
   drm_dev_put() on disable/rmdir handles that overlap cleanly without
   any custom kref or RCU.

Does forwarding runtime attrs into a drm_dev_get()-referenced device
(instead of keeping two copies) match what you had in mind?

Thanks,
Mark
