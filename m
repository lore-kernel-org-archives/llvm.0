Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621454;
	b=I41QyhBZuiWa/apQY/k9i6eZe9IPz9p0X4ha99IXtVsEVuCWGENcbKX3lCYMkoJJyrRT
	 feaDpqB2Xb/l+DwyE9MzjLQMYdS72yY7xJ+GQ0UoZFiznpR1Fpo4OMlnEcgHxdS4xcTh2
	 XmQzfV6TgZ753xCCkmu5F7FLJFwq4MBRG4R0X9LoCyg34DbLcEy4U3dk5KYtkbtiSNmMH
	 cNpe6yCLfUAn1xVm/6ipExK06pEmRGaWa92VXdphDHp5hId4es00Q3WFmKHEqPp7ynGEX
	 uCXxuHSM5EhuioOgirzAhtkWLVTyhohdC5UMeIM9CBc284d46K5axTD+22JCOKZacfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
	b=L/dINQIkjkQDm8UXAK9RMkRw3hLSWz+mS23kX9variWvqD2fR3vkirY0EKABcRs9XdtK
	 eSLlGUoHfp8lZxM10X7g1B0VlyWXsS1znVWDAECbdRI6Z83/s1/3Gn9KFbi6ATDVAiphR
	 ee15JSLIkn4U9slpIMd25o7WAjev4A3GAK6pOrSS+ElaT+cCAMQ+ZwGOFJuA7xlxpinVJ
	 bBhSI5956xRFvdg3Up9RK6D83fnOpww5abDmyzTcDVtaGawN16u+gd4aqJ1tnJ5zNAXN0
	 Jur7dfQZAwdxMz60dTBhT05NMnYaJTmQ4mpAM/dZyU1gCN+BCyFomwaSOjcVocD6dQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jhFJ3P4E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414FA606A332
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 414FA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jhFJ3P4E
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94cae523e11so230512385a.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621453; cv=none;
        d=google.com; s=arc-20260327;
        b=DUp/BM7rYDqW9KZg4cgukbv4w1+jgtNy2qapbuWoX8FmNXQaBeO4P4o++Mv2EuGTy2
         5ArAn1bUn+f+DzuJgrWG+D7hgOB+O3oq61m32kYJMRE8Zs1ZJl9D9hm35A5oDAr2xg5Q
         sNlF4DvNmkZJUOD5U7DZZqNjU+gnly4pc6ZFwC9ap50x33O5sbqCcGE2K950eyeEQaIv
         ffSr8eAJyKxGwLpHcv7a5rPpWAZz3TurIoNKrrF0uTVeTeGc0gw1kbmVU3F5PdiW8T1n
         tgLsfSqgJTGXPUhg8CRyIBscnudMvS+I+5Lr4BTzaMu/88AyxbLufXjUtdkBDeRMvnFz
         XYUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        fh=o63kK5frFzaTil2svG4U/VpUSL2ELoy4z6Sps97PyrI=;
        b=HqnOQJcY9qeqDusam3xoctWdcxG9RAjiDoGvMVGssB0aVh34V5WB/60EOKwuFCcnNd
         4gKv90S9H9U7csA7a9KQYVfBecDHa5DtfKEx9Gwa8ntI378vuRWAuFJ7jDx5w2TpeqUm
         SOsW5gFuPDS7UMCvdCfbwWKPIN7N0mtLC3tbmqvRuumOQVGcpJAMC/ijXufQDqJl3cds
         vjG0tFTrVAjuynpZ8uM4DDer9AbBmzfHasqROga3xHPPLRxxpGhgCmxasf+KFZM7cfts
         Wdhr+CMONzz1OlwA1jG4pg3I3df8T3u/F8cqgTfErzlR3yY0i9izSrKZgp3MAWO+IAC0
         VdMQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621453; x=1798226253; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        b=jhFJ3P4EZYReiqPGqJ3tgw0J9G1JnvwYudUJGowCUGxKmRu6P5s00hvVAnM/VQ/qO2
         ME5kHNhML9u5dJG/9MtvJtPGNLI9JNWvKOKVvnJzAJruPJklZEW9k4zONfGmU5yp0kDV
         TAyjeRnLtIFJBY39VKx6dMPZwPjDQehHuNYxQKLKaL6uIg9Os3hzIlhafoul1j4rzXoE
         nq3TLSD5SZj+qlZECJRT3KbF6zm3RPflkIt3y1Qu/PBTV2H4e/Iyx8bnp8vhwqrhcGWI
         1F0N5yDpXSlz6YPE5YlQEnZO2/nMkkDQWda07eS7JGbwNTl4NeSsUcajlXUVaTqE7qNo
         CZAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621453; x=1798226253;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        b=1zP1RI0yAphpBUjA1vKU5bGr1d8v5qxARShy2OBLqZ5j2WIWqN673dhircZNBTOKdJ
         s20SeJS6WvXZYd2XphoUAOTDK7EA736qvCOXJjxFtZDGKHTCNvsBX1xa7j5Q7ozerd1b
         6e5lP1n5sNQjpqLnNSxMzmRbilbml7vraowytdrmWo6iCkDqxPhjINrH+PIbbhHE+Bqq
         PyrNowjoxGamb/eyOX/E62YIrEPntbVR6xNjAzt4w1eTLUnAnyzAvH8hE+xEEoQ+rHgC
         5d/muu5YOhkQ0qg8T43UvEKq3FQk9UrOaGCkKnu50PThnzH9YYwPEu55kyouPGNUT6BV
         rPHw==
X-Forwarded-Encrypted: i=1; AL+hErGV1xHaYGu5jl/GjL/5qcrBaXW4Qhiu0sBPGgDaVfhVvW5kk+2I9MKBHF7mRoaLvKQMpaij@lists.linux.dev
X-Gm-Message-State: AB4q+uHXrxc1Q5D19+1C6Xt0XX4sPVJNGCO3hVO+mqAYViwQVt9sD0Vr
	w67SUeILPALnFNxMoE7qBX38BQBqD/CMp98BBKdJS424fJg3rfe7cLlX4lwBbA+5/yHPdIOIH+Z
	3L8tJDOyXt5boKViqetJst7FJ0TNKqTuAAPpePvvV
X-Gm-Gg: AZFdTZf2QYa13uA9QNA5JTNhrd9miA/O8ZqRnxROPMu4agIq8ompx84n58rQqHF8Jwm
	2C/VmcQ2KbqrthWM/WNU+u+++ocQtHpljwkHdr+eKrupLTWpoMNLR5iQg/9agSD9qmp2ItTqd64
	0NauG+4gh0ZqtMBPz+ZyjGsAQKQJLVj4t7noKcun8tYe9dMd/YfUjiVRJPRun9M6XGTlfUyia+/
	rD84HjvkptVof9CDlfpFrUMGZVtW9Nerl4IXS7CxP/KkBHaG/mOLyjj41dAcRLhMzFN3kIo88EV
	/8/0ZcvJtHb1CQmCuKc7NRuw+qEtIRgS1gXuFGdI6rVbQh0xYxgn+biGrFXadKsmON9KOBUR/NH
	THiGb5N8jXsOY+nJa2GBAeBLDtZjI745eM5zt4bsiEJqFeob1/QOSmG3UMd1K/j641t74peSvy8
	fG1+QrlrrUCQ==
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id
 af79cd13be357-94f11622913mr1118501585a.19.1797621452210; Fri, 18 Dec 2026
 11:17:32 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:31 -0800
In-Reply-To: <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:30 -0800
X-Gm-Features: Aa3M54qdEVPrxmAU6HZNq5qVR1V0Oi1xTcj1Ut-i_MikcvJnINGySCxXmyC0i7E
Message-ID: <CAC0gqY4P1Khys1ycR_UoG255fz3Y_-W-ksM4wD-u3Rx8r+r6ZQ@mail.gmail.com>
Subject: Re: [PATCH v8 26/42] drm/vkms: Introduce config for plane zpos property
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

On Fri, Dec 18, 2026 at 19:28:15 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (vkms_config_plane_get_zpos_enabled(plane_cfg)) {
> +		if (vkms_config_plane_get_zpos_mutable(plane_cfg)) {
> +			drm_plane_create_zpos_property(&plane->base,

Three things on this patch:
1. `zpos_initial`, `zpos_min`, and `zpos_max` accept any unsigned int.
   However, drm_atomic_commit_zpos_cmp() in drivers/gpu/drm/drm_blend.c
   computes `return sa->zpos - sb->zpos;` as a signed int, so values above
   INT_MAX overflow and invert or break sort() order. Could we add a prep
   patch fixing drm_atomic_commit_zpos_cmp() to compare without
   subtraction, or cap zpos values to <= INT_MAX in
   vkms_config_valid_plane_zpos()?
2. vkms_plane_init() ignores the return values of
   drm_plane_create_zpos_property() and
   drm_plane_create_zpos_immutable_property() here (patch 27 adds the
   checks later; folding them into this patch keeps the error handling
   with the code that adds the calls).
3. Could we add KUnit cases to vkms_config_test_valid_plane_zpos() for
   mixed `zpos_enabled` across planes on the same device (must fail
   vkms_config_is_valid()) and `zpos_enabled=true, zpos_mutable=false,
   min > max` (must pass)?

Thanks,
Mark
