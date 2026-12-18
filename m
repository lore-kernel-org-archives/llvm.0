Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621497;
	b=TUhuRwfxiVNkUZc/MIduaF9JAXc1VFbMDWb0yVGkwfJtX7uYxBtcQW39mxlp2gds+x4u
	 hq9HI4hqDxwmY1GTF7WHtVoB6EhopG+dGTAL5Klp8wylkOf5h+BP5OiII7djrIB0CKtqE
	 AWGzky1Fx6v8w0wAD3HeWVb1kvfdY6Pmjt1VavltUz74azQGOXLPDva6wJziDjMgVVdb3
	 FXQO/PrvBO/fljfhlSpk9WZOE7cn526mE96nqfCt5l7ALDl67UxDsxLr0qJ6zx3oVyPh3
	 PuX0BcycTICDR350KBrdEQAcwjwjM9mKsgKbi2DsimRzK5MsmO/rNx6bKwkelwN9aKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
	b=fFpfdffY0PK7D70DAmEsWP/WF8TQEigFyXjZeD4t9SmaPSuyJ/S3In9LNz0pM++1LM6o
	 cNXPF9SnfNobeP4bV2vGjgYP4IYPIKbOb/TFgiFLOCcJYdcbRQV1KP8SDZ6E62eOdx/IV
	 ov+VVOJpPVlOkSDCS0zsm/MuJWEi8iYHOffiK7Dxgpse8T9O/OedVtqQqimPc2uDaqvqJ
	 dXYLl2xY2DKW5H/l3m/V0mFdYa44KdrTZflb78SxroN+KWRDy0rA5b1/fwGLsr88rIqpj
	 I32h9J5D5cRVWK+v4CMR3KSUoY87QZqYNjSJ2S6+rq8Rqn7wKqVORknu7yiRV2Wu+Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxsSXs0g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89576606A332
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89576606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxsSXs0g
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55fc7e8596fso27153191cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621496; cv=none;
        d=google.com; s=arc-20260327;
        b=pmYWt99l7Vbn+u/SdkjHaLuqpwmQiBsNYBGZdpXQeNe4PyEjjlrxkQP7lXcljV879A
         su/FqhbGS+bxviee9J3gYvP+FPqH0ZX5tvHj6ryk/wB0+weswrGLbnGhrHS344B14KLC
         ikAOR/YlIdyQmZlj5SDkyfPFJkBB5v69kvGObxpkRBUFNFNnCyWmuJoy8ajJEvWTq7TP
         m28OtaUFW+OuS0Rzq18FYAFLVCzQOMQqppB1VBxltnR7Pm7TSy33ZML/Q8Ip2owcWb7n
         vMA4M81IiuITV1UxfWnGsG7qlsaFaAV4W3u2ltbfPTbmdDZ6ZAEtzGL+elb/s7AoQIQo
         E0Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        fh=W5+obeov+E7G66Y8kR3WE7LHex0/LFSh4vSylpoNcI8=;
        b=DcW6qPnctWConU+lYC38hpOMrjzNS0s/P7hkTpUQ+SoFWWxJm6bXg1Tqe+Y3c+ffJj
         oofeADxoeeaz4qVZVGcgDiMrmZ2FfcOOjg9ZsJR0KXIHDJ1t/o2ESHLbIR0jBW1aLsm6
         vVaxZ8nkzEI8rEDz6/jL2E0kb52qnqpS9WBtDbyZEv1oxDnm6gvASteeTFu4aNyuJU4o
         ZuU2kbeCd1P7+9bXGxK3jtgjH4j60AWWi7RYyI9Ivj9L1xL6o9eREA08zbaBznTuFwI2
         uWnyn/mGdKL6r4Oz/q2VJu8XW5U1g4d3fgnWulAIpDHbO+v7KcQGlFsk3Nr+SnWAqaaC
         ro3g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621496; x=1798226296; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        b=VxsSXs0gN0uD5zJbUOHJDmQ0mtXxd2iRU0/ZnChq3KRznvuqbf4tcz8sZ/v517SUdc
         saz8HeQQAlaWuYeXnJFx1glA7GANm6089Mu2/zqN04q9CM3p4AD9evl11NWB653+7uON
         vnEKT8BtOEkwBTbpQUZhI67AsaPqJCaJ+o6NQswHqcAAv6ECIqZv1mTowspQoq2tUaN9
         WT43xgCSn+PLZl9zaIeYn1tciQBYUVosRoEyuKj4qpW+btb1dGMO4LDVpEm740+Zyf5/
         cCpr99LlYaBc1NyYKoeCh5A/F9ae2EMVthn2tOPWG8hLtOpFixouTzfkR257HG0OqHHY
         98Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621496; x=1798226296;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=seYCU2WkfJFiKLk/yT3NwnJuMj8G7EHMpKtfVl5qAa8=;
        b=NtHv7PpyOC/veISb3+pwlimYVtHcdM8y06oitIsedPS4oEEi2OBGEB9fWMWjnyUKYx
         Qeh8IJmIDRxt5SnoFWOAriHAr9x129FWOkXP5QAGKHCMtq0Y1s86rgfzEzZDczXLjDeJ
         WivPYYqE2QC4W0/0YnWGDjZd3J3MVpP/ARAcKbt+oGU4gtx/FoMPPwLg5lvdyTHHBmuw
         1WCRnmleJU36eunuy5cpTVstDbxep/qzVYAr0ZujjLI9PCOyNjyGOsFx3GeoJhOYdP0x
         9i52pXqFptHNWjACH2mYDaQEeEE1vj5I0nC/ipbhP3H8TmEkbknopDIV7pLAbz/M0ZdO
         V5hw==
X-Forwarded-Encrypted: i=1; AL+hErHul+wdmIu+f5RIJ7VxIfEJFamIsy5WRhkbJe4thYxdBh+8TKu5F/KSZFpifAXoG3u7f1Ak@lists.linux.dev
X-Gm-Message-State: AB4q+uGK/S+lOHFoWbQcTeMoI6z71BKwb2YzlCi1O1sfGGxTgNSb+OaA
	wRLY7V/LYMZpKxgFniax0UN797hQyStOdA+Yp4j8iHE2ADfCuqec0GrFUiWNn32kbMG409126XX
	oxGJmM0FvJrA4YctqVguaRne0dfn9l/N4GMkX8tWX
X-Gm-Gg: AZFdTZe10pj9Gmwo7wlS3NJ+dWc7PI6hxTFY/Pw8uJQ5HdPUoWiWuZIeFcjoPBI3V+X
	7ERelb6e/LYe/YzrgiRjI6azG8nM/eW2ot93pBKiHeo9elWQorn4iJKieU4cCaUiZ7BxL56nklk
	HSaXsULmftckztuNlsyK0HkTswdu6XsO7v+0CBa4A3z37fQSTwPR+8c62eCirlK1YYhEPATG2PE
	nA3JPe1VnJxCP5TkFRZvE/1Gwi5BHmDy+Y//FTI9+kimQ7UPwD4Tuf4tppTxdd05iuoRzeL9xU+
	gbwuC+geq7tutD4PiofynpnRZAPM+gRe81/gqaJXfTSzsm2ccTaqZTUxaWzUqVSwk0IuXbRpgfC
	0xhuntX9Q9WIlQfy3E1x4UHybuj7kDCTNDFu/XSIM9vMTO8auwl5Am1TqhqU9o6vhihaFNuCK9W
	R8fJyfJ9mpkA==
X-Received: by 2002:ac8:5745:0:b0:55c:9b4f:f362 with SMTP id
 d75a77b69052e-56050afbfc2mr112122311cf.34.1797621494909; Fri, 18 Dec 2026
 11:18:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:14 -0800
In-Reply-To: <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:14 -0800
X-Gm-Features: Aa3M54oD_MEF_KypbZcDuRHmnews3ebuJc6cIQ62IbaRLQL_U-AKsxtxETshKUw
Message-ID: <CAC0gqY7L7gdig6O6kkDFXjRk1aV6Do4TwJd+Kvm4=YArxmHSJQ@mail.gmail.com>
Subject: Re: [PATCH v8 30/42] drm/vkms: Introduce configfs for connector type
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

On Fri, Dec 18, 2026 at 19:28:19 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	int val, ret;
> +
> +	connector = connector_item_to_vkms_configfs_connector(item);
> +
> +	ret = kstrtouint(page, 10, &val);

`val` should be `unsigned int` here to match `kstrtouint()` and avoid
`-Wpointer-sign` warnings. Also, reusing the shared type-validation
helper suggested on patch 29 avoids duplicating the connector type switch
list here.

Thanks,
Mark
