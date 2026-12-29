Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584205;
	b=EpSUz1FNaVwYNRrHnGYiToQaPK3dfQP7qi5FmvIZG94yQls+JElTUP0yAAZDksdqgKuB
	 KlDhMl0AweyNB1oy/UQEx3Fy1fzeZwDLDHm7IFOHrLmQLRAIWVR0L58iOTNCVFRNxhweR
	 UstI9y3SQU5lEBHndUJvLXdSll/sM6hRR14IT+WO8AsFX0gJ5HOchRhJjHNsYME2Tdbiv
	 Z3ZpFhZP1y7ddK7ajyxgtQYrWS0JjairxO4pt9JTFdZhSVoJXCy0n6/mB27PTx4kkm70w
	 wHn1RTppZexgy8kMUfF8RoACpTnWopKVP7Y0741xhLK+vJxD24bngvJTgyODNO7DqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
	b=h16nnfBUcW+bNFFIXc7TUJSokZPSRaLzrZS99yVEWJs2Z68nTUogpYo+fTh8ktklD1kJ
	 7pnc/jeGQNWTX0/kRecglb5DvG79wS8Gl5AeZhLO0DdwQeUcMt0ZPYqxIWu+npn5g9T+6
	 slLTgV4CSWCX5+WcbMMHosJLtP7uQOp9BrXctA7TXgTgOZwlU26ZgiTjuO+z7cciuRpsD
	 W8psOOfiA5WYmW83djwqnPMY7+k5LMg/wuSJlDtTlDyoSsPnVTnoB7Un2o2lZLDzDWjF3
	 TYkw8IwYWmbc6KHuQgdv+BXDKWefSDevYKS8RA8q8jZhZJmY/hfWtQBCVJRnWuNOJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vyx+60KR;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A19606A685
	for <llvm@lists.linux.dev>; Tue, 29 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A19606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vyx+60KR
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso107686066b.3
        for <llvm@lists.linux.dev>; Tue, 29 Dec 2026 14:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584203; x=1799189003; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=Vyx+60KR5UkJSK/553yj3DC9cBHaEaCJ7aMUnOHFKs/oXZF/b78d2r8U+Rx8a++oth
         r7lSe90bAY8fm5/1PKnbv/ONiG8LZjPfc9+f45tKIQ4gsNNRdlLb/0nfdOZk92Rb7ELz
         GMD3BzMbb4Nbb6ffmOotaF1Rlw222wu3wQvWaCWpEnYBsmyK0wPLoIgQqqVz9YvcuQfF
         Rj0rYZTpATFAFTYS9B59OekpUylB0L2H6GuyxI/4Zr5sy/EHBr0148ilLQbZVXkDjb5m
         X1domJrmE2YpmWUlWNgI6EMrvdcF1PZfUcOakbTPueVAwEM/V0lmaEcqwNlqi2vjZyW1
         pHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584203; x=1799189003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=0wAcm1xDwdZ7Y1vjHGMi04PhhKD1RPdGsu78CzrHNoBYjXugSLUXclG0Zy5390YGwB
         iLEy81EJAfGlRADCzIH0KaVYDYyyWY7Jah9RKgwr2b3a2kirKt6cHaE9UTMFTE471PfF
         MvCE9t30Ncihu0e1kOpqoGioEKFoBwL8GxtA1KRoVjPTCIDkHjzrvSLNSi8HMAklxhUn
         4GalzXCK04vD3/I4ZIbalRqaZ2LKiu8sSkp74VLgDK8H2F1zPE0YEFCI2A5OVTT7LFeV
         BTM4Oe84h1x5BmFdx85qlf08OHx7Op/xvx0FZxIqLWObli8R8YVSszXOcDsFY2rbs9Mx
         fCyw==
X-Forwarded-Encrypted: i=1; AL+hErHO3l7LwrwoA3okQds0WHjEzEKe4Yfgr+tecVYPcSCyvOzlJX6Sv0cwsFqFljCv7V6efO+9@lists.linux.dev
X-Gm-Message-State: AB4q+uHar8SA9dRBAFYAH0uAoLzV//e0zu7ZjUt9wzAYp5aDqPMflVSp
	4BfMzk4Xk1d57fwj15PbohcyrphnaMB3xmW8/5Al7YsSxDwJziJj+zTc
X-Gm-Gg: AZFdTZeGlYG9xVnCRSAmAmmBeNlw0D/JEhquraeQ4DzOnjUEm5iYdFN93aFQBBUpnN+
	LQcjaOuXrvRidE0JQAc37GmAxJy+t9+oi9WDTLZez1Q7+2dYkOAWUgciAJPcI+TNk2wIKi63mHy
	D4amky3NWGb3IhYWzPIDWu8Wz0aL2Av/F3JWJI6vPRnZxkHXjssTBisMSAvG3xYXPjSZlDzvCpy
	CkGDbiXjApW1cikmghRKi5SRv1ELLLLB2rQ7u5lEJaUDi0dNQoVxSzoBVfLHrP/W4q3Pi5r4CpB
	8Uxiq1bLRJnV9KLspAiu8f64F53qqzmI9SZ7Vaw1U/awTgVLXjlRV2lrSXwjI9G8qcW6dB+WF6e
	ecN3sWXi5bS8qfLZJO3CoXX/mmjAZ7yZoJ3J9RCaw7qKhmetd0bvJxStC7oZXLc6A/zl+eCGSIC
	G239xWAmMmUHO2YOkNAszahPjvDafEb30NcD2CLoLUxsVzXJ6Of9CGfDvtKbxV9Sj4rY9lFtHiB
	WnHuIJMhc6edbRttGoslZP1NAKiE0QyQhLKJmeq/wo1Sh8O+vfBkDtsHHBbD012VMpuWoX8tYfm
	7N+/wbXlTp0A0STKx1p06bZ+k7yxLI7o360jCPy5gQld5rc2KmHA8mzK4V+VYvgf2lxjkVa22dD
	MsEtIPByc4mCFclS5qMkF3UwoYOIMhbQld2Jis/OEDsxop3jylO7KwYn2YiAvA3DtEk34/PBXQB
	PtcgmLfmazJXEdgLfyeo3qf0PHPLttImMr0/IDwLG8
X-Received: by 2002:a17:907:b41d:b0:c59:a8e0:5280 with SMTP id a640c23a62f3a-c59ea82a182mr1305046566b.32.1798584202818;
        Tue, 29 Dec 2026 14:43:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm919317666b.50.2026.12.29.14.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: tsbogend@alpha.franken.de,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org
Cc: mic@digikod.net,
	bpf@vger.kernel.org,
	paulburton@kernel.org,
	will@kernel.org,
	peterz@infradead.org,
	boqun@kernel.org,
	mark.rutland@arm.com,
	gary@garyguo.net,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix truncated return value of atomic64_fetch_*()
Date: Wed, 30 Dec 2026 01:43:15 +0300
Message-Id: <20261229224315.1656672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On a mips64 kernel built with clang 20, Landlock domain IDs are wrong and
its KUnit tests fail. The IDs start at 2^32 plus a random value, but the
audit log shows, for example, domain=ffffffffac68650f. All IDs seen there
in three boots were sign-extended 32-bit values. Over six boots, 3 to 6 of
the 12 landlock_id tests failed; the number varies because the tests use
random start values.

ATOMIC_FETCH_OP() declares its temporaries as int also when it generates
the atomic64 functions, so atomic64_fetch_{add,sub,and,or,xor}() return
only the low 32 bits of the old value, sign extended. The value in memory
is correct. ATOMIC_OP_RETURN() uses the right type.

clang emits a sll for the conversion, which drops the high word. GCC 10
happens to return the full register there: with the same config the tests
pass and the IDs are correct. But GCC assumes the range of an int as well,
and folds a comparison of the result with 2^32 to false. The path without
LL/SC truncates with both compilers.

Use the type passed to the macro.

Found using my test setup and fixed with AI assistance (Claude).
With the fix, all 12 tests pass and the IDs are above 2^32 in three boots,
with both compilers. The interpreter uses these functions for BPF_ATOMIC as
well: with clang, 2160 cases of a BPF test of the 64-bit fetch operations
returned a wrong value before, and none after. All tests were run under
qemu-system-mips64el (malta).

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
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
2.34.1

