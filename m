Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621488;
	b=jkqFjjslOM/zEdSnYQUWiCb29TadMbRWp+CU8GNSeteO9La6bLB7Ujh6bHZ+dD1i7oS6
	 O7UaTduXIOXhQsjiuxSIT4hahrhUfxsl0Q7cAHL8ls7TnltgtjYf60MHhgbx9zGPtOnLu
	 tGIkH8WgGJIlKrsVOyeG3HFRKY605uq6h4pdQUeix8N6N+YQ9PGuOMONEs2ZjcqNyHRzf
	 zgOeSFUkUkCUHPgZOReVBhfUF8q/dle35FXjBOHDS/azDqdNKC/dJVedtkj0Ysa54pg6w
	 4u2U3UK50Yuy7jumb4b0bPiS2iLkSuYb35TdSqCgTdnXynci+zBkXVdC8tf85cS7Vew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
	b=zFpCPj5GJbvlcvQpcUZ000RQJ/flTtZUUahHgmN+hl80Rc2HKvPmPCawBcNUNITeIBNU
	 RGDBM7gpQ9pCDlrTU4nA967/z2IMGXsmFdK/vXKS9JkL0d4rqKHOoXaYm9Vd/EifJjEGn
	 gILL1FcAq/WOJoCqmFRjrGXYfVViijyzuHSSqMZL/2ILVi5u2OVO23UPpQK7BhhrGCSJg
	 l6a+9g1NUSUkZeELigzQC+20zGQrFNDR626gyoP4AOlN//41sPQrK/ygAY1FXrUMA0Aqo
	 A2jiuJgOMVANdKCYsDdIcbArGdiTmeyyVxVQvsFbIEaswGDKumtspv9PmLPQqyDrk4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJsXHYQ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCD2606A32F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCD2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cJsXHYQ3
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55eba406428so25729621cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621487; cv=none;
        d=google.com; s=arc-20260327;
        b=Cz7UnQW+fOrHrCwBfEdncdfUTC9cC8kWta9e8HUhdjFvYB4gBC7zuLe1eqTsH3uQH6
         qdztntIsbm3wKCrHlGrCfIHmiZSHY1IuRQ8L5gI1pnEct3QuKevNTSrwwKMtYwRo5tSK
         CbhLV6DmhsxyF+luFbdZXyB2bncCucutujYkeZupV1tR1hA3O2ydl4HlvrLfSssrzigb
         1x5DECL9+5fVJhh1aUEGg+mxZLOMHINUYBKzGRrQ9qqCN7iWEcqPMx6Ap4PJtGckWjdi
         s+l/roGeJJT25K/ghtBcN1tA0EkMe4HZZvJ/YuglA2euKcGQPQiab9W0Rqri0+2Zq4vv
         P1Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        fh=1B9ALM9iIsE/Qh0D9g+LOGbLh/FL2yfLUSy4lF9zg3M=;
        b=C15iWVveOFfSN3snRFun/6ckrJDoo44yRkAE5xtNw6O8kPIGAr54DAdo+D+5s75ryV
         jenaD2GEOTJq4QkVv+nqazD/FNOvCB2wrhfqFXOhU8X2ab/8qfH2Tiz1DgrhFgmwDkyp
         xmt9lpJp6PPgtMsi0L+8qDxxemgsoQhEa0yeZUmvH1hrscfo+WTlS1o6R/eZZKobsYI2
         PutJf+jI5la1JiqatyqDyzXfNqe8pNcK9e4B9uEfvSnY/2M8wCk52BLJs/JW7eoI9SeA
         XF/6fXUVF9w0mDssKkx1f0d4+UHBwbA/psjm+8v9j8hKXU/QkUWNqjj0yC2NX16AFVo1
         E3Iw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621487; x=1798226287; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        b=cJsXHYQ3L6Qr8LsNLyAwVzbv61ZCoisXt1q4OOSzbz+txITr6YKvoKgTpHeu0KMFFE
         B7cFnzOUubuwbWcpjAli0UDWXiKejV7LstRfIfY2PZe18NGcvy9P8L2wwaSih5WsOPsG
         UUh5BmwOW1MRpm6WWa6k/dzLtEXQyL5rNTe+KwY2PKhp6S21xd3ZvMy7SO2HGhHY9h09
         MzwyBzkm9GmwlODmkrQu6CEQVfsTVMxs41yBLtAogLcQv80/brdh4uFcKgmw+e/MUl5j
         IAUqQVrB03DhJ6Xies6v/TfM/JdlsqvW3HuVyfA+LUHy/Zu5W+da1qG+jjDlluM8utvp
         pjNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621487; x=1798226287;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        b=o8RDcv8S0BOkHqZ8V4VZ2gf+ZiSyMwpNR0P0gebfBJT/8eBM0g9BWJW8nkVwEn1zwB
         iD9W95wgfpVKzrW5nsCEOP8tcFq/+hJn/Nz6RA4nYzPEdjMLiOr/23pny2wkpAq4K4bh
         hBykEjG00aS6QioCjhdbiJ1eqF9Gp7u6s84bE5nBxGzfrwDhA3Xgk0+7NBlmKQm8bO8K
         mFaJivEw/k3ARcmy2bBC6V6h5iYhXPwwx7n4Qq0mw6P8CmJUAUOMXoyrvlnOkBnk+tgT
         FMct2x8BimkulAS4eSmJpLKX/lrX7USYdRyxSUD8vXw7AL8yNnInacwc+nW1yIjIVCeO
         aYXg==
X-Forwarded-Encrypted: i=1; AL+hErG2sMGCmTJintZzcsdmqk5F8j8JKO7peQCvw/NArxMpJtRyAZ7Un8cG29Vcu01nYTN+E/mD@lists.linux.dev
X-Gm-Message-State: AB4q+uGFNK/L7TL20zmxIiCfh65GttB/01TLlgp2WuRhlBf91gvTGUZp
	rXiIju7AV+a2L0FHonqqoMO8RN2fPnbsX16rzlPFo55dNhASlYsSt5+V33rvXgE43dw4v/e/CO0
	i6NqNuZK6NNjhJccODno/c2nkQqko37Yw+vAvZauo
X-Gm-Gg: AZFdTZc0ZItfHqkIWxnxzRDvEoqZvPVPnolCuN617kwh32a7zQ6KOraYIV5COU2ZN9N
	jmkSfQSq5yXMObHrAye0mRMGfmmEsX+9MTzCDLHvL6wj3LoGrrB7xYN+zush9qu7ajCQuqc33r+
	XFu6l6ILMHLmmPW3s/n9kO9zKapRjDzL8nZiZ0zdefUY9GjcloAOD4zFjgP4ffiIZFQ1aGFIPz+
	zfDEQFas6OPb3kDqqDiQVAV8uZc152teOnJXrSVz1TTzhNGXjmcTCIr+CqfHS7HSFRjiVTigXu0
	55lg0wSORZkXzqJEV4MHuRf9vXhmyUPS9P1QrZySpor84XCwOaBMRZQFEpd7gU8g2/do5sP1g7e
	CRvFV3Cx41O4U7tLJN7WWtgdjb6uCCw3BC4c0BBbuJWRgHaIGTQgQCw+QUu8bJzpVPZNuHHKV6k
	fdMX+c+UIOow==
X-Received: by 2002:ac8:5a0e:0:b0:55e:ac9c:589f with SMTP id
 d75a77b69052e-56050a9fde9mr103212141cf.16.1797621485776; Fri, 18 Dec 2026
 11:18:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:03 -0800
In-Reply-To: <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:03 -0800
X-Gm-Features: Aa3M54qBLrSaEihMaQJ5qmEn6AtlRzQ5vsS2zwdzWrAqXHPfO5sUcKdgnQMl8qg
Message-ID: <CAC0gqY4=CRQq47iY2U3w9pwbr=9VxJ+_L5jH8-FGKOgMQ-vVgg@mail.gmail.com>
Subject: Re: [PATCH v8 27/42] drm/vkms: Introduce configfs for plane zpos property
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

On Fri, Dec 18, 2026 at 19:28:16 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- zpos_initial: Set the initial zpos value. Must be between zpos_min and zpos_max. No
> +  effect if zpos_enabled is not set.
> +- zpos_min: Set the minimum zpos value. No effect if zpos_enabled is not set.
> +- zpos_max: Set the maximum zpos value. No effect if zpos_enabled is not set.

Could we move the vkms_plane.c error checks from this ConfigFS patch back
into patch 26 where the zpos property calls are introduced?

Also, `configfs-vkms` and `vkms.rst` omit two rules enforced by
vkms_config.c:
- All planes on a device must agree on `zpos_enabled` (either all enabled
  or all disabled).
- `zpos_min` and `zpos_max` also have no effect when `zpos_mutable` is 0
  (and `zpos_initial` is not bounded by min/max in that case).

Same note as patch 26 if zpos values above INT_MAX are not rejected or
fixed in drm_blend.c, since `kstrtouint()` allows up to UINT_MAX.

Nits: typo `imutable` in `vkms.rst` and `deticated` in the commit
message.

Thanks,
Mark
