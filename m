Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621438;
	b=2bO5Mce6UrDSbGsdx0AeiwEqg1OzO1UQkFT9KIwZsfeLg17ZfDzQ39U9E0Hw4q/5KVqb
	 x9V3Dge3/R3FCCJw72cP5NiLTlstW4Hay0DYm4xW+r4KC9vNIocpHvjplVU39PPTxIq2N
	 tlG/qr6/6LYivwzJRc3klQ3VqjTBQZLJAK6qSwyjmC77Bu59SVvBLd7JUFvlN8whV3mzw
	 PNbvdGifJuyltoprxT5ejIfte22TEbXBSC1484FIONxZkK/HKzAYS3VLzbYyE4sQ73EqU
	 GwxBpl1GyrBG3ExgvFAWfd+DzL94yxM/DXRh22qEiseaXmpMNdBSDVhjRTEhbltuGXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
	b=PxDiqypHYGzflo/XZWtX60DyRcikd0TwFe0ldpiLSVbeHIhiiCwwzmGStBGpcVKHPHj2
	 OQTVBpg4+S11YBCT1I2AN0QGlhCl47P4/pzu8aAUQWmWJ4vLu3zpr9Xyrfo+ussntJ2+Y
	 36HKRd2/nxM11ita4h0mVaWzujOgkcK+vj9DVRo78HtdyS6MbJv52N+SeAo4OhqtiMmxz
	 DxpAhnxq3Ob6e4RAxzL5B7s4oA1O8EtH6+K4e/ifJdIJbU7bIgxe8Y4QkogJril26HHBm
	 gBPO7qXCrw3/gTvrlKBJU4jwtgKpudBIumtKAZlW9GgI1brDKgJQFxhu0GZzNMlwSjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RzDQN5fr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B3C606A32F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RzDQN5fr
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5604f82e240so23738691cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621437; cv=none;
        d=google.com; s=arc-20260327;
        b=XW0jsfdUvZPWPCGSrSOXtbGlLKHIoB+NXaPR/eXNhYPPPsq4LH9JoQjvm3ilSQGx/X
         /YuRFWPW8jJRGZnrc3zNHoLel5CQ+mFXC40HkezGlxhWRIMpjZGYEK4VFE+Z8duta+0D
         XYsgANCWrd0ZC0EBCoaFK4c0gSMqrmIuzZYBq/AoyPwVGrXbYv/EBp3M/mStsohEvhBV
         Z/WMSjlQhgU8aSA1XRorY+d1Sd2zvH+o6vlB96P4TwMkVh/IK4VkA52bPzfRzR9v3rz0
         1ZyMZMkT3sFlYi26k2pDPe+a0ih/tQaCnjGAmtOOnU6eOw5dv2ZCYX4ZwaqFhRlvxBsL
         4SrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        fh=UV/7naMLR56FK8LcADdbwZRrk4qdrRpnhNWucyFpfMI=;
        b=Mdlf7eNLKVuJpbXk0VAIt1vQ0ZkS03xY0QqCIxNLuiFGhlUHDE/IEaoc5XEX21WosF
         3nOt/SVBkmsvOjDXoMDDhhilgd9klK31Z1utVTcGRYaJbh26THypm0RdprjSd98d5/Af
         5CSRdtDB0cHGLtaprUtpyyybEdVme5eD38PoEXG3K3BmrXMY0LF0JifVc48W/1DK/hiC
         +qDJNgkIb5nlbXlMclZFc6r9erHG4qoDJVZBvzjdHc1EsdkOfrAAoJzTz94LPKYGtsa5
         59B1GhywvimhNRRXq5pKf7N0QherprgC16TQXJuOadNBumOKbgIwKUrN+zkERBfBGKoA
         pimQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621437; x=1798226237; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        b=RzDQN5frGS+AkxcKuNRgVclLbinDEIxmXW+Ca+0Ulha1gv1TnI3JGR35lG6TtvZlBw
         ucHQzO8lEmfOUX18HsAihQWlmUcLgFtearC3c+uxyqkMerO66uNoPcOgViZubSzMdQfc
         UxrWxIorMq1subeE6QnJk1OIDg4Q7tb7HE05vaNjKrwj1UyuoEb3+yIu2EQoOKmzqUYr
         Kg5CFjoii+aHo9t0ERsASO7Ax90k9i2aS/p8AXIgia5P/jnAh6iUPk7008oip7KPp73M
         UFBs/GyLEawbhAAJKtuSzcpYZ6HZi4YkQD7uOhq7K0g2j+CJpPbbJMS/jIKNrXJMmReA
         Up3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621437; x=1798226237;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        b=wReLRL7FXHf9rUckwrELp+2puubQ7GMvI1bEAxLPF0lB7N5Twh0Q8VHmOKizsoDsSK
         VdxuPtEKMGnzP5ZWDt1KtOzbxxenUD6SwuXyl5dDvi1Zv+3lf/CO7rJOAhg21PEXl2jK
         9fFXxXf4S7kuS+j3+wLQv01K+2NMf2vM41rdgslmy5FERsDrFQlq+F+HEyX4efc3eNp5
         RvHbatISTAn7hrXipkVmI8ntTZdoLf7CVu7bBOkTyZhlanwvIVeDu7mkjnskNzomvMkL
         nvu8tpK1MnMwXkGhfTzckLNCcjBcPwND25HiNwPvwzonqht580GJzbzjrTkawxhEfH98
         ZRXA==
X-Forwarded-Encrypted: i=1; AL+hErHhXPFLtFxNxo3YMcmHc9aKLxUna9LD3zzZ1z46luL//KKWUAz9wwVYEV4LSYR+NaXy07Pw@lists.linux.dev
X-Gm-Message-State: AB4q+uG/FY0WAL7NH7FgyFVASjb9BkUWOxFT+FbFuLO6ty9DeZ+AzDXb
	hVfeZCNCfndQqhUl6HC53TYKeLwKHKaYpqqD2ZBIqQuvbfDTBnDNIPA5c+YeYcM+H9YmqHdeabA
	9phgC7+x9yVrP0DxyIjWLF2qOaPaSvYbBncB+dqRZ
X-Gm-Gg: AZFdTZfj3i223/GjPGdfhstJKsnGg9HWzSqPcVV/FaHzy6ERWbgIoeJ3sRJONQ1Uofg
	t6+7Adbc1nSqjzRpnGF8/RO4lh49s75awVoZDlaabRl1AxPozR1K+XDRShklQ3NWZO4yBEPUrIG
	FmVdXFAy3cxv4obFOefSz0rzrhdUBYRfKNSKXL4dxobvJEow7oqSVSLBzT4PVMmLF4vInWzmbP0
	CSW6h7dJ028YLzmILszO1spOscNfg5x6TLVqtbE1LPjxYxBoVCJ9fjqNCWHGksJIfXEd4Wd/B/A
	ogRJwI5YYZXU8CronFUosi5Gd9VIqv+UnkiE6PN/d60B6oVIhmdlLQBSu3cVZfZl+odL1qCs8Ic
	TAnOw5uBYQDKKEm+YW0jbCDkXmeFSnZ6RVnoUpxeSXQXZxnx37QMG0ugvhhz4i2UbavPk7fTf/E
	g6zk/Vwb3DRg==
X-Received: by 2002:a05:622a:1b8e:b0:55d:2e93:ffad with SMTP id
 d75a77b69052e-5605d04e3b4mr55650651cf.37.1797621435882; Fri, 18 Dec 2026
 11:17:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:15 -0800
X-Gm-Features: Aa3M54rq4YIS5OYk0Xz1bjl4Ycm-z-XTnTuvlUBL3zY-GHqsKw_M42I43oeL3wo
Message-ID: <CAC0gqY4GTqS9oAJ+Ti_Zi3JqaDJPMMtyQX3Pv4=8Evb_U9j6NQ@mail.gmail.com>
Subject: Re: [PATCH v8 22/42] drm/vkms: Introduce configfs for plane color range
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

On Fri, Dec 18, 2026 at 19:28:11 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	Default color range presented to userspace. Value is a
> +	decimal number with exactly one bit set: 1 -
> +	DRM_COLOR_YCBCR_LIMITED_RANGE, 2 -
> +	DRM_COLOR_YCBCR_FULL_RANGE.

Two doc notes here:
- `configfs-vkms` says `default_color_range` is a decimal number, whereas
  the store calls `kstrtouint(page, 0, &val)` (accepting 0x hex/octal),
  and it does not mention the cross-attribute requirement that
  `supported_color_encodings` and `supported_color_ranges` must both be
  set or both be zero.
- `vkms.rst` repeats the "same values as those exposed by the COLOR_RANGE
  property" wording (property uses enum values 0/1, ConfigFS uses bitmasks
  0x1/0x2), and has a typo `supported_color_encoding` (missing `s`).

> +	return sprintf(page, "%lu\n", BIT(default_color_range));
> ...
> +	val = ffs(val) + DRM_COLOR_YCBCR_LIMITED_RANGE - 1;

`ffs(val) - 1` is already the bit index (`__ffs(val)`), so adding
`DRM_COLOR_YCBCR_LIMITED_RANGE` only works because it equals 0. Using
`__ffs(val)` and `%u` here would also stay consistent with patch 20.

Thanks,
Mark
