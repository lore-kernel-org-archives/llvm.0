Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617559;
	b=l0rBqJrmRxRtn5Y2zrvv4+a2E/cGHgCHFj9Cf6zjJdIQQFB/FMLbLNJ69irRh6TM8B5Z
	 MhZriI4wmLKfK1pNpW5oyel5KjKzlZQERIiGdR+Uj9YId4IYoYAXa2p9iIhXinUpLQcrz
	 SstN5wnKHHEvGMAHzixtB5w2C9es5C5Vq+8JqF7FsOxlOU/592GQGP5RNJ8tWW0x1T2w8
	 84kp3gw5c9Gc4a8Qvo1TaVlU6uHJsgoAtOS+39SkaPLFeQCx+JmYErPtX3JO5g7FX1yLd
	 A4PR5zGqI5K8Rxpm0eABZ4Yn4/XGpbrKTYOANJI9dvbw28eA8iutSj0kKdvTdNzEILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
	b=pisndBYyMqZuKcAEuXU8pIGSqdvK3jcG76PiEZXjYex5DrPoh7/3gNPyrXXLjwmQevxB
	 Fh0zjrJevTd03wWc5DKC6AVGEKtPiU7+b1Z/MWB+Y/RkuD6eT2H6Sfn7nGYdZzxgs40Vi
	 bp10rY3gT8MoY/9An8+a5hHyvV6+y12nyecXJZQq8HVoqitR1GxPZWOCMGkpZoLd8h48V
	 12CN8wRt4k2EJi7F/x+Bh01NLvAi+LvF/JG1Q61UKD7ebw10L7j3LxRoWyuZs++L4qFP1
	 Y5YeK3EuHdAlaVzxswhQ0CeQewaNEc1rnZ0nnT5So8pH9JGVNL5aRSPwT+i3p/4Spog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGiwNbS4;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22A0606A31F
	for <llvm@lists.linux.dev>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGiwNbS4
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso2565015f8f.2
        for <llvm@lists.linux.dev>; Tue, 29 Dec 2026 23:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617557; x=1799222357; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=IGiwNbS4w/eqywev/bAfmIccnWhUr/UuJb+z3TB4Xpwf9PpnlO1P7/7LXezEm9hbDh
         YO4mBbEKqdrwmCWvKJcnNidQ78CWOhmiVQnzEqzuw8aBRENv8nIRu24ZGiV54021hN12
         RX+s4vRe7GZoAndAPyOoHXuxyWVDXI9CkeFT3LKlnDfRSQ/y0o078wA1c4cmVr6nSt0P
         BuSmIyoFGy7ThAhjjxjJ5RUvbBcU/uC74HoarE/W0t7G+MjufTi1nBH88j9J8tjr2t/a
         hHUYQiTdZqxfqGI+4CtOO+BvQ+5XBFS+481NuMRkS2DEDz/6qzAP5CHPraEXf9scvivY
         dp1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617557; x=1799222357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tcTTEdm30AoUHmO5tDxvaBFFvRldcsyLjYxAsnaGuFE=;
        b=259tJdKHLE+UJ/OxKorAbcwGlMHaOU9JP7AN40lkRl62817qjpWySpVcQ4HagPnrOX
         SYo5ZdN4Qwoqkv+YEeGY+JkX7SMSLLO7F16zyP1aNe9Ewc2bSWrEsas9FMnl8DgPQZMl
         nE8mWGykU7xlNUYsubclhlbqfi58JodI/30KAyLhFbuDGiujg6vr84/+TuF91H/FkbUM
         EIHtsZclrCB4kT1QUb4EMjOLxECj5k/81cV6dZqaJxcmhqH/bSe9sjpIVUQDLVujhH4+
         vRWdrksWl9BwdomTUMB8x6FpwCIPDjpRB6N0alxOQhng4h9+0VlVLb+uEc6yJrlQZY+M
         kdjw==
X-Forwarded-Encrypted: i=1; AL+hErEQZkNumXz3h2gqJR20onbXIcdpWvbDVUX/kJBw9+bRYAy0YXo6G0uVvJOx2YxauOc/ARJk@lists.linux.dev
X-Gm-Message-State: AB4q+uHEP//Za+nNwmjTkOaPRWnnYg/sE77BXfARP/vltkvEfA6fq9XJ
	iQJJPM/FVu9kC0ShP0oCFJVyI3XxiV2ab4D2P61JXZu/efe7yajJXySi
X-Gm-Gg: AZFdTZfQqjEmv8E0VZgWqludna3ibZCvi/HVM7cAf+igUeW2Ha62gABiS5MmCXSJa+7
	l7/xCzKqmiVRnGAg7J8T4OkHKZrfKXGm2hO1mSEsZI+nvo4hpUQjfPVMJKfmMPqZdcaAXnnd9lk
	EI8DpfVSp3A8UGZQ6n67LpRRj6I61ePyGNbPaQJmBbbO2o1FJ/PA32qU2tk2e7zzdS1sjkX8t+q
	dPuuvXSMqJNf/kizFkcRnABKnnI3tJZ1q3rjfB1adSbQX42wxTeW2wBjqA+0g5fHN5GpJDRTRQN
	9HKrt6ctvgrpxTs0ubQLyh64XDGThoVBoM4aSOxifPeVaBx6aJhfnIj3Fvc+uER/rBIOkTbClQL
	G6FE7VJ49VqRPjL1cQ1wNJ1/WCf4NOupXn6nP1LqAZgzWDUE5ysfTZlq4Srj3CRa5qejBJk3J+4
	ptINHaCkXdMVUBdS1j3OQgXqRi9R/ctX2L9VmaKiNc/QbnQ8B1YpLRVBZF0kGXzdFi/boPKBfKm
	f1aReXmLEUTD+G4pnG90rKx3XCFE4uQx6jJvr3O4Pp1ZlBJ2OAsesW82uwNs94xR3msebv3lx7Z
	AGZURNWWvcTZf0ooVaBiwGiR0uhpZU14cUwMYyA4K8TWM6toa90SimyryRP1wFBdgbNBdQcvu8+
	/vs9/yOWwVb78UPXYxtObBKuS2IzO9XNf96uEsaMkSjOCOWNeHb35+prECkRNaVdnfPHf4mCJ8n
	NCsKg8LmlDX5HpvkUhc80shMgV/k9cjX68+zAEgyQNJ4uuM7I8ApNdnMj63SZILkvz4K7gRO193
	+w=
X-Received: by 2002:a5d:5f50:0:b0:4f1:5aa4:2c51 with SMTP id ffacd0b85a97d-4f15aa42f23mr22663889f8f.42.1798617557238;
        Tue, 29 Dec 2026 23:59:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm62188600f8f.24.2026.12.29.23.59.16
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
Subject: [PATCH 1/2] LoongArch: Sign extend the compare value in 32-bit cmpxchg()
Date: Wed, 30 Dec 2026 08:59:13 +0100
Message-ID: <20261230075914.58767-2-pepe.schlehofer@gmail.com>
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

ll.w sign extends the loaded value and bne compares the whole registers.
But the compiler does not have to sign extend a 32-bit argument of an
inline asm. Neither GCC 16 nor Clang 23 does it when the value is
truncated from a 64-bit register. When the upper half of the register
contains something else, cmpxchg() does not store the new value although
both values are the same. It still returns the old value, so the caller
thinks that it worked.

This happens in the BPF interpreter of a kernel built with Clang. A 32-bit
BPF_CMPXCHG never stores the new value there when the old one has the
highest bit set and the upper half of the register is zero.

Sign extend the value explicitly, as RISC-V does since commit 1898300abf35
("riscv/atomic: Do proper sign extension also for unsigned in
arch_cmpxchg").

Fixes: 5b0b14e550a0 ("LoongArch: Add atomic/locking headers")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/loongarch/include/asm/cmpxchg.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/include/asm/cmpxchg.h b/arch/loongarch/include/asm/cmpxchg.h
index 909f9274fe71..ca082c64c8df 100644
--- a/arch/loongarch/include/asm/cmpxchg.h
+++ b/arch/loongarch/include/asm/cmpxchg.h
@@ -195,8 +195,12 @@ __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new, unsigned int
 		return __cmpxchg_small(ptr, old, new, size);
 
 	case 4:
+		/*
+		 * ll.w sign extends the value and bne compares the whole
+		 * registers, so old needs to be sign extended too.
+		 */
 		return __cmpxchg_asm("ll.w", "sc.w", (volatile u32 *)ptr,
-				     (u32)old, new);
+				     (long)(s32)old, new);
 
 	case 8:
 		return __cmpxchg_asm("ll.d", "sc.d", (volatile u64 *)ptr,
-- 
2.54.0 (Apple Git-157)

