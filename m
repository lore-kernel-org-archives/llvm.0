Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136011;
	b=Pg6aIGtBWf6J4rT2pGGyYD8+orpxUOtYqDfGR1BsvnWS685EwaRlq2eEZYPXG2/3wVCW
	 P4vobpsZ+X05TrzvAOiij81NOiNn4h2WaQvCLxYIbWHlKY94Ay4mG7SPTGQts73yM+pVL
	 x+Gl1C0UFvxxBjubT1HyZLJc+KWRgFL9z3jhk1J8eqMZxyPgq+QtdUkK+spl4WyVEWGVf
	 oiDZzw9C7S4lCwI8WA6cDlJOjQ4HB7bApiRA/vzZiO8PsAauj1W2nTiU6o1ZkrMkYsC3b
	 U5cUvTCzpG6AXoq1TrgPSTUxBZn43hwDWHyxgrtoReVRDWImFC1mlUVSYv/XoKV0UtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
	b=fP4/EGSoTPsVJwDvEIELjwCQB1osJmUBgiO9pRUfpPq8mQtDrttUxTMpEaWZl9rTxBue
	 qrwu5V5Dl4qHM+RgWudCYqiJfHtNl3Fzs62qpZRP8hqWdD68p31a6qeZvnGR+92J7tbOS
	 m0TuqNB/LYarZKYNoc6M2Op0rHlDbdL+iradRYLiDpkDqxz2ZjYRBVPLD5sm8FKyhUaMO
	 JojhelRHVsa4VNE26wqWyge15700O0S/6ZCY8WFU8fJGXcwiK6vTaE+NKDW3wWrAVCi3o
	 ZTfqegGGFCwc3hAwimdjsJHCO6vj45FRSjA+l0gs6lJx6VCB+sXSC7t2FCGM5nq29Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm6wTiIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A67606A329
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 14:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A67606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm6wTiIq
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ae8568d90so734177eaf.2
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 06:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136010; cv=none;
        d=google.com; s=arc-20260327;
        b=Bk+UuO+O+Y+AyDAV6Fq6g0Ycwp269N7vGzhX/QXeIfi1eFvp1c+CiQ7XXAO+KJNpCK
         LtlBA0aNd8HJkqdIbQcJBBzOGl9xFyrSdOD5nGzlbSIEKwxnSUjt+wGvvVdnIRGSIlkw
         QC/q89nxiIX+M8/VSu96ETrkXPrFk375hbQNmEExshMZbNYf3BveRxizltuke0tsfH7o
         gXZjMDg40XJ55AqNU3LNQm3FXEAp0SEL8/Q2Ie6++v9Atz7NKQpi99O61NhPcd0AAsW6
         UqSXYhul3NPfm9BlTCBFSkXaX65L8J8E6z9t3JDL10rAoJ2rOy6c18X6KLsjymerSU8o
         7Iag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
        fh=zjjGDjRghdkrBnZeX7V/jIe4GNwVa/tC88p8SnoLgUE=;
        b=Iq00Z1C8v5+BLoh6lbvKw9VXv29+1FQn2IG0glhV5ctoTrc+ZkJgpL0a0eqfOPuP5A
         0m+Kn2ZPA9FELcMDyl+/mY/HzcpUODE9K3JaiRHPy/jIzO+Lbo7Wrmouh+vtlanSGot6
         yW4Y15PT1Haqh0PIq5QWlND/U0udqbb9zRCBO62eNa59zcN4arrKKsCSynSjMKs0jGg9
         /qxJjF98fCmeB47DrotYiVLEISejpsCCwkr/8GcCgsahBkFDI7z0Iz0vh+Ajk8vb7seD
         gjjwiHQnDIkydlOHUIk9nFWIZ1wbsSOK6jnehVvBqSCPch0XdXAo97wgNalbR7b7q9M5
         Bt2A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136010; x=1796740810; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
        b=Hm6wTiIqb2uhSka1bB+IF9ZyBx80tU93qalp+FciBKx/Jts1oJVbdm523TaZ8yLLI/
         ZFy3B/p9uBuiBfu0nt60wiRRGHEUYmezQDXQw4xQQVvbf2m6BWMPSYAWVnCIjWB1dwyV
         8SW1S6cc/uH34FFVn6orKNQE1XcpWdvcTPYOpyvjv/xhWaPs0WuW8Dw2QD1ztUYw6VBx
         fKNxohw5Qy6ExQiAYVfW0woM10ZUmw+8beMbv+Uz9MD/DFU5yu26ALaI8RM/e5vOuAmS
         epP0GFQX0nw1tAdLWYcEc35KUfwqn4FQxSY07OxQKpeLIw5y/hxbNn4ZYkuJHJSS+n/i
         FzUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136010; x=1796740810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBLfA2II10XEx1yb4dGVTfMwFrHbJuXTHneis7SvJM0=;
        b=MyT0ynqmKiecXkIhNMH8gYRpWJsfPx4y8fvjS2b0uGsvgBk4Rpu/xUYiP22fjJFt72
         thYa3Akx9iMsgJkPCRNOIObOAvXOTSMaeOh8ICCSGT6kf5KbRiZ1CRhihcmksGA1R6Uq
         18+o36ElGiqy8HbxKycJVI4nG2jHxfeZyooVNb2F+ihG+qCQYuDmyf0njS0i7p8Dwc7W
         QvKLRNE9s/tdFwoODIIB+IAq1EKck5TXvHKk7RqADKwfRQ/0kcj7J34iRnYCoPuJN2jx
         BZBadCsBYzIEwzXkQ+2u4cJe3ZvAZkStOgILRNfE5GzWA8jF0yWKovCAa7sPRHy4NU51
         zlRQ==
X-Forwarded-Encrypted: i=1; AL+hErEsEmnnseOjITMBzXF6b2btWtYkd+iJvnapTza9Yz+td/o63R/wzbCwq9U7UGGjj2fU4lMU@lists.linux.dev
X-Gm-Message-State: APuU4Z93Kn+DBo4YzMzc19IUq5yOmoYMFFAkQ11TeN0vJPF9EST45WJp
	wyMpQpMsx3ObjPNWoUCjwujDviXarLsjHjkCFgyYuZ6CocoNvgvj5Ps05sboevIAwg8F/Kl4Jwx
	hIHvP+721ZNDepSqA4Vqqg8oodpsivWA=
X-Gm-Gg: AZFdTZesism4h08b/UJ/RBhcNExs8hSwDVfg5hk3X9raiKASlVRjwSsc0dONyzlrVsC
	lN20072hcOrPq+qD/OH1vPVUejSYfvv/4f3/1Ts/B8I1Z2rXiMeJ7FSfHn+ZdjlXAwN/QUVTKFu
	Pu50aOFgI+104q43dPNgNBReG1/c3ZNZr5BxGRqxOnj4+CxPD0Tj8CwYp8s1pzPiTmDZm2IY5am
	xzFRDiIKQPfJyFAxCG2XchHOoHzH6QboP1Vhca06B4OBkyWzVNCoHtwL0u5lgbGBTgN/acNxYdS
	0WyQgSp+K2nY+Wqf54xMcAt1/4m7VeG4j/lok+ZQX34Lay5xm1VBJBfYy/GGiL1mgo6Bs1BNcx/
	cc8asm+4phBJzBr4Xe4fHZhre4UNEKquuCm9fD0udVnDL8SDz1dFePr3B5CiRU4ZNMb5ghlyeal
	JtjrcMc/S3ppm+cbqXutSOaTJ1m2RBQSnM/1GYQMBtRX+7dLxCAyD50YbkS/EYT96+nUFaW0uZb
	zXZxfjY
X-Received: by 2002:a05:6820:7089:10b0:71a:e6d2:1e80 with SMTP id
 006d021491bc7-71b394307dcmr37198617eaf.2.1796136010021; Tue, 01 Dec 2026
 06:40:10 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201091609.898205-1-arnd@kernel.org>
In-Reply-To: <20261201091609.898205-1-arnd@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 09:39:57 -0500
X-Gm-Features: Aa3M54r252m8ydF2JSGqhS9WMzDxRfjPTaFoZcWITdMl2Y-vuN8e4xnT1uQ2kFE
Message-ID: <CADnq5_OR0EgTxhs=XjeeDhKbZ2FBHrzVv8sDRRPi4h=w=DOr=A@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: avoid uninitialized pointer use
To: Arnd Bergmann <arnd@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Nathan Chancellor <nathan@kernel.org>, Hawking Zhang <Hawking.Zhang@amd.com>, Likun Gao <Likun.Gao@amd.com>, 
	Frank Min <Frank.Min@amd.com>, Arnd Bergmann <arnd@arndb.de>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:26=E2=80=AFAM Arnd Bergmann <arnd@kernel.org> wrot=
e:
>
> From: Arnd Bergmann <arnd@arndb.de>
>
> clang warns about passing an uninitialized pointer into another
> function, even when that function does not access the pointer:
>
> drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' is =
uninitialized when used here [-Werror,-Wuninitialized]
>   264 |                         program_imu_rlc_ram(adev, data, (const u3=
2)size);
>       |                                                   ^~~~
>
> Presumably there are plans to add an actual register array later that wou=
ld
> make this similar to other versions of the imu code.  In the meantime,
> remove the unused/uninitialized pointer and just pass a hardcoded NULL/0
> argument to program_imu_rlc_ram.
>
> Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Already fixed and squashed into the original patch.

Thanks,

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/imu_v13_0.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/imu_v13_0.c
> index aea418be444a..660bd587c7d7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
> @@ -252,8 +252,7 @@ static void program_imu_rlc_ram(struct amdgpu_device =
*adev,
>
>  static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
>  {
> -       u32 reg_data, size =3D 0;
> -       const u32 *data;
> +       u32 reg_data;
>         int r =3D -EINVAL;
>
>         WREG32_SOC15(GC, 0, regGFX_IMU_RLC_RAM_INDEX, 0x2);
> @@ -261,7 +260,7 @@ static void imu_v13_0_program_rlc_ram(struct amdgpu_d=
evice *adev)
>         switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
>         case IP_VERSION(13, 0, 1):
>                 if (!r)
> -                       program_imu_rlc_ram(adev, data, (const u32)size);
> +                       program_imu_rlc_ram(adev, NULL, 0);
>                 break;
>         default:
>                 BUG();
> --
> 2.53.0
>
