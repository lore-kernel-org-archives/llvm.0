Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850764;
	b=4AOhEEcE2xu1poI6L0oBZ3+H/waHhup7ZFEnAf3A66KnUyPJ/N8gS8ayqiyrBliSLjlE
	 udcqfVOoQn7/+NNdIDNbBpAGFQF/y1YDnO/Yv10jDHaAhN0OsWzaKNEOFLrulso7JAdXD
	 V5hKQr+9HPogtIBSsLL2eSpzcSUKhyuTEre6gHbDTqq33ilgXJtT/VvDetey+sS67q3Jh
	 UM6W1zFfEl0Seg7xk/BuYkqXR/WIiWK2VeVjsM7da+13O0FajvP5w6t65o4IwYwjAAflz
	 r+oavBpwSiiQjNLsJciltGNRxlAf2kKBb5viOZ/9w1A9FYVu/6ijkQH4XiTXq3Kadng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lbvvj9fU3Y9TRLkDD4DJu+vNZ/xsq+JzYLxo2xgtIVo=;
	b=fJtsUF7gJdy0NFnHnaU+wkXcFYw9yxtQo9m1Yd1LWAO81bWnfCZwIx0Z3TT6wpuwtUtG
	 EOIT8uPnIC08iFistsmBhul1v3W36R52Omv5bpfSSb5KHCNxxFIdx9fZnSJsy5QlcNvad
	 DfZJok8B7KIuwHKnhGZ02aKxIIGx0ZR+KiouT2iycIj2SzlWJhKVGI5kYVHmf9Tk/d8Qh
	 o2kw8iFf3RidOkn1U1Yd46VG+xQAQq2+8VQkxVMVmbxVfwWxqR3xjbWka93atSG2Dd+ER
	 UP4Dc/m/5uJ9+AunFp9sE8MJzV+ANZ8H6NkNKCkD++t5PSz5pvwMXDGKJgR8YVzZA1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lrRcJPYQ;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3680606A332
	for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 10:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3680606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lrRcJPYQ
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c56131d881eso372936466b.0
        for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 02:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797850762; x=1798455562; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbvvj9fU3Y9TRLkDD4DJu+vNZ/xsq+JzYLxo2xgtIVo=;
        b=lrRcJPYQQaPltAaRuAqQdvWdF5LcyK34+ie1NJi3RbWzxwuNd3V8KiqziX5kh3ylfN
         xwscZKfv/jasYB24rjZdWWDX89elUF1SkRDbqyH4Xo6eaD4XoHCQi7sCRA7BhaIx4IQN
         WL4ec4BDz4rXVl68/RVm+0Snu+z3wOX240iKPkLYF7WXCM9wBj4RxINJGcv2GOzCtLKq
         Mr25iNjcXfMfcoForRKB2BRVCFHOe4b+E48tMaR2Iqd7N483jclghy9n1rZKSYLm/ZLg
         ys/4SemxXPbSM6IC9U9Ai8b3Ntz4YdYtpvxtGa6doFrcpQEa2BvMnK4QriVL6Wp6yZZX
         CiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850762; x=1798455562;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lbvvj9fU3Y9TRLkDD4DJu+vNZ/xsq+JzYLxo2xgtIVo=;
        b=Wi10QdV7UblVqHbE2din1d75R7EZ8JuR1fMT1KOsALR+OM1d1dkDwhPD9wHiYAsfL5
         CENtGGTe+4y29+HrRjP2G4vZj0gjJBDx64khA03XHDxDNpDncWyneWrMdQnfsifXKUTq
         6NQchR2S3sIgVYHbDbPxdRY/aQ4C911gxInACrwL5JE+mOyRKoFpWJC+cTdaKaQ8sG8h
         OL5cf/g1kNebBE/q4O82JAOnPwrcPNS/Ugz5zYY8vfHJ92gv+E5FSaScIJOI0ufwdM2m
         5RSce6Z0aH595zLWBKCw5QSTdnG2qCWamdPo3CmB/U7jBZ8koySuEllabo5CpebZhEV1
         v46w==
X-Forwarded-Encrypted: i=1; AL+hErEzv9nO/JkLcUGYfy6Cf1EmJlxKKSPndY879Pd3VxNiS+V7m4YrSLDJV5FLD/QMb4V5Wvhk@lists.linux.dev
X-Gm-Message-State: AB4q+uHgkRk3hB6RNTc3hkuUaq5yO8kb5/xDHYXYbXKTEzCSQniBq32V
	D56OcfkOm0eWxMWAoiJGZNE9eM7QFhLQlI0/P6yLypaDGw1ofBXE1Ehf72oDwnNbCeeCMErMrjI
	7fKGl/A==
X-Received: from ejbuo24.prod.google.com ([2002:a17:906:c3f8:b0:c59:894b:ba8d])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:2083:b0:c59:b28a:6240
 with SMTP id a640c23a62f3a-c59b28ae422mr182591466b.24.1797850762086; Mon, 21
 Dec 2026 02:59:22 -0800 (PST)
Date: Mon, 21 Dec 2026 10:59:17 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221105919.2322182-1-glider@google.com>
Subject: [PATCH 0/2] entry: Fix KMSAN false positives on interrupt exit
From: Alexander Potapenko <glider@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Andy Lutomirski <luto@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, Sven Schnelle <svens@linux.ibm.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, kasan-dev@googlegroups.com, 
	Alexander Potapenko <glider@google.com>
Content-Type: text/plain; charset="UTF-8"

Upstream syzbot KMSAN fuzzing has been broken for over 3 months due to
false positives on the interrupt exit path (KMSAN: kernel-infoleak in
irqentry_exit and KMSAN: uninit-value in
irqentry_exit_to_kernel_mode_preempt), caused by code crossing the
noinstr / instrumented boundary.

An LLVM RFC for re-enabling sanitizer instrumentation inside
instrumentation_begin()/instrumentation_end() regions is currently
stalled:
https://discourse.llvm.org/t/rfc-sanitizer-instrumentation-regions-re-enabling-instrumentation-inside-noinstr-functions/92623

Rather than keeping KMSAN down indefinitely, this series fixes the two
immediate entry-path bugs so KMSAN can boot and fuzz again:

1. Mark exit_to_user_mode_loop() noinline instead of __always_inline,
   so irqentry_exit() calls it out of line like every other translation
   unit instead of inlining the rseq unsafe_put_user() path into
   .noinstr.text.
2. Mark irqentry_exit_to_kernel_mode_preempt() static __always_inline
   to match its siblings in include/linux/irq-entry-common.h, so Clang
   does not emit an out-of-line instrumented copy that reads stale
   param_tls shadow for the by-value irqentry_state_t argument.

Both changes are small annotation cleanups independent of KMSAN.
Tested with Clang 21.1.8 on x86_64 under both PREEMPT(lazy) and
preempt=full (0 KMSAN reports on boot, down from 96 on baseline).

Longer term, rather than relying on compiler support for re-enabling
instrumentation inside noinstr functions, we'll be looking into
addressing this class of false positives on the kernel side: isolating
KMSAN contexts across nested interrupts and exceptions, keeping
instrumented slow paths out of .noinstr.text where practical, and
clearing stale caller metadata at the noinstr boundary
(instrumentation_begin()).
Any follow-ups will be sent separately once KMSAN fuzzing is back up.

Alexander Potapenko (2):
  entry: Do not force-inline exit_to_user_mode_loop()
  entry: Always inline irqentry_exit_to_kernel_mode_preempt()

 include/linux/irq-entry-common.h | 4 ++--
 kernel/entry/common.c            | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)


base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
