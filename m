Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446302;
	b=cawsFygkOu3W5QbpwPVFklnPgsz8sKYV6qE+1XmGRqJpiRDTgmDkUA8Qp7vGxwRlEma2
	 qy3F4n4g+8lahQxva1UY/0lcuMk8NHxtO4Tx4lBoIT9O35WnONkSozJ+3aAS7VHEkR7Dj
	 2nKPl5K+R2WQGH4Qybe0m4+pd9CuD2edKbz33mxnInWhlL7NOKpWFpZvgXoMhpcHFV5ee
	 c5Y73wJDpzPu6N8cDzZi0glkHiniOKE5KMSa3jdMKXqJtK5ZzzUmYwCE3tqsUn2qkO0Qn
	 CPxDpAsv193w1ziG2pldlLj1ZA0nVZk35u8BgVOeMPMo+6gL4Kc8T74vgJZmFxbrh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
	b=5K4ZdqgkaugpxKv8UnldmYq6f+B1gY3KkAF+qcdiOfERGY8LA+RGQ8fsYfiaObC77ef4
	 Zo42Z0MNbaq3+M09ac1ASkD7gJJz+E8xbHoQYLWjYnfpom0wa8V/nr/SFHpe2uPJIte44
	 2ZULKx09cJpfvXwxDjQO+R0sJ2rUx8WUsV2wyT3w2si8CD5SRTiyBVkJ1N0V87H31nx+y
	 6j2Q8GQswlaV2Yz8VrF8Nm5A3+YXUL6UHBbEGoAnR27xXk4G51O/PkmXozXMjw3uW7mjh
	 uVn51y0FzsPhNElji+c6/6re1KX12PWG2utvWXk8AxhyqyUoc8Tiji2Stl3zsfJ/jbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWrhaEa+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6035606A682
	for <llvm@lists.linux.dev>; Mon, 28 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6035606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWrhaEa+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16f23042fso92566f8f.0
        for <llvm@lists.linux.dev>; Mon, 28 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446300; x=1799051100; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=YWrhaEa+4gI+L3Fqy1PwD1JU1OaCwfFzo5SOj/jSDmAZpkSNFdfTwNCGw1DdQ4Y357
         bbQNtR7CUaXZLr4ETMGjAaHKSQusJRY8a+Wuv1UHcdMoaCW06UJhPWV0jIN113uiJDkg
         0LrfpbwOylwht8DSy48unNMNl/8LELlHk9VgfBZFVkYIuBBFFaIWMVhx8zv+NtQYr0WI
         K0C2coMkGlpdiPPR6mVVyxg5U2El72ernYjhoOcp6fDfZV/aRv9cPqKvWIyPHRm2BKsU
         tuNrLa2cNpj6ROGmrzEwplhufP52aIsbDpIYifn8QXek8hNgaG0vTNG5jc/lCy8wwEL1
         M66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446300; x=1799051100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=oNZwYBzOA9MvxkDLYHEu1gK5hC3fDftR120/Er8T6AMsak9RE1sNytQMRP/LCSwfzQ
         lRdGhAf6Qz3E2RV0DlodJSdV8dRhbfaSq7t6bbt6hqNccxgOCAabG+zMZrcFNyFj3i66
         JRqoPmfOQOCg79Y6DgSGJTajI8rS05IHEmb7H0AbiDe62qHBrQcdI83UHVSgzKMOv1ea
         N6q5thdWs94oYvQ0uU3+ixrqfFwKpZ8yrR+NAdKDJJG9NmbrXGve6XXWj2deS8+i4j7/
         Y6PoYwaBoeSaKQVFGp69zDLGZRxY+PdG/x+5iDH+rACIQVhiXBr/f0mgULpxBWzkOUEa
         p4Mg==
X-Forwarded-Encrypted: i=1; AL+hErGiJ+pUFNpjtshI6suosjzhKbtyL7mcODFHYZlph07qQqGjQ1m9NDWeykwc5GEkT0TwL+36@lists.linux.dev
X-Gm-Message-State: AB4q+uHkGAr6ylt7lG0dYp/tH/nQq82wExoENhmzM4GuwM5mGyo9GUsg
	XYp68tO6+4VYjTMB53/xTUQESaZIXhO7bmZS7faFnJkbc4Rqnrq8GYw4
X-Gm-Gg: AZFdTZfVSvp8ZcoQ32vyxIGbxlwq/+cIRsKqogo43OFH+YmW3N0uxpBID/Ui48lR1oO
	YC/6vE/CFJLMqMQMsFzwQRNBYUlkLd+x8pHgJHU2HmU7ttnLYzsE7UlTtojCaBPkcjHAR0OW2dT
	WuFS3xFtk0kSbHNWytSrujeYug6BeTbckFfFPC/tNcXFAWgl7hxSFh22UBB+vhC/rC08rHbIgfC
	x8oJCjs6xR1en/US8fbJ8TKhGTdNXv6SQZBbpWrF69c/tQBqNhNtUIr8BaTS5rXK2EbZNqLwRh1
	0mM+XN7pYB1HoKRoLLtrUtHKuTghYeX9Quv1rxmhHs3h0PTP0H7Fh6QkzEHkiK0qJyCmasK5JtF
	8yCOsOQToR/qJTp/RE0x8hgvXcYomRLqwG2DLOSEG1dUsiCpyczECIyzK/q3Ln40Sbnnha+Gdk0
	oxQ7FuEW6wFrVbE2xG+gCBwgoLQVyISne7MkCqMamHbUMi55KMW4+Pxd9NWvA1jzSh9a/i8L2is
	9RC4BD8m6iSTT+2o9ouSeajoUlon7Xe33TX3lFWLV1h9TiAIfwpJcyzZ0SEd0gLKdWxXc8HFXSK
	eIlHwhbycGnkt1kqw9t9ATB3Okw6y2FxqLmh5dFmcmZMfmjrvRyi/W3vepsfhFgf2ntI/EUy6jW
	Zakcp2JRO9Ow8ODnbIzDTIxJ2Ajm0KaQ7jCkID7cX7LbxeqAPr0JMmtyRmPnFNkm9oxvsVrG35H
	ACWtoO2YlA+zdYcEtMhF+2kH+XQPNVYmMIwv4Cjs3/vBEvF48X+xvLm9l/0zvNjI2q960+g3mVt
	w==
X-Received: by 2002:a05:6000:4387:b0:4f1:6ddc:e1dd with SMTP id ffacd0b85a97d-4f16ddce514mr1362119f8f.11.1798446299885;
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm35518575f8f.52.2026.12.28.00.24.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Paul Burton <paulburton@kernel.org>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix the type of the result in atomic64_fetch_*()
Date: Mon, 28 Dec 2026 09:24:58 +0100
Message-ID: <20261228082458.97820-1-pepe.schlehofer@gmail.com>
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

ATOMIC_FETCH_OP() creates the 64-bit functions too, but it always keeps
the old value in an int. Clang sign extends it with a sll instruction,
so the upper 32 bits are lost. GCC 14 returns the whole register, but it
assumes that the value fits into an int and optimizes the callers based
on that.

A 64-bit kernel built with either of them hits a BUG during boot when
CONFIG_ATOMIC64_SELFTEST is enabled. With Clang, the BPF interpreter
also returns wrong values for 64-bit atomics with BPF_FETCH, and
test_bpf fails.

Use the type from the parameter of the macro, as the other macros do.

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/include/asm/atomic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..9b246de2e2df 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -106,7 +106,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 static __inline__ type							\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
-	int temp, result;						\
+	type temp, result;						\
 									\
 	if (!kernel_uses_llsc) {					\
 		unsigned long flags;					\
-- 
2.54.0 (Apple Git-157)

