Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621489;
	b=q/qcX9Q3A5OQw6vbtR2phRYkvvpCCQh3kTjylWpe/F4nk9rdFK7R1t8De9tMln8zGho4
	 E2hlJLmtk66bWFI5jVTf3pidMGZoLd/FclAEEoyHf0rGKgQAcXS7br5sqo7UCgjLezh8p
	 XelIt7iPf7C0g0AqMpa3O6Z8svyd+G5QTN5IhlM+D4+5r9FPBTIeKfbn/86r2mU3I3cVZ
	 v+0xDeQZGIwzQsG5i3soy+9lNJNUNKtZ2+Z8dqL9mdT9LYzoZNzgNdJUh1ODs1tM70QeL
	 FZmko/O2rU8E5D3hGqcWPw/wDLCDURcd2mCbrnNZWGwL89aK9oICMVb9OFUaVugb5Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
	b=pRE4i92YP7AkuMZWFT7J5N0t1o8Ep5aac6F7hmbNEKdjnSBI/W8jax6EBAjDxD3wHaTz
	 ekelyS9yrpTmscm5ro/epbnurxYmYh7MEzUVdybFwhWl0JbF8bwKKB/Eg+fji0Q+gmh+1
	 KWAAm6kSk5zdx1an3bK0MoEihpV819GovvMVA+sAVjVoGVNQkac2rIRXh17yAP13Ej3XO
	 NnqilwNcPs8GvOrCbFR8ASycXMSnk2AnRpyLwgpdyXQYWRG9nWSiDuUSbRokPxU3xnUWD
	 SKCwv+XHNiu7E10/hMeLBGl+CKHMCXgX7YVHgKpI1MzhAMtAhrS+h+LwP7cWo32n8Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c7A9Efc/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782A7606A33C
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782A7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c7A9Efc/
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55e6cf94434so23317351cf.3
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621488; cv=none;
        d=google.com; s=arc-20260327;
        b=NzH+YU6G7JvwOnx5Z3NB3pzBQCkHwFEGzPiDxZLp4XZn4TwXEhXoA6wmBS2rAEP9EQ
         bzsEjIZm8zXe3nTRehcxU/bpaN3HFbtt6KIZEMWTu1Mm0a7UuufNwviENNdLXLwwplZn
         J0qIQoEN454RjCTEn69OEKyXV2H44mNcpMIBqb84f5HXoXGkBmMM+EcevisVinXrrlYs
         rcp7gHLuCDpVge4bV2YmWWeE3iqnFFBKT/s4VrmxE3ZpY0ETCjYzmBjAGTnyWqlzwRZL
         wz7IVApZzHVSrikqJlGUEeGy5dcw9oxeACcGBVivtbgLGPFDKVfCYwBvzFlJCZjbt2Eu
         zl1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        fh=AqF/b39LSXXaaMvgyy820mqba4pugO2E/Bl3mhk0JTg=;
        b=f7gGFUKpzNViu0hrpF03eF1yEuoDVwLKTTHC+1zPeUA3fWFbCtBoGrTOv//M9ucBz0
         xWSvm/DpDDRiXrRiMpgrzUOpGVMvQXaQDbrvPZJm4KaD8EYKITsOTbx2qSb4E6b++Nm2
         7SENy1/N9YPfMMRRyrqHRw5DupMM72xgILCVYcpCj+X+rrcY3WusrfGI7sSpABwDd6Pq
         YOUm3rTTrWbyiGyiJymhycuolISC6UkW0FRtVCmfN0fy/A4cjOOlHTBZBq6Ii76IYavd
         Kv263pEo13iKiN8R7L3WL/lS798s5TKt4/zUrHhoBWd9kBS5uqvFzxFpYDqk7235D6SQ
         zVIw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621488; x=1798226288; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        b=c7A9Efc/dTQrxgVtzrB4fhQV8l77fiVD6pCztnNJ+MMlO8Tf3MIwmi4XeE6L84K+VH
         H9iseZ1AcZt9SKudA1YajIeRMm+DwiuCqp9spUkZQCOEiYkQJ02OLHsA7od4UwTAgRPt
         DjK6BOa2ZaOFUIhMi6DrMMYCXAa7YMLyM/k0EvaZQFQxtJA4bGIewd+fzhlJ+KIEBQkm
         PKygRKjei9JiZNW9PleGQ2ffPLr/sbma2JaLYeStz6+tGHun/pGxfL/7KvtJbPIxuIOo
         20XCihLRMv7gYtmaLAe0BxZPIu4XJti50PkEpQbf/uZx4mLlqvhHHj7SlMBBljs6qahZ
         wTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621488; x=1798226288;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
        b=lTSyFyMXu86jRzQki4rzP/EfeOYBrf90JngO5nxNGMuMBgfwRImw1rbDKGh53aMep2
         f1pb9rOwK/rUWFNnTw+T9bD7K4/Zb6TkYLgfrrGgxfPZCxfLkESWNqLfHoF1u0tGQag6
         4sPdfCwDSyBjJI8xKr0A4FVGwyalRXCpQTnVth7Q6kveSmMN/U/P89nexCdM4ldEitFx
         ZL7l9ptp+5AuG4itPoqnmDPYEu2V9WG2EBo0cOHyHaxEno6asr3OozaOWV9GVEnrI64M
         +YgGo3FNh9KyyX7rsJQZ7HnPR6Od1MCOPB7dBMV1Hey9Fhui7sZokJK3wpO/EjLaWG/T
         z22A==
X-Forwarded-Encrypted: i=1; AL+hErGJZWyFDpzg5on73YYvr5P97h/yj1QEWVZIi9YTzsC1OU4JGAi8a3T9pTbPHaEqWm8EUv79@lists.linux.dev
X-Gm-Message-State: AB4q+uESBVZq/HUlsW5JxMEAXZFOLdWxmKFRFKuxHQtMnV7D1FT104Mh
	XYFF6SR3LJBVGG2peLLiOWACy3bhDWJqtfa2fdv/N19H+OQhhMuQpcJEKaFiFfodweBHsZZuvv4
	yyf5PMNhMR/dko+9LTZ8/1WQql+8Dw8nk7jgzYYLy
X-Gm-Gg: AZFdTZe21PSajp9h/6laXUhmwFmJlESUcF+i9NCqIFVlzOeV4ZpF5P+d5s+tN3lVRmu
	MDwIrLnN3R3pni89G4SnwALoGFvamR5rXf2iqSC5SjLIMwU044na4TSXUx17QvB2FJKnrjmWbsy
	o3kFrNiN4FtKUejnAlX8UDYDDIkO/+FVoxLhoP0vuJfOVv1kfHMUFHbrCYUHEIdjxrDJHQbi1ER
	rBWCs2gRk4qpjYLzujqI86M7yfD5cMObChECWEJrZpmWh+e4SNhDLCa/YHftaGoD3pwEw6WHQWn
	vYVCu8RVtBMvVmOUqFRcagIQHim3V6ZH7gEJjcfNoCiwyKZOc9yrA45Xte8v6WMNzwI3p2mMziO
	FJTlnNy7cSwcbVJJ+56np8Fl+3Hj9skybUvcJJuOsaVnJi8DIlzKWVEJrb/kqX/5QRa5E7rX7al
	iKdZ1rz0aYQQ==
X-Received: by 2002:a05:622a:1ba6:b0:560:3641:fbd7 with SMTP id
 d75a77b69052e-56050abba69mr103719921cf.30.1797621487465; Fri, 18 Dec 2026
 11:18:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:06 -0800
In-Reply-To: <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:06 -0800
X-Gm-Features: Aa3M54pplDKqDpHFZ_W6GZ4_TaxggFV2fwB1xPhgYbJeNLt_sIKGn4dOpupn4BA
Message-ID: <CAC0gqY6oVsvJHng65T5jZe14JbALWcYAjf5xUFSnu6zzpP1Ucw@mail.gmail.com>
Subject: Re: [PATCH v8 28/42] drm/vkms: Introduce back pointer to connector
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

On Fri, Dec 18, 2026 at 19:28:17 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	cfg = vkms_connector->cfg;
> +	if (cfg) {
> +		cfg = vkms_config_connector_get(cfg);
> +		scoped_guard(mutex, &cfg->config->lock)
> +			status = vkms_config_connector_get_status(cfg);
> +		vkms_config_connector_put(cfg);
>  	}

Minor point: vkms_connector already holds its own reference on `cfg` for
the connector's lifetime (dropped in vkms_connector_static_cfg_release()),
so taking an extra get/put inside detect() is redundant.

More broadly, with the snapshot-at-enable model from the cover letter,
vkms_connector can store its own `status` copy protected by
mode_config.mutex (which drm_mode_getconnector() already holds across
detect()), eliminating the need for `vkms_connector->cfg` and config->lock
here.

Thanks,
Mark
