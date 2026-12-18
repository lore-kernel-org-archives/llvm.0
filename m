Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621494;
	b=DMiIBEi8qHUfr2CzqDMKUxWQChRlPyO+WBKY8DKoJaKDlMMYBE0t2TayD5/WI/s/q7Ez
	 huFnrvpQI56ONCzx06N3zy2ShnKVQwUDERCGQG6ciMCp1HeRVso0UPmkY/F/foTkY7VC7
	 0ijJ+Pjp6vZcTv3Nq5h87khxRhaqo4BLM91N3R8U6Y5PQwJfakOvHLZyDb3jFcyfZ5ATR
	 0G+O6Xqcxlfaa05DZ/Q88azW0jgyvdJqZ1Rt0OQm72L5F/oWoJbMnytMzPLGoO3f2AI+8
	 Yx2Ov4/FVrb0scyXgwqrvOR4iUU25rc7RAUgWLJlLVZLUqr1KDD4Utv1RoVJ5WjWihg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
	b=u/be8y/tP4Q5VFVG2xtny8T2k9v4E/aDqmL+E01mBDwIlCwZLf3ycW0ULcvpRqbJ6p5+
	 +iJslSOd5g6CWW1zL3mjjGwLchYpAEmGx8jW0YXWekOVt1y7v52nVxqgWv19NmAX+Tj9T
	 vObP7Km1HreLMHmSaBWJgoczMgEOOn1dxBFDW5CZsrtNHCp3cU+D9FIkKxx3LC9vLpUtn
	 6HslnTS2EFBBY+DtdEWSDCqD8x+QXhevbXo1mufmcpRd4Wku6gqPTPL7iWstZWiqoM8oJ
	 MTzKxRVjKvIzK375Oq6Cpgj2g3wCNIQ3HhoAB+Cb3bmcUT9GMikY+NKACjqr5ZKb6Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZzY1tflL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2968606A32F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2968606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZzY1tflL
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-53644b28706so26270211cf.3
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621493; cv=none;
        d=google.com; s=arc-20260327;
        b=oOz8MsXKqh94j9/PwFLKdxsIihG8i9/rCzzcTAaiRTndlfVgp2fVmHk1OL4Bgh+j2w
         WUNNTstEYZUbQ3XMAyR/i3DLWDNivAx/yBtfv6pW0MM4Af7obTxEj7R4nPIA846Mo2Qa
         rV+B17SvOt/mWwKZgBuzfdn53RZqRpQRZCrdcihH9eV/3S+ntG/IiFjaWR07DR0RJCLJ
         Pf+3QX89q7O4e8qjh/szrsrZgwETBedbUIwG2qzm92FuS6RtQJUusRXY1KCxPn52GWjV
         Ku6MNHT70u6AN5pTfoR1tf2S6ybpIWfEOuy8SdzYxKzcg+4Qi2F7YbwOVSVtzwVPAhtC
         oZ9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        fh=B1TeoDumy0UwHvcxldIzbutRnj2ZOTcizM56ub0+Ooo=;
        b=iWYZzSPa/cXdkcsfC8sMrsOy0rEF6thq6unjN/qaltflW5JczHWGB7hy94aqPwzDtf
         ZS3agtvNoSZlAZYq0bJrjVkTUgBF59DLphHyA4s3idYzESNh7gUvDhbmOAzz4WhNj+fs
         haFhXDTYVgiRp0xMnamNJK6fmBViO94cRj5ElfCgUfCI9U+VmQ8vTo1Tpt0sDCFtwI7f
         oMGe+Bbz5TV9IX/OgGhVMXXGvijZEM+7akh/F+9i+ogw1bQ4/7hefRZoZqRHZF9mT2OG
         5t+OpRIFWeNNU/YrDCSnJ7eLEJSsyaM3/jPY+gjVl0Rm+petWM8IIVTyAXX1dED6N4KC
         139g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621493; x=1798226293; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        b=ZzY1tflLTvkA37xNSnTQXANQkAqtS/L80m4HIIsLORZJeDAhOnOnp9/eh1sSZZZsa4
         OR3v8WlZlIRFFcIy/EgwmfQsZVa7aC/jTVOorZsskL31a924d8ea8woGlYoLASLnDa0p
         ywcsCGFjA3vTGyRqK6rHkdzjTOWhMK7dC5bnaiahv2n5VU7kJIzSfihcds75MBL6c+Ps
         Xk3KBZ65Xb0O7+FEyFHpjJli8p7QKpCeWQNjfeJKFzu8i5xZxDE8zsWcvdyyMMobBWX1
         PJ/WHiRGMLJ5R/0Dj/wecQs271K/ZrKXqq1BIytIBe+v8ncVauxMkw5/lcIKGuhaIxad
         7XRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621493; x=1798226293;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        b=2S3Beh59KHbF5/IZi3Dp6TNNuuGI3DLka/h1Uh4H13OCbfpCUayTDG/XNa4kIe1GtU
         fL81Tf4g1y22Yl3Vy4TOHg1IbMxDYq/uzDqMxYXkpd3jSPxD542C3LSe8nB4go7bVkKV
         7pSWkVQBsMYEfOmGDzXFtAsLpU36Mzn1N046tjnSv3zn3slR9XkrvQvP+xA2mx7IzQ5E
         1q1SucNFPR8qnFp3tOMTNWmxdj0xXx8DtQ8OJEgc3hZcC+muEX3805dQVsVwRvzzDaiA
         cvP1dRF52ZiNPci35s2CIVddp9ORTxL/JX21gLCSh6j2fBGcJ/AE67sVHuD3KwrimMAc
         Wqyg==
X-Forwarded-Encrypted: i=1; AL+hErE7FbECVIaVglru0XBSia0eoxn4QLyghbh3uO+hXOugL4At5bBc9ijO6ql8poxyh4zzqUlx@lists.linux.dev
X-Gm-Message-State: AB4q+uFPy0gIHJve6+eXO0ZY8T5bAZ10elszMm1C7PfzVXy1m1JgRhcY
	HL+4Mqm2JE847zqmM2dNOJPdaQ5D/6+QnQXxFSM9jJxfLeVvTiRcLmiB4w46Mj8ghCZA0CgJ2ZO
	tKn48gutr//2+b9CMO0GJFPJlxnTZbRkdExwu2Xhn
X-Gm-Gg: AZFdTZftAChpnG1sHNrkO5U47FkjRJUobJuJSGdczyEeg3wM1jVlzir7ANJ8yn5lk2w
	uEMV4ksXyGnYeLAA61bX0WgGk9QYkj5kq6XhamzbtP7UVZG/6deuZk6dZQZJ5CQktCOyDX9FW8f
	dYrUz7b5Te7Ud01s4yLijAzX6HXL7iRCa0Q8FR4G9e9ROuzAFEZiW/NnpKOeCW9dkOlTJorxrZD
	OSFm0Tnfx5kLsaf8c/WMb62FYeUP4JFiP/fhBFhvVeRk4Iu3QtyKX2KjC2NI065wk/sV/amTx8v
	/F8hkD7hY87LMG6n25n8XPc3U8jdxKeSaaXMtvPg9i6GGdz+TpEXliVpRok1zhP/0wjRd67ADSk
	HWBFaGYgF4TottlLvrTpY2K5cFYUM/MuvLDLgZV//XT9dTmAH9nIfPJWxD3InLQzaXPDPwAWk+T
	hRViyOH/S0w/w=
X-Received: by 2002:ac8:5fc2:0:b0:55d:137a:244 with SMTP id
 d75a77b69052e-56050a1ebb0mr97368771cf.12.1797621491482; Fri, 18 Dec 2026
 11:18:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:10 -0800
In-Reply-To: <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:10 -0800
X-Gm-Features: Aa3M54qd3WSHSRI9uxhbiuDKoJ3MJIs8fiHhEa4ptrll32hn51034LfWAI50TjI
Message-ID: <CAC0gqY4_bexTgJE5XxmVqPujaxvtp4FJYF56COPH8KgUfcr1XQ@mail.gmail.com>
Subject: Re: [PATCH v8 29/42] drm/vkms: Introduce connector type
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

On Fri, Dec 18, 2026 at 19:28:18 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static inline void
> +vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
> +			       int type)
> +{
> +	connector_cfg->type = type;
> +}

vkms_config_connector_set_type() accepts any int via the C API (including
out-of-range numbers or DRM_MODE_CONNECTOR_WRITEBACK), and
vkms_config_is_valid() does not check `connector_cfg->type`, which would
cause an out-of-bounds lookup in `drm_connector_enum_list[]` inside
drm_connector_init().

Could we add a shared `vkms_config_connector_type_is_valid()` helper, call
it from `vkms_config_is_valid()`, and reuse it in patch 30?

Thanks,
Mark
