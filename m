Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307066;
	b=2vEqQdlUF6U4yVpyn+ZRVaNwi0CSLGizuFcQY/sjT8J9iEnoNvjdqpWHUPJlkO4G7hO+
	 z/jTd9zn8WYQQTY8CTf/rCSG11VMfYSXKhYVZYmHiPpbRPB5+gdHvrsdwxa1T41truCah
	 W3Z+J89Uf6NPDd68HILtq6dvq35qRTOCHeUbDPRFFfQbbIPFsUZxbFMeuULzKOo191l/w
	 qDeOVC+gdZUQA6Fjt2XqgMEjp9BvM8zPw+kM3Tf8OQwrdjF/hIf5nvsRDz4WwYlzLaz3X
	 hqsyrCnhbjHPoxQZcYHb8OvOP0dVA1POLasi3x5zb7TZBvlFxK3eGCgiG4qP5yQp7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307066;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	b=E1fboXm2KHVvflFKwBeyARj5VX8SE0ruEvmy8C2kbrApH4vb2jQe5KeK7jS8oEA23Ahz
	 LW9v2PGD9Ytli11yelzJv1RHMGj5B3Kz4pyvhrGX5UYnv2JvcSU75coeFAfWu+D0to8sF
	 DWdgcgHoxBSfy6MArdHOD78aOWPdcPHtunU/Cc7vQDrfGSWva+3ttc+OGfXicqSgG8rB4
	 TKbuzPLP9Cmf4X9XIiOj5CUbE7laJ/90SIdbrbtB64kBZZUjXjXXBdebTaojs3BUped22
	 ky/fU+w/F6+VEpMmTBzwFNZwBTtN3zBCj0fvtJnYK4SmK9GPsF9gqZa4cI5C/f/h1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354D4606A32F
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYRCbsAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111971F00923
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 14:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307066;
	bh=JCPvKvfFS5yiRE9H03v8K3zI4lQm3t1hXTLAeRlIgUs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MYRCbsAVZlzwrqqjv072WzzVNjVRCAWoLoyWV7lXSawkhvoVvqAL912xDDVKGZFoL
	 OZhc8oqmmw+A9zCczHP0rmHQtNcncZS7bWKMz+MQ5Y4D+dbPqBxpLDZB3l7emclaGq
	 pErBaqHf02p0C6tfSx74YKIrrKZC6n9w1XEcab43HvzKjV7+NoSzbEyqlJ99IN3yVi
	 EpTx0xUT9Q6XhznM4a20b+iF46GDsbhI6ErulhLugF0fnbhYS+6orLaEbRVBm+NfMO
	 VLZ15pEiaB5z9GlQorV8g6yQyPmHTsu/pnjpTwpj8z5TpVfAQfSl6lybaM/IjMuKQs
	 m55q8ombV2Jog==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adff684a52so9931991fa.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 06:11:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGhMQwqXGeUTzBmp5F6eSIcXdpzG4fuOU24F3oR7YHOGB3EDReh25DUEg+xJkOrpfJu4H0m@lists.linux.dev
X-Gm-Message-State: APuU4Z+z3AGlcelMNKQP9EkMIBF8VmxuAXZml73kdkHXCmnTLniwOLen
	ywEtlsdHo9ch6tKvP3wm0OxSj3DyhRlW5/dK1SoGsGcK1GtyjCPp2FYtV8/x8fIlXOMtzDq8yig
	3oIEkiK/2R8q5HOqm32kMFH0AykTEKtM=
X-Received: by 2002:a05:651c:1552:b0:3ae:25c8:dce3 with SMTP id
 38308e7fff4ca-3aff0838b69mr6801931fa.0.1796307064794; Thu, 03 Dec 2026
 06:11:04 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125222549.1447825-1-elkin@google.com>
In-Reply-To: <20261125222549.1447825-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:10:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
X-Gm-Features: Aa3M54p9dCik1nisF84IXkUdDYe8veIxSimk2G4MavkTrU0Ss95damHiBAqqPvE
Message-ID: <CAD++jLnFx-_zyp+GbsaLVcbyR_4CzthEbsWvYwFoExrhRo7b6w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: tegra: fix Tegra186 AON bank index and add
 bank bounds checks
To: Elkin Cruz <elkin@google.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	Aaron Kling <webgeek1234@gmail.com>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Elkin,

patch 1 applied for fixes, patch 2 as nonurgent.

Thanks!
Linus Walleij
