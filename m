Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239881;
	b=JQoA8WiislTYd5L5uBxgqnRCeM6GY34BRU79R/uRUMh+ZYRIaFWG6CkbipHd3wAXhfgs
	 OWn6MkEzOTqTMhhNwnDwx658QXXB8F9OBt9N5N8yIwrU5SGEcpav/MxKjdy3MhS7DtN27
	 uKNNGfijXayo4kY6tPJoQCz8YhM9K+Xvc9PAprcLIzoZoxj+Y8CSnSNr20FCqG45B4i9F
	 RtJp7c+oxLgO0PuV7XJJESVaGfz0RBafiVkVvtjlHER778LqEl7NAUzwZA75J7f/c5UKO
	 D5ldnaUpmPq+h74iuYlwtI7wng+o/BIZp67Y8Ub2ONATxTejNXQfqrC5GuOVtWWqhrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tR2CAhuBSOobvVSZedH6LDtOptsCFj9icKt8MuvxTd4=;
	b=TbttEkkT5hw8HwgeS8ySXW7epANEVyW2YhyX5t4y5IkbS6caKKqlJp4ZLhdIToDDwVyW
	 1fU4shyCJx3F9rxkIlWanaPFQ2plKTJYol30I10TPZWnwOdZtdtGXHJ16dQ1D9GboM4JJ
	 f8YU+I1QHHBQWEKrUfr9+s6nZtNjhBkPgAtodgY7QaUDDQ0Ur9wKh8jH5TKC5+SiqKpEe
	 /kNdvchvYBWACtuuTvL0IMqt27ZMjTfYbv5/5qssgx/beMaDYZrYykkV11oE5lefUA562
	 Up7PIoItkPSoNf1icJSkqc42oYy3mN7YuoWH7X7AszpzcDgsDAN1CZGxZmi+25DyaAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d4I50UyJ;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06426606A32C
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 19:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06426606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d4I50UyJ
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-154e9d2d94fso4952470c88.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 11:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239880; x=1796844680; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tR2CAhuBSOobvVSZedH6LDtOptsCFj9icKt8MuvxTd4=;
        b=d4I50UyJD1SBLn7K5zuIQZTjxTWz6ym3g878qnKzd7VChqua8CJX85IWAmVbLKpqFz
         D1SW8bFmFEed7xbOvsOE5SNgoMsSS/sw/HDUqV1+m56lPex8B8uO4EVF31LV6ycHyoGE
         9qWVfQ04qKEhpvJ6suhEOIQVITK5CbE+wG2q5TbZnUyh0jeC+WA+kQSqPDRTepnCTiFK
         SVDWjOguIF1zgDrE4l8WbijAitMAXZ1NuwuYJZaUkryXkFpmkTaAexK3EYzSu6X6xk2b
         wKxVk1NRnOPOoB6NNh1dglEBkGxhr+PrSdj0BCG/4DnrdFeyrG9LO5FHrZdBinvKbJHX
         +srQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239880; x=1796844680;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tR2CAhuBSOobvVSZedH6LDtOptsCFj9icKt8MuvxTd4=;
        b=bLo5xY0rUG9G6PZ6XePO6aVEyqpT8QCtsPiiGx2sN0pKzAnSVmwAkm0VqnSHS5xlDf
         IWz71bI6J4VACfejgmzYPSbFoPA1Vj1UVUxxWq01zjRfObXclNatRSc5wvbVH0m15H6S
         rT2Wzizc5WXGoDEJH1wwkZjLHPvL6qlclDEaKTNkvmj9gFiGJu+nM7/4Uo9Tx/6eo46I
         4hdJtStGYAIxgzyKsOmrzCcj6N2QADluRjz2pNyLqvG3QgKdAh9OFfDWwvpW5UmPy0SQ
         1VET/X5yf6uS+FgRZVDxcrZ5HL0mq7Hmf4evxy/vA92ViU4yUuvwdLPp6ou56ykZFAT+
         dNzA==
X-Forwarded-Encrypted: i=1; AL+hErH9EeYeEtLPoQwV66/AtydnNaxQGMG4NqptHhHsc6wFgEWIrEPZc/QxBVPamPDPo1ijmXBP@lists.linux.dev
X-Gm-Message-State: APuU4Z8lrXVt3UUDPcn+W+mUX9Xotvr4nChpo8dK4yls1+kSEGC73Xs0
	kqQPYv2i2Lmcj6N9cmnHHMAUofq1c9hPd2e1p2NDhPrG5R/qNgEssKXRUpmPUcsP/3kJn3/VHgM
	t1D0ptQ==
X-Received: from dlae21.prod.google.com ([2002:a05:701b:2315:b0:1b5:aa96:54c7])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:42d1:20b0:1af:d88f:fc51
 with SMTP id a92af1059eb24-1b5568edb1dmr44717549c88.30.1796239879761; Wed, 02
 Dec 2026 11:31:19 -0800 (PST)
Date: Wed,  2 Dec 2026 19:31:15 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202193116.982004-1-weihsu@google.com>
Subject: [PATCH v2] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Prasanna Kumar T S M <ptsm@linux.microsoft.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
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

Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) before the
call_with_stack() pc check (call_with_stack() always keeps fp 4-byte
aligned on both Clang and GCC), and tighten the Clang upper bound to
fp > high - 8 so both *(fp) and *(fp + 4) stay strictly within
[low, high).

Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kernels")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Move the !IS_ALIGNED(fp, 4) check before the call_with_stack() pc check
  with its own comment (per Nick Desaulniers). Dropped Prasanna's v1
  Reviewed-by due to the control-flow reorder.
- Add Cc: stable@vger.kernel.org (per Nick Desaulniers).
- Verified call_with_stack() in arch/arm/lib/call_with_stack.S maintains
  4-byte fp alignment on both Clang and GCC.
- Will submit to Russell King's ARM patch tracker after list review.

Link to v1: https://lore.kernel.org/all/20261130232454.176395-1-weihsu@google.com/

 arch/arm/kernel/stacktrace.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
index 620aa82e3..dae8ac614 100644
--- a/arch/arm/kernel/stacktrace.c
+++ b/arch/arm/kernel/stacktrace.c
@@ -50,6 +50,10 @@ static int frame_pointer_check(struct stackframe *frame)
 	unsigned long fp = frame->fp;
 	unsigned long pc = frame->pc;
 
+	/* check current frame pointer is 4-byte aligned */
+	if (!IS_ALIGNED(fp, 4))
+		return -EINVAL;
+
 	/*
 	 * call_with_stack() is the only place we allow SP to jump from one
 	 * stack to another, with FP and SP pointing to different stacks,
@@ -65,7 +69,7 @@ static int frame_pointer_check(struct stackframe *frame)
 
 	/* check current frame pointer is within bounds */
 #ifdef CONFIG_CC_IS_CLANG
-	if (fp < low + 4 || fp > high - 4)
+	if (fp < low + 4 || fp > high - 8)
 		return -EINVAL;
 #else
 	if (fp < low + 12 || fp > high - 4)
-- 
2.56.1.915.g69d5ec7298-goog

