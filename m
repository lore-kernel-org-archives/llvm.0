Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617558;
	b=ZuZLG0nKCFauDrXquHOI3Arh2CIOS23R5R24yTQOQ6r6su3ZKRC3c+/Zl2v+iSNRzo3V
	 EBXKJtTPWTH48gjapqAuYfLqKVxH9o5hvSbUB2ZPMVBBw2oZLDm6bikvC4xWGGosaSBua
	 RbS3z04PrsvHfzicSbkxw/XpUnN6J18HN8psXPGfYkauDoBjjGoJI3I7CeGaVW014M8UP
	 pdd+b1gPbVqISqzve+k3G2es2wn08Y6QCVjG13Vm7KJ0NO8QoAlKeCVN8v9QF7jk/E9VO
	 ZU0i7hj2k4NO5xJ/TznZYw3luHKI4puJPe5BCA+2/jOwPripAhToDa+syAiAhRBSBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
	b=vLp8AY79cc9cYhdRV2snOy6qqz4GomzYjtblYVT2p4vjmq5Mw35KrQTmzlmQulnvbIdf
	 zQdL4sR9/9YgDgsKoR5Fh+2oV9s0Ax9J9nNBZ3XWm44lw1V4pkpGoO+m892QD6biMjk+E
	 ZEgMmITuCLYlrIybW4snHbQILaGWOJv8rmn8kN2ghFwp8a6cH7jmjZWRCWkqpg4Z5NAab
	 LZjpipcxQhXR429WNGB8S5dBP18thzM+PbRpegX/Q/TZCZPj3NrrQ+590nSHT37ntbvSj
	 k0zLRfAmgyNsKdsBlcObNR2x1ZtcGuhkPbn5mZHMPzIZuJ6IldU3DEc2YOhK49KU7UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMve3jGn;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1E9606A31F
	for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMve3jGn
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so56806385e9.2
        for <llvm@lists.linux.dev>; Tue, 29 Dec 2026 23:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617556; x=1799222356; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
        b=DMve3jGn8wlOJz5uqvAyEE36HBUEIFm6Da64DXixCDNT3zhUecvb+OG6sZ3oxIsF8E
         Fn8vwTkENktCCaT2twxhh8LUI2qVFjq6GjftUihrtAPFZ/zFbp0/1e1Udli4GupSpgvv
         cuwy29Dq43XxAOOKg9NbdCGO7am6volY25kH+C6ev2Hr3AqkH2qA9ZqSe6Q3eeDP0Bbs
         7QWb4q+C209UKXl3No0+wo2IkOJSwqYt/moOT0NAh8U6B8dv7SdwGIu6gKBM8uePOcfa
         Gs1wWPbfViehcTh1OgLEyI0xrOtoFump/fhzQIxGjGTPlSlzE5b1P1QUnqCacyrXpXxf
         G+EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617556; x=1799222356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCVBhmyh4acBRB1A4mbWEtmhqGr0JH5gCOFrUkUTX3c=;
        b=CoZgkTjOGdw2PC5PUa8WidmvlSfRenrGsa86YuuTfly+HJPrHtA7lN4pE4D3o+dSsJ
         X73y3p+/2ieQiAesX97GFjnoLRgMsKHRAc84nK52cwpny+QBabd3b4HYB2JX1Ei2znfh
         H0hNDiSXuO0KlTmbCwB7YThP2S+yfTdV4tMMJB6CAI05FT3iIAMYKCimlkxnbzGHYoM2
         VhXOfCqWxLhv3dzf4Jj3rHHEZNkBCbvXcPAy5eWuxfo383hMhLLDFR5pSnA6oLiiHRYk
         wD9qhfgbTUTaeb+Qpr3FUuLDUgCcSLMjn7nUyWsD2cCEH0Wa0PaKi+a7LlN/ONe75ZPV
         EgJQ==
X-Forwarded-Encrypted: i=1; AL+hErGg922n6peOcH3Qx4YF9cgVGxcG7Egn8JNsUq4gVPN1cGrf5p8qdeI17BveJcbdtW26QOWX@lists.linux.dev
X-Gm-Message-State: AB4q+uGDio3mw5w/5vIF/ft5Nu0rMC/SAEWeeANTng5xcJACA8MLks8t
	ofTlvgAew5CZPjwas40yARnMl3o6CMhqgrnkA5yGuITf4dVQbt0JHdn9
X-Gm-Gg: AZFdTZefhA7B5tgczG2bRkUTr68cjjTKQLUPvR9HJVEggORm1I4kF7kd5UntkHfOlSL
	dJEj5q7Z71BIme0GPRFFIl3amd3YHKGqhXb+Y2LfZmZdUw5SaBLbcd+kHbDlxWO1oT1jjIQKNaH
	ihKdf11E18r8iDkUGGv4Botn4WAPRdk4P2JiV0oH3iqPbLfn5q3HNQcc1oxFL2mHEpjUAKut+8r
	yu1/cEoV9o5AzGCzHUXy+ndFhKPIwqVEDoiMMClpgug8HQn1NfLFCNzYgkBEdHPLF5ILpUfLCJK
	XNQNdMsQymltUIKKy1UNeXTr902Hz5rvI62TnbXRIjZHfa6+GL4w9n0nuZagVVHX+srGRGvjUrC
	2mTAjsPe/42uWuicvxD+qcr/qtsmvFT6Wnp4BhG2omhG8ZGh+xcKmhQhMnolm35zZNOWha3UP8P
	NDP0SSTwfdTJ5BXf1UtRXAnyT9nhEfkzjyWCbBd5gFJ8rAdU6E8Rn6dxcnIxizpu6WZT1A6JBTZ
	egDigQCYkCFtdx82sk79CGG19D4rWFQ9pE0oOcnP9JRfk65LTXk2r5otYsCBGmmCzivA6VxrT93
	wKKWNh103Htv18266Dro3OZw4yFBgmglF0obgEe7XofrAcJ7LaZdhiTEjrsArgfHb/gNNIv9jsA
	L2hXLoXizc5VpCQ+RbSwG+row5X8x1+6e6xQnYfJpxP/kzn881VvRUrIDLRs1Bao3T04iGGsssw
	o4FuuSLZscjtHxV5J26T5g3BW3GCPXsH0ZY1K2TnTBgJJog6XNuRbXpQnbeJlz7MQvT9oQ2FyjU
	Wk=
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr442824535e9.17.1798617556417;
        Tue, 29 Dec 2026 23:59:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	WANG Rui <wangrui@loongson.cn>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	loongarch@lists.linux.dev,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] LoongArch: Sign extend the compare value in LL/SC loops
Date: Wed, 30 Dec 2026 08:59:12 +0100
Message-ID: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ll.w sign extends the value that it loads. The LL/SC loops compare it with
a 32-bit argument of the inline asm, but the compiler does not have to
sign extend that one. When it does not, a 32-bit cmpxchg() can return the
old value as if it had worked, although the new value was not stored.

Patch 1 fixes __cmpxchg(). Clang 23 generates such code there, for example
in the BPF interpreter. Patch 2 changes the other loops in the same way.
There I saw wrong code only in a small test.

Tested in QEMU. I compared random BPF programs in the interpreter and in
the JIT of a 6.18.68 kernel built with Clang 23. Some programs with a
32-bit BPF_CMPXCHG gave a different result, and with patch 1 none of them
does. The small test calls all the changed functions, with the headers of
6.18.68 and of 7.4. Built with GCC 16 or with Clang 23, it fails without
the patches and passes with them.

Josef Schlehofer (2):
  LoongArch: Sign extend the compare value in 32-bit cmpxchg()
  LoongArch: Sign extend the compare value in the other LL/SC loops

 arch/loongarch/include/asm/atomic.h  |  2 +-
 arch/loongarch/include/asm/cmpxchg.h | 12 ++++++++++--
 arch/loongarch/include/asm/futex.h   |  2 +-
 3 files changed, 12 insertions(+), 4 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

