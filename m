Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406385;
	b=xJsCkB8C1t0C74HcdPBvKZAo2oQzcfEDmrMcT4M6e4gfXUiZufwKYtSaihVcgzLJoxJu
	 qR67lEgj+Wrfyg92sJlB7ANX3R2AJvJ7I2NGa6bKnd0rDFN7FY4df4E4Cuj8A4d/yBDIW
	 1D4w9mzxlEmK/e78g8AnzzFsvwMJdHwfU/knK/YOsdhtc/upsjEVpIehVV7fDxuYx0bR3
	 OGrJuXZGsvY01brUSfJVFX4Y3K2T+MqcwPcqCEGoIuF0yViezlqYjjNK0FUZ47vlXrO0c
	 Eo40/GJjjcTXn2Ur29JsrWOmQQF1Bzf7vc1BTMhQU/5rW9TViemtCBUf9L5wTNjnTqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
	b=qz6yut9Yi869nW3wsNc5xt6hjDTAQe29OC3graS3MeuYyztk0Qbz9Geb+mOoaVKOiML8
	 5RjZ5cyyuSjEUSGYqPY/545g9UHaWRuXTAhFx8HUjablOfgMWCSGZy7dF6bLYeJeKj2iY
	 J15Ui4faM8dIPdY0qsoJMqlBAY9s+TgVeClG7UQBZ5RL/f/MJBmrf2/yCVOdBxPeRvDLn
	 LKw+edanLD/T2S9XTM66WujS0tVaXcOqMXLf5fuqcG6mDtg4yd9QHp9nyA9Ootvlls4LJ
	 B1z3X/DrBAXXi6+SOiYPXhwFrwyTwf+1DX50q/IIuDhtVAE4L8Z71kXGaDo5wQ8crxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS0K3MlD;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4099606A320
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 07:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4099606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS0K3MlD
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so915147b3a.0
        for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 23:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406384; x=1798011184; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
        b=jS0K3MlDfD2fM8FkhbTPUIP8ScDvzcQMhB2wYjN8AVjHa3Oq2XzAJ2o0DRst+TkX2+
         IC+JqsgytagXMnVQ/nYEomuBnulrjSBDp4YDlOlBpMnStGiLI+E5a5y+3mBGYk4roKn7
         Yv8ewtqVVTDoqjWr1XSuBn6Zdw5fPxTaPfyg3DRu5iri2Hitdi5c/V2SQxeZ+JxmEKYR
         ZbxxXMfFrkL0KSJAMwmWi1xnMjKkl7t2LeyQ93Dy9x6rAlyTu6/F/alJiQB+Xk7P2OwK
         Z2VfRqlvPhpRMA6sfMhHpmoQ07+0vDi1KNRnLj9Ji4OWSpo3qtmfgjUAakVxb8R5ewBW
         foFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406384; x=1798011184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZLwAjQ5LrKxXmdPnCndjwK+7txur1BAvopc0jh91VM=;
        b=DF09kOUMiFxS6v0QapuFG3G4dAw/fgALvQTSCE4INtYkr84d7ZTWjIGV+7L4nzEZ7Z
         A5B4f44nkJZ4RMv6uB8NL2Gur7/chA2XxOgKPVB0dSOJaTOgBnd4fQR8SbU3bsguKqkJ
         GHSPgM9sCaO92rkXtiMhWE4GQXNndKOFqqfb5Wfb2SIEW5C8h/Lbf0IllzQvuwvm08qQ
         TtyztgdfkMlK7/sADe46qBMIdHlqi1VGs5IuDHG2Yw+8ijhnYYQQ4xd26tKyfIs8Il3m
         ZAmn8oxeqkJBLtKiVfzXWtPrkRRULmNkd4x3zIfmQe1RUv4M4G/JCSk6w0PZU0EEKePd
         0iTA==
X-Forwarded-Encrypted: i=1; AL+hErGhNKsIOCwP4Yh3Q527Fx62Mwg3uy3zp3wcOGOg0dOhRT60qkv4klt+d4ztDL9zJC/d/7l2@lists.linux.dev
X-Gm-Message-State: AB4q+uGvaVRjRUT2y31BFEWdETL1UhOr52HtN4e8CdgY2BHG5zJ6jY+v
	80K7yRh1JZyp4vdNmaW3FBiImv8Ic3dYC1T2VRO27K1thD9nW3f2LgIqGyshyIlNYPU=
X-Gm-Gg: AZFdTZfbdrZrOjbTZaW2Oxiq+EUQWfL08dQh6f4EIKwpUj2ucEvbG8wwvy8GYtjygSL
	eLcasqAJSapn9UipqWrScwiY7wGmDdbOl3JHC60VIhnvAwxDXedWbhekIkrpmcRT7JbXfZFdpJN
	wA1rS0yTQOLoRM59VUTakMCPrkcMK7mC+dWdxw0//7KkFSNtouGxVT46DIVppj9h5lFFVcoxTk3
	CyZMQgP9hAM0ure482DxBZoQRlGjipHLMDYnhai+IzVT6ToLZb7gtYuDnsS2ICenhjdV/KVSGtU
	H+sliq53yL4iMTxap5zJkLescJd67WYiompfSRNhPnubioLvjA/Ijq2OmSC+lyKMYUIqe8VbYD5
	Qh2uKYRh/1p/LjhUOqlU0qUz0hTXCU0tmEJ/ly9KD7AOhEFRYF65W+ZBsEolUXadG/lu3wLmfWD
	wq3UsC5cEpa4A2TTf7AuaLAlvZJVExBygCYELYn9w1A2ndWtlHOCm5xQwsSQWhAB04ou8tssyZk
	+onFt8SXOmasaRbEU/jGUcHCPma/B7jNaaSEQksWTvzGOYfBBs68XSyDZwZv16moqR6DPy4MdY/
	Gx4oIlmWhIDogrsBLkvfDp5VkUP1K+QDGv1XFfoeJEcuoA235D5Qjgk=
X-Received: by 2002:a17:90b:2681:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b945ee5361mr1511931a91.22.1797406384205;
        Tue, 15 Dec 2026 23:33:04 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm7703958a91.0.2026.12.15.23.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:33:03 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Brian Cain <bcain@kernel.org>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
	linux-hexagon@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hexagon: constant-extend head.S calls to out-of-file symbols
Date: Wed, 16 Dec 2026 15:32:55 +0800
Message-Id: <20261216073255.2802636-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261121043636.1296130-1-shingekinocore@gmail.com>
References: <20261121043636.1296130-1-shingekinocore@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Brian,

Gentle ping. This is your head.S patch, rebased onto hexagon-fixes as
agreed. It still applies there. Without it, allmodconfig does not link
with LLVM 17 and 18. Could you take a look?

Thanks,
Tzu-Ching
