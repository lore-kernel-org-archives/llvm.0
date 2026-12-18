Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621430;
	b=AianLhBAASHeh7qRl3lwBASZC9HIVOW3sAA8AvN3zZJEWYtjMSw3zAacjfWQecSnkaOS
	 VG5FRa6IGogpwTk+x7T6B4jXIyWWvDYKPpFI4qC8DSE+w1HFs0lurJpoEGNhOXmBqZ0jG
	 mxxyD7HwbBBmlOEJocWeYcjfKc5aRAQl6ZTQOXXv/+AXsllzbCpo+qiXkHDi2MdUEI63H
	 t8qVzS+/1/Z5HQTcfR1wAZTs88VbF7nWtmoGAztMNiu/nLY6AorgCySEd0aM0x/qoGySx
	 wAySRsaubW3f7obmj42q9IKebaK2Yw12VzDYiisGfpKW8EyiK3S8/eKE0X/QN2U5ibA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
	b=X2xoa204EJMpsObD5Wg5auQBW0EWCk4ugiR2eiyPMY8qLV4Ort6orDA8sw1dxeaEHUwl
	 HUImEfNRKarP9v5AIvGoG/oVuOPThhFODs5+s8ymwwsEWoiZvFRXtj/k2fxRq5alNFRnD
	 Q3852+Hojl91qQ87jV2ZZzbc6Qb6RVD5MVvWS6CmidOerzgA9Y5ZySWl5VhEW0YXledhF
	 eFZgJmdiHlU2pY6nl5q4GrRFmrbK/TeVNHM4yitzq5AcLJ9TbzgUQsCQwHAPws3UgvqxC
	 jBNQrLMhSqol9+D06xgtI4Oyq+4V22IiJMedKncWI0x+dOajkNsyLC6Gu+dMBeRAh6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i4LMC2o+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B960B606A33C
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B960B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i4LMC2o+
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-930c0f9c1b1so306218585a.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621429; cv=none;
        d=google.com; s=arc-20260327;
        b=LuWbuUVGglTBFuwGzA2JnrZ6YY/3Kjnk50HQLxzIUtE6i2EGX37WJ7ud9s1n7f9oKU
         KdAywmciNhXXSwPhVJXX3k6syV9xC+XAlAwdM15zsjUf5yS3H1muElctqluKEHiSNAPh
         1ZBlcHLAkl9ERCKZOxFUWQ1IMVsTo+3iQSZ7O0ewU8E9ebejGRIE8HPOGbXkiXBQj1Gr
         UoS9qAPj/IZ83rDqnPnnbE+pMbBGsnPwI6j+DepFa/c12keSoVa62X2S3u4iNM+RXYK3
         mbGMgwxTF8nFWA8sHi6W91RlHDjtASN/9xQ7IJdo1zmFQo9Zl/16g3f72uLyQQ+L0Xrl
         2BXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        fh=2/ZTH11Y4U58C82uLvyG+GOJc01exCyKcDX3egv0REI=;
        b=HWYuO2tBjojJWMzsimxmrjeyvgleZ88tcCvVcDibjWBFQjJK+qKejBl2v2KrdoTUdV
         VuWG11Wck1E3wpDoI9Ye+SDCuGTzHxSRoxfeaZhT1UOibNZQLD9SGQnXNYRRPQ/CcWQY
         Jt0iqkEDbMUK3GPSFa9LpOmKuMt/CGU+Qz3nl6fXVdjt3liQach58Q0nz0jBBayEr5Rk
         g4842WX7T/zdlp9xZ4fk4q5gIIGA0m17wkFUKEDNrBbGPmdP+D9/XXF0Yz6Qh/rdJhf6
         rUsBL4+H6jO/PU1aWpcNsS5WUyF3xpBZCjeFmWrhmv/3EDzW5/iSKF06QARCq9zBx35f
         6JDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621429; x=1798226229; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        b=i4LMC2o+E8nQy4w0obPfeP22v5qECWdsiDx9y8sCD3UH29HEBzA+3FT/oklIAaZMG2
         zbOugX97cvfZ5b24lykmgOMI1xQ/8DQWT3RfXEeScZlvaF/qhhW9QjqInmi1DleVjjeL
         s6q3WMcKflMsAznNX58JgAJAscq23jC45286lPs1C9ll/iwO3jktQwtITFrWv6xz4rmz
         nM1iq+5c5GJSAty/9jVdQlhyQBsQH5xWyiOszh6s6VVDt7CKRo6feV3hOEAz4fTIqKLZ
         qj60P6gOiWEZl0EsAURSysv04nif7OaMqBEV3mJffq+XIwHXjyhrQ/PBFhI9ucCAYTtW
         x2Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621429; x=1798226229;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
        b=LjEyGauPuqujk8HvhAYB3HAOEYBwIF+Tl/g4qXPZRQGgzf1QS/hs3iSemCbnUM3cpw
         qzhtrqvDRscszN0XeaP8oKrQYStS1YZ2V9qxcCSzLBa8Ph2Ikswg8i90l/gOifJ5XeAb
         rEVXbe9N/vxsWR0MtFiwu9ta2IABUWH9gkSaEIeDElrbeQY3RNukpSM6E8cj8k5u6gvf
         3w0kl/X9gQQt+EIESkk+I4gh6GI7YHi/0f+uiMR4K79GvgP/8rfk4OFc1FqY5vD4sVNn
         iN7LgRmoD26A+I6retPcOID6qfP6zTYh3SP7agEYfMfE+jzwGAtmrtKswnphuRLvxiQa
         LqOA==
X-Forwarded-Encrypted: i=1; AL+hErGSTJuKDuAZQEq53a6oJ9tTbhd1F+pflWc9OnhT6rNmmUPwlQbCSpoluugsq02vgEyAFHFD@lists.linux.dev
X-Gm-Message-State: AB4q+uEq+Ks7FRikI9BwljJn4NzBvjxm9/f4DPlvqbTUJMuxODc4MGJM
	wd2L0Rwe8KjdWcePGgj1MykxVvGR2/M8xrhz3hnC/o2PsgVIVp13zC/onZfPTXOYlZYq1t+8Y5g
	Eor9vgQqk4uWL8DUrg++32yIuNRZDOCL1QmHTztdY
X-Gm-Gg: AZFdTZfhCAp2eS/5Uk+Ar4Xr4aMnXkLlI9MLl51i3Ikw0Tzzx4nn5OjEK1AWxqqXxpK
	a/RvjE9XUVG1MtrLdAKdlBwV1k6P/N+L+ANJL5JAvtREy/ObAePJSLFELU/D2Bwqs/Iq50GRrdG
	uqoV+Jsq60ocaA7dcwcHFqn5IvutQfE+GqxM6Ll4uiELbeSwV+gFL9N2jYvNRhszOnswyAV9Q9x
	7bY31pOZuTkESMwBj2Ag8zISNwBmWUjbjbHubeFsfcvG39UKEH9ZDyHFBl5hpJmTRBSmqsvTXBD
	WQk8qcZA5b36z8G3w9N2JPCUmbqognmU6J4fOxGUN3ehxZCWRxJipNCbxQd965MmCLY2IvXX00e
	WZJ1gIQB1PV8Y6q4ej3ClCgf8nH9BMp6LPeVbxCKhuNGFTbeJMcJJjx6rUNWxy9bLwWWoI1D7Ec
	bY8vZWHySp0kvBjxH+gGiupvMvUdJsRbs=
X-Received: by 2002:a05:620a:948b:b0:94f:9842:1cfc with SMTP id
 af79cd13be357-94f984228camr714133985a.8.1797621428281; Fri, 18 Dec 2026
 11:17:08 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:07 -0800
X-Gm-Features: Aa3M54pbCd5jHaakSVSvf52DKoImtkXijpruDbc-HG7TXRdXA4GIgOnQm_qkbQU
Message-ID: <CAC0gqY4B-m0qAxVLdWGtEJMbpPRd35EyJmD96tn37jj162xQpA@mail.gmail.com>
Subject: Re: [PATCH v8 20/42] drm/vkms: Introduce configfs for plane color encoding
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

On Fri, Dec 18, 2026 at 19:28:09 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- supported_color_encodings: Available encodings for a plane, as a bitmask:
> +  0x01 YCBCR_BT601, 0x02 YCBCR_BT709, 0x04 YCBCR_BT2020 (same values as those exposed
> +  by the COLOR_ENCODING property of a plane). If set, supported_color_range
> +  must be set too.

The COLOR_ENCODING DRM property exposes 0-based enum values (0, 1, 2),
whereas these ConfigFS files take bitmasks (0x1, 0x2, 0x4), so the
parenthetical in vkms.rst is misleading. It also references
`supported_color_range` before patches 21-22 introduce it.

> +	/* Convert bit position to the proper enum value */
> +	val = __ffs(val) + DRM_COLOR_YCBCR_BT601;

`__ffs(BIT(x))` is already `x`, so adding `DRM_COLOR_YCBCR_BT601` is
redundant and only happens to work because `DRM_COLOR_YCBCR_BT601 == 0`.

Also the same base-0 octal / `configfs-vkms` read-back format note as on
patch 18 applies here.

Thanks,
Mark
