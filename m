Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205496;
	b=EhYweWIXUwqUJ5sm0oYvTQxtl1oBu9ajxvxxKt5TPxMuzZ5YwxIMmoHMfcRZKdiWieJh
	 HOCJA69FFyE5dH92VBF3H4HRKmWGJUjhKxn9l7PMVvTuU4c7zUwg3/H1yHfbgKnCqA13Y
	 syJRFEpckYjkV2aPIujJth2Ix+SewJeKf9eP4JdvtjvToAY2mlwx9TUCOg7QYwHo4xCBm
	 RWMv5BNEC3zdPS8RSCIxBWF5cdhSX4LYiD68yCXzgy4ujTrRjqOpuG23DIFSKjzcIYXWN
	 2vLcm+QEubr/BuN3XUYwuUYqy1NJVtHWUEGZWBzSRFfAWGJ5doFLcI3Wbh6ksYDdzhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
	b=bktYm3dT3nrPOnoAY13kuaeXnAN9+HyoFl5EgYwkLpHwHn4h5p6k8kDOSlOQ2CTb9pF4
	 cyaIoyXQ8G0OFR5thNiUM2Ty+UPv1X1AqX28Eh+ZTJQesphopah497d1WRu6j4dAvg8cX
	 7D6R48DLrsjYeCzSE3lRcouLGLMQDHBMVfVjVOqleYV7g0mBwobNCF1u3X7CgNuomls/A
	 Az1b0YJedvJeVgSCC2mTBe+UuPQVWXMJXcNqFLWCyN9TyqPPHMsoNRGUdgoNQGAHWFpW1
	 EAhsXw7I2hppt0WQE8rL5UUerSfZeo0h3GdBgU/jDacalZgO4tYgujiGunxDHGoDVnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLCbmh08;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85977606A32F
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 09:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85977606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLCbmh08
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0621eec70so92628185ad.2
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 01:58:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205496; cv=none;
        d=google.com; s=arc-20260327;
        b=C1p5Dt1VXzf3jw9Q9AwilXKkvcFCVW0fCUJs37rriuK7nje2u3IphXloXBG4ZBqvHX
         7IIJZ5lKWe/rPSsrr0U3gqKCGpDisKdUOlpjWJpflBo05Mu/G/ehm7igiF0+SrVb6Yhs
         XqS6EU6t9QmGYZ/ewHkYJFrqaq6rMulyVFap9xT/sBwYX4x77Zr//cS0f2MFXEioJdLe
         7sfH9nP1vS89XidVI2bXTTb+JBzXApNzNXib7eqSyyFqmcRpmCriPgBkLeRpAoeuvPWB
         014tpoOpaGcFQsP93D/3GebX1rV+D119RkfvCA+aQhWa8riJZsWVWhkV9b8/fw4yy2Oa
         kaBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
        fh=flC8x4KMXeson20mfqjDKORtfdVU8maALxHOaCEl3Tw=;
        b=BQsK0WWrcqQwoa4GmJI9nfuOcb7aCUmJaUhXEBoGdF+hLzYLRRw6szbV/3ip0X44Zp
         UdPIyAUp37WYql6ZuwHixOD8EzsvBzd4zgPYArFl5jROqS8sVKOT+Zi/tYKxNz0oYIn9
         gAKnZnJhGIt4cD6cvGTcROSYhPnXNoP+UaQ3xK/VHj0FAjO4uI899uUI1Ilig818RYV0
         eFEbdj5j0uuDkP8teaoGaO23F+lFr5jbcUcmZ3QmbtdqaxJxWa1QJLPqcyTICIi6A0/C
         IWwAfgDqI9rWHUEtNQJOTYBs5gcclSXEM2jHEmR/KnRf0y0UHvWUA9K5ZoZaGRIBLwdj
         AWFg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205496; x=1796810296; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
        b=XLCbmh08whfZ5ncnuh72vS+Y/P59e4lSIKzisMD/7HNZD387XhrijTUyZDQ4PO9IuZ
         FITKni6PvtDQgm2ZWJ+l0hx4J3FqMisBVEr1189irQXVr/IEKiUhEH+5Qp+7QsjJfca2
         deNNo830tb2vFBvAQmaD9VXc6qm6PCWFtJ/KxBi1hse8pZCHELDuh4TuNIN53cxayedO
         zbJ5ga++x8TA//al1lpQOpz6MjUWvmQhvl1Y6QVchUzPyQKTT8KQNNGumLeY7X1UUVJT
         W2TR9HgYtSEEaGottFl7ZVoko5YlSEtNbRSe1UAsQx9bNzVmXUa6EuKDMd4icpytyg96
         eYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205496; x=1796810296;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
        b=mNepfUmI5cNhYw5CC0u9pmEymc91xZGYJAR5IGwPG65ajMG1jvSQSvz76LLT1jyQmF
         QWwVpK9/XcWAATMJqGP5HZX5hLcDclP29PtCyWqBr3K61FQyc9okknPdS5lAoI46IE/B
         4vI4G8gtR5R2aOwaHzln+tMCk1rTqsy+29O+quVhLdMGXhsYSwOzX5EPbu5WG++ndo5r
         GXTICMxM4NKhZsSgBJxpHn0SYY3j+1XTAi8t/+iWP5wEtGMfLmeBcSSQjLv7tFsd6j+5
         fZl1d5kwNIfw5Yd4ueVyDUPzaVSRkfxjVKhzzALygT4uNzJYEr9CVwwMRohBEvK3zc4c
         JENA==
X-Forwarded-Encrypted: i=1; AL+hErFwve6Nj2TNFiUKZP9U17Qo9NJXhoH6mupYsEvALyYhbtCUGtWpNe4WdkQVKlZkKEGPhggI@lists.linux.dev
X-Gm-Message-State: APuU4Z+PYi6XpQ27UmPMNooCBTv+xHtk3WhCWswGD5F6HpY0P2Kluzil
	HAFgjd0erpyA4NeMx8D9VdLRFbfxnoADt0Bva/WlR687i/kSbWRWWYbo+U92JQiLgA8YPe3I/LF
	u7fkEZhk/ZS+nAjgHdrP1lcTDhiVhs5A=
X-Gm-Gg: AZFdTZe5IKnxcawCQM/UgbeqdE0PT+xvv/ROHVB7Azw64rEWg+xsYFy+Bw7r6xHROEX
	Wn1oTfmgByETwIc90OBiHMWbaa7w6mTyefKeNG1R8jPaivHO3A9jWnTOF+brLUG1SQGnngAGszi
	8ga0WYe08RGuaCQxnShW2mc85V3FwEgFO4lpkerZ8U1fsqNcCyPaPeQCIuVbkgmdUK1nyHsTv5Y
	7xL1+f+K9duDiXBKbtlWz5G2UfmhTsZ6gnj88NEyG7wmFtMx+oDQLNop2BazQWBbdYNMBt3X1LQ
	UcGzQj4ofXBITghMCayl3GSzBfhoGjMYAL/hcChQ4j69i9itYYYLASZDZr9R7sGT/+Hlz2Wclck
	nSaFe4gjLSh3qND7pISgTsKt7fgaP+MdV7LNe
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id
 d9443c01a7336-2f03f27e77amr381917095ad.55.1796205495615; Wed, 02 Dec 2026
 01:58:15 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125222513.1446099-1-elkin@google.com>
In-Reply-To: <20261125222513.1446099-1-elkin@google.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Wed, 2 Dec 2026 10:58:03 +0100
X-Gm-Features: Aa3M54qstH1U86bNjSZOvrW-mBfnbHDpN1OfwC5dvturBIQ8TL9PM22hkv7-_20
Message-ID: <CABdCQ=O8dim1zLQOjpubjUWw_c_gtr60mKejtc9KpiSEHbdz6g@mail.gmail.com>
Subject: Re: [PATCH 0/3] drm/sitronix: st7920: fix SPI DMA buffer, unplug
 guard, and row address
To: Elkin Cruz <elkin@google.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com
Content-Type: text/plain; charset="UTF-8"

Series looks good.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
