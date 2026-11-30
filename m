Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068999;
	b=iISFODA0TpWVsAwXaZhSKBI8LJOq2mXaJI49f210Gu9gK1zozGdZHlDgAKiH8BG6gKD9
	 QDpQCFSdddzYRatMwMRv4knSWGcLeXICqoJpPO/BrccKCm+W4hdj4qGtvHAYB+raEha1Y
	 fUyKeGC9WfHOCMy013Gs68KEh+fNoHVgHifStHPUWaxb2118UbUTkE547v5eBwm3Vhwz5
	 EuBYGqnWuC3rurhzdlMECzFxZLyoD+IRXGd/f2EULq/kL3z/GQp1yBJoiydfBlUpPWWSC
	 U6xdPU9kBREt1qNj6oyuHuz9Uj+htUfSAQ8oS8zv2vBV0HtO5E/gMKh0GIFKaAvePkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
	b=TkOl7b1Ey44nh0k9ifIKoWnOUf31sZqmKy5q7h+XmrNHewmWoFvFc1mLfL0THIXA/X/j
	 M5XBboPMAhXpIy83XVJZaiAMtpESfT9+lnUX1YCLmbLP8vscmGqM1xNqdvuf9/EoNaSAL
	 0+LThnuyMo96kvu47hokNYgpy9sqxTDWtlJkH6xaIXjFbfnEUgPJxDMBLiJiwet4i8VHJ
	 QAFAji8h2/UqAZQPNzr1HC+uG2oQd2lMTKgTrp/AUh2iZLSU9KmQ+dUspc5n/FZ3ECDL1
	 dHGHddcdP3R1aveZ1LvIS4/AP5/qXTYrpTytnis9fkOhkMaHACchwc0sKooeP4x1GHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrBYoP6e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0F4606A31A
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 20:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrBYoP6e
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-703e2625ce6so410083eaf.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 12:03:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796068998; cv=none;
        d=google.com; s=arc-20260327;
        b=B4by2k0SpYjCdFbS3Z3sHCkIIy8IkdOZ2xwi4z1pZhIvsZ5nNYxx4F1Wlxoft+mXD8
         3jGef20XCnRnTw7BESZz9isTWSYslymA21jcATlpaZOtC5bs1t4v3TvK9HNe5VYeYcdf
         g6+nYlJCwZUFA+mgonbbml9pMrpZav8fgNruOVvX1Cwud1Fm65XgJjzYKWT+pDLJsYLq
         rLVcHDYewihvlp2icaxLVQK1ad1YgBJtcO7WW/3y/HHSqZKCVMG+/FVQRuI79d3r7SCn
         3H/tURpoRoxztZhvrk3HvZfTvUKGo7buUJfjjkj0lIEpABMJKLeveSsQH451Jr5jRP2i
         /1vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
        fh=jBkoFZTUwcPCDbwqLUPw73JU5tcfB5FWjpLHtPWzJGE=;
        b=kF0hxvpc6KBD+25Dt0xk4W2PLFRsDKQ/CHFsnEBrN80WOwdBCn4lt3RzcXt3UBwP1n
         8OgFZrUs6cN8zTUOMm7W2brWD1n+xJyZpOzkVtyI/bcPXSDD50B5+jvMST8n3eKcuqE0
         /MPveOvDOu/AkStdrIOM1y+20377uMdE5b2NCpvQ9k9zJxq3VxbLpt93s8sMtuuOOZX6
         6sz+rQQstbGThdllfB1TUCv0/YfuciSp1i/JC8qvk/3wW1J5mtrWEzdmSNb81GHQ9yAs
         mp+h7S88IZZhqW+grCdt5z4es4/eP/00K6YoRzm5WmDapFey+nGFzLOpCD6FazPm0l96
         Y6Ug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068998; x=1796673798; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
        b=jrBYoP6ec0Z8oc/aij7B3DPjNSpGIp2JG1GFxlAfoEcWZElNDJfftA/H+41sWqBQYz
         Zbq39yps7hfD8/81ijlpcJ+0KzlqvJO91c+5gILK7+pJppQFPRGmqOrrZPG57DtWOAiq
         TUNYKhXPiDtzD3sXaa6SChwWQNbQxxfMlmLLgCO/ch8KhDksEdDhgdpNdLk7tX3s8g3r
         3Owt6wVCbPNRsukdYUIrzslf1TDt8mxRacpoTltu1qoAAvp5YMd/LRDkVe14094GaCA7
         RdMCfFOibvV50DYAeZtD7iiIY1hfxf9LtTl2+iyYj20cGK5OvPi/TKul79/9hJGR6Ay6
         OMFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068998; x=1796673798;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Elp1skpWL0rDlKa029+rePbsr6C4anBwjEqAYRhzOa4=;
        b=cb0jMOoibnBTCHIc6v4HMss362zkj8tgF2PjyquNs4kM4gELSOoJxBwlcXIpWX3sCs
         7cc0a/odEvkOHsGbLViYgM8yr3ZmsqENUoUVca3Q2Vq6e7TWdv3Rba0JcoCI6hixkEA3
         8Yll5AZPCj9exjSEcR5LLwvlkpRenvCk9687Bpk8hBcPKy3l1YeZZ44rNkOEBzGMgJc2
         oRGWk9BE83xqBX/kTpcQzHSQw+YsBrDK0yBzw3cpOnMx5FUKElEPMVDmLws1OscJ/UGM
         4KcFlwLZ04MMXm2FFluuSF55usN0PEWKU0xUD/2cwmwk+3eai2wP0Vm3IYv1oCwgFsqq
         X1gQ==
X-Forwarded-Encrypted: i=1; AL+hErEcVemvBxCvy6WVSV+6ZjRFWHu2RUubqg8Sa6tvz9sLz+8jduUahwvOJZBoP72L85EupQQR@lists.linux.dev
X-Gm-Message-State: APuU4Z93gW/NdN0sZrKcfQK3c7jJSWfj2PduBnWCv+W6FhnOOOPRt9jI
	sgjKi+ytdiWA/J0/2bx4DXSFaiRWLl3P9PWXs3ebT7uRBMf8uJyUptALOq77USRV9yRlC1169w4
	At1ypkxeE1E89/NILSzcEWbyjQoAxhDE=
X-Gm-Gg: AZFdTZeqmHAmgb95xzD/jrlX+hNpS71P7SOWkA71ZMbX5zEYyTLrwvaWv1Mhsy7vn9r
	+FyaWtzF2jb4Xouj7d93uwaVY61CKdQNSemlrXTmlavvNX1nipGKtucvCAG7TrcGyuWUC9idYah
	j5egJMQkaZ/ZMzMQfs1XtBf6ekjMRT7sF3gR1tDJoIZyNiGkT18Fv9nbGc1G6wp4X8ZcrZ3WIXJ
	ndmHG3u5METs9g7/icMEztAjoJ4VsDIWKC0kgFKk35c/lCsX0jLHePD5u9p1SE3zk2YZCUk+N8m
	djbvsnZ+xZTtffxalPMMbpXbfthuXvWHYNAXHGX0uqWGuwhGZylCUYmUeHenPwwsGH6k66KvVBr
	0XyZ/mwv7aPBsVLim2jZYL5rb9JZ7aK+77xpd0eufIiXrb9grpzbhIBE7cO4kyE6BbZdYhEbniJ
	b5oEiYSqAK3D9C9WAXsNOu7lJ+67zD6drxxbsWcOTALkc456RPdHqtxqhOfAA=
X-Received: by 2002:a05:6820:7092:20b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71bc1a9043bmr2154158eaf.2.1796068997815; Mon, 30 Nov 2026
 12:03:17 -0800 (PST)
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
 <CADnq5_OZ=hEgN19jW92i8mQtNHPE0vGHPwDkKONNioOgqyaVLQ@mail.gmail.com> <20261130195618.GA1098533@ax162>
In-Reply-To: <20261130195618.GA1098533@ax162>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 30 Nov 2026 15:03:05 -0500
X-Gm-Features: Aa3M54qDOh7Pg_pAZ6bBsn9GBXOtC9W1P6zMVPcMPc0FNHfwGOZsKQ7TjhDM_UA
Message-ID: <CADnq5_PhcPdA9bn7ECOxrD3ffQLW401YV6Df5yE68tw-KT94mw@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Initialize data to NULL in imu_v13_0_program_rlc_ram()
To: Nathan Chancellor <nathan@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Hawking Zhang <Hawking.Zhang@amd.com>, Frank Min <Frank.Min@amd.com>, Likun Gao <Likun.Gao@amd.com>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:56=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:58:38AM -0500, Alex Deucher wrote:
> > On Sat, Nov 28, 2026 at 11:26=E2=80=AFAM Nathan Chancellor <nathan@kern=
el.org> wrote:
> > >
> > > Clang warns (or errors with CONFIG_WERROR=3Dy / W=3De):
> > >
> > >   drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'dat=
a' is uninitialized when used here [-Werror,-Wuninitialized]
> > >     264 |                         program_imu_rlc_ram(adev, data, (co=
nst u32)size);
> > >         |                                                   ^~~~
> > >
> > > It is not wrong that data is passed to program_imu_rlc_ram()
> > > uninitialized but since this warning happens early in clang's fronten=
d,
> > > it cannot see program_imu_rlc_ram() is meber called due to r being
> > > -EINVAL and even if it were, data would not be dereferenced because s=
ize
> > > is 0, so it is never actually used uninitialized.
> > >
> > > It is bad form to pass uninitialized values to functions even if they
> > > are not used, so just initialize data to NULL to silence the warning,=
 as
> > > it will need to be properly set up when support for calling
> > > program_imu_rlc_ram() is added.
> > >
> > > Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> > > Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> >
> > I already squashed the identical change into the original patch last we=
ek.
>
> Ah, my apologies. I used the tree that -next pulls in as a base (the
> drm-next branch of your agd5f/linux.git) but I see now that the
> drm-amdgpu-next branch of drm/amdgpu/kernel has the correction. Sorry
> for the noise. I assume a sync will happen at some point to make this go
> away for -next?

Yes.  Sorry.  I forgot to update the agd5f/linux.git mirror when I
updated the drm/amdgpu branch.  Will do it now.

Alex
