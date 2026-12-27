Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798403027;
	b=1aw13uMPFFxLkS8jwUfqZRQVkoSeFDUqbiM1IHPDx8EBggELHhRvl2gM2iZztA6Nyipu
	 YPss2RF42MIvqODhaDCX+I3ibZ6pgJXHLqSqZ1kkbh21q8ZUnWd9PwPfHvJZStbmo12GW
	 7TBc5rQXGP7G9wQLIayUpIokQedDXKLkiZl3ZVwFaaNv4dVzetmHrZoI1yAf7Tp67RywY
	 PVafT7/Io4yjDY5SAeV3IGdIJ5tZboZwbH8RII6bmALobDKOJRB3ZWUawi7Yh3IaeWJ/6
	 25oKrEnsMUoePkF5GxvZHNtFsX5V4Db3kv6/9qrXSXsh9iJKzaGeH/FYxO2O0IusE9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403027;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=l8yXzLZ4zjbhCTJAeI8Cwd9mmUHYnDlkJ0fkoYI2EfE=;
	b=vL3O9HwlaniSUQ7gC34gARH5QbFxLy+MHatzhA/ltiLre3vUUb7txbDSSy4VdrpxY1a1
	 hmfUCAqpP5LmusaQTDgAj9nlebYjH/PMrqQIeUEJZMjdGqS+KQMDtrBM+Acs/rzjZbF2p
	 t9NK2FYr5MyuEBb9Shl7L8k0CODyq5+C8tCmSEuNnHdo6OT98REu6dDUQl0Ba2/WfFcox
	 099N2pYfdPCV/Yz4H3Uyb7Rwupr4HnBnORDsVkQ02kTR6+/kScroPqPBnGqnfvgDHoCn9
	 PkP0cWpLZKX998sdfNOM+eN0tHv5mYuqqrKEcMJ41PayC2Gadf7SfIEhnPGs8XbLMeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq8tLAzR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D296F606A31A;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq8tLAzR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798403027;
	b=qv6cwQBIRzFznFiARz+imW3HvgqpgCkJ/s/tMD8CE+59zHUq+DdEOEjcIlBYMDy09/k9
	 E1oZj+859vJsBUFErItRIWCmVOkG3Y4JeW2/rsRqOdZw5+btfSJKsNUIgzt8XUlVTrf8e
	 aaVx4ivm1+V/q5jVCNy5BCy4umAni83Ax6AbM3Owt6N/oBV6K7znMyO6AXTE9xunfNkZx
	 1Dlu2SNF3JoUVR1xjBupHalWnAqRWLIXhsx7z6Hs4ETRmmHZOOs46ClCFuTf9AuTXR+VN
	 jYeznx/FoWGqsUPvtbeEeh0/8wpC8w2n4TjBCfboezNZRRg2A/WhWKLmWmWEPsM91bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798403027;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=l8yXzLZ4zjbhCTJAeI8Cwd9mmUHYnDlkJ0fkoYI2EfE=;
	b=nJY+nWl2v6zLkB48puykQnHex8xcVsk8ozoMo9QxtyRpx4BN9cvOX65Ft2r5z8jtMV1B
	 OIEnJMcyfrUfyZR5PE+SHmZ1eS6mahrEwdcoYs+VZqD8odMgFMEjP7/9BriZpzRvr7umB
	 plg5O5CVcumOONQoJ/ICPmfiJF9y9V2y8X58TcbmYUr33w9rVmROiDIF1pqlUDxkcS3En
	 6KN6KI/J5sHRpOrLF0kTcZwx4/KQQ5oPlshPJ0ffi2llfaypborIsqLjRSNQM5AVzj+YB
	 JiRSSiROC/+vHmyU/GcZuZbWtvs+QvCMPq5+uJsAxh5K7WNA2kypo1qe/vIDQbk0UBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2041F1F000D9;
	Sun, 27 Dec 2026 20:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798403027;
	bh=l8yXzLZ4zjbhCTJAeI8Cwd9mmUHYnDlkJ0fkoYI2EfE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oq8tLAzRpJ5xh9Zy2Dj0d8IUfBkT/SrrK7bKy0hbSnMyqPXG63nz45/At14K+2vJz
	 CtWp7odKO31E6e34Cr+A05PTo0guArV/wQuLKgcHm+SVsbzutLpHamT+AnlSJL9K9H
	 axoWv7CBIhBQQwpWc9RoVT//WthuULfKCNAp9pFiBZC20cICJz+yajr5LDGBtriLYU
	 14MGafyJiO/lAqdYGf7YglU2G1Xqdp/1/3RNgM1+mrMR5CGonDbz839Wh97oHxkaXl
	 1DRPuO/HyUwFF8rHl41umFfGi77q+dNUpA9koXqh0iuQG0YCMdSdSjTbPy+Ni01bra
	 Rxg+san4P9dRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70BA1581BC;
	Sun, 27 Dec 2026 20:23:46 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] dyndbg: defensive RO-string cleanup and
 __dynamic_*_dbg() fast path
Date: Sun, 27 Dec 2026 13:23:43 -0700
Message-Id: <20261227-dd-rc0-v2-0-6bb93d685fe7@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XMMQrDIBQA0Kt8/qxFjWjq1HuUDKma5EMTgxZpC
 d69NGvXN7wDS8wUCzo4MMdKhdKGDhQD9Mu4zZFTQAeohDJSqY6HwLMXXNvJaKtl761HBrjnONH
 7jO4DA1yovFL+nG+VP/0rquSCi6ClvXozdv3jNq8jPS8+rTi01r7TGNi7nAAAAA==
X-Change-ID: 20261223-dd-rc0-47f647418c7c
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798403026; l=2527;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=Vg2re1a8zffAS8t9c2csbWsRsJm4tL0KWs/vn1u5Nyc=;
 b=GVeqytV0rjjWhgtwc8Hlwg9lWeWr1NpC78X1gNlSYHRyqt3265o8+RwWLlbkR3gy3nTbuDY4x
 6LigT6PGFS7Cr1tqW4AcEGY/v0AbaD9ODv5J3LLMFRYS4i1m7vrMb7Q
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com

Three small follow-ups on top of akpm/mm-nonmm-unstable (following the
mod_ct fix and dynamic_debug_init() cleanup already queued there):

1. Pass a mutable stack buffer instead of the "+p" string literal to
   ddebug_exec_queries() in ddebug_dyndbg_param_cb().

2. Move char buf[PREFIX_SIZE] out of the fast path into static noinline
   __dynamic_*_dbg_prefix() helpers for all four __dynamic_*_dbg()
   functions so CONFIG_INIT_STACK_ALL_ZERO=y no longer zero-initializes
   128 bytes on every enabled callsite.  Measured on x86_64:

     __dynamic_dev_dbg():     264 B -> 112 B (-152 B)
     __dynamic_netdev_dbg():  280 B -> 136 B (-144 B)

3. Bypass %pV in __dynamic_pr_debug() by calling vprintk_emit(0,
   LOGLEVEL_DEBUG, NULL, fmt, args) directly when no prefix flags are
   set (96 B -> 80 B on x86_64), guarded under CONFIG_KGDB_KDB so
   unprefixed pr_debug() calls still route through printk() ->
   vkdb_printf() when kdb is trapping printk.

Changes in v2:
- Rebase onto akpm/mm-nonmm-unstable (f25f1bf7666d); drop the mod_ct
  fix and dynamic_debug_init() cleanup already queued there.
- Patch 1/3: tighten commit message (remove inaccurate key=val and
  ddebug_parse_query() skip phrasing).
- Patch 2/3: move char buf[PREFIX_SIZE] into static noinline slow-path
  helpers for all four __dynamic_*_dbg() functions to eliminate the
  128-byte stack zero-init under CONFIG_INIT_STACK_ALL_ZERO=y (Sashiko
  v1 review); drop unused dynamic_emit_prefix(); add x86_64 frame sizes.
- Patch 3/3: add CONFIG_KGDB_KDB guard matching vprintk() so unprefixed
  pr_debug() calls do not bypass kdb printk trapping (Sashiko v1
  review); rebase onto updated Patch 2/3.
- Compile-checked with real Kconfig builds for CONFIG_KGDB_KDB=y +
  CONFIG_INFINIBAND=m (dd-kdb-ib) and CONFIG_NET=n +
  CONFIG_JUMP_LABEL=n (dd-nonet-nojl).
- Link to v1: https://lore.kernel.org/r/20261223-dd-rc0-v1-0-0d4179c6a38b@gmail.com

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Jim Cromie (3):
      dyndbg: avoid passing RO string literal to ddebug_exec_queries()
      dyndbg: move prefix buffer into noinline slow path for __dynamic_*_dbg()
      dyndbg: bypass %pV in __dynamic_pr_debug() fast path

 lib/dynamic_debug.c | 132 ++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 93 insertions(+), 39 deletions(-)
---
base-commit: f25f1bf7666d8caa94132a39f4d7508745176405
change-id: 20261223-dd-rc0-47f647418c7c

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


