Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850768;
	b=5bOguQAtMIKy9zQuCgJgL0F53AZ5kPSgn5S8jR4jCa1DcneWaJSvyj0rG0dWI1tU4Ene
	 93RTebVvkyYbf34zeW+SUIuS95NE6+8aMIGA10aBGB21iGNVD9kFk7813IKQuvtviqqye
	 fgiYHdZE3Kzhhk5lneL0J4qCNa7Ab2UQEyS3lV1vtDn0v98wu4GNsHHte0S+S2jDvZP2S
	 sQKv50DM59uIuMv4D0rj9SSswRpPs/1Veng6U4QH7mwRcgXQysqyzpeIZaMqGcLQom4cG
	 ZUGUpuzeq9FQZNl5Hi9U+yUDNBFJ/ygNxk2DflJW1afziVzZP/K0CjlZayxo8XXspCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Psu/QICJtDL1baiG/Gem6dqrONu6Bq1HNwgzWxFQXBU=;
	b=YYLqMvnrk3aQ8rdszTWsrQNpVyT4tRVYmcBF4czX8cJd0anet1HYRQdWOr3e9uHat2AP
	 N6FRRUJ9q4BaEhDEQX0qrFP+GPom8naJCrrWVGdZUThfOkgW58fugxkoxS68+q2XUkzA7
	 B7B9GhuiVaNM6ZlgelB9pVr1eNbGOlI24F6XEXRH9yrJTH3ijBtK0AFap+9EwByQYuNFf
	 qr8bOR+v6DdjcsJGcDcC++dlNqEfz9cuye3OCDCmIaCcYTK3NCEotyi3Iz8lJsOBfJsbg
	 MFm7LrfOz6wCrVjgbaFhJENZE6KU/VlIqsPn+W45ey1Wm6JR2EubK0wm7SSc1Xtz/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QC1v/G/u";
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F35606A31A
	for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 10:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QC1v/G/u
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c59ac49e673so109350066b.1
        for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 02:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797850766; x=1798455566; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Psu/QICJtDL1baiG/Gem6dqrONu6Bq1HNwgzWxFQXBU=;
        b=QC1v/G/uGg+PVpaezo7cpf6EiDdt1FGqjolEHOwqKjeUv/c7gMZKzN+bwhKN2CNDVh
         VO6VOvYIEe2IbqmBG37CnI8QLgSGBwgr1kDw7O4Xx9WjQVDo7kwRReqVZjfTHALFeTML
         6bxoivrwChVdo28FBvX47J8nRVIMk/kh6GZLYEFB/3AEw+W9ZkCvsM0QpdQhO29AxPxN
         8nqXRYhtFQo1cHYqTk+PlbO4/xW5RM1yJVo1euP9rqcd47ev3AaqZyH1V+EM70SkPEag
         dRzBlojKu8ISymWbaow+ApTXllN7aNsG/CeAUdn6B0aF0NGeJUZMk+FRsUO7cR00IBkT
         /DfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850766; x=1798455566;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Psu/QICJtDL1baiG/Gem6dqrONu6Bq1HNwgzWxFQXBU=;
        b=N5ulDS8bhyZW5RYMnQJiOn7bfUcaIWpLP/PXU99ItqAYTeSrK+IE56OtTZskv11Cou
         31WxZjZCVlyW40DOLmSMPVjS63Wi5T+GH5ySTdho077CxqSR+0lvN8ZJ8jj8caW/wkd0
         2oF1FIK8bjICyPMV6IwGsm9us2J2JmjEfJ9FivTpXiVKLPUwqM+FhipvOiqkXLOi3HRL
         f8j9SJ3V6urVsyul6454xu3gpokFMzqBYQFpALS/030htT7T0ghE+O6Ax0/W5ZVy8gH7
         fG+YU3p747seQ8rhnQnuoiZ5I7/74WRezsF7GnEfNs4cuYNMdbUi7RW0tTR1peLfYJ1S
         /7tQ==
X-Forwarded-Encrypted: i=1; AL+hErFTqavL3ka02J3baxBFCs/L1vJxMBI3dDMY7MubTH0omHvkO3rtSU5UIEM67pg3c5z1treA@lists.linux.dev
X-Gm-Message-State: AB4q+uGMf7z4C30GqJWfDdj5BKZsEZv+nKiupAWOZstgqI6yISmmMV7G
	8mGBZTcmTvNsW8gU8s+7k2i1DI7qlWg4NHhCmSmB4SAijXYqt0bfQYkPEZRW83rcJ/j6AQ6/eWI
	owkphhg==
X-Received: from ejblo11.prod.google.com ([2002:a17:906:fa0b:b0:c56:ad0e:3eb2])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:2da9:b0:c4c:eb16:4014
 with SMTP id a640c23a62f3a-c599c2199b9mr449035166b.1.1797850765872; Mon, 21
 Dec 2026 02:59:25 -0800 (PST)
Date: Mon, 21 Dec 2026 10:59:19 +0000
In-Reply-To: <20261221105919.2322182-1-glider@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261221105919.2322182-1-glider@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221105919.2322182-3-glider@google.com>
Subject: [PATCH 2/2] entry: Always inline irqentry_exit_to_kernel_mode_preempt()
From: Alexander Potapenko <glider@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Andy Lutomirski <luto@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, Sven Schnelle <svens@linux.ibm.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, kasan-dev@googlegroups.com, 
	Alexander Potapenko <glider@google.com>, syzbot+23d7fcd204e3837866ff@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Commit 041aa7a85390 ("entry: Split preemption from
irqentry_exit_to_kernel_mode()") declared
irqentry_exit_to_kernel_mode_preempt() as static inline, whereas every
sibling helper in include/linux/irq-entry-common.h is static
__always_inline.

Under KMSAN, Clang emits an out-of-line instrumented copy called from
noinstr irqentry_exit(), which reads stale param_tls shadow for the
by-value irqentry_state_t argument and triggers
"KMSAN: uninit-value in irqentry_exit_to_kernel_mode_preempt" reports.

Mark irqentry_exit_to_kernel_mode_preempt() static __always_inline to
match its siblings.

Fixes: 041aa7a85390 ("entry: Split preemption from irqentry_exit_to_kernel_mode()")
Reported-by: syzbot+23d7fcd204e3837866ff@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69e4ee46.a00a0220.1bd0ca.0058.GAE@google.com/T/
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Signed-off-by: Alexander Potapenko <glider@google.com>
---
 include/linux/irq-entry-common.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/irq-entry-common.h b/include/linux/irq-entry-common.h
index d5a66f54d70b..c9c2d2eae5dd 100644
--- a/include/linux/irq-entry-common.h
+++ b/include/linux/irq-entry-common.h
@@ -443,8 +443,8 @@ static __always_inline irqentry_state_t irqentry_enter_from_kernel_mode(struct p
  * re-establish the tracing, lockdep and RCU state for returning to the
  * interrupted context.
  */
-static inline void irqentry_exit_to_kernel_mode_preempt(struct pt_regs *regs,
-							irqentry_state_t state)
+static __always_inline void irqentry_exit_to_kernel_mode_preempt(struct pt_regs *regs,
+								 irqentry_state_t state)
 {
 	if (regs_irqs_disabled(regs) || state.exit_rcu)
 		return;
