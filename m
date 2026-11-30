Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081102;
	b=PLDTYtqAqRTu4zosC6vyRYPnr1AnZggXEa2BeC+ESKpLJNBzaMsSLVX7JybcAKDg9aaw
	 DZIbYwrYCUbvIhEUrod3+88lnNU+r+LpPw3YSgac+5UcDH0azbydQe4NSQpAfGkhWfch1
	 rJ9RoUjqtJhF3vaEFyb0JljtnqgJcQqXrGv+UXBnHInRUXh4soMlz6UQV5q8eYbFXmIzz
	 tguakDhqDrQMbSrxB398CzIbCjCANYXu4BdQotM8yKXYEpU0LiZs4G0MnuA0eT38xR/bb
	 pLQYWDRNXdTyb2EOl2W1QSwcpgo33QLOvLuyoKqxFoDiM4RgfXzPu8yzMh6MIS87L8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
	b=XolzJkBU00WRbxP8P7XVkBAOx83diMjrNXvp39/LFGNywm13tO+CqVpIPiQjYgfb+OeH
	 A0TnAtqf01QrpGPeRMNB+lw0pHQlsChckv9q77K+IQcTBX06xCRNHMV4AxNCYJW27CwUV
	 8DG3R+gHL4MT5UVOaD6FDuIAE1ER5HCeU/zEvzAlwJ7Ffl7Mi+Z43Ex8bYCA8IIAKCw5Z
	 WV5GJpXjlHqcqH2ZeIgOiQvxh+x51Xmc7HeszpC9CqJzTN0rbnGcoqRHYNh6y6jsozvO2
	 6vSB25BQZMY2no8FrBzNLdp2SPIGiV0Vzj5pKvAE43xxxGei4FuPluT0E7LgiAKlvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGASDusn;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0B7606A334
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 23:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0B7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGASDusn
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so16123690eec.1
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 15:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796081100; x=1796685900; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
        b=MGASDusnuNqBwxpISNWolEeftmU85MagZIi0MDsyOKp6nkAjJJ859ohOqejRNYTeu3
         QhTY9ikrO8mSMWhgHXSwuPt9XCeukwwekeR9ypx5IKlznEf+hq5eER/gW4eF1a8xtBce
         ikOyp3lNKqgh6GP7C6mOnbyeqySadWjI58mVjM3+eE9FsPFBZojGxqKYUv2E7YvOtf49
         MqV6/V4AJ+EpeH7mJpkhGFuMTcxV3pIuFhsbrHFgssJck6iY+FNzPdAcT0mBl00xVvlY
         kbiwWYYdKL7eE5yfw9xJQJ5HJIdyQezKp7zsKQdpgLaOX+QHmWxQRukA2t0zar8OcfV4
         Phfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081100; x=1796685900;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
        b=HdIYDOhw5tcpX3lnnu3ya0p9nK/aQw6YVb9qVXRWEj0gDZ1NmJcEgs9BAgQ+q3gEQr
         QNXq5PXV3gm5ja7AS4LgNQrpryMQIPt2f3sKWfkDiw5H3c6beyC9jbItpzNnGBbVqzim
         7sR6hJ8zdGb11yyUXFrK+OQYA1mDa1QJ0VCjXLI6pq6zZCzYm+jUcNMqyjci/JGY9NJW
         m9qN3dK/jgR1+KVdEOQ9ZkTxyGQ278XGVz/S6ljeg5Fq0YMmcB+solF1+pbyDTvDFBZ9
         mndTawx3oZh/1eEexQpMKgI/zYtcoZXTyNC5gmk4oehFO//vEO0p/Wzqps2djhPsB3p8
         L50A==
X-Forwarded-Encrypted: i=1; AL+hErGwQWpsbcYVyL2Oq7+ts/RTwd/vbvdPkHXauyaI4Fjv9JOO7CxZdtLI68hzhAWJ/GNInWmu@lists.linux.dev
X-Gm-Message-State: APuU4Z+Uxnmwj1/zuFvgKj01HHGrQNkSP8hMcKqE3DQtdLSxBvqnFiIT
	1vDSQm3zyRv94+xBrmYAeNJO3JnQ3pS3HjxwNHusFtXqsy0Gb411gCegDJqh94hSrskNmP5x1JY
	6Oe0RZw==
X-Received: from dyp12.prod.google.com ([2002:a05:693c:65cc:b0:381:fb4c:34e1])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:62d4:b0:386:ad86:21a9
 with SMTP id 5a478bee46e88-386ad862c8emr24383989eec.13.1796081099598; Mon, 30
 Nov 2026 15:24:59 -0800 (PST)
Date: Mon, 30 Nov 2026 23:24:54 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130232454.176395-1-weihsu@google.com>
Subject: [PATCH] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>
Content-Type: text/plain; charset="UTF-8"

When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
(CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
bytes [fp, fp + 7].

However, frame_pointer_check() copied the GCC upper-bound check
(fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4).
It also does not verify 4-byte alignment of fp.

With CONFIG_VMAP_STACK=y, if an interrupt or lockdep trace_hardirqs_on()
unwinds through hand-written assembly that uses r11 (fp) as a scratch
pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
VMAP_STACK guard page:

  Unable to handle kernel paging request at virtual address f554c000
  Internal error: Oops: 207 [#1] SMP ARM
  PC is at walk_stackframe+0x11c/0x17c
   walk_stackframe from return_address+0x6c/0xa8
   return_address from trace_hardirqs_on+0x158/0x1e8
   trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500

Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) and tighten the
Clang upper bound to fp > high - 8 so both *(fp) and *(fp + 4) stay
strictly within [low, high).

Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kernels")
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/kernel/stacktrace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
index 620aa82e3bdd..3cbab5286f10 100644
--- a/arch/arm/kernel/stacktrace.c
+++ b/arch/arm/kernel/stacktrace.c
@@ -64,8 +64,10 @@ static int frame_pointer_check(struct stackframe *frame)
 	high = ALIGN(low, THREAD_SIZE);
 
 	/* check current frame pointer is within bounds */
+	if (!IS_ALIGNED(fp, 4))
+		return -EINVAL;
 #ifdef CONFIG_CC_IS_CLANG
-	if (fp < low + 4 || fp > high - 4)
+	if (fp < low + 4 || fp > high - 8)
 		return -EINVAL;
 #else
 	if (fp < low + 12 || fp > high - 4)
-- 
2.56.1.839.g22a8290db9-goog

