Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083477;
	b=Oeoi04zr/fj+e+s6dw7SVdweSnniGQihq/k2EqxOISfLmmhRnbcaVEp/MXwr3QtViaEa
	 SKvMIyJCv7TOj7sX7RdGjnZ8RXJUo0gaKc6DVXLHN9wF+uyc3cQVX3NTrBBvBHBg7vLvR
	 wLzaNNRf+0jxxRFRqdGlV4PfBs2/bUFMux5Y2bKxYs8mQd1cMBZDDNspxhxrmcvbGvCz7
	 +QDl+rA73UZkgY/p68EObPoD9M21H6xfkNu9sesEj1CTGwLep/d4/gMksCU4tSz9NgoCE
	 MGs+YZWEq4MpDc4+0f3QKKz/nRhO1qZr5goqunu9Mx9wxRbsLskosVQDj6zhGa9QkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083477;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=yrWYIoWIWV5FcGHxPzjR7V26JIn9gUQnNWxyDbkfNlI=;
	b=r/bChgNO+pI3LrFOcSgOTh0ggoWPWZ8cwgCNz8bqG1HXmOHXeIiz0lkkcm8yg+8yrEhD
	 eltLlLiyO6PEqvQthLw0+NRBteA1FVr8uKHkuKRc4Kk3qW5R6FkFr3J4G3Jvq8rEQpNA2
	 60UB+EbEFZacfruWKpQnqkoCh/sQ1nOumh+E2cCT0dddKeU4LXqFNHp2JNhOAl/PqW6qZ
	 GhqF9+A9o2oODfofx7eYOe5DNRmC3BDn7PhQuMUUWG38FkjbFhnMF5uUlJVLTlSCan2O1
	 z8IuI63/OUVTRBxzV/VjF4AlcJ4kF3LoylQ1PVrjxRagXaLWYNRMzUAuWKcuJK26I+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L57D0nlI;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D24606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 00:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D24606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L57D0nlI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796083475;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yrWYIoWIWV5FcGHxPzjR7V26JIn9gUQnNWxyDbkfNlI=;
	b=L57D0nlIJx4rnmRTgA0Mfgmmbs+YDn62XzL8S178WjGDrm1XNKVXILhxOhQQjDq9X/UxYc
	7aA9OHgvsVBROedZh6PoBvNpOT3iUgEKwyQqZbjLPEWoisy8fYd6/rBj0WvP6XTFaWUomi
	Ah8qcltXfj8Hb54ptq2orFJBWHvfm/U=
X-MC-Rep: binary re single
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-RF22YPZqN5-s-unUnmNhLw-1; Tue, 1 Dec 2026 00:04:33 +0000
X-MC-Unique: RF22YPZqN5-s-unUnmNhLw-1
X-Mimecast-MFC-AGG-ID: RF22YPZqN5-s-unUnmNhLw_1796083473
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d32f54d21so211030571cf.2
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 16:04:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083473; x=1796688273;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQB08N8nhku/+LIqYU6102gZCt12LndZBamzO3OC+xs=;
        b=mI2l9ZHK76Wq4MhJW4B8snUAPdK0bV2HJi3Qy4aSCBG3aSfI1/jL6d2feuTRpRwmEt
         OVb2G/Mzxai5xb7wuDwEH8SaRksG3cvM0na8HMQm+bZOSKMnfNS3CW7+GRm9VKcfGc5u
         o8RqQ+OhwfW+dvebtVsly57py8Widu2XM6MtTLSR8JjbFRoPSx7Zg/vZL62OnCmZPRmP
         AM+Lg9ZTzYAOpT01o1Xd0Ch51Q3dOtCU7ODRUA8TKwqLZS1yOuAU90y3BqyTW6XbJ7sA
         n5Vl1UcgqeFyBjwUPJwOzREG8XpRI0Sdfa1en9KXaGhOvHXEr8vAsGk2eVZ/DlY0MY6a
         +50Q==
X-Forwarded-Encrypted: i=1; AL+hErFp003ZJpZb7uk+6m4VAsabhc2RNU0urVR8ieehyi0AuRqZaEedTWRLT99tbizKZlrVB5eB@lists.linux.dev
X-Gm-Message-State: APuU4Z/EeT2a1zkJwHQdom/7WmBinwUqxfcoKBrlbr31iMaqlsKByx6Q
	bHS6SLVbeIf/eBf4w51Idj848JBSCczDPK/4mRw93RoZuEivhv+Si+z+HwBYIcMiAUxRgFTocEu
	H1veYqU+UHzmFAmP+JNNrOaVPKdCVg3GaB0bMxaJNh/eAIiYwBNu8JPY=
X-Gm-Gg: AZFdTZfshaluMMS0TDdk28Ka3Tq7SlKg9yTpgdnTo58/XI3ggaty+kXPZaHPBHYGLyT
	YMazc5FL5uiHB/5d/Rr1NusR8mBddZOdLW7zuoRxmUO3edkywhbygBJ6xnvZhrTBeZBTUhuzzLJ
	KgFjv8RTQh8bINns7p/YW8jps66qp2/pZxTvzJlSUKv9bQSinHu2JBA1fe/2IXVj2EsaZKyiSIH
	deqtrsgmH8ksoNrmtL6Jvnt6GD8rDDwM9dveOLFJl9CMZ/qMKqMuatuh1hoNfT3F0/CJyAQJ+xT
	ufGMQeKpAgNx1cy6sgWtLf+ZFJF5AbmYCwvKF7DjF1+Pwbwd6v+t4Pqw1TEfcyYdknwRSm2rqYe
	dtBGaqSVK6OpIyHd2vpHgIqIFdq7ruLKN3zJACOLxrG+3QgqesmE8BGQVsxktbIVcNmQBc7VNwN
	2hPcww3Jxw06IkXA==
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id d75a77b69052e-55d76a8793fmr662219731cf.48.1796083473180;
        Mon, 30 Nov 2026 16:04:33 -0800 (PST)
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id d75a77b69052e-55d76a8793fmr662219261cf.48.1796083472658;
        Mon, 30 Nov 2026 16:04:32 -0800 (PST)
Received: from [192.168.5.11] (pool-108-49-8-79.bstnma.east.verizon.net. [108.49.8.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm296016381cf.9.2026.11.30.16.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:04:31 -0800 (PST)
Message-ID: <b428ecca73fe06438bbf676e8ef1176999308fb7.camel@redhat.com>
Subject: Re: [PATCH 1/2] drm/nouveau: Handle NVIF_CONN_TV and fix error
 cleanup in nouveau_connector_create()
From: lyude@redhat.com
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, Elkin Cruz
 <elkin@google.com>
Date: Mon, 30 Nov 2026 19:04:30 -0500
In-Reply-To: <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
References: <cover.1795106937.git.irogers@google.com>
	 <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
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
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AewuobaoR2da7u11M_Vk_7zn6UlomGR7W2EUW0QMJ8M_1796083473
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2026-11-19 at 09:03 -0800, Ian Rogers wrote:
> In nouveau_connector_create(), the switch translating nvif connector
> types (nv_connector->conn.info.type) to DCB connector types omits
> NVIF_CONN_TV, even though nvkm_uconn_new() maps DCB TV connectors to
> NVIF_CONN_V0_TV -> NVIF_CONN_TV and the rest of nouveau_connector.c
> handles DCB_CONNECTOR_TV_0.
>=20
> Furthermore, the default branch returns NULL without destroying
> nv_connector->conn or freeing nv_connector, whereas both callers
> (nv50_display_create() and nv04_display_create()) check only
> IS_ERR(connector) and immediately dereference connector on NULL.
>=20
> Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0, and clean up nv_connector-
> >conn
> and nv_connector before returning ERR_PTR(-EINVAL) in the default
> branch.
>=20
> Found by enabling Clang's -Wswitch-enum on an x86_64 allyesconfig
> build,
> with AI coding assistant help to audit the warning and prepare the
> fix.
> Build-tested with Clang; not runtime-tested on NVIDIA GPU hardware.
>=20
> Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based
> on nvkm info")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c | 7 ++++++-
> =C2=A01 file changed, 6 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c
> b/drivers/gpu/drm/nouveau/nouveau_connector.c
> index cc3caf8de64b..51580824df36 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -1394,6 +1394,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0
> =C2=A0=09=09switch (nv_connector->conn.info.type) {
> =C2=A0=09=09case NVIF_CONN_VGA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D D=
CB_CONNECTOR_VGA;
> break;
> +=09=09case NVIF_CONN_TV:
> +=09=09=09type =3D DCB_CONNECTOR_TV_0;
> +=09=09=09break;

Make sure that the formatting of patches that you send matches the
formatting of the lines around it

Also, this should be split into two patches.

> =C2=A0=09=09case NVIF_CONN_DVI_I=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_I; break;
> =C2=A0=09=09case NVIF_CONN_DVI_D=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_D; break;
> =C2=A0=09=09case NVIF_CONN_LVDS=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D DCB_CO=
NNECTOR_LVDS;
> break;
> @@ -1403,7 +1406,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0=09=09case NVIF_CONN_HDMI=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_HDMI_0; break;
> =C2=A0=09=09default:
> =C2=A0=09=09=09WARN_ON(1);
> -=09=09=09return NULL;
> +=09=09=09nvif_conn_dtor(&nv_connector->conn);
> +=09=09=09kfree(nv_connector);
> +=09=09=09return ERR_PTR(-EINVAL);
> =C2=A0=09=09}
> =C2=A0
> =C2=A0=09=09nv_connector->type =3D type;
