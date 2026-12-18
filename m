Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621318;
	b=CHCmscxfshU3lF4yZZ3mv4/eKFWiQpIKkHBaecVPYSyfGSXBuXiFVG/a9mtvoFnlaqjW
	 iibfgbX/8m6eknmJFuQZVvwAGNJUvshXEwrjYO5297Ag7qJHUpJjAJs/ZvqABHF1+7ege
	 4UqlMu2w0m3AGeAiVzPcXvi9Q1BN7u2pE3BYdJQkMyLiiSRUpHisACMi/ljyN78atolqZ
	 gLyw0ju4v38szu6E0hOorBiKg1Rt7MAoPvvNxyywXVZf/QP8b14HsrAOiCVRh2gQoVH6j
	 wXSFKeDlv1ntFhdtOB6drX/SpIMi9lMjhQ790eTFPOVPWVwoQDGSH/7LF2QVFmLZkTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
	b=pzNSv32j0k1t4iNaycxWn6sDTfkfVJSYfSLY13jmkvaTV4w3N0NOTb66OtnT/q8P0oIn
	 rlHHzt1md+Ac553NEytnLWZiQ2VQjnOMzWfiG/8/g8sjxxwUPUwObWsp515kagC/dR7XM
	 QORfoPyLI3OxgeFL7F2PxCnwb0i7j58XYvQmCLOgatz5W+7bRCeD1hwGxgS4/kzX0Z7Nl
	 Rtjn3NdluTCmBn/VS9mFKyXqcuW7rFOSMXVBWu2ZTMPr4usYDspI8MBFhDtaU8d4vHTg2
	 ixVS6Z+RlrbcNKyD7oLqElhKWa3d6Cph8PdQrxgoWc3h4ujOr4qBKYBmEqT2z1AcKww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJKCuuKa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E54606A32F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJKCuuKa
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5601f4d41eeso11822421cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:15:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621317; cv=none;
        d=google.com; s=arc-20260327;
        b=lakG1Zn6QQgYZ9wDb4aJIV21OOKiyOPXVo8v9VHjpGIA4u0MfxMy8FRh6AsZuNCW11
         R1GVoe6Kjt9/zxJlYo7bFVHLC5PlXGRTusUDWGPnbv2sDvPJkgEUlr1oV3YqAFdMz8Q7
         hlcuV4bRKeolnw133FlDA5U+0Ctrxiz5RwgYCC7vTfbDhzFavvxEcqJ44kQxqUlEak35
         teR6HaCiQ1civTsMLAHZB5l9iRs1aj25M5rQNo7Lgau9UtmEB/EvzdWv3v5Ew+WCtop2
         7SZPn2T5cuCJ70iAEFnB1L0fxRiJUEi7KmOlS21tqL5weARWrNZFm5iagyFp6AFv9Ljq
         KFfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        fh=u5qWqZibg4VW3BAicquDDSfPsJbfot6Ex7j8Uk2hzu4=;
        b=j9Pq4BIYSK9rOeTjvViqFadDabls8Y0dYYYW0o62dUbfWiAJdd1d4dOBTEvIDMW47J
         8muXEVM65cXOkAcLNwQonJb5JQFqDasquLLICUr5U7oeF+U60HbFJ3FG64f+bWnsnDbF
         SylQNulHoZjb8Sg0tvUqdM31QZWcGEoscB161aQ424WamY10/eTU+hnWaHl5f7ROSQ/r
         71l+UI+cUA7sGX4dqFS3t45RW1rXPklxjLeh9khQ4xXoeBAfk/ce5Sp0GK+GTkOOXpN1
         +mGaKmZmbcgaE6svv1nJ/sQKTE6x3lp6JworrWuQPAlRQVyfqI7nSQ9XJrg1V4IEMfaX
         M68w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621317; x=1798226117; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        b=jJKCuuKau2zQPjnWXzvrBBsI4yIQdoOLtP2OVNZWiKyZkwMPnaDgZn0d0l8IGcuXqs
         qSM/wBCxZdw6ummD1MRRbOV2U8Xd43Ju84++gT0QKf/qsqfQq1SNjUQIkFXCcBRL8xuh
         3v+oo+/FT9y5Ya/0Q+1G9T2QuuKUct14O82r9xP9B7dRv2gQTFK92SnDTD4B0ItFcElZ
         rj8/HNzUGUphUGab1m1GEdnEG9VU96JDUSmaddbpFgVAIAjSJOHOpoI7WbjPr+b4RWSx
         TLa2Zql9Qzmp3p6R3DIxGBABkUNDeZiEAqD0gdFwe2q18io/s/6JYL3qAmwNx4VyE5OQ
         hQ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621317; x=1798226117;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ULj7rpgR9Wgp6eCMIdTzQm64d9fH0pT9yEsrqySRZeI=;
        b=w5p4tv00UQW0Il4TxwVKrDUeO66Q5nJ9JDVxs4ecGKzNcfnFBcRT7+HVUPsmeYIlmY
         lMHjtGRX8rJrvXqvxAoCIdfJgKmg8LCd3htl9f6qasTVS7asMikEShSa1TGx4NnrX1y4
         fx137377YRHiRltn2+wuMs+EO7nxCyK1M1tce7J4QrsYGW49Ji8bP2zQq0nIyrniGTOm
         7Y0VQ2IVVjeYStJ/cnccOYNfFRjNN9D08udpW424qVpvSw7vLROopFSE6kmdFruGtsLO
         AqYdHjIhgMAH069m/SuluE5PmCgDdXVh3RdIou+ytCDGF+nePDpr8Rx2P6XuVV33ZRNL
         EVXw==
X-Forwarded-Encrypted: i=1; AL+hErGJ/wP+brUea5F5eJdTcBarz3CnErgSJx1rwAnWNtyfhwo7Nn55RaObQu23EAuDFRsefRoX@lists.linux.dev
X-Gm-Message-State: AB4q+uErnCjy50h6wZc4TfKsZcHjjAPUHSF9Wq031GXBvLotIgyz4Cgq
	9/mwoZF/g/9Q9v0H02Be3oSj3+hIg7wLBbDkROyd4k0MnC8TZsVDgVSa0MZwXDEZk0Addc2p47u
	e1GdCvc2E9Mw6b8wOFAHNcMjnAHs8zhU6fnAb6zpz
X-Gm-Gg: AZFdTZeiCcyg2vDDOdSd0/lQrVxSRwqHBS3DpGQG3BNrP6wNUJzUGNtcqVIsMQG1gcR
	yPPhKQqOb1Q8fnp870QZVrTfmO0UlMx3hL76y0xU8vh/q08BMLbGk5vWr092KfhNiCidiVfRMfx
	cdJ+v/gsS6gyda+kzJfh+2JZkk5HLtpjjPnbYnNT4BkcRhdkoCiyJY+1l7ZSGm7d/rxVomDcKmr
	9X+wAjmYaZWadVzTjgdxQaZSuI9+opjobAu/2rydyh0XvugtkXonegPj7UelXJnbgeQHhDjUm5W
	w3ue0ziNdxXb2PqX3x7zr+7Pb9amQI8DFnGkbtQkonu0L2W6Dd2U7OHIiYOTFh6/S01IeiJpfxJ
	f0fLDzft4NvQRE+VWRhVHxngDotycI0mLRF2f9btX7Fa0LOklKyLeBw99OXU9JpkWo92nIzxU9W
	+ccemhAOeTo2xo2EejWK5L8uXlA7zArnw=
X-Received: by 2002:a05:622a:451:b0:560:247e:af5e with SMTP id
 d75a77b69052e-560669312f1mr17773781cf.24.1797621314595; Fri, 18 Dec 2026
 11:15:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:13 -0800
In-Reply-To: <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-1-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:13 -0800
X-Gm-Features: Aa3M54p8TVhNk4OPaOPOtqrShiLYsCZ4eNuhYlVq1Oq8Rl0mI1frc5Ytc1VEOmM
Message-ID: <CAC0gqY48oBk0mMCA0wqaROZQUztPTAD7q4Vo4xKo4DpH0AWVLg@mail.gmail.com>
Subject: Re: [PATCH v8 01/42] drm/vkms: Move lock to vkms_config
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

On Fri, Dec 18, 2026 at 19:27:50 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  * @crtcs: List of CRTCs configured for the device
>  * @encoders: List of encoders configured for the device
>  * @connectors: List of connectors configured for the device
> + * @lock: Protects the whole configuration (lists and item fields) against
> + *        concurrent access from the configfs, debugfs and DRM paths

The mechanical move of the mutex looks right on its own, though if we
switch to the snapshot-at-enable model discussed on the cover letter, this
patch can be dropped and the lock can stay in vkms_configfs_device.

Nit: the kerneldoc here says @lock protects debugfs paths too, whereas
patch 03 switches debugfs to RCU without taking @lock.

Thanks,
Mark
