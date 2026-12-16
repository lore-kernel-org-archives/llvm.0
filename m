Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404310;
	b=QRIClbAc1TIhTHJ9u0sUlC9kM9PPXxDtbug+WV+XQszolFrvLy+me2tZyRaAxhDF7WqG
	 He3ptidz/xQrQLBRZoxsPO7X107nAND/VVK/bt0J1y5Oe17FlUjHn4QV3wDsARBkqQ4iP
	 Mas/I/N4hw/lBSl7ynfTQaL9jqYjrbDXiHKLIXVmsddMQUEv1RC6Izu0GKgbzFBEU0Prh
	 8wHjHzul4No7WjwZjAsG3jUsY5wKGpKakMOnSfSintK81/cyuCA/J+VhNTOQCdCdRHB+7
	 k6WPdIXu29Pfz/AGrEgUMaruRJMiGUCAnUOyM2Dsc7nGEZYa4lXMveMLrx25lDRrewA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
	b=xZjhK52oDjdA6PhzjnYjLapoy1I3qpaK64XS8T1jML3vxOENB2Q8GKAY3ROhVRvPinpy
	 6c/EroBINzIhV78XJ4eRujA/paJ0eGLay0LpnDFTZBmvOWyNENXUiWEA9tJo8Oi0RrNZr
	 bT02wipxrvEpj7Wa+Gy1argVkscdhewJ7FMNllaQv6hPZtUh+kDvUOvw6SxJpKNZdx6gx
	 J6SFsNFKk4zSk8JD94GPJg9XKh2GNFxfKQFwSmLpni2WoYC+06HRlCt/jc1E48suBJFM1
	 eBEMmhbIh+eB4Uu96yI4e0WA49XzNVitB9X0GlpeaGHXVTZhaqh/iHq1YCqfsLtaWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2WWtau6;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D204B606A333
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D204B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2WWtau6
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1011282b3a.1
        for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 22:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404309; x=1798009109; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
        b=A2WWtau6VPzH1FrWJ08AAWQIFEDfMYjXtmuEJxSQWGOMptf6F3IbMl+l3l7ypK3fUC
         Y5nEVtDEesgox1irYB2Y8ntFTAQpjXuXaC5t55XiD5YUw6PTtAG9efSf9+TRUtmLBo6h
         kX4drtmI7+0Irae25KLH+TJbn4MFxH4HF8GBxQaBUQy79vWU9D+UdUpx9otUnMpwGiCn
         Ubl7SiY2vbFo2z9FCrKDqkBTsuV2NC7faGeu6gnHPVRkL8bJlPomOX4i3tGrgDSPnEag
         7Np/l/ZCQJKL+edIg0SjnIGYI3gl6oHain3ECAAxmfB90wdfCqM35X5tnGEcxB29r2jN
         lJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404309; x=1798009109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5bxSnBIw6tgV627UKlHqxrZRZ4S2PX96SjQ9LezaU0=;
        b=I2j+N5D7OCyD97wGTZTyY6PJ7qWSqrKwbZPLcibjgTavP39kcChRGnKsWN6bvMI/53
         VP2jFvlbCUrNWr9a0z2yncLL0lOmYcnhkpCIIKjl7CO3GN2Xz9FY6JMZED3N2XVzMiza
         FBC0LLk3RaZMrAcKbvzBXXfNbLpDDUMq6Seosm+XwaLKrVPG9uDUvnFbuyCBImTldush
         BmocQpPavyfV37zYf5/vFs2/EBb8QrzVL4s5Sco866FyLP8+xTYknKBvV3CXHV0NK5HL
         /37JDCmTvPP9Zx9/0J3g01sbztBFVIOI+XF/ZMSJg+RcOFJN+j+PkGG571vGnAEudfSl
         0Z3w==
X-Forwarded-Encrypted: i=1; AL+hErFHfWnFcRYBCbECLdMDO9obpjoJJOXxE1SjOUdDnA0ks40La8/EoFrhdADv8B0S7nIPOmES@lists.linux.dev
X-Gm-Message-State: AB4q+uEcBFcFtdd5PLF7awDsdPcxbsDSKpaeKQNjX9+eD+tllD13qcMU
	H2ZOiMxG6YNui1oW9OcdWbpSO3u6wOuRlDkz7anNFMKjLCQQi5AX+dJ9
X-Gm-Gg: AZFdTZe6MlpqhCrvbAwbSegWQw+ENHnQB6fzqToJY0BPXm7zyrdbUC0P0m7A3YnqZep
	bNivnp0kL/ftUgj0xfy2HWnKddURf/1rKIwwa4GjTXXGO2VXLIQUHXg5a1XSdhd9aiuTq8EVHNU
	zJZstsFrfLsVk9UEehbJQrQJhPJNgzw7p2dCGcHKbaQJuJTGCnIaKq4nMD69t8Zws1ucHisWVOV
	7auUz8TtN+Zdrmr2LA2bcrFr1YmYCwditb4FL8pAnnrJbWPlO9pD7hVzjUHPGLyN6rb9AMlLiC3
	TVB0weLRFKzlS1Zi0sMv+PLxxjYZcwcWhwvCoClTOfoOpcRob90Uj3GZrVTVbHVThu5sxdjfazw
	O2Qv/AXrGXF8hikuDBTHKl0UxUcRPYqtUIU9OLQ/wpdlimhSE1P44029JHX4Rd941OEwuFjPpDA
	Fvf6XpvOa1hyAbHxRZw+sTgWcjyd7AsXj4ydGyy6HL4WNBPApvX0JD2S6dOm8Q4lX71yA1LhK+/
	BfcMSOAo86gG1SXdvyLfYm9rIF1tf1pDPFsuSoYXveR9fG4HXXsi4+3Th8gAJbVMP3SDZiGj7Id
	QRaGF61/KNCtVGAsEV6YsmqaMyuMirk0Aq9Zq52ZeYmzTX2Xf1w8XNpyy6Urw9hinfW7KIu6Y2D
	T
X-Received: by 2002:a05:6a00:8007:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8f0a3bed5fbmr1161920b3a.36.1797404309043;
        Tue, 15 Dec 2026 22:58:29 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59fe63sm3978519b3a.51.2026.12.15.22.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:28 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] MIPS: Fix genex.S build with LLVM before 21
Date: Wed, 16 Dec 2026 14:58:20 +0800
Message-Id: <20261216065820.1707267-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261123025645.2385330-1-shingekinocore@gmail.com>
References: <20261123025645.2385330-1-shingekinocore@gmail.com>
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

Hi Thomas,

Gentle ping on this build fix. Without it, LLVM=1 builds for MIPS fail
with LLVM 17 to 20. It still applies to mips-fixes and mips-next, and
Nick has acked it. Could you take a look?

Thanks,
Tzu-Ching
