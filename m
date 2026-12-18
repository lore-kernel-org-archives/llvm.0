Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621369;
	b=G6jbPv1SG6Ubt5DxGs0gEr0w5dkI9aC8cTAj0aGx8/8yQPKyVJAqrZtCYUJOxDHqm1h6
	 nFUV4Ea4P/wgM9JZHIZNo1h5dR4C5WLckSOyFV5aTP3LqCAeeVNBlltBkdK4kLE5BlMg0
	 ELKQIqajF+ETyNAJX/DrUhzM4s1Yr5duNoaGb+SlVbJE7yOaYiy1FZ9tJJiUIUUNFhFtL
	 cXPUGzkyi7i4ftSM+1VbZFkcBY+JWYYmaS97/ElzTXHkMNR6pv4kSSxoYljq0YbF1gH6G
	 IAPSBJuhWFwGkMCoU+EyHmKprdWBexg46CRBerLw3Iu+XlNRKLOyxC+c0oAdEepbK9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
	b=pjDUEsW7lQ1aF0FixPBlnNuX1EXLktiJLQQr3V6Dk/9XIZz5oSflEWB3zQ1mI3vqB3BS
	 lc3+ahL/ddwFQUhkiNGPfxd2pADt+sZngJUw84C+Vu5HRwuHbyb+FLPWjZvs3n+7LjNt0
	 c/LisVndAnce+4O/6j1Wt+CmAwvmAGQWiXl30gVuP0QH63nelpUOnPo47BfQTDXIOyUVc
	 k2zHsl/oInFV6QGdLXGtpW8pAzB9jtisU3TQHov27xUWNMw7Ju+T/779q6CylSDlukt1E
	 YcC9UKFHXFAs/18rDstLD8q683LS2DTtCK1QaWpPf32VTTCLbxHjhKos+cMVxdiVdng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="o9M2/YyU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8733F606A339
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8733F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9M2/YyU
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5604f82e240so23721891cf.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621368; cv=none;
        d=google.com; s=arc-20260327;
        b=YcC1F28tSuwljHndyOZJFfOffO+V9Jr+u/xUc7VomQtwMSRa+iaAecJ2TH1S9i5nGB
         sUfFI2H8Xu2hM2AXEjuVt4JjdjkZXadE7mQpA17zyW+SR5+U/HBy04Wh1YWFyyGHlZ46
         aFmgTRx0quu7/CdTezboP11S/XQf3rcziwp4oHye4BL9qTtAfWw9ixbktW2MkxtGylrA
         fNP9B3czPlbau64IBSObsBFdAvKE8WY4KbqLZdBQjS/cwyV3096v6gW+Zh7uaNYaGlfR
         FQ+sKC4FB3QArldxeCDQHOQz8xeQKH3S59B832jaUi7OoUWKVcNef9qN6oJvv0SMFDNI
         Q5Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        fh=yg0wpO+E/v0Slbw0U4oFQYhM76NEv9zU8/LJT/UZGtg=;
        b=RPMyBGpkuGdLGuWwgcTwn9GE7dHJu90CKR9dV3KCuAntY0lHb3lx0Q4oIcKwsQ6ETk
         j3Zmk6zk8p1ToCSYyg/ZAgWt8F2O79hAbZXDARkbzvudInJQXgGg8krvAhCoTeVUo+Do
         BhbZr1hax3Zc6yoLYOeL4sn1cPGTFqnkEx+ITY2ufz3ZKmsvnrvhvvN6raXthLHgZOjA
         voA7b1s/cv2qX263cQX1jTlMp95yUyPtfUz1ssix7DPWYfFBoEjNAQYWXZEoR9x64NJ0
         aOLl5c3BvT8D5G6ImlIHt9kPgV4eGEQiADH70XtUpjiTsLHeBe3jUFYeyGT9fZwp6u8i
         kIjw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621368; x=1798226168; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        b=o9M2/YyU9d0V6o4ctOBaZVsj+NqZss1JzzVs3+Y9gQC4M9tQ2Sb5yBygXRHeGeEJkE
         vD0hSOlMb9tl/iNNp9qnMmQp0RPgehL0w6qIosxNk39zrOUBkCR1ldzBavUEQFDv+QYr
         Gxv3vzrTdXquWNkABUbfOZKBfjSBA4AQGV8lh/qJjwJ8T6PO/yCfv68v3QJXqM3ubh4K
         QesOjh2dDap5hOGar4CLbKGO+3FZrT+vrVFN+8hMOmCMSuBjpG0aw+ZIYEjc7q28se4j
         zpF9F9a3B9NwDuHzYl//NcI2AM2D6+A+SDK6mQ/IxrsW1ScrjWMTceQQ7QdSZmF6JitS
         dZsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621368; x=1798226168;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DZCPE1c6uVQzjAUzcB9QEwOvfAgNIWEWCHzTXukEGj8=;
        b=TeQXvszITfSNl1oER/E2eBGD6sOF2uqKT9oy1st7d81/F3nkVf9CabCG4Qd8ssDnZf
         R05h6Sr+WWgTkF+sJDtwmhAiis92wYkZummpCgiQvl6Oa2uvw8et8dqkr2E3/c/oElsY
         Z1DLU4n2QcJrFgIuzjCE9Qwisogvk7bAWyfLPOa/FfKB5ugkvpxj8R9qcGVuuTxIGNCz
         4K5Gin8OscdHjcbFrcnF+IKyBr7Au1HlqEi0IgkQ0D+gusk2K2y0gW3TKyi19eKV5VEo
         PXNq6oCXP2J4LE/rOQhLGuO1iZIBZJrrcMGz1a9ScDXkjXLXqP6FEMiQo396H2jXBYGY
         IxjA==
X-Forwarded-Encrypted: i=1; AL+hErHUkr3oDFcZL2on4Fo8K3f5QaPEY7mXLhZTuOUcGPH3+GQbUFQ5o8hwum2rxzmjvAHngArs@lists.linux.dev
X-Gm-Message-State: AB4q+uEXMCt3JgRrdHPz8fCJ9rgvKWtdCb4QBfV0pezZxWXkhwh2SYEn
	1mjnHW3PKijCAw+fWOVmUkWbGfS/kv0HEVr6hTIiDiMmBxi/3CizODjYutzGVreahXk2nK725ye
	8gLu/rT/YO5WDsWCRzb+HTxMHVebWHZbaw1lyO5Ur
X-Gm-Gg: AZFdTZfja1NqxPDjFs0cE/zt8IyCC7tngFP7hdMBrl9Y21FVL1W2ov64EZ0wCmpA5Ms
	+zTvFBSLGLFF8Ahy49CZqOD1Cym39nXb5PaZns+BXbG6RxsoZMqdJSO9paMKp+10CfsXuXYBDWj
	XmDxDxvt0x5AUivf7Mu+qnnduT2KRE6IeDup/CAyn7AJ/XLoYt7fSxIonJbn3H+9CYvfcmhLF0k
	6EvHoJckSzLgZS0Ege0+f0gDd84VKegQ0snRO82061/Ks9vfMv0i+BlEmyGruUEsP3ULIspRr4y
	SVThqTUHdeKcpWzQsVQy309xypJ1TnpJ16HHmj9OEyglTB04FwZMesy8GmISNVNjc8eo1rXFor8
	M5thVicuKGno/ckDy+eSuhoDh6XAXuGalNYnAon8UA189vbur47CUw/EbNW6v28FBkyuP0R3aEY
	KsRcSvV5Vueg==
X-Received: by 2002:a05:622a:2b43:b0:560:50a5:eaaf with SMTP id
 d75a77b69052e-5605d08a563mr57492871cf.66.1797621367711; Fri, 18 Dec 2026
 11:16:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:06 -0800
X-Gm-Features: Aa3M54pD5ngL0I_ot2nzj1WRoYRv1-DYbL8TKXgNa9MmgfPuBEeBP2YIw9BYKow
Message-ID: <CAC0gqY7m5hYruz7PW=z_rcQKCxy+k8A2OUiXimvZP-c35OPWDQ@mail.gmail.com>
Subject: Re: [PATCH v8 08/42] drm/connector: Export drm_get_colorspace_name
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

On Fri, Dec 18, 2026 at 19:27:57 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Export drm_get_colorspace_name so it could be used by VKMS

The declaration is already in include/drm/drm_connector.h, so adding
EXPORT_SYMBOL here is all that is needed.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
