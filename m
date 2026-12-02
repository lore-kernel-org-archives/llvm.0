Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255900;
	b=SNqkfXAXCOk1g2Q2Bf/5Dgjd2mWSeTaU+zya/8FT2ogSVxHdInSIEq7ecccOxKvpvnGN
	 N0lxVgKDFJv9OodlALuVy2BMll7sTY1vscuhQakq1kaVrw0+TAPhjG5IrfA5RUZfb/xkS
	 FAQrfU5+P1JiaowRZjgjsWp30nsOBWPDbfBz6G0ZWFdUKMTQpE0yw8iQsprd1YWUmPvyQ
	 Zn2sTjFKTrsyUp2GAgV3Bmp3FvsCIQ8pe9VZbigK9C6yy/I9ScMUxXcWML5CFLoAoSuTV
	 ASis/rOZUe0jjK3GgYf7o/6IgWRzg8k2P9417xSlzNA6K+myhBVTUlDeh4lpFuU8NAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255900;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=;
	b=b/unjcn3fCwLYvaiJDYJTMTgOwCtfAfwIFLB6/rUEoh8AaxbEiTPYbpClXuLlOfXd0oX
	 ctCq3mGGDi/Pp9i4xxIrPRs3e1H6GqAuMCdJ0L6H8oyL+aAbYHQBM8oZZceqTwbsBrYlf
	 4nWgDDHyOVL8pfaiAGXe+LRueMXbCrNmbDuhBBlIW+evs+wgx/EV6j4UuK9e5BDkmaUKn
	 ++Xthv6gfxZh1NWsxiPan6O9xYRmfYaznbhkzeQ03nrkt/QliGZ/IG0dYhXPSsgf60Ve5
	 LTK7FMW9+oNpGyhV3aORZOvOWmPW7eswYwow4YNu39OLiFsDyKNWsUdH0C07abQRTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKhpEf1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633A2606A32C
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 23:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKhpEf1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0688F1F008A0
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 23:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255900;
	bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lKhpEf1tV2BvQcIA7GARFFmlWqTM8lacb+YHFNQlJ1KTv19/z3P4Exl9PeXaybs2P
	 yaHJI5AfxAqkU6o+SL1wA7Y+Q7tPRSY8Ne7fDhK8zwAsAfN4GK8HYXnTWCJWhFRJq7
	 o3AQwwfnR+pLwNHAdFfnG2b/5gLODHiYM29r3fn4bQUp+mtrIVlcPUKv1AKuPKGBQ5
	 UJxSsDmPQK1/S4r7sjv6qOueQg1S1lIGsJIBU7ylprN4EyFH2INocN6ESnp+Y//K/c
	 od6GyN9Hfu8hzJFy4Oh0oxIpxH8230bO35lCXyMveqwoBVG34uOQjQoIaoo4GwMSUE
	 QjaSgb43y2tdA==
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so22177836c88.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 15:58:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbcbKirOdWbulGR77hJAalCW167SBivkXv+5d0L64ODMEF1UIOpYfC/CdjURU7dLAGrT7c@lists.linux.dev
X-Gm-Message-State: APuU4Z8Ne5JWzMvShmH+vnyFCCAY1jcgG/RkUG8M5Qhpyy1NJR6tDiMf
	QnEg6ajPknQkUiH7LtKpaQ8R0g4G60DB09k1033Fnqmf0u+TPK1hKDW4AvJC/a+ZnnYxfUpuGTd
	Pq9b0Os8hknKfoA4iP0R0P8wwNDqepQ==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id
 a92af1059eb24-1b556898c1bmr42042608c88.15.1796255899401; Wed, 02 Dec 2026
 15:58:19 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261119171053.1537233-1-irogers@google.com>
In-Reply-To: <20261119171053.1537233-1-irogers@google.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:57:51 +0000
X-Gmail-Original-Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
X-Gm-Features: Aa3M54oGpVJjq_FhI_909e4W8rQYCQ1Gbv1B6Tt-YytXq7STHZvNbW_JQOXzZt4
Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()
To: Ian Rogers <irogers@google.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ian Rogers <irogers@google.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=E6=97=
=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:10=E5=AF=AB=E9=81=93=EF=BC=9A
>
> of_graph_is_present() returns true when a port or ports node exists in
> Device Tree even if it has zero enabled endpoint children. In that
> case, for_each_endpoint_of_node() in mtk_drm_of_ddp_path_build()
> executes zero iterations and 'if (ret)' evaluates an uninitialized
> stack variable, aborting probe with stack garbage.
>
> Initialize ret to 0.
>
> Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
> build. Verified by building drivers/gpu/drm/mediatek/mtk_drm_drv.o
> with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialized; not
> runtime-tested on MediaTek SoC hardware.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 4c932840db1d ("drm/mediatek: Implement OF graphs support for displ=
ay paths")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
