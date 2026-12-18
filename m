Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621503;
	b=Bd1msBsidbxFmhWpx4NfEQaKj1DHpdphJJLYeNO2Itha+u18pQw8x+KVkomqDwVsfw/S
	 8r8EKPx7syFlVTae4sIHA2BiDchH/MYHkcVoFZj0VixIarTbUQztQUnYFvnAmHrDfZihm
	 qpKZcuTmpsTMLqWxd2zKBWolFegBspbQX+uiESWqN0cuAqxcoqF6IzX/ktSk7vBWD5br6
	 dp87eKcab2HSN0A7D8Uo+p/Qmx/ucF2Vl/lc1GP53qFVBmQHi+oc6vPJIatk4R23iJ1eY
	 NKPy0XKdhXT9YXK3CN6NdD0CNYieyEeFzN3jVMi0qHbqraF+r0UOxprzhH3sQnwVDMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
	b=1zYSe5zpeB/I6gwS9rcIzRDXCITwZFO77WrJu+Hkf9PdMb2fAuWLL7mYkW5c6wP/MkJN
	 Erzdgs0YdbnnO1q/SznZIMzMovdfvK+LrhGwirCfuTGsRiap0fcDVnve0EAItjMFDjMyx
	 Fct3EhSDG+Ci+HR2DQYs59zMMO8VYzPrI2BA3Tx4LDCYsOjvOEdzCX4pq9jxx3isG9tp7
	 XLhqpk3UN4+VynX5ooEAGMmktIPe6BEjEUkldWFSgL3ledzK1vQMGurx/PGROffyu48mK
	 doyXjSQXkuLwvm5tyPeTjCBLW/hDz2izx4Kxs1wnAQZWuahjKCSLI1Dgy79ubJrAAew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jzzaGYCo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E15E606A33E
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E15E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jzzaGYCo
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5604077255bso25643101cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621502; cv=none;
        d=google.com; s=arc-20260327;
        b=k3HR5oJ5+8ZpzWXvm+2MJzd9JHKryxKfkUGAv46ow6OAZwjS0lvR/I8WoOCjRu9mPo
         0pQli7AHUtnHCRzQUANLB2UXUbsHDSu/pNNhB6sbvzBAG2AN9eGGIRmTjD+rzQ7o+He2
         bBrUawpK0psCKsHTpjTSdoqz4NmFCBf3ob0g24xHsMxztucA8uxYi7wzm5AyNDOpQTBi
         uuWLP2Ll+CwUZcOyosnmjTljJ4MBcbKkmdaWU/CD4DYsxR1iaxNdZ8T9wxGbJcpUjnHs
         7ig3knQh0Jtg/e4pb/41qci04SH6q1kIVmbrqIDfaR31HNe9WRv7Ysekk/7Brn3oZOXK
         6O6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        fh=vU07NzpWHVbj5wQvq9U1i1P14iKSrm+9pcKs4BqGzr8=;
        b=Znvki4GMqQOY0OXO2+hNH16TvwLLeGdOmBEG42kqWYzicoMhdRJ/XFxaXo0wV+HSia
         bLV03VNqIhGQ2XDjbS0S5djoCLpVHTGIIteuRvrPxlS7Lx9Sr0qF0ajn/Mz0df3tF01x
         nDECwG8344+tbyk9j/ucUWD5bGswRmMxHNEnxvV4XmOd/soXimndmmwMb6mo0KRyeivt
         0Jxc31teHHmGaCHZe0QXJUb0vY+SupEifsR84bBjbhxj87FtdDWgKl+amCKWrm6vTEkk
         zKmIDNyrIj6ibnOKJQ2OJvuR5gOJ5a3KPB94caurseEZWpWfvvtv9Q0Ox6APusDLa6S/
         2OrQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621502; x=1798226302; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        b=jzzaGYCoK62Q6BW4JP02wxh+phBivtx0SxtpR81mIsEKhRlyQZIwTEApG1SKRiE9lc
         hA48djfkF0EAASCwGFZ2VhNeJQnQrYDU5l0mDRDtZcWG7g+scqIDnNUhF5bS6O6Bm88p
         8Bh3DHOEmLwNxkgdt+sZBV9uTTtemaIcSATAU7LJJhGg5KAceocZe2MUyYJyWKYrcKEh
         yVXtXtWl1o9T4/EZkLxNRa4InyDLdCl0o/u3Cr/MkU7mS/jTV4hG6y7uhhetDDDcTvl2
         6gQQfhjdlVDSsjDmjN3lHiYfOTyqXd6Ig1K0Nnrjw0p6ElyKjAoI5/nn2G19wxz0r0h1
         7Xag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621502; x=1798226302;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        b=SaNZLyTDguQ7E5e772qzVXF6xn5QsOlli1zMFI2VvsWHVNeFYXg7bjIjn8Y3p7njzu
         8+OTO00+TP9pGVqQaz3yE1aXgMwi8plvDVOurDo8/EkhbpjQNUB53f+cYx+Jg60l1TzA
         lnNiWiYxW27xjwCq+0Ed5pNpBHgTx6c9m5xZRegG30sZbIHDMZ3s/t38rNDFqm64R7c4
         BTrv2rUN4LiYNPARMhqM8ykgNLjpKbkSUomRf0jN12cbjuLJAHSnRtssVgx3XWTWeOw1
         j23pyw4KY700gKafVIDzwX0yOXwTg/FmbuH+D0abrf7GCGGvG5twtgtEf4LEmtb17uoS
         M+1A==
X-Forwarded-Encrypted: i=1; AL+hErEv0OaS1yQS4GSvTIzqgO9KwHBSlYwfBEuchB0m431ID686PZKL4qtV8NRULv0CrPwrZq3h@lists.linux.dev
X-Gm-Message-State: AB4q+uGI3fkmyj2F9gWHrwLWcuuiXImLrq0JcdUeERcVmxqHnslGQihW
	fK5vKzbiZGBTNTLJNf47LWiCV6AKHV+jF8yUy2r51Jm9wqaytHsEDAqtPd5xniRTQ89xkXWl4/K
	whYrEypkSBBUHL1tj10wU+HQvW+G14UT9qxovMS8I
X-Gm-Gg: AZFdTZcq7swVyyZXMK0I9xDR4tiCISifvCFBHnCQTknfTqHbdkiKv5dxT/LPBcqzcUl
	q7l/zGSUZBljXxygv50qGCe1l/VZJI3zksUuta02rQisHs1j+2zk3dkg0d88xwuNbbdK5DiUWOf
	K50xd2P5pb/ykSpgqYr+bfa/wz77Upw1G8XMfcsakSzCrbWUbW52wquSOqG7y40Z1gTlYsNbfKm
	zeSusMde/Yp3eXHmJShYHjbz8ZNsYcVoNl/GtdAYd8DeuRFTW4H9rE2UGyZ0Mew56EgsjfFfrts
	ZFUQ80/CWnXyl3oii6y5h8xPilF6OhI4ePNHOuYSuq7Ok+12s13IqoZHUkW+dsg4tX7zRLv2tyU
	51sw/qwcahaaLYzT/6pY9pwJt/FZ/uxM3BeH5fg2DjVtkDt+DFVf8ztrXRm3op0d93+Zn7HzOwQ
	nJK3xm25FYDRn+xGkDXKK8y+Tw1g9Keg0=
X-Received: by 2002:a05:622b:3c3:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-56050ac9dbbmr94202481cf.32.1797621501821; Fri, 18 Dec 2026
 11:18:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:21 -0800
In-Reply-To: <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:21 -0800
X-Gm-Features: Aa3M54qcBf09-pK5BWugPOVrMcEm7Im0kmrdW8VXL9x_4Y2i7B3bfa_a4tRtTZQ
Message-ID: <CAC0gqY57wkTsLpJSBY1s0oEq-5xJnw_3dmbKR=mjZgStTvKjpQ@mail.gmail.com>
Subject: Re: [PATCH v8 32/42] drm/connector: Expose DRM_MODE_*_COLORSPACES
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

On Fri, Dec 18, 2026 at 19:28:21 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> To validate vkms configuration without duplication, expose list of supported colorspace for HDMI and DP.

The code change itself looks clean and matches the sets already in
drm_connector.c.

Nit: the commit message line is over 75 characters (checkpatch warning).
Once wrapped, feel free to add my Reviewed-by.

Thanks,
Mark
