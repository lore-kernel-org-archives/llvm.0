Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621322;
	b=wCZmch6vfAEMEqY16eYeCMBj5fwQtr4YyrAaAvSxe/3iW42o3vMxhh/B+D7z845fb9jP
	 UMzzgfCPPe5reriprIgumFRIGCW/UJ0JAt63x6WsMyRPzOFIl3Ub1ryYjeit8VgmUnlh/
	 DICB3fK1FPLx/70iJQlElXfyUU+zskTXDhFJyBpKQ+SBqdasW+W3ERK8uGLVw6G57oU90
	 6y64ZA/3lNrQoMFFYm4+j8qC5uUOuRzL7+Ho1hozV4DltRynAttbZ9735iJEgypCg3gng
	 ibW1GMkRL5xIuh36rlRRk3LHwECFGVzRcjj2UjDquIMjgOHX4WcXseMnCPoUEmSV/RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
	b=rIwBho5DwnZCSF/qJxROj5Dk4+JsslMM3CB/+WqONOJkHZXfuWN+f51JAhk5IGUcqGVz
	 IA4VLFlqIKFLrMa0CgdqNXtJ8+RaeU0XG1s6pj5KnyfCWUY7qRXCVODK/6egZRet3042i
	 wyBiD2HJK4cDtyK7obxwI3vN11x7JQJVyJAVyYLcP11A0lK2gWonYrOTUpiedic3p19QJ
	 aw9aNoUN4tLKDstCo/9LuRsMPpU+2WPHVySKMuMx7/HR4L/Z+ECeKSy+NhjDevV76lbIj
	 TuyGg1p4pyv9tKcNXtjmdSASgIZQ9BILSnMCbP6YFtng7xFy0ce/HkJRxBU5ACN+xIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fhLc327N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A76B606A339
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A76B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fhLc327N
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55e717f7c9fso24769911cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621320; cv=none;
        d=google.com; s=arc-20260327;
        b=FNlKSDKuQM8++sb8bBlgkmVvvSem+SakUsZHsl5xZDJHFZPdPpM0iNEUYf+6Xuw2rx
         GaN8Kob8Y1DKIrGh0AMoupPZdNCacuO/K9nMlkYCnc1P/6TWI+May9AxnoIkdyv8W3gW
         ayE6H4KaveN1POEex1iaFjtzCEufGzIXv2ZlOPSYsGwQFwl4Q7/LvwtMXNg7NA2tv1SF
         +girIkxAgTJ8fuUQNT+OAoJJg5bVruVR86a4HynFN8VMKCGwOnPaKM7Px8Gzp5uwIfwy
         +F/rM8tiDi/5AFS8r48vXYz+aaHSEQyKU1Jim3dZkN+Uvqrwh0MFWAE9UxbCT8zVvBfS
         iTaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        fh=uC77aZb0apRKBeD6cWneiLR8cpHrf6X469lW+CY6NNY=;
        b=CCeyte6JoMCZNK/LchHm/KRnMIh87G9XVYQ/SijHXaTNjgT9bjMp4ViOyzP5qTQkRx
         8ZW0qYfhHY8ym1r+Tw+z5V1zgzDeGWZrHGPDru+cYE5BsdZvtesFmNaTkWUdXtk9oG8J
         Hq/4ZdyAQOqVb1vmTSqTNYA3UWZGca3CUn8CElrp+zCkO0SoAuK2Tl6yoRnVSng1AApP
         drEc4qYBvJ1kLjjWjAGeNVpBZ3oJLGYZMphgN7i/os2B0699Dg5Rq5uKPeYcrmV5SthC
         VzrL0qXn0eu6TOJF854mGf7/KlkxDF2HDyzH3Jt44Pye6c0AG5RAxhRgJXdyHOHGkCGi
         ezJA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621320; x=1798226120; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        b=fhLc327NAyuBii6HXI1O51gkvcfJZ3+iC7axueDfEwaT1SDyS6rKF8ILxqJwJ/j89b
         2mPeNIcwC43LzkBMdF1/4hoWqUNLP3o50CMJQ0a6Yn6eIP0GjoAta1WwAhg57jzYwamN
         vylCBubcNQl45ykDuvnapLy5A37XvEvPS9GKnlrjhpIkSjMk4FUkpw/BNzP0ZlbRlsRD
         p19Oc7IyxuZlTwsQHkIaP+yIqmZjbGD8EwaKtmp1lgAirJvUIxaGSM8gtDDk/sHAMIOx
         Wlu0ZI6jyd6whCBfgL6fmCuOmn3lesuQMANagPMtbh9u/tYTrWMSGhPGWTBR5bqyeH+4
         gs/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621320; x=1798226120;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=piorbMvU9PXUNEhSHDyfdvi4I4EMJIV3sxdhuuu80JE=;
        b=H6zmqHhy06lr5XVFGp2cd2Crk2nSXwTvV33lJfezaSvJdCOURS1Cp7zTqG82+PKRgA
         1KS/LqsjNmI+AMPRCZrEmhJVFMQ9jPbJELLpiUK0neH9+I4FQqtGLrnh2Gx13CRK+8aU
         qUuwns4u2QULjyNdKvGwfq8l3+CZBi2D2yoSAbtkz3LMT1cyds+G+hhk0SaslCsGNY5y
         23QTGY8aXmrQIskk7pGw9TMvRRXyhfY72Ik3FVnDPzzDJerEpmbK17sIOZrMYxKIc7q1
         y03Qw5iu4v7eo8/pWExSWSfG1oOl+aNp+o0QFqPxpvnpQiYv4e0i352mMpR+B7F4Xy51
         bahw==
X-Forwarded-Encrypted: i=1; AL+hErHN2N+waypJcbZ+NyR7cfLVsA4HUvhCA6+OlpDgYBPwCL2mjaM2n3Dm6JMpZWuHVqu1aivD@lists.linux.dev
X-Gm-Message-State: AB4q+uHhmaao4g1kUmSUpdtpclzsZlOdzw+16JDxrfVDRQnsCN97D9yh
	YxscohNGbhtGMeZcyqmZ2QNGGmncdMhB0zXCzJ9kAPdSOizjgGdyE3B7LVX05Wl5E6quUXBtCtc
	J0ZzBNi4FaOpq9LTPfZAHjDZJYhYYcD1MV+kkU4Vz
X-Gm-Gg: AZFdTZca/CPUFFuLX634VzGRNTgMzGv05T7oKx3J6rd6Bv773lCsA72oMchH3lhXX1i
	S4TCnaUaG8bvUx/B1hwI0qDMrRkqHj6pxbKdwk+g724BHWtdwl2kHic/myj/sn1VjOoBMuNR32t
	8M8hn9fHsZ+g6MjEHFHVBtye4Dn87T01JJIu/Bozybc3nyWj6vVtBQ8kO+5C1rqvK5vLxRCbQRM
	QiXOJPr0jhOqJKMsmKvoBK2wBBTb8nwgroFi9O5kAW3/MloxNCTZYOx97dqR+WveAD8m641P1Qr
	AFs+VDRCWKtWe0qMJABXe5TisX0bwb/VC8gnQSRnxx71PMupFRBk92ABKyk7HMaNK90CdonEV0w
	3epo8xBjBC/kG/GCzBRr7oIjS6uXdhB8Q9uBR1IxGx4dvLbomLiahff1e/Lxcph/Eb/MRJZE8yT
	0xoHQUbRvZ1iAdtsT6XykQx/qeWD6wwGg=
X-Received: by 2002:ac8:5dd4:0:b0:560:4203:6aba with SMTP id
 d75a77b69052e-56050addb3amr110851271cf.51.1797621318054; Fri, 18 Dec 2026
 11:15:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-2-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:17 -0800
X-Gm-Features: Aa3M54r0HMyuWZLGf_FHlWyBABgJvpnhEIrQCrvB3rBuLZMNEIwLg_FcBmKYlIg
Message-ID: <CAC0gqY6epT3MCQLB4TupoBJ5biPqbPnxgAmNFTiGQDHQjpJo1w@mail.gmail.com>
Subject: Re: [PATCH v8 02/42] drm/vkms: Add dev_lock to protect
 creation/deletion of vkms devices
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

On Fri, Dec 18, 2026 at 19:27:51 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: edec45ca409ae0ee990ad7e7fa2537597642c6e2 ("drm/vkms: Protect configurations lists under RCU")

This Fixes tag points to patch 03 (a later unmerged commit in this series)
and sits after Signed-off-by. Please drop it or merge any needed fix into
patch 03 directly.

> +			dev->enabled = enabled;
> +		}
> +
> +		if (enabled) {
> +			ret = vkms_create_locked(dev->config);

Because device_enabled_store() sets dev->enabled = true and drops
config->lock before calling vkms_create_locked(), any attribute store that
still only takes config->lock (like connector_status_store() between here
and patch 40) can observe dev->enabled == true while config->dev is still
NULL and pass NULL to vkms_trigger_connector_hotplug().

As noted on the cover letter, moving to a snapshot-at-enable design avoids
needing dev_lock and the early dev->enabled flip altogether.

Thanks,
Mark
