Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420173;
	b=RCUB7el61HMl8ASZY0tdMjiH6/KujMdNeEzX1D3jGqsD+jYqWHJUEQIzIG+dAauLlbeK
	 XtjJr3MYBKmMn2kbgHMhDraz9h2CUGE1ubWPQEt18u9a/CSYr2/1NNoWxwfxhwplI73/p
	 oFyJ1ly8ODv9ljyjR9peP75f4YYGIiGTlXsgn5cqifByUenffP+RPB+2FID0RWwxF8t8A
	 g7pw+FRS3LgkUggLy0wlBqEuWOMWm/ptYFNMc90C6f2gqewT0sSONyiV+wGgT+VMky7Zi
	 MuLDrEa+nWLSwBvszPwwyStsp7e7H+rEo2IfMZgbN3mzZDtLESCEObc2jQi1OcN/VCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420173;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
	b=glWDp3NwrVfl5tosH5s5TY3aM4Gb2oZD3Y2zHMl7pj1WeMgpM9gkNckSsB3Pz18o8QdP
	 a2ZyilWks852n4Iz92pIZI/lV8METma2TcndFkIb1LVu+dHx0Q/ngqXVpxIYkSII1J0TP
	 yufxaAGljJVS1aTHkbpI1VKrJuytmr1SEVvAVwgAI+0LgT+eFtvRud6nxDU1YE+qLBFQg
	 vq0MMxR4YjdxTaIaXVSi2WUg4TgddtMPTBPMpCOP/rvnBD19MyDPiib0Az80er9eYzavh
	 uQqdjvUh6KLnFLWLTBpURge2PKrY9p0tC6ZTYN+dt+32YpwMq5ZQkOYlO64/XQbZCMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=kYnqXXyj;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=IXTEkPNI;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E20606A334
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 21:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E20606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=kYnqXXyj;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=IXTEkPNI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796420172;
 bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
 b=kYnqXXyj3CJli2BToT3sCdagJ/IFVcl/sBqyCTXdKfguOUOKRtgRyFGKP00RxVw/l69gafrrU
 /Mg5R4Z/S2cgGaF/Xijz75VBkWHzZ8qNNfojJUI4dY+tdzX5oD+BVB/l60BNeQQDneB0sEUWR2n
 UBYAscxaiiJ2f0iZxAz+ec0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796420172;
 bh=XOrMFQXYsaQKNyTutgELF+ukJDcZFYhTDLcmrP5QcKI=;
 b=IXTEkPNIXPpcfnCWdSCSSg10sQqhEKoSh701KR270F+ANtGuEknz3QDjUu9U2AAiSfiQfHXZL
 TR5RevXncM7v1FklwZZnGH0EPYG309MXFhiWPF2D2ujF5hf0xIKnukD6eS9qvUcB+BVOOxhEz3z
 tfhag6Vm9jE4fJbq+RgDrzM=
CFBL-Feedback-ID: 6b133246b6ab394d097fd262:8538425a2ac88e9f36f3775fd88c7417
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b133246b6ab394d097fd262
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <31134d457b20a014ab833c6bb17f9560d0bf4def.camel@maintainer.cc>
Subject: Re: [PATCH v2 0/3] drm/nouveau: Three fixes from Clang warning audit
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, Elkin Cruz
 <elkin@google.com>
Date: Fri, 04 Dec 2026 16:36:05 -0500
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
References: <20261203172742.470932-1-irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

For the whole series:

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in just a moment

On Thu, 2026-12-03 at 09:27 -0800, Ian Rogers wrote:
> Three fixes in drm/nouveau found while auditing Clang warnings
> (-Wswitch-enum and -Wconditional-uninitialized) on an x86_64
> allyesconfig build:
>=20
> 1. Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0 in
> nouveau_connector_create().
> 2. Clean up nv_connector and return ERR_PTR(-EINVAL) instead of NULL
> on
> =C2=A0=C2=A0 the default branch in nouveau_connector_create().
> 3. Initialize primary_crc in crcca7d_set_src() for GB20x RG CRC
> capture.
>=20
> Changes in v2:
> - Split v1 patch 1/2 into two patches (NVIF_CONN_TV mapping and
> default
> =C2=A0 error-path cleanup) and aligned the NVIF_CONN_TV case with the
> =C2=A0 surrounding switch formatting (Lyude Paul).
> - Carried Reviewed-by from Lyude Paul on patch 3/3 (unchanged from v1
> =C2=A0 patch 2/2).
>=20
> v1: https://lore.kernel.org/r/cover.1795106937.git.irogers@google.com
>=20
> Ian Rogers (3):
> =C2=A0 drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
> =C2=A0 drm/nouveau: Fix error cleanup in nouveau_connector_create()
> default
> =C2=A0=C2=A0=C2=A0 case
> =C2=A0 drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20=
x
>=20
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/crcca7d.c=C2=A0 | 1 +
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c | 5 ++++-
> =C2=A02 files changed, 5 insertions(+), 1 deletion(-)
