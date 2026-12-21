Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850766;
	b=fFDuBj++JXA95rzGqEqPBhWsA1kOkbQg3mN63ybXvTpnh2brs7FgcIOaLA16aPwO9dKH
	 h+gLQNWZ6vSsI2hSb0ZJs8o2nMQnBaAg/IqeZWtX0+CiwK0fINncXIB0op0WjRmTvkFYg
	 k4nMXbWKY7IvILW3pJfGLfZvMiSIqwxJTpGoN7tbr864MKEnhnM4EJPlvZESOw2SwBPxe
	 mo85S9rU52Okp7hZHEEQEu+eLUSbeV8KCCvtuDDTFBfJvPJrougiV4yO4MGWr4hZ7N2Si
	 8OFEp7ON/hAB0mvmteu8IDGxySJH8BPJOovcwxP3vWlxo5I5RtAS1RC4hBL8S2Q3Q7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=X0oQQC02MOzglA8Vuk+NlFT9apvLFnCHZxZEEPlgLsM=;
	b=4Lw4uf8mDwYDbrB7ABvO+uWcbnZipDD4QyGdgWDprZWWi/hmwbzS0TbRZUq3DUTGHzy2
	 8AFePyaulD8frvoevCmTeD1uTi8pNmOg+XH9zUfJ2sl7rbv5TQOk7CKtvdMswp3sP3KrX
	 NOghRgXVpBUUxznogyA8J0i+Z5RC1Ubhvg5O/GbmKkCcBveTgMiaYIC2Y9JzCqXmTNJHb
	 PW9rOmVcNwHfbZPKNYrburb5wH+sF4DEnt2aOA/+0a/btxVSCps+XvPhYpiqqK8h+QFd9
	 Ngz1Y5E0chqVMwRvAjdxHyCdH+x9Jjie1SrPp6Oclq6JbksN/w6Z0kRoYtMClaORruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DDf3b0Do;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076A6606A680
	for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 10:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 076A6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DDf3b0Do
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so55511835e9.3
        for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 02:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797850764; x=1798455564; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0oQQC02MOzglA8Vuk+NlFT9apvLFnCHZxZEEPlgLsM=;
        b=DDf3b0Do1vbPFWYymnzoXTcBq3vsTFJ7TnvE4knFegDLzmoWY+qh2Yp8d3mwQ0doNN
         pnxA++0KZ75KPhRusdX8QDd81ldeAh6aSA2MpM1vPxggA9RmdzVx/NHVXGL0ps7dJD9m
         IQp/cf/f0IjmZNrvzF/MvRQ+0zlXwkpWK5sbSIeaFon1tl+fbsK4+xj2WxxlcvcceY0t
         fdmfBOQ22QQPZnby4kV198zT3bgo/EkRdW3yvS1qsznn5ATrsHRUQYcBzApJB5YQKOxC
         zsuZSYc6QOttDHQ6rHEs5W54FdzY7Fb47m7kOJFVctll7Ol/bXWXepE91HbchlWun8YP
         vJTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850764; x=1798455564;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0oQQC02MOzglA8Vuk+NlFT9apvLFnCHZxZEEPlgLsM=;
        b=O41tYh2SVNUsFlXzQ37sT7HdRapWy/ZISIHUVdiu9o7bnHPcYqZdimKhlng94Swm67
         g/w4kFybN/t8u+Noc0KM7GSXHFTal6kaDrhVJQurNzNXODhHfNCu8uXVVL/Op/QRF9uK
         N2QEN+8jTzh9EDOgmrb81hSSXo2EBMhiF2i7PcwQb6R3BKHosKjThZibtd5L2XaFMq28
         BTvp//0YudyPzW5jPLyTc+MvBllGPitW/zguhFP3gbpROufHx6TvXLRX5fMj79SmE9rz
         7eN/GuGApLZbKlCF9Sj5V+xPq4xfklFwZiKplj9VM3pTNO257tlk1qqBfOQNRruZVB6a
         wLXA==
X-Forwarded-Encrypted: i=1; AL+hErEdzm7JIiCo/Fi19tf2Vo3ZVcuX/8MpCS6LJhxhJfkoSQ7ZCsiqL4Cxn3CRblb0590J4pFV@lists.linux.dev
X-Gm-Message-State: AB4q+uFVgTgb3VVG0+PpVvm/FLBs1LgbRz17J8RBBiklGaCKdtqyDHHp
	dRmIMb0f5aOD0HRXeOEV+A/2x8A6cuOBaDu8e5iQc02gWBei9/U6wxIYtClwmIty0gCuAc4iwGt
	QdNPwGQ==
X-Received: from wmbgx1.prod.google.com ([2002:a05:600c:8581:b0:4bd:bb04:8236])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:6303:b0:4bd:b99b:cdc4
 with SMTP id 5b1f17b1804b1-4bdb99bd135mr75249655e9.2.1797850763873; Mon, 21
 Dec 2026 02:59:23 -0800 (PST)
Date: Mon, 21 Dec 2026 10:59:18 +0000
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
Message-ID: <20261221105919.2322182-2-glider@google.com>
Subject: [PATCH 1/2] entry: Do not force-inline exit_to_user_mode_loop()
From: Alexander Potapenko <glider@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Andy Lutomirski <luto@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, Sven Schnelle <svens@linux.ibm.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, kasan-dev@googlegroups.com, 
	Alexander Potapenko <glider@google.com>, syzbot+6c23bcc14437c2fecd4f@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Commit d68019471995 ("entry: Move exit to usermode functions to header
file") left a stray __always_inline on exit_to_user_mode_loop() in
kernel/entry/common.c, even though it is declared extern in
include/linux/irq-entry-common.h and called out of line everywhere else.

Because noinstr irqentry_exit() lives in the same translation unit, the
compiler inlines exit_to_user_mode_loop() (including rseq's
unsafe_put_user() -> kmsan_copy_to_user()) into .noinstr.text.
Inside a noinstr caller, KMSAN does not track stack shadow for
__put_user_size()'s temporary __x, causing boot-blocking
"KMSAN: kernel-infoleak in irqentry_exit" false positives.

Mark exit_to_user_mode_loop() noinline so irqentry_exit() calls it out
of line like every other caller.

Fixes: d68019471995 ("entry: Move exit to usermode functions to header file")
Reported-by: syzbot+6c23bcc14437c2fecd4f@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a57ede8.c96faac9.59e0.0009.GAE@google.com/T/
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Signed-off-by: Alexander Potapenko <glider@google.com>
---
 kernel/entry/common.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/entry/common.c b/kernel/entry/common.c
index e234b04373fe..c0dae41a5cf4 100644
--- a/kernel/entry/common.c
+++ b/kernel/entry/common.c
@@ -93,9 +93,11 @@ static __always_inline unsigned long __exit_to_user_mode_loop(struct pt_regs *re
  * exit_to_user_mode_loop - do any pending work before leaving to user space
  * @regs:	Pointer to pt_regs on entry stack
  * @ti_work:	TIF work flags as read by the caller
+ *
+ * Must not be inlined into noinstr callers such as irqentry_exit().
  */
-__always_inline unsigned long exit_to_user_mode_loop(struct pt_regs *regs,
-						     unsigned long ti_work)
+noinline unsigned long exit_to_user_mode_loop(struct pt_regs *regs,
+					      unsigned long ti_work)
 {
 	for (;;) {
 		ti_work = __exit_to_user_mode_loop(regs, ti_work);
