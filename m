Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621501;
	b=3pLXa7Hzm3oGapnZUjmSPUqT26vWaLB3U4C9dI+9ssbguiBRw0L1P9ZIzpEYvE+HqcmC
	 hO9MHP5FrmfTKVE7lnZcXqfRQ45cckY9iXWPK7PExXFZj15n3xb8dtd/duVwLkVxuuoRq
	 GWdqfE4SEsS8vA/QBM1LAchbIeF0CNdAFVyOCZvVTCPe8EvGKrY0PfTOqzqo9AWYShzyH
	 J1cP3phkxDQ3evRRG3YM3PJNUGu7IsIDNnqnc6lVmaV9Zxh/+VZU/IaJTyuTpzfxch+ng
	 wNHJJu9xvsfyie5pr/2RebsXsV+wTzyDHECKd31zGRhSTuDzd5Vga8vURThu7muEe2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
	b=jzmyI6+gpG3SFyyu/sumLGHP1xE63uWFjLxi/3dgY1dcvBNEpCJW909kAHDeRaku5XE6
	 duUWE4Ll93amhNh5ocqA0mocmpVTe75dpOPA2BYigtCPuwqwdm7hm62lCqyPZ5Dt5ULm7
	 a8NseXCc2cPsCYGi+m8PAA80MQxeKe0XpSfVjLtvx2TFHqHz7RIDDoH3FqFpRRHE/ZqAo
	 Ii4dY2wsv6KTxxqkkKOrDHtdVVLncfJ+n67QccvPWniLDiAwMn0paT0Z7b+mlx20YWJre
	 3QOEXrWsoK15N3hEonZhCAZrQMa8jnEbDYlhdxC2Q94M7/ohNKim2MFmMSD2nmcmf6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D0e4PUrR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA819606A334
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA819606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D0e4PUrR
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53644b28706so26272331cf.3
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621500; cv=none;
        d=google.com; s=arc-20260327;
        b=BsjxXaTlF5gFE/cHo0+nB/B9MD+fR1pnd5VQPsUohLkQ0o4q/yDov5k5Zo1NwQ386e
         4EKdc/3T/64F25XRjLs9NdGHv7EYZ9kt0zMbp+DXnLXlbTqk7xuBPOVbm/bccx320949
         Gz51Z2LJE/e8crRnvNii+8uO0lkxkIJFi2tNupSnMdoN6dWJ4FNuNc0DgbsJXA+YjSp1
         1bWG1tNORxsgqQYqh0HrdtHmKSrVNglkO3yBN5vgCeGKra74YQJY6IBGAiDdF1+GJqT0
         VoXctSwLoH6Ppr4LCCIItfx3as8VDpSKvMQrgNBvsju07vJK9/EIhHwUwXu3QCV8T1MV
         VPJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        fh=pINQYE5UP6LD5R+IoPU1AonMKy5H21xeIKMyDe7fPIk=;
        b=MgD3nbevzx6Yr+bpxry0NWQ7bZrCRc+wDyWEoM4MsVGq2WFfayUzZ6syYiD+SOc50I
         jd+R0nytCMbuhSvpmXQaTO0nXymU+adxrqpdel9tv1EOwtXYN0ALkVz7yOvUXBI1WLpx
         J5hVy0QlXcnDvZkEvtaAXd9cJSuGjLWW9EsxiC7/UiN/9tnr/7OT5raltFtFzR72+w61
         imB+5nc1BdgxXrnposzm8QYCnDvQnf8JLfoIQk9HBLBVoYJgRVZ47Ebr87ctKZl883pV
         cL15jXTIwF20EIKkt7mW9LxVnhqByCE7I/kI/qf1F2y7/PZtBQRisL/cH9bwIjjVymfl
         O2Kw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621500; x=1798226300; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        b=D0e4PUrRwRF9NqQWw/iexW/9Yw0P8X5YX+iW/C4qhLg7NSSJxYrACOzQaGrKov9lej
         ycgrmioGln1eCuYVIXcoVzAAcRL8cde6JNfWGIBC5Iyp487qVU8VfIgW/BdP/vZoJYSb
         /d6OCzJW0NZJeFB4eWGHUp12Ktiu3sbOHzJI7TzX7PicoU7TpwM8Wf+YHVS0RSVF2bZS
         55wQLYVR0aTxrUVzv7DO7TDssUlOGuFlu7GvbLS33E9+2Kx7zBogcD4bZrKWYMlHzIou
         Q8X/2dQGxwFb9T7zh+6HfOwPU5Lgp1NpDxV+NJlnlegiJCHMO5DyFdKQ1ykcijh9Edr/
         xM2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621500; x=1798226300;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
        b=u8tcTLn2coi9YtnF/i91yQ2KH8WDQCgvJKJ+PktRlpG4fibnZjvAU1gY6YzGIjUn4+
         MT0Ysujs4lSLDtyrLHUXH6+/f0P8opmZ1rFLrlLzEvCWJNaURgCUTnEEv00lywirz850
         JH187eGGzISl1Sfja7LFf+RH1rJXcZnPxIRNcl/8HvY8EHVDuG8riGNfEf1VgshVBOAV
         z9MNDozIQhBpRmGPs1ojXLULwkLtqTjw7kI1wAsJSLcMkIEhezi4xQUZUoMBTanGvkPe
         raag14SMcYGHSb0c6MzuuF6cfXS+okLSp/gUCzgQi6Sc3pmY79UWLsEe8NR06kWOwfIW
         KPfA==
X-Forwarded-Encrypted: i=1; AL+hErFvbR7Q5QB6Dg1dIang4E6QOSjDVKhgL0ixAwnGkRg9EJ3Hecf5ailyjrdtm9gnPQi5YkTh@lists.linux.dev
X-Gm-Message-State: AB4q+uGbaS77okHs3OuFFTBK+BBHgfmjVCIvd3CWOyhr3PL1tM5ly5ir
	28o0yKN7T/DB5qFDVzBPN44kxDiuayH+B2IzhLvSRAIFJhm2voDLEg0USdcDsZZEtiiu7u638r2
	P1Q6nPrWzhhwbipjejaeFNUjgo8wjju3JlJdENxCE
X-Gm-Gg: AZFdTZcGAuRChROQvm6QOchy2EUZ9FsVU+zWe4XYkJxbsjc04P654HPMcil9JKAkh0f
	z0rkC6fA537bxCwnfZXUMNAjmrCOHE9bNDVoXEITVyi4TYiBgm6vU2xu4dyBgmBBf3bqZF+xn7Z
	Ylf472B9TQELaVpzWsZf/Eal+M8S7ueGEdOARNi5mE8g+4k8C8Aj0Lpi9v1LOD36+DVDiEZ9fCQ
	kxn40rjKKe+t+oRfrk4RnuBtyBf6sOwRd8gXeNb72/Q93bw+Qk6zpEUGn/8wup1sEgrzvmBs/1k
	D7c6K79xGpah/rgSsKws7rnd7eEiRK0bk5s5i8aTCbDGejacSs+n3Yf2KHUljfy1/7lPE80NGFc
	p0YqRfTEGILZhPvlEHPDIbRAcjoV6f0Swmz92zImiYhSuZp44tJL3JIH2rYvu7IX2sA8+CVIE48
	Uj2Z5kO07yhg==
X-Received: by 2002:a05:622a:a20f:b0:55c:cfe6:80c0 with SMTP id
 d75a77b69052e-56050a1eaf5mr93237841cf.26.1797621498868; Fri, 18 Dec 2026
 11:18:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:17 -0800
X-Gm-Features: Aa3M54qJzBrVJQNBz4YQZUM5P710oOvDHX9PGEq1nk1UtI1j3vjjlfTGFpbuA70
Message-ID: <CAC0gqY7myLW2WBTLfyjW98J-ptQcBk=t-SG83h=_d3e9_5Wshw@mail.gmail.com>
Subject: Re: [PATCH v8 31/42] drm/vkms: Rename vkms_connector_init to vkms_connector_init_static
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

On Fri, Dec 18, 2026 at 19:28:20 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> With the introduction of dynamic connectors we will have two way of
> initializing a VKMS connector. Rename the current function to clarify
> the case.

Clean rename, looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
