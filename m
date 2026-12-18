Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621450;
	b=uxW7zT/6zhkCIndexGQLvBUEeXDpulsGV64YY16vzHfMpS7yukpDGUUjnzp9PuPH8BTh
	 PHT4GJU3ENJ14vwox46C/5c6ppARjEeSL14k9cxjDoo0S5EBTLjttTbrrFyeb2CdfwpD5
	 z5bhLYA4ezSHCOMZG5URdF4v+KWg50gl7MfqT9vU4D173MP01BQNyIf6X53cMgnFz8OZN
	 fY6CAMjjVwR8yI1knJNiRfdw/D7u7cTvZ3AE0BYf3jBDJMxh/HdDMtRVVlSQazmTCL+2/
	 niZ0AM5saVBC0i5VlBL5bwpnf1AZHGetlw8IyF2fSXAKTfk549AX1Irp71KnW6nofsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
	b=PdKgE6lksssd3gND6iqYgwf9G6hiYfMxzy5Ssox+kSJAUuA5U4ujfsf8cbRpgl2VIl70
	 miuJt8A9A6hXxNZHGz8X0qCBpu4BGJQ4TTvRDP9d8iM+rPQg1iZ0rJb25YPGunAprfk1s
	 27IGSFOPP2AnP5vvRjDYxji5zwPPDGADpLIMJi/8lpBlyKFNc8YwndJRyMLpjJC/i0lRy
	 1PGDDFfsGW3NE9bO3e+tqte4QlittYIND0Ytlmvwkjj17pbezC40ZCk3utV/Uj3OVVIw0
	 ZArZpi4ByzFKD5XiuvDj9m9Lm278JIQzpr99UhFNq7nyeIZtoDV7bHYkjX+LSTjNKyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bqBIYBCC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22BD606A331
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22BD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bqBIYBCC
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55eafee7931so31861201cf.3
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621449; cv=none;
        d=google.com; s=arc-20260327;
        b=jP8KvrN23niEFLgpCrgGucsLMvCnJNW8ngsyYZIfr9WEzpjzhMJDFI4dgzIM1hQMk3
         qr/jOtWEQOCbu/1ul18ZkYc39XbmtGxWGoefVwMkmzaUXsRvzY7zm1wYY0kCw3OxxApv
         c+gdam4XzjGez8aAUt5703Q4Jn81khITIdTVMd6FsFaSAwZdVRkNrfRp6mrRkcz+z/72
         +AkMBqTCCdK7ii8jaEQRZIdNxNdxvXzrDzx54y0zNHimE9AeZsdNhMQeSNxEDosRB16U
         aQANAOQBW0EJE+MfYTCj0BVJn/bEDRl0+mNT+/VtE7NhwmKWJisInQRuLNlYQgKmt7cs
         YAKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        fh=LvwimcbQMYm/9iAifWg0b1h8am7fCepbWCZTSMx36Yg=;
        b=UjjMUmgBmK9hHIUErOnT9HXu0M4hX3Bx3UQPNrmcXNW4xTECnrQIsuSLwdeJD5Eeqe
         e2hR5PQcmrH6EXDUNwga/iiq2hIK0TqED2t4wJVWa3TUn9+C2SST6zSE3mt8onbMJDRX
         qLCcQ/f8l0QOu3KmKws13uXFsHIHrLN1wJysXZxuROMmzvDy0YPwas8tkh7AFANi7kQU
         0L1VHFZLSlh17TXnskui4qMdpUgwfez98KY9+Raoc0L96SzhP0+tV170gl5nWibq4/6W
         E9Wapap0Gtxp3GXTPL62Qa8ZJMQai/2uS0M2873UzeeExdo6Y98KxCexG9iXXCwEgx9I
         4MUg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621449; x=1798226249; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        b=bqBIYBCC1frA2ZQLHfnN4axKx7Jv7PxjYc1ipLkC7MzHxaINyUUe+BubYtPpt8T4IP
         hBOayBa8IUZf0GNp/RA3W8mMSSG5go8pP0RNuCNF/zSJsaTW3NNMruSPBvP0QayUSFOc
         Em7e16h6Q/m4tfYceREvl57Zv1DPZK8ZzS7tsXR5W2w2qX8qhW09diWjWabQTya6oLOm
         bmFlf3cmuQiJvbB3dQGzA34cLx5T/vynWAKlw+dN3FIxYxnxtXCei7qNlnHXJpLAiDCH
         CxkRjGwX0+soT8+Xlk+n1CaH5rt23rV0Upj66zaUq33Go4lyw8xhZnAqsE3ihBcQ83t+
         aHZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621449; x=1798226249;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        b=PAytSrC2PNpGQjS7coFXvXLfONq+6BjRV9B4LazKwom7R9ahUFeUZqErWcKyy+zfd3
         XXIYUX/EuoeLh2dnAknBbm9qE9T/UA1GNk30wff8NHx0JARHbf1ls1h5J6hLfXtuqF1S
         Fn/k7GOoMLfaOBeZ+r6Y5QYqywKzFA3ZEiMH1fM38ut7DJCFprXRiPoKYnhZkC+oqCr+
         B6Nf6NTGFyvXRkJeya0ZdVMcj6L2pf5aaYEqGaCwYs3KvWadz8QoyQrykHV0wMOyP1Cc
         PxPeOtNsuPRZj9qfWoys/alJg9EMy6y1KDPTrNADvTzI+BkYhA9Memf2hNWANXePOAQl
         jJLA==
X-Forwarded-Encrypted: i=1; AL+hErHySeQRLjx4TcoICV9AXCjXMRC5L+a+7LYEjpfRtyPicycNtkMcUBUD7cfSC9rECrGXRJZ1@lists.linux.dev
X-Gm-Message-State: AB4q+uHu8yvPAUoVWrVLDVtFPyM1YsVZxkSncTI1lfJOy2IQxAZL1zTf
	WdcPXv9DlP6VFs3N3G3WlcqyjB2r4mH2XbHE5+S4H9b4xv2/oFuF+FPZvdn8ZeRb7AugcrryNKY
	/9GqP6IykQG29GjhXCuG3tujkNUagMexYNzKnrgoT
X-Gm-Gg: AZFdTZfMb+Zsikj1/1414eW+yr9f8T5krOcriYJhbScC9SLplFhBqsSq/z3s5SaW/7d
	LvI6kW76HzDI2L0DSjxukAMUSkob8MfKQwrLahYC7JqzEQpxRKQkaFLc+tPOM/ruLN1WcEAzCIk
	AY/MSRXLe6JIr+7Qtwhk59iwvrzps7KEF2IewEAdtbHlFikAR2Bf1HQ6Bz1NevOXneAlqwH1Z6N
	35LH8zBabZZ4iDqvOqQnQI1iKuyWCqcjI1UlnerpMXbfmhu77Uxix3aNUwhMVQDMMJRvw02Fcbv
	pGv7Da21bbCCCMvrHAgXRXwjtj7/xMa3QQvQY401yvs9Fv454s6efPUe+WGX+1hZ4lV3AYRVxH0
	XXoODw6sZidXe83bTMGi2XEtlofH10fumoXqsaLQOVAGdOP3R12Db0n8bCh3VCTixRRtyUcx4/x
	jgLb6NAQxBDQ==
X-Received: by 2002:a05:622a:a8cc:20b0:560:4203:6abb with SMTP id
 d75a77b69052e-56050b3395cmr88670411cf.55.1797621448205; Fri, 18 Dec 2026
 11:17:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:27 -0800
In-Reply-To: <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:27 -0800
X-Gm-Features: Aa3M54qimsvfPftNhgZyhKrRQYmrw0NB1pgRmKubMRtEnYMM6wMKi25gMNiYD3o
Message-ID: <CAC0gqY48em9J5-5O=_crfCx8R5sHbZtosw52koWeMW+ERgZfAA@mail.gmail.com>
Subject: Re: [PATCH v8 25/42] drm/vkms: Properly render plane using their zpos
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

On Fri, Dec 18, 2026 at 19:28:14 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
> 		WARN_ON(!plane_state);

If that WARN_ON(!plane_state) ever fires, execution continues and the
second loop dereferences `plane_state->visible`.

> 		if (!plane_state->visible)
> -			continue;
> -
> -		vkms_state->active_planes[i++] =
> -			to_vkms_plane_state(plane_state);
> +			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
> +		else
> +			vkms_state->active_planes[plane_state->normalized_zpos] =
> +				to_vkms_plane_state(plane_state);

Turning `WARN_ON(!plane_state)` into an early `-EINVAL` return and bounds
checking `plane_state->normalized_zpos < vkms_state->num_active_planes`
before indexing `active_planes[]` prevents any NULL dereference or
out-of-bounds write if an invariant is ever broken. Otherwise the
normalize_zpos wiring and NULL checks in vkms_composer.c look good.

Thanks,
Mark
