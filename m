Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621362;
	b=lACG22PP1vFB+uzAQ72irrA6xT8nS0SD4aRwSShEKvuN1dMjKgYNn+cG4nIo9k3/bmWK
	 Jhm+sd9kQe23xJndyGd3Zf7T+iAuU8sXvT4auIK0g6or5ZNkZv4fe4iVmrwriwRcFIIZT
	 b/C9oKwMf/4lH6jF1mDDACCU8/Nvlof7uoZM0PxQfH2rDp5aPI/ZIlJ/29QcYPzNyCFjB
	 4nQz6kaO7rCjr4lGyRkxxd4tpGuEJVbDiUqreTv0HvDM0AuTdPQqaVQ1ecO+Q9ZtkoV50
	 y2uWJUsIdeq9xAwb0/UdOWgX6w5QX4gZTKmE9gkY0Je4jtNnXGZ+l428xnA7Htr2huA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
	b=fokGkGIcomJr8hoTLasGz3THs1wt/bu7iY9UHXpiW2zRuPvBelU8Ra6xRuO3TjRY5UCK
	 sN8o2xPVENnNr9sMDpr45K+I/uUQmnUi9skmwrS0//ve0bMweErZjnHlOVEgPR0ztzeKk
	 N4RcGy6Tw8q9a/6CgPGFqoyoXku6OxrFE81NtyVnnjsMiUSwXFiO85mpziA6wbv1tKnLU
	 4SBMZj3uS/F8ECoPiaAAugJEhaywVKRzrMGHGu5yqU9IFFGMUGFgXN3wka4wH/5z8PnFa
	 kS/cG5XA9eXh232GC50cd4xvgMZCssYON6LM34nXH28PsTAiueatSZDcNPv6VKywkVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gq45Nrel;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5101606A33D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5101606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gq45Nrel
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55f19d45cf4so25704921cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621360; cv=none;
        d=google.com; s=arc-20260327;
        b=sK2Y2/ZOit4LFBW8n4qiIWHoZLAa77yJoMWsrLISkpvUwjCLdnpktNIcEu/x6+JGIG
         QhX6g/hYdbjElxdpSPzw+sWnqgArIvV9fQqXrz2uo8sT6iGHzYdETW5V/47fd1A+oGcB
         ZPh30MiCtPjtiJ8vkl2366eXHxpsBVEb2+FY0dwktm1eYd+J7Ub6hJttLRyiGqcQzWHH
         8hoU//4TFKqHVOW/vj36OCB/5DAUSGKY0CTsR2/rUv/3jabqW5Dpn+PY0COnQDrTf7Lg
         FmWXmK5Bp8heklWQi20O+uz+w8LtJd9l4tyY5yJrIjggRbdqMA/ENHsDICbmFciAvfwA
         DvOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        fh=4RZzX4L5uyz1GBUQSnJL00+VS5tZyU6ezrv2EF2dRcg=;
        b=R/dj7Lxz4TLKLnJyhBetNWVhoDGo6+SWBueE71VJ4tfw+zpFDmKvmAlsr0YV4YP7PG
         3oue/qM3iSpVmRRzOan2RnUSWl/XjigmTjFseCrBzMmvc+pQzKNxz2dtbdoc0RCDqkJy
         zv1Nfn7QADmeg5gZSRPNiB5ox3p6zTJoNTQNTib06DOO4XC5tJci2o1LPA/WqJSjXkRe
         uuaUWKkXDEYcf5a8HawLXXuoJh4l0ovD9d7d2M83/mXkwKXsEQrctiIBUVQTV3wzNEib
         zRZQbnvWK3b58bT+gP9iR52cvDD4x/BhlTP6+XtAREDXCw6r8a1I6trBYDWbtXUgrSLk
         +Bhg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621360; x=1798226160; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        b=Gq45Nrel17SzW8dZ0g12c+IBtA31IoC+oPlUqeLSPkylejnF1J5ME8QtFxdY2LySj+
         WhPQHL3XIWb+sdyb6byIrLXdp1+cnpuIhXiIdwodpln2s03YmSbcWuLUb1c9gd7nRS14
         QT5kyNHbuMs+6C6VWbZPxKH8PDTwyxMz2lYxORRmnUoGyP55ZZF0MakEZzTztAZIGpYf
         NSCK32/ffaXUpocFVY4pSaBGPC8PEhl7Z5aY7pL0tT9KYyBUoKxfq8NcbLWZZM7C4hHR
         ILTNJ4H2M1QVp1r8Puxd4XLqC8cCKAlEE5oXvpp/gRXxNBteNTMZ7LfpGMDcRapmkcEU
         6rQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621360; x=1798226160;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Op5cgO/UsR7XE3ZMl0zDrfCiIX0Uj2l0WTjs5z8cA78=;
        b=qLHmJIR3wk2hXtOWo+FVkYVRDAkKnTQCTGnxmzaFfIJ8/kHkGOrCkMKCqWO40KSTnc
         XM+/oeuhl1+E29GLyu6OGxzRheYodYCQvr9/NATOdtU6nDXnYMej9/HAP+uo0PV7YZ0k
         q2OTz+SiLsGtYC8xTdShnxhTI+Z39xwitdGGW9jqq8Iz7uwO81RMAEJmCb2ngV+aqZMa
         s1GvTe4ctM7wfanudGX905p8OFv2HnSDFYTJAy0bnzENJekaWKt2aMW+NAITEJmm/0VJ
         m+Six9tvNYtjsWUmVDkW6opLA8/HulzlPtTmkWlRqWB73tSpwcN3MhSqWkdr/bHzGZyk
         jQFA==
X-Forwarded-Encrypted: i=1; AL+hErH6BvsugNhx1vAC8FDuwq4LS6kBtb+z430702O94T7vSVb/0bou1U8aFmxcPjqEYBZIXOyo@lists.linux.dev
X-Gm-Message-State: AB4q+uHjLyN4fs79UFNqsB5aZ5xRfyo2BTL/+UYkh7uafs6HPbrbS6rw
	srXQrYFq03dcmmW4RuO87OcxGmb0ivjNs1Z5ndVbXpi1INHEccA8wf7iwSYFqhcPPFD5b8MpF3p
	r3M0jAOyxHzlgC3VS7fCCHPj/8G250PyOjBhytAMR
X-Gm-Gg: AZFdTZeUwUTpDTC2BSpRE/cMDxYzUiP810cet1GsAGOYBuTE0OmZxL5NfdPP25ObZ5S
	hVeZo1WEhga4sQNYoOvKFOX9qZGT2fr4GdK8Md1kRoX+izA0UwzuN9pHFCWm2zfIKm7xf+DgvFP
	NAVSk0d1u5ZCeFBZK/q2jhWqa1kZI0VNIGRB7aTAwvdYRWbnv/hLjJXolXXgsNpJ1wHo2V1COPv
	eimHmLxMe9/C8cqqkjh9jUfCidKDW7Q86nusUJhTOpYRbQAjgbrWkf/qfoqVwqogr6BZfQNFZ0k
	jflUouc/d7si8U/qiwi7TC/cAGqWC40trc8A7ng+Hpik2ejLuh+wlXAgrXzrEruk8b5739DBsEG
	3cfL5pEM9jycelhVY/EfhVVqK1Ar8QEbie5egdRLN18lwDr3SFfYioVY57xaftcfEWibHHabnwx
	etWkIw/PRpSA==
X-Received: by 2002:a05:622a:1ba4:b0:560:2a21:b90c with SMTP id
 d75a77b69052e-5605d04e382mr54971561cf.68.1797621359717; Fri, 18 Dec 2026
 11:15:59 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-6-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:58 -0800
X-Gm-Features: Aa3M54olAubw1skv_JHzq9w65hOGo_KUdKCvtSfQGjHS0CiUchRNS1uPKbvxr6I
Message-ID: <CAC0gqY6ND0nk4gDRNWwAaFtoFxP=5_wVkE9SRBM36QLYYoRc5g@mail.gmail.com>
Subject: Re: [PATCH v8 06/42] drm/color-mgmt: Expose drm_get_color_encoding_name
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

On Fri, Dec 18, 2026 at 19:27:55 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_encoding_name can be useful to display debug information
> outside drm core. Export it so it could be used for VKMS

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
