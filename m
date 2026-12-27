Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798403028;
	b=IIkop0mAzuem4+mNR+NopylKJEH/KvLL8gjmnk66SmqSDx31JtY2qoZXvGDyPwAMy3/q
	 +5qTIrH5S8O2ffAPT0V2SPZbZr9MXm5GMgN3uC5zvmI5t1GJDGPiZZ1gQhz4468nyU8hD
	 jhAtKiNpZJYQOTb72VUo4yMLAPPfgAEx2KSxjEluptCcLkiHIepv2iizxjSPCAK0siyzM
	 pvGCUxCbvdqj7YdVw4Xk3EwGWVLX8HvxxUINaNNjvTMn0u/TdjPFSi2A3LUy9bdP4g1vv
	 2K94J2qvZrTw90N2vZ2SyXoa+dJgmukTKBHTXu/3xJInZIYKRURs9BkyiUiXEinLMEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403028;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6U8XrOr51ZWDsOzq5fhgeygYgue3dPulfGvCJ4v70O8=;
	b=zHszpQbwuH6AuR5HL9V8AUifo4cc1Sg3TMhLevGSHVlFPuUk84I/S3KLeHple+SDW+TK
	 SzWa3gctxM4j0g91iCnKLxMv9aF7Q+doYWfJawibR09nHimEBFCy8msHeoOYT47oH4Roy
	 lE/vNwJYICn7SJ9KwtP0v609Qy45PEQ06O+6b6n6vKhUNPCphLSmveL4u+LgsQsyrLWff
	 9njtGSbSjcRUIcy8gMVnh/ocHuC4BG9LXEcJiCEB4E+clrbvAAlFc524OLD6pfbmdUmvg
	 6qsVHRRDgT9R4w5K/pN8dR1WYiSeQemwQYeQg3o+74Xd7An2DIVYOrM+e/Xjm5xKLQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIymaySh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D23606A32C;
	Sun, 27 Dec 2026 20:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIymaySh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798403028;
	b=FTpkrKsgDtR1KX6hAbdQjeKVDda8UvyWbvwaGNzXYoEE1FvG0zhUSu+sqOjjVif64/lF
	 dwTpLd56CM3f0y7Dgoa57CkJCpqgbWpHTRN5yUMfIweOE9HweamXLqQRzAAd/XzBUpnEM
	 UBJJ3dcHZgbaEbjfQccIyzZ/f0lEk0WxqhO9MY2OFv4yYmi9mUJyG7EV6WMlg4meO/MEc
	 q6wM3bkW6jIyRUIO1hZGQcGtdTbbqHvYq2/xTKETT3Dikg0NBHRjspP55UCgqr++BWOwT
	 Ma2rnc6cQS6voMIS2EFCFNm2mJ2BsH1T4zul5ZBu9snJmE2EO/Dh4eX1/ojHilJHhYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798403028;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6U8XrOr51ZWDsOzq5fhgeygYgue3dPulfGvCJ4v70O8=;
	b=sbqSqcOQSSyFraHPEaPuhHgq40vwSFpeF+Av8Ez5aJ1ouC/pDYiQGQyJ+6vIHJCFpxQz
	 ElKmUJS5yigcc2Ydo5lyH0w08NrOiQH3VGEsD+V+6I8mfWEOQHzvb84WHzkLB6P0OdQCv
	 aga/1njFSRfsTtQ7FgyteJIKhvp84tEjNNaOva5emOdOg/aH9m/5w3cFzTWpupqkaRo9z
	 UzqMUz2JO+wX1x5QmD03EP3UPudDznlX20telcDwrUlEMo63Ml9fpmzcoHJkrrcjv55Sy
	 wMdobOai1QLaxtp5R9Up9GBfUQM49u7Bt5+IMtyY1qsXEcIgRuRRKYDTy8CDI4rv8sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B71A51F000DD;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798403028;
	bh=6U8XrOr51ZWDsOzq5fhgeygYgue3dPulfGvCJ4v70O8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jIymayShL2efYgcoPAJ50CqDzYDcfOvUbGLT9TtoCUtnOQND5l1JBm2oQ/Y4qkrs/
	 y5iXOf7KtZbq82+8du0QaxkIom9M/7hmte7NoDN0HV3cqquRCGNwXu3iYKoMc53m5H
	 vNiciCZFCyYAxZHomijXy9DMa8Rf38wgOcJ+mlwQfeuyZE0/2odLXR/qXt3GIpDE5Y
	 4M1NHp3XDy6U/Par3T7aFvI9hzdYclN+RUqVYq1fLWkPtadBR2w81tbu2e6n8XNzL2
	 r8kvss/yaZXG+7NjbQXb2HiUXeUZWpFdVG5J5M1LD2M+4FgWFHDSsIpBEW6LpGThX/
	 RCZ9fNVMPD6vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42BB3581C4;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 13:23:46 -0700
Subject: [PATCH v2 3/3] dyndbg: bypass %pV in __dynamic_pr_debug() fast
 path
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-dd-rc0-v2-3-6bb93d685fe7@gmail.com>
References: <20261227-dd-rc0-v2-0-6bb93d685fe7@gmail.com>
In-Reply-To: <20261227-dd-rc0-v2-0-6bb93d685fe7@gmail.com>
To: Jason Baron <jbaron@akamai.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Jason Wessel <jason.wessel@windriver.com>, 
 Daniel Thompson <danielt@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>, printk@lists.linux.dev, 
 kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798403026; l=2455;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=bUiUDml+lWepQWO4vgPRQMqgiK/b5/PCt0LCfkyPz+4=;
 b=a+RFH7qwgXbDv1mTSyUVx2z9SdWGxSwS8XRXwK34Q5X4Q+Z6AulFWEgIb80kpqsE+2SLHE9xI
 Q7aeApCY2fMCjrgTgRIq4IA2aIhvSf7rYCDJZmEZ3XjSg3uaw1itsay
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

On x86_64 with CONFIG_INIT_STACK_ALL_ZERO=y, dropping struct va_format
from the __dynamic_pr_debug() fast path cuts its stack frame from 96 B
to 80 B (-16 B) and skips the nested %pV vsnprintf() pass.

When _DPRINTK_FLAGS_INCL_ANY is clear, call
vprintk_emit(0, LOGLEVEL_DEBUG, NULL, fmt, args) directly instead of
formatting through printk(KERN_DEBUG "%pV", &vaf).

Under CONFIG_KGDB_KDB, guard the direct vprintk_emit() call with
kdb_trap_printk && kdb_printf_cpu < 0 (matching vprintk() in
kernel/printk/printk_safe.c) so unprefixed pr_debug() calls still route
through printk() -> vkdb_printf() instead of bypassing kdb capture or
risking a console lock deadlock while secondary CPUs are stopped.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
v2:
- Add CONFIG_KGDB_KDB guard matching vprintk() so unprefixed pr_debug()
  calls do not bypass kdb printk trapping (Sashiko v1 review).
- Build on the preceding commit which already moved buf[PREFIX_SIZE] into
  __dynamic_pr_debug_prefix().
---
 lib/dynamic_debug.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
index fab25b9ce7be..549814a6fef5 100644
--- a/lib/dynamic_debug.c
+++ b/lib/dynamic_debug.c
@@ -36,6 +36,7 @@
 #include <linux/sched.h>
 #include <linux/device.h>
 #include <linux/netdevice.h>
+#include <linux/kdb.h>
 
 #include <rdma/ib_verbs.h>
 
@@ -918,23 +919,30 @@ static noinline void __dynamic_pr_debug_prefix(struct _ddebug *descriptor,
 	       __dynamic_emit_prefix(descriptor, buf), &vaf);
 }
 
+static inline bool dyndbg_kdb_trapping(void)
+{
+#ifdef CONFIG_KGDB_KDB
+	/* Keep kdb printk trapping intact via printk() -> vprintk(). */
+	return unlikely(kdb_trap_printk && kdb_printf_cpu < 0);
+#else
+	return false;
+#endif
+}
+
 void __dynamic_pr_debug(struct _ddebug *descriptor, const char *fmt, ...)
 {
 	va_list args;
-	struct va_format vaf;
 
 	BUG_ON(!descriptor);
 	BUG_ON(!fmt);
 
 	va_start(args, fmt);
 
-	if (likely(!(descriptor->flags & _DPRINTK_FLAGS_INCL_ANY))) {
-		vaf.fmt = fmt;
-		vaf.va = &args;
-		printk(KERN_DEBUG "%pV", &vaf);
-	} else {
+	if (likely(!(descriptor->flags & _DPRINTK_FLAGS_INCL_ANY)) &&
+	    !dyndbg_kdb_trapping())
+		vprintk_emit(0, LOGLEVEL_DEBUG, NULL, fmt, args);
+	else
 		__dynamic_pr_debug_prefix(descriptor, fmt, &args);
-	}
 
 	va_end(args);
 }

-- 
2.56.1


