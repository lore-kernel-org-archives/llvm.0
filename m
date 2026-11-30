Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057932;
	b=1QH+7IeD59d2tGFJ1qrHxa3ur6FmzUL3K+HwIovnOWq1QGgVhATwMwRIq2Teevlv1hlt
	 78sygZkyDtql3j3xzav/Fz/kk0Qxr0a+IdUooiW5HL4WLGRooIeZIUfmuy5VgJ2lyYCsa
	 bAxHOuywHDOCgm0PCeOeIUSPk7sbxs8s4jC22wKCGwCxcSyQr/J94IZioSXlCtHbOaXtw
	 oPLtNgGUxFukiE28hrFdu6QNiRykdgbvCIT+90f8oui/IeJxIGAZyeX5Z9FCN7F5F336Y
	 D9feSUiLPu/DprhhqrGwik6Ss49/L+WjZAoUXUKHwM/XKjL6eK0NLUBFNPk6nwEthaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wRZ7g0uYA7bka/+lChoPuK3/iJMCw6muP7HczzCHxTg=;
	b=S39KhGrOt8lprPZ+OiTMaHAGLuj4CuIVTw0MoMPqKQDnT74nsMp6riAd/wkiTN+3m7g6
	 SVsRrzZKFxB0npIx9AG9Oh/WPYn6H1zWox8qpCNu8q14EckREX2u0NRetgwLnw5syua84
	 aoWym1+DSEA+t5Fv+ev9f0MKnPz7HtW5aB6UVZFMP+TdHrWubgXnBKQFUFmJ41a4SHXSy
	 +YC837JoLngkQxCrK1cTAI4iw5Mn0Db7061UdGGRabgbUVpAeo/kLT9Cal14V38FkCctB
	 ofCJOZ1VAP3wJOeSwwBlJSwr7hMWGRz+P2s8pPBJKUWht+QIow7hoM1RPnts0OxE+Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qb/oJy0h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F34606A31C
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 16:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F34606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb/oJy0h
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-48e5cee008bso341860fac.2
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 08:58:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057931; cv=none;
        d=google.com; s=arc-20260327;
        b=YU/siWP/m7NrGJoYFhBdG2XN86Bgku1uqdVoxoPMCVnZ6TRrjn6UhyosJa9gVCb7Br
         6ZgG428b/PzpBNEIVynoP/FcvH/DNXAaEn6k/6/CErFvLyzY8Yb5UTlG0a2oSyqMkhTF
         NofL02ZNlJSWg/cG4sji5YrNRgd5UkM+Lfj1Z23yvSp9kts0sfSclrttj/SZoqnGo38p
         JGeMMW12l5yEbtUuQWyUCFYPYIQuEA/L7Zjbr5k9y4MMVdVCsqDjjy1zlEqKnh/ZAotL
         aUJBmLNH7HJdQ+UfngDgQCt2RtfpzfA67+wyGZEjXo/KnZij8MYncoRPFhMyxs7fIrNS
         26qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wRZ7g0uYA7bka/+lChoPuK3/iJMCw6muP7HczzCHxTg=;
        fh=kHCXdw0oTI4/4woPXybUxlSt7m1VhNDPIMxgx49238g=;
        b=ko2KSGyFqM3LeinPDPiuP09EVqtC9Rpu5kaU92CMfR0lceO658LU2OxqZaWKyHwDmX
         G/hcwqhgdGbTelAMuXt2RswkndxvAJ3oD44t8pZPSiUsn5qSzTJ8AYkTmuo14m1KWv4S
         1Qn7KbYiuw0OLg2jtJKPppcE/m3XL3IbNMOOg0Ra+VlYF5CTarBHsyQyN4WsBHPrJJR5
         6hLhPX+M+3TtUh1HlnA22l+jCss1dQGWbqgjwjX8cri7n3vSn6kD04yAIPgYrM5zoRYx
         kVhqxr7WsCxQEs4nfWlnQDVsweXbBXOsHPm0rCpf22/SQ8mUm39MTZmzYtwAqOOEjXMH
         wuGw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057931; x=1796662731; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wRZ7g0uYA7bka/+lChoPuK3/iJMCw6muP7HczzCHxTg=;
        b=Qb/oJy0hO3XElj3OTtIhusfPMc++C1mf3QlN4h9eXHwkyqOw6ZSIAY5fpEUMXZKbWF
         w7Ms5R/lVejOzuiPD+rx65U+V+3OuIdcwR67HUfDkf0eUDoRLkn+uUvpPDShYmY2g+BF
         oT15VvIr58PleWfDTIwZohUqbYMzAXfo1eBXKCWTvAh4cIv1cZAOC2NB4qXPgKDdWxlc
         JlabpJa17mOtqyjPJMqMxi/E8nwyZ1VlI10mfKtF8rV05fwHfi5RT9LK9Mfv57+MgwbZ
         FegpaUu+sC4lHSPMIN5GhNDAgjcZYhlxyuD5gBugtIlwSas82ge2bdTMWd+ukqXIfYpO
         hj8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057931; x=1796662731;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wRZ7g0uYA7bka/+lChoPuK3/iJMCw6muP7HczzCHxTg=;
        b=ErQb1P2rgpajqfncJ0fNIVLDyG+79Acq3RKiumiAaMWMZLC5Iq5soQBY/6U/lsEKRN
         WhoPH2YByML/k2jeIhqvxQhnBKxldxefwotmjs2m6lArPV4TIk2iTauuoKi+ThxBPgDt
         OprqziCKbscTY/DVQRd5q172WAPrkNYH0+H/dkPdBuFd5Ks0CzFS7UpJPMHPFVapZGyk
         HnUdzRty8YpYyv98Kq2oXw37mva4pqGRpJQRcEkM7JUotg8xyK4q6Kzo10YAmz1VP8mv
         uzB422CpW+cWUvHygGIbWvpmoVCRw+5T0G436g2dD1DceIyWFk7SzxbU/P+VrdqjSZkY
         YdHw==
X-Forwarded-Encrypted: i=1; AL+hErF8qIJPvwXudI91RI81Uji4KmsqF1ZLQnC3VJTtvE3bJZ1+BygD7P5qoYJLh1lxz7YA6Oxq@lists.linux.dev
X-Gm-Message-State: APuU4Z+0Ig2DZsKqpVTrSmTkJNIdtgeOO/hMaRl131npkPpU/4X194L7
	LnP/pTy2kF2DnBA/zP6yrGOXvOzr6q0xNn1QxgmAFC6IhiN51gekQMCPOIyZJp3HQI/a/qDRob8
	AC8eR+WkuPHEEvOtI3qMmZTUJNcKWPOY=
X-Gm-Gg: AZFdTZdIDx0me8blt4Df61wdtUsaKEV2ngTig2O2gvLlN9FiJ+vy5ZLFQqWPt84gVDg
	XmU3EzSUqKiXAxrBGxG5gkSBqEtgPWySFwoswkOWVvN72ZRgw3RAUtGbejF7qar0cWQtlUbHWRM
	9a1MrTMjsmJVVN2p+yVUSMp0T87NQXJueAClt9BWpnBQ81cFm1yy0qylckEsR4Iap3kKeGbrBk7
	90/XqbD/FISz8/jXvDIIFOCW788svA3cCNzHgO+FVi4RWx+ia9xBgqvpl20ffmqcTytXs0QzMBE
	xkptWt/J5gKXPYSoguCFQQ6E/WG3lkqJSbkW35YBU2YAcu5Q9bFg6ZrTHHe5thtPT/Zj8dI8qPl
	aRdZCop9wX08e/9naVfGBE1d0jcVteX3kjJnNiLoOxIBfG8kQF2osF7BUqgtFDM/nm6jJMFx70f
	ByKySSneApvgT3pfCLfSMSbei+TqewJbAsettDNlz3DM+/XChNnee0FxjilHE=
X-Received: by 2002:a05:6808:c123:b0:53a:5069:cdef with SMTP id
 5614622812f47-57a09b0c52emr53798720b6e.4.1796057931201; Mon, 30 Nov 2026
 08:58:51 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128-amdgpu-uninitialized-data-imu_v13_0-v1-1-e2c0ddb75ee7@kernel.org>
In-Reply-To: <20261128-amdgpu-uninitialized-data-imu_v13_0-v1-1-e2c0ddb75ee7@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 11:58:38 -0500
X-Gm-Features: Aa3M54qQ2_t2r-Q7H-5aY0bYIlzSx6zMcVw42E7jPjHHu6xolRDIcN7gyiFX_GQ
Message-ID: <CADnq5_OZ=hEgN19jW92i8mQtNHPE0vGHPwDkKONNioOgqyaVLQ@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Initialize data to NULL in imu_v13_0_program_rlc_ram()
To: Nathan Chancellor <nathan@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Hawking Zhang <Hawking.Zhang@amd.com>, Frank Min <Frank.Min@amd.com>, Likun Gao <Likun.Gao@amd.com>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 11:26=E2=80=AFAM Nathan Chancellor <nathan@kernel.o=
rg> wrote:
>
> Clang warns (or errors with CONFIG_WERROR=3Dy / W=3De):
>
>   drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' i=
s uninitialized when used here [-Werror,-Wuninitialized]
>     264 |                         program_imu_rlc_ram(adev, data, (const =
u32)size);
>         |                                                   ^~~~
>
> It is not wrong that data is passed to program_imu_rlc_ram()
> uninitialized but since this warning happens early in clang's frontend,
> it cannot see program_imu_rlc_ram() is meber called due to r being
> -EINVAL and even if it were, data would not be dereferenced because size
> is 0, so it is never actually used uninitialized.
>
> It is bad form to pass uninitialized values to functions even if they
> are not used, so just initialize data to NULL to silence the warning, as
> it will need to be properly set up when support for calling
> program_imu_rlc_ram() is added.
>
> Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>

I already squashed the identical change into the original patch last week.

Thanks,

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/imu_v13_0.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/imu_v13_0.c
> index aea418be444a..eb18c7d3e120 100644
> --- a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> @@ -253,7 +253,7 @@ static void program_imu_rlc_ram(struct amdgpu_device =
*adev,
>  static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
>  {
>         u32 reg_data, size =3D 0;
> -       const u32 *data;
> +       const u32 *data =3D NULL;
>         int r =3D -EINVAL;
>
>         WREG32_SOC15(GC, 0, regGFX_IMU_RLC_RAM_INDEX, 0x2);
>
> ---
> base-commit: fc652f23f1c3c727e561ca66bafd58000208e3a9
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.=
git master
> change-id: 20261128-amdgpu-uninitialized-data-imu_v13_0-956b94f659dd
>
> Best regards,
> --
> Cheers,
> Nathan
>
