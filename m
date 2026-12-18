Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621374;
	b=LrKUzc8m7FysE/e1/tOpU6tSekp2kM63LS9ygjZCtllNfZMGD03+ttgPiNrFxV8m1ug7
	 qmCBgmhGRiAxZ3t+7f0ub97gD8ti0bvDsc9ohwOgwvEfeMbTNStJqZ/GAOA+qaZKUrmtX
	 x5ML3RxCL8bi9lQL0lBnfzNeWBiY7OR7v4nCBeH5qoa/7pMubab3+BgFO656+w/pVW7Lq
	 esNlscLW3n9q5qcAFozOogV20FauXPhE9NhV343D5y9QJtSt0+fHY/894/M9Zupxf558w
	 KV3itTbg//ebnHpl4GooED5eZekE2gsLQjjMfqe183LoyNT0lSIrBJkgUc711/YsXBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
	b=sILU6cRbeGCdfIedO5nHamosYh1VcgbP0q3lRaPr1zLVDig66JUQH6ZfQhJFMzDQKJh+
	 DyE9LOlGnONBa74R7IPk1nRGZAM4rsRYTU3G5BjmycBbu3E/g6es6JNK+x94iNMkt9L03
	 s658TWN7/kPc5BZGoB53mMDiRv85woa2O11oHisQKOPSrviBNNHzHbfbPeE/FHoh/Z05T
	 MK0tdlJUvQYmCCEegy7RUOJEE5gaf649spo4DF3VzexmHpZEIPpM+HDqP+b/QPp/jb6i1
	 kypG9/H2IiOSXJeujrZ4UX/SGH7+BVtTpb+9CuCGLE0+sNJdy3PlSqMud3UPC72Esyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qGJP6JXj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06440606A32E
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06440606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qGJP6JXj
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9497a167a6aso113801685a.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621373; cv=none;
        d=google.com; s=arc-20260327;
        b=MT2vVrOEadG7KZXHGqNChJwwUfeqlqe7hPfdAJNIfR0+pGT+wgMlIfhx/k31RIRJRh
         R70EGrZWwJmCF0tqAt+twfq0gg2B7QDrbw76U8b+2vm9ecqpma4etwADj20uL8wcwrgY
         5EpXocPWAODWBy4+o+ln4yNFaFTLSmsKLCaixdHkjND9yjbEPb/cIehFjnOesRC7dKdA
         tUzPqYEcLGnBeDgidYyMndwjm/TzFKCSc2iPzLlIwv7qltG1n3iUvB5wNjVCamuLrRDU
         tWs66I247dikWbWBolJYDjxYxM7JRXOehsoRBxplGUpk8TRLVNKmByf5SiFavU3ht5Ub
         03BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        fh=DiMGYEIpITRDg1kczBK8TymxaykqkHT+L6EJtXWmn6Y=;
        b=jN0a252kq4fJoGxnyBo4/iPkMSeT0PyKn3FV0Q2K8daL8jo2Xx21OJWXCcMSxTtNcN
         wLjIkjNWOvEDOqZ+k2r2idAe8sl8E5seyDK9klhBN6OU7HbKZ+qnJwxATNegbhXryLUZ
         AxrAI+KWyyBdTNwCSVaELZSwl6zImhoW41EPmoz5gIKLAcAVfzJ88QtRQnm8DTqlAi7l
         T0yJr2PEwj4mDGKmQd1PnmJ8vqm11VpoivwfeoAOfrPXIaW+thTWau7UNSRNTP9xsMv+
         7YwsyFWzTiiJR7AP5zw3lzAmuQqdPGxpmk5e0dO9zeBrMLlEZI5H3Q7nwM+yPBpxH0p4
         4qXw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621373; x=1798226173; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        b=qGJP6JXjdn46r4GOdou2FwiHVu2wZ5kPj7Lt8fYbrBXz6HZ1E2r891hO5aQ6BiEx3G
         tH5Z2Y0ZyRvOHYV6nb2fAXg7yw/jKkO5PYzwYuHrdyrGjex8r+ZV1U7qTpnqIsxWQ81i
         S44vpPocnRJdOqde6KpEfqsAbNnQTVFuobZswrLIhFxmmNQO3Czof6DNoR2FrrcI4S5c
         ll08wGhMg/qFYORJ0t2t//IpjsElLBrbqarNlf8WsSRLFixQ06j/xAOQpnm0YEgq65Ds
         kmnmgdG01Yto/yfnLAV5M/A6EFkWYc5tPN4HqXNxPX5W2iDwVfFdMaENjNXv+53Hk7DW
         YxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621373; x=1798226173;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/hIDvTjfS2a9bnj3wStb1Y/qFDU/R/K28EG3UvDnPVs=;
        b=fe7vS/OkOlg+P/yS3Sm72heRDzFN98SAw9qJQs1b7WXUA3pAczJz0PqVD6rBqw1ue4
         odosfdG6tXR4sOe1Fp+7ibFBoNVQZ+auZkiYp99+mRcjC0B3HI/eKsEotB1gbeWJFy1u
         iBU9xmxex+KNjD7aUTlkoJv1eKjITGumVfam1eQPCVdiTKCLLO9iPgwHttqdW6mG+eWx
         qEmCHjua8p1Z1MjnGQ2N304FqS17YYCwFE4s4TPeJc/K6tKXONx3GTGpez+/xNwMGGeu
         gD811BigvR1f4ZtGc/GB5taG7MEjTc9gJXuNAn7sGYNUaIK9d/hf3hDMUyFK/Qg6n9qE
         pBpg==
X-Forwarded-Encrypted: i=1; AL+hErE5rh+wrnDud/usYwY5yu44bD/QouibbZSefmGzDomDzWlxTPFQoSyXynaQUIsRefNmKtWy@lists.linux.dev
X-Gm-Message-State: AB4q+uF6XMpWjrCtIxvBUBOt8b8hSINy7OxPL88Mx5lPifih3kaomxpv
	DNCXX333REoGPeq7sf5NhnnnpmZmOkKPwrLhSC8pry+APiy7onYkug8tcsujWztGm6DK7k6ZvI1
	Sgb9U5GzkSSkGsueGbHLx9SqbYzjLp8rmp358WDC+
X-Gm-Gg: AZFdTZe5N63o29+8ZUYEr6D8KSZdt9A4MEy74H5lZk/MuPNhO3pOHh0DreLTFCYoozO
	ASXk9pasZ2HiZRaCj0wibvcTy1FNnPI6CBgfEveJ0ETzpk3X3ZakT0vWsVr/qkMZ3KOK4X06bAL
	RR/CM3a7E9Jfyj4+oE95/98lP+5GHeurnKx24NnJO+EHMFGg63105a2/Lv+PH0DQkxBDhxMYC6M
	kaa7u7IO2Va+HU7q/ZMY71y75iFzJiMAuNc0fPzY6XTtg8yK306FxnVjYsme4PP7qlKmI1HJLMn
	Lfe99hyDeJXXEbuBnzPoSAXZ45pwR736N0VlxD9KCG+gMrDN2UQqiSOAjKYP1El7j9TYUL1udAd
	6KDRTrfCZ8JFbUCYv+oZg2GyE+ehpGSvl4voxbl5EeOKjh/eC94gMxnjodGCqwsBRkpsbifKQZj
	khwAbaYTQ3NQ==
X-Received: by 2002:a05:620a:280d:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-95159ba930emr191487185a.1.1797621372210; Fri, 18 Dec 2026
 11:16:12 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:11 -0800
In-Reply-To: <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-9-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:11 -0800
X-Gm-Features: Aa3M54qtD-WBMmznXob5VvoJY7eXu0hsvxLr9Oi9fsceVqf6Cm4oT1H09TdFs0Q
Message-ID: <CAC0gqY7NbFqZG7UOCHagFASDE9uFafdGUay8h4D2sYTNK30XLQ@mail.gmail.com>
Subject: Re: [PATCH v8 09/42] drm/atomic-state-helper: Properly load default
 value for rotation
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

On Fri, Dec 18, 2026 at 19:27:58 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	plane_state->plane = plane;
>  	plane_state->rotation = DRM_MODE_ROTATE_0;
> +	if (plane->rotation_property &&
> +	    !drm_object_property_get_default_value(&plane->base,
> +						   plane->rotation_property,
> +						   &val))
> +		plane_state->rotation = val;

This matches how the other properties in
__drm_atomic_helper_plane_state_init() load their defaults.

However, drm_client_modeset_commit_atomic() in
drivers/gpu/drm/drm_client_modeset.c still sets
`plane_state->rotation = DRM_MODE_ROTATE_0;` unconditionally. Because
vkms_drv.c calls drm_client_setup(), a primary plane configured to only
support 90 and 180 degrees will still get forced back to ROTATE_0 during
fbdev/client modeset.

Could we update drm_client_modeset_commit_atomic() to fall back to the
property's default value as well?

Thanks,
Mark
