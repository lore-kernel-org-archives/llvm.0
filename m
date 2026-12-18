Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621526;
	b=zZ+8Klk+06hwj11S7vYaQZukSMkXTnHMUNxH9fhdGxciZHQGUEeSN3O2CGuEFSB9gWCc
	 k7PFOWI62zeEC68FdRCMBtZMW8q6q+87SOLFaMcYxAOdgS8wXEuizcoyQA01F7x6SJhCU
	 1N3SB+rIsNb99B9SY2fVhmF0ILKnR2okCRL/g+ggGYl9dsIoQ5MPeP4ePkPU+aR4/6UVK
	 WxTo9NJrT+UaJMe6Rj/4IUxrYz7iKub0naKIL+CG+YzZFxKiNRwWosSwr0L7oGPLfmsTx
	 1XlwdLyIyuvGtSsdML3p6bq1RX2DADfcQtl3TQyPQMs0XLQjFeuDZolvnsQrvIZy4VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
	b=aBsreM2zGFQA4LbwNjcgoCVVgQmGQs7s0n3a0iA9JIUKCg3lFLq6QlSp/tfnvDVc7rRy
	 ps7eRJwnmG1nsj51sB4ncquE+2jlBbjbre6+d3dqiIWsiQGRBlvE++U3/pwgeXpMwgJ8X
	 Hw2+hsxE9uxuAuhGR9JTr/xfw/wSTZwJtxX9bwCDP1EDg4myBd4bfh/lswmFKIZFtUT1U
	 kSEiC7+ik9USwHuMUMFMZFA5WOUyqE+6NjqoWj5NRYvF1iaUN1oXioVcE0mDFStQmZfo0
	 2SxB3Cwn4XVq6V3wHijBxY0mnlHK14JxbhBoeFiDyAgAA1nWH8oXMMmxYxYn2GcyEhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gCw6glVH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9CC606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gCw6glVH
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56031b4d70eso18661931cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621525; cv=none;
        d=google.com; s=arc-20260327;
        b=AdMqHX0J2OBIE1JEwUfjFyjG8eMtGX0YccypRZSMrT4t0kWL+GaEaUsxsujmPcyii1
         OWRkm/gZzWEi/eugcq0KFhakjuRcdyj2lqiCBI8myaS9AxvIda7FvwN8f564vHSxRLje
         ogD5L8ya2Zd2e8xFCGTKW/XRA0EsvrnTuCjjTJ6YsYofIri0j2zTcxMVFH1V3CbwtAqc
         PR851X0p7C2u/QP/X2LKeG/qNVdkhIlqA+OMDWFOPPmY7i0/fcUTxJpKgsjY5em+SJrP
         m8j5+3nhNhjzKKblGKtTxGRvQ5UqSA/QYREY6/krdAl7uN8sd7MCXGsiSAXyqUT0W2yJ
         9AZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        fh=b18MWF4dMSKYlQHopRdHT6OWsYUM76Q5tx77TaBeZp4=;
        b=VRubU+qiMDVpY7MKWWg63Of3Of8yJMqSweICfBCrahyXKnJsSIRpODlDQH/koaaCxq
         hdPHnlvL+j7Reny0aEZf3O6ooozEp/uv47LMg4mScK/Nawa8srRpCJcFqMxWTefsaOcR
         zGQat/woWxqyfXkgU83K6gTb7GC0lchjB0ZRBOMQv01WX+ILO/eqYteJtlBb/Jy7Hsbk
         omnSvAPu06Sg0Qy/PPDVKDqu8jVlPNcn0vNWJguI9FOAfDBNHxnYK2PP0nsQU+5vqulT
         Nhj/fT19HlMuL8v733UJUorOecDePEvlU1AQBzpmMhQIyd/tHQ1hCpQ9bFVI0JQMTtoh
         5YSQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621525; x=1798226325; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        b=gCw6glVHOHUsY6lyHihMvyeJt14/l5Ty97H6bebAcXwlInHMMS14VbLEiYX1ILXWKZ
         Bve9LjNc8mVmJqPeveMUQ/woDzJbnqqo0VOxcv2xU7iRhwHJnBNWKddyNi9txoyIjzZW
         uD6xOK0dRcOLJ43yC+SPoL6TP43zroZpueuaawENPaMFpqreMQie8GqEsvqCOF4u5Gny
         Xwm4/QUqiDn3rYt17AI9P0emVcIR0PROoh5d+R0F3/sY01eeDqn41qcHcvPNcypFA6im
         grKW5NjleT/9H4igrQE4xuMAegOD2biHSvraHASd3yMrzZICYrH48RCW8YqJYtx0IdD5
         MPLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621525; x=1798226325;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        b=Z4e0oy6TNldQYII54bNEETYMJ2OMBLxReyqw3VWC2KZlRpepGpdR3cvEz1n2T9sOlV
         xIP1WElbmJ8guajUuM3u5ZO2PI5pFpczW1Kmo3+HMS94c879nKeCN09l7D9+PHgG/uPE
         GT5xkbQ7ZK+RJlaUkRJ0HbZsj/BeJMwMer7IwhYOjHHHKv09L8n7IE4mFKhTPTlig9n/
         2bHwPWxGzI0uK4wkN8EXXF8g/zhKCwV2ATOCMeYLTGk15s01bNjsfpgyxmCXe5uZFB30
         3/i2/XUbeuYfRX8ppFFBYCmfDZ4khnXxPQK+nhtOqEwNxPRQ/calrXpLRqsJJUWooJVC
         O5wg==
X-Forwarded-Encrypted: i=1; AL+hErF2y54Y8Ay8hRPhUlwLMzZxyuL38XvTxE6jLcWV1nJlT3gccWf3zjdIkCW+5Zkcl4aOKRyj@lists.linux.dev
X-Gm-Message-State: AB4q+uHto7io7uctNJEUJzExFytw9kQYSPh36b3T1WTSi2hPUypnmuXb
	JGr5Z2zGz0VW/fXdNYXU3ech+tmkyOLj4nZepNW72UMwIykosbQ5qriXgF/H6w9PjA/+oCBLG4+
	cBejPTCiVTcukvbwC5AeainPZCULBRVfBmJvFxWsk
X-Gm-Gg: AZFdTZetkLe/BEOT7ViESUa9RVmk1+EjDHE+5gZ34mJ6aBrv3Xom0DYnbKyIWYq4x5w
	s6H2I+w2ilou+yv43DzxREPuhS4syW1lPWVmIQH4Lcl/RnE3ak1a8y8tRoQV1/34AmXCKFkxYNC
	KlJtmwkpICcMRDdzgqBlsUWMDuZEO/y1cnzsCxE8To/lJs35NDxfdp4iE14asnEc5ee0nF6u6zT
	1Hvtz5f/rmjsUIxTrVXQyl+WqrzBc3Hgja1K1MlbHvAggbN1A0Zp+4uXh/ma/YwnVAoNUuYRyZx
	LK1c+0hFuIlVoKBdTsnvBxbJ2eZomZMl3w7KhMHaIxY8ViZJfes4n1mqzGjhqDVpN4lo2QwQ9Mo
	YsuVFg4y1g75wwxn+GC5HUuHKdENUC6WvM5mrK64h9TqzJxi7ktYvUq1N7zuc7BKcJswJ7P9s2g
	OdQHxwHEX1BQ==
X-Received: by 2002:a05:622a:a946:10b0:560:3d60:c7e3 with SMTP id
 d75a77b69052e-56050af2d2dmr96884821cf.57.1797621524316; Fri, 18 Dec 2026
 11:18:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:43 -0800
In-Reply-To: <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:43 -0800
X-Gm-Features: Aa3M54rYTPEIy-myGSCU3gWD7pIfo8QG0ZIPvvsaLFpoS0cWFbhgD4nIy1XDPHI
Message-ID: <CAC0gqY6_HAMvT+ezcb+WdibqZXwBi9o5UVD6uOD8AJftL3gDTA@mail.gmail.com>
Subject: Re: [PATCH v8 38/42] drm/connector: Add a way to detach encoders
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

On Fri, Dec 18, 2026 at 19:28:27 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	/*
> +	 * The caller must hold dev->mode_config.mutex (or run before the
> +	 * device is registered, when no modeset can be in flight):
> +	 * connector->encoder is written by the atomic path under the same
> +	 * lock (drm_atomic_helper_update_legacy_modeset_state()), so these
> +	 * plain accesses are serialized against it.
> +	 */
> +	if (connector->encoder == encoder)
> +		connector->encoder = NULL;

I think we should drop this patch and keep `possible_encoders` immutable
while a connector is enabled (returning -EBUSY in ConfigFS instead).

The locking assumption here does not hold in atomic drivers: per its own
kerneldoc (`drivers/gpu/drm/drm_atomic_helper.c`),
`drm_atomic_helper_update_legacy_modeset_state()` is not serialized by
`dev->mode_config.mutex` (nonblocking commits run `commit_work` without
modeset locks). Clearing `connector->encoder = NULL` can race
`connector->encoder->crtc = NULL` and leave `encoder->crtc` and
`connector->state->best_encoder` stale.

More importantly, `drm_mode_getconnector()` (`drm_connector.c`) reads
`connector->possible_encoders` twice outside `mode_config.mutex`: first
`hweight32()` to check `out_resp->count_encoders >= encoders_count`, and
then looping `drm_connector_for_each_possible_encoder()` to `put_user()`
into userspace. Mutating `possible_encoders` at runtime lets a concurrent
attach overflow the userspace `encoders_ptr` buffer.

Requiring userspace to disable a dynamic connector, update
`possible_encoders`, and re-enable it avoids both races cleanly and lets
us drop this helper.

Thanks,
Mark
