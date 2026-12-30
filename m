Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617560;
	b=zybfCd+XN4W5IovOGd3SxjAw4ACQy+oFPryJhwOq+/FtWpX1PAsurIxlNHIy6V+E0/RZ
	 Oy/c5PNGDnG6+sCze4un0h7G7EoY1LQuND/qqbvZ75B5cUE6zwghJSb+FMf7jC3FgbFWz
	 DzT1PWZ+Ff6h3Oi/AQA6epveCEfMYzWoCRE7HIZDRQKq9RsKdePva5DvRrVxweCIBRA/s
	 qh0oeDiS6BCWma6LeceGt7bi7+bCDNWVfEhFefX91ZTNOCxLMxlfoD6u/gpBbRQY7VZx0
	 ppryykK+SFfyiMZlNsnAZ2bip2K5V5WkMN1tbAYTEvI8RDp3Mvu8gKCL+Qojj18i25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
	b=oosgTt4Gjb3SIcjbiafe4wHT95MjFclf4tFU4/OwLG1tSbkJdqGwkXmkkL+ZjdI/t/jy
	 as1LWmU+Azmt+dlHP5aZfu1ImWnyYxW7kzL70nDPjdE0GNmnTeCehD+hTkVol6AlzHdQQ
	 ldPJL9gOrVoLS1LSZQxFpe7aEeA8yWkuPfG2b4RHBkERZF1ybZaULJz/vaoXmp1/evVqM
	 PF0dhOXOI3rszzVGzn/bQUvkvC9AEAq3WpxTaCyH91JIcz+2vtO1fIk68SvlFJsw0Mkcc
	 aFp4YkTtVm0L+zaEoeDreIeh8wudhHHSe/yW/DNPm6AkRtsE7eLISzGxVpK+3oci+vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRHE0koP;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E398606A691
	for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 07:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E398606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRHE0koP
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso45158775e9.3
        for <llvm@lists.linux.dev>; Tue, 29 Dec 2026 23:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617558; x=1799222358; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=MRHE0koP+Crp/s3NAN+wxtNHeLIA1IYqOeYGtDdp4CVOZZESe6tFj+7tkB7TcfKr59
         lQo0SIjxuHF3PKJO31/9ZXNl7ZbfJ34Mes7oc300HYQp2eFFn0kqo506qjSdrimFs095
         G3xmbr9A7fbIgXaNkUfAm3v7COyj+gcHgHKc7Kv8aUkFIVeKJ88ikatG9VQg6C4M7pLg
         xvym9jrpgsifxxjXq8hJUqPSKZwQgob088IT3dHoO6QMDiQyZNRIYg9dB+mYegoaQKZV
         GBAUBcklbWnc1DmR430tQiXIoQaNXNWp7oMLx/HO/mnPYSHCWBOGucGhPEshGvsSAzMU
         46WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617558; x=1799222358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR+1MCP3F2+zDw3eQ25WhAwEikrv2aa54Ls+SKtTKh4=;
        b=aXP4HDoEuRs1fckei+1OjLqYB6dGKlrJ50nr89v1KZNN/oLHiohEkbU9qUnJl7nq33
         rdoZeUhKg3+hkEFNDdsqDErogriUeZ9f+x1QnZ/Urm/kRD/C1Q6zHn2afFrkEBIC86OO
         Ti0LuAtqYuGv1U+ZHjKnlK0i94kO69tXhN9DdDWOVcmQFg6fpXfJa/H+e4FY1AeLaIeQ
         Bs/5jHJ1DRQLHFj12EEhsvg4PAyr/jrSovE3Q9WuZFRMo5W5WlcLboJTMPj6YZ2bWL+6
         L6RNne0t5rRg07Nok1wipgAjj/GBVf68TmA3J60s/BlzlRfLS/f9zEGTYFwsWWPTbEwv
         DS+A==
X-Forwarded-Encrypted: i=1; AL+hErG7eBmxNjGH8r1EEXAVu0CD22nRP2aEaLs/cttOyOI24jfmBS4oF77UxMfd8hZM9FNbXvIY@lists.linux.dev
X-Gm-Message-State: AB4q+uFeQkgtx88bHhuim0TvZmXl4LyhxYB3T1OpJUKP1h3VOBjTO+Lj
	9o8fzOMUx2EYYzghfTW8A1cV6iLUiHC9MlKW4oH1OoEewy/qz2Pbyv6Q
X-Gm-Gg: AZFdTZfDi08C03ieoJx/Ol8ChMYYAcBbd5saD0651ksrAoDBtbvfPbuPa/FmsUvOb/7
	Y4VK6/dKTEuLN4dCfmEcfGHG3qJEdvBDh5cDU4Va4nqbofOvbQ+YgD0yofEYZ2UI2HcNKn/fZnk
	SO0j6p7TSu9Qsp+HMGHNdzLS+Y9OgBgLJtrkPgNhwFadyaIK5fGDh/WpHPWps3upaWLAQgjM1Hn
	282od7TKWhyD+XwAKLrS1zI4BhvOtiSgpmLOKqpA1ly9rHG38BVlw2jIMTLV9Pvzl9KwxtqKiMJ
	EOlfX6AbAVMGW5JcLRZ0DCG7kMxQJ2t0O/USW0GWcSXnng/AK48P72mJBiXUnQRFjJv0z+s/jI8
	aIZquhWPXm1cWJ4Lly4UsdS69/04HtAIjvlU87ks4XaXaM9eHAWxllFJB/pygew1W7wbBRo/moo
	ts4qXAijgRKC7HhjRRp1oA5SLEqkxint62K9n7aBs0jXqBUJvWQso8QRIOCdMZJR/gwFaHoytUy
	1UMu+94n6fOUcil+TDDTujlpWKc1gW3kQ0Hq8ZQFBfK23wW4vGLIsOwAIMku7DYMMJbSYvMMaVa
	2Nk/Dkld4Pr9GH6St3fSCy4pcB+/DZE6+j6yL1ARLfLirGyAKAN7xnS3hmRhY3Qjhs6VzN5dLtt
	3xRsPA9kd7aJ3AE7Kw3zD6QCk3+KjgHlDvMPSokxFLXnYgNziid+DFQCpIXbIkRVG6nMdzOVYvB
	PHXKMhotVA/rIawMbBvX5PzcV8ot8VFkibaAdwu+lHaexsZpyAbRjOB2ivQszCmFjc+wb2CMouN
	ZM=
X-Received: by 2002:a05:6000:2282:b0:4f1:5b9e:926d with SMTP id ffacd0b85a97d-4f16a2e833emr12748108f8f.44.1798617558009;
        Tue, 29 Dec 2026 23:59:18 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] LoongArch: Sign extend the compare value in the other LL/SC loops
Date: Wed, 30 Dec 2026 08:59:14 +0100
Message-ID: <20261230075914.58767-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
References: <20261230075914.58767-1-pepe.schlehofer@gmail.com>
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

futex_atomic_cmpxchg_inatomic(), arch_atomic_fetch_add_unless() and
__cmpxchg_small() have the same problem. The compiler does not have to
sign extend the value that they compare with the result of ll.w.

For example, Clang 23 can generate wrong code for a cmpxchg() on a u8 in
the last byte of a word. The new value is then not stored when the old one
has the highest bit set. With GCC 16, arch_atomic_fetch_add_unless() can
add to a value that it should leave alone. I saw this only in a small
test, not in the kernels that I built.

RISC-V fixed futexes in the same way in commit 599c44cd21f4 ("riscv/futex:
sign extend compare value in atomic cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Fixes: 7153c3cbb5b9 ("LoongArch: Add misc common routines")
Fixes: 720dc7ab252b ("LoongArch: Add subword xchg/cmpxchg emulation")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/atomic.h  | 2 +-
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 arch/loongarch/include/asm/futex.h   | 2 +-
 3 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/include/asm/atomic.h b/arch/loongarch/include/asm/atomic.h
index 444b9ddcd004..27527385284b 100644
--- a/arch/loongarch/include/asm/atomic.h
+++ b/arch/loongarch/include/asm/atomic.h
@@ -60,7 +60,7 @@ static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 		"2:\n"
 		: [p]"=&r" (prev), [rc]"=&r" (rc),
 		  [c]"=ZB" (v->counter)
-		: [a]"r" (a), [u]"r" (u)
+		: [a]"r" (a), [u]"r" ((long)u)
 		: "memory");
 
 	return prev;
diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index ca082c64c8df..f18e54fac731 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -167,6 +167,10 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	 */
 	ptr32 = (volatile u32 *)((unsigned long)ptr & ~0x3);
 
+	/*
+	 * ll.w sign extends the value and bne compares the whole registers,
+	 * so mask and old need to be sign extended too.
+	 */
 	asm volatile (
 	"1:	ll.w		%0, %3		\n"
 	"	and		%1, %0, %z4	\n"
@@ -180,7 +184,7 @@ static inline unsigned int __cmpxchg_small(volatile void *ptr, unsigned int old,
 	__WEAK_LLSC_MB
 	"3:					\n"
 	: "=&r" (old32), "=&r" (temp), "=ZC" (*ptr32)
-	: "ZC" (*ptr32), "Jr" (mask), "Jr" (old), "Jr" (new)
+	: "ZC" (*ptr32), "Jr" ((long)(s32)mask), "Jr" ((long)(s32)old), "Jr" (new)
 	: "memory");
 
 	return (old32 & mask) >> shift;
diff --git a/arch/loongarch/include/asm/futex.h b/arch/loongarch/include/asm/futex.h
index 042ca4448e4d..1fab382ac788 100644
--- a/arch/loongarch/include/asm/futex.h
+++ b/arch/loongarch/include/asm/futex.h
@@ -83,7 +83,7 @@ futex_atomic_cmpxchg_inatomic(u32 *uval, u32 __user *uaddr, u32 oldval, u32 newv
 	_ASM_EXTABLE_UACCESS_ERR(1b, 3b, %0)
 	_ASM_EXTABLE_UACCESS_ERR(2b, 3b, %0)
 	: "+r" (ret), "=&r" (val), "=ZC" (*uaddr)
-	: "ZC" (*uaddr), "Jr" (oldval), "Jr" (newval)
+	: "ZC" (*uaddr), "Jr" ((long)(s32)oldval), "Jr" (newval)
 	: "memory", "t0");
 
 	*uval = val;
-- 
2.54.0 (Apple Git-157)

