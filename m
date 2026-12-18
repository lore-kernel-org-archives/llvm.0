Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621393;
	b=bCjpBswhPbRsp2dQ4P0CbOneTFoq7i29iXlDimNXHaWPcnciaf2TsP5U0GgWGSSCBRYX
	 zxBgEFxzWRbL8D0GCMiBuWem9MYMPOMmdtM3fI3Gz98Rw3KKqzW1GcqlFKwy9p7yV57bj
	 hCPRfrQoLEbzUCy1X5N0YypNn7siAeiTkf3KD218zBj11xZMHYOao49ObiQp3rsjqxMF+
	 c+9c/x5ez1LVJqm/i4JBW4Zj6iQy2mCBYBhh6cxK0Dt4iNxURCflctcKsWYBXAmIXqZ5U
	 RGnQiSBSwWcZdBJYO/Z0GGi05jze36F/1AJ/NrmGpj9swumbzb01Sbbic2A3+Zx8xMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
	b=dSBtxAWBIguRIDnQ2nPTugQcs9zQxuC7NzhOqnWAPFoeI68NJW9WRCJOke5QVMpD4MEu
	 RF9jd2QebdWpeJTB7jFck1KF5KZpsHcb/RErpqH2WxXVNEjADxp4dkJWd0IX8GJM18Bc8
	 GLDeF5OH0znF0NCJ+KzG38o/5kM21+CdMrMBZ4WexxYUJtNDiYF+T29WJ/GkPRVU88kNt
	 7AdL88gOOJ0uvZYmVFbCXr6mUbQnHFWGFdHbasHfxA3+v3ylQtvz5+y+pZWuBs7ULKsOM
	 S2d8o94PD6O1lxAKeFzjfxbyyaBuke9HUFk6qcjtxQzOpKMosRen7SPoDlBNeUpkyrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EwugcmC/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B760606A681
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B760606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EwugcmC/
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eba406428so25708481cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621392; cv=none;
        d=google.com; s=arc-20260327;
        b=eOK+pu1LGw6yFcEqVqTPTQ46QzkkoW+SDkvAw7x4UrvU7BIIIWe+CMmnI8i+7UFnNW
         1tZJdnHG9ZWVa2cpFSUr8UAYBm01ar2cXQd/6oVSAMw9uxr0xtAvKC4weaYludND0GhE
         SNkptaaIH/FZnF5xvSs29ugQ5QZxKx+nUU7nAk2Pd9a+CumGgUfXImwAZno0YcYLwHRP
         oPl6Vs/HQV4ln39CNchuqJmENSwmKv03xy0IarKVPZ7yr2pqJ0E4NO7sD7XTkxVYyyoP
         5xxgCCzP6iI1tDZWuI7k94lQCN7Dp9vBNnBfCKabZe865tsnhRwGFfmR1wmery6jDUZP
         a78g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        fh=CNTcKjiDctyTT8mc3Ku0bi4svOr/nJWBB1cLfwVdEBg=;
        b=fB1nPlAH33yBrCZW/aZLcAwioEf5swzT2OPKWo/qdtQO80GddpWWM18fHARr74SjEx
         SO1vGHAPfLYyDGCZ9HkUPQ5KX2mcV8QvP5QK0nVn432MHLS9EMatvF3HMGe1yhXqEm4y
         AB/WId5/1a/ImrZuQXlLEEJEz6Mwe2QkomuOMfS+8iDosv8b9AvgMncPH2Wnfuc6yZs2
         Rczkn+PF4D5yHBT6rNwaXz0H/v37Fo95F4IAGLe1k7AkmKMB+bCqT2MjpFxhJ/w5DnR3
         UqATkEObuTwo3yryMiY1gNr8SDVVAIl0VI9LPHbVuvO31FSRLWu/jM3VjtJEROfoOrT6
         qZAA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621392; x=1798226192; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        b=EwugcmC/uOol+wfJ4mB/INefYmVsYX3RBfhDopu4XE/38YcjWWGrSZdDthMGD/iS23
         0m6xq2H2aP8OlfyzwSH4sj0+YZrihQ0s7HgwhD6Mw871PHyRDHvKzAsVcvMHte7D8iS2
         kkowQZjJMLvqIBTlbwou2rqgajXh8vljMvujUEoKj/NsVkaOuxDsErXIt+RRWB+8VcJx
         AaDzVLI+OROFCyEFJ0k31brT8SKRmTvl+xXigUK4ECIULrTjPsNn/off+R4yA5nqlSZU
         /K9IZP7Ra4ohrXdRDSg1Jqk/tNjWPV8chEfn36fjchX8EOaYIAL+h2D2qHg4U/BRcsUm
         lFZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621392; x=1798226192;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CrhFqS0M5bOresk/pc/oRSc0e1UToS178uzGdHvr2OY=;
        b=kLxk2d1A8Far6nIi57oEHDMSF0y+SCOz4WrKd1sIgpyGe/vXzx3LqXMu79eD7/GLPy
         G+Texw3mRsuYWORmec/E5L9O6WxGTnLJS/VtztzzYiLuzIKdFJ5gbMIN1MCdxM6PjtGY
         q1aA2xXTBPfuDDl/fpohB1FpjazmQQ7zd3mb2brW2li8rp2RxTs2qNBjaqFwkggUhuCd
         XvrJY5NXzs19ru3Yq7XA/g6LS6C4BN9crHy9pDs2kvnSPVY7mkiblkH/Abltwtu+zoMD
         6Sr0LQ72TO/mTzcc6NW7cRdAAL5iKsz5btXcblnougB4KlFqb4clQBNci5abGSwOvwTC
         H3bA==
X-Forwarded-Encrypted: i=1; AL+hErHS95cxHofWWXG1YCJ5fvfQp2rnlsf/h+QlywMMQwkhpUlDH4dD/PWL1ul4QBVf2JwdQiI1@lists.linux.dev
X-Gm-Message-State: AB4q+uH6poitDrFD4KBUj4ot8lycB5MbGq+JXbB23LO2VYGNJhl03Vx6
	/aZacjbRE1ym49B9PZVtH+gLfkd/j3cxOENDbxV7kDkjI/pFSSvjdRBBDZtNjAgfU1yLy/Hlra/
	AjTngbzKe2mw4TqMiyLyGdJlFlAUBjfUq1bOkw+S5
X-Gm-Gg: AZFdTZfAfXZtu0/0AsCSeaYcOOTpQ11GMqG+NjEwNOlMbrypxdjpJwyO9/hyPvXweda
	hs+mfGG6gWUKC5HMXQlTMeqP7fo5JvUaY48I2EC/YXbBS7zHmdDaD9yDX+mMb+aID++/Scnh1YK
	yk0RkZ5l3J6Y7ZxLX104wdvtv7YXczk8HLd5XLkwx9j+FrMVAWTrf7gSEpQMNUhJAyQZ6Y0tbuK
	eklqu55mGa4nlHwb7nIRdunUBxPi0BfBUcoCrpYv8ypxsS1cA3YQx/Abu7llYGg86zPZIiBlPj7
	v8mewREpYjND0sTbG4vsn+u0sKnfVXsNfQVOXCOTtrfURglUloaEgBMFfoVPsLK2/J1zAmrBnzr
	sv0d2zS/Dym3VpxL2Co4p5V6kdiHFfAMaPxtl1jpRjjeRu5edTh2GZK5hCeJWK/5lgsOKh2hfCT
	sMMvguCRFnCWW6WhLvohWm8WG6NvTzC3U=
X-Received: by 2002:ac8:6904:0:b0:560:24a8:e14a with SMTP id
 d75a77b69052e-56050aa18a1mr94321481cf.27.1797621391686; Fri, 18 Dec 2026
 11:16:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:30 -0800
X-Gm-Features: Aa3M54pbKcRoJ_FY57vpBb4UkwdxiIi-69aoPRzz7-5x-LFpZxy-hlrl3dR_i-A
Message-ID: <CAC0gqY6FA7cg3pgOEOpPjF1O08gMjd37B9Y3+jStMGspuJrVfg@mail.gmail.com>
Subject: Re: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0
 for debug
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
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:03 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0 for debug

After rebase, vkms_config.c already uses str_enabled_disabled(), so this
patch only adds `#include <linux/string_choices.h>`. Could you retitle it
to reflect adding the missing header include, or squash it?

Thanks,
Mark
