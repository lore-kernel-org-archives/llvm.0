Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548547;
	b=RD1xZOJWY4YbydT2e8iZxByCtg+hs8DUWT6UHH2ZocPEgJ3torCH6mz+Uv/p8DJlAfL4
	 ZgRXa/BMO3o6Xeni6rHqvUmYvrbkcD//Ew4vzYgqVdVQwvMQgilz7ST85Z3l4K2EKpyZj
	 ZXrmMeAbUc8QQNqlec5K/BUABopZ0H3gLavDTD+lDj/nSSOpkuOj1v5qA1tcTfbB+aG8l
	 mVbJ799uUtoSnHsU5Vk+X7aueHRJO8fF7QX9dKD8SFqw2Cx3dJF5wnepqBfEGz780RuME
	 5uaryIxZt5lnZW0FSBFS2dIdYHYk6IAhTs+Vvdno3IX+Tb5lZM5V6CudsHcl7eGaC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4NvtT74zSjWNXJV1F6MScz5s7J+Lqj2rAxYtwvRIRDQ=;
	b=MIWK4CO9/VB5uj+icx2RwJlzpqToz4UigzaQad8A61MwkE7ioi+hgF9BybgYYhN1bMlq
	 2snP1KDpCUACoDM4Ql0Fm0FvmCI0R+154JZRL0wop74AXF4R49J2rqpRyClJg7agTNbJ5
	 ECpHBaJplwXamGfWFMgMvQ3G7s5fwXoEV8DIuYQpeVbOBOtxbcvJeotzFz2O4wy2MXaCq
	 qIzlzRcBZ/LLD3n0YZ6IciiUQhLbVxUHYMu2SMVzWU3fYDrTfjXZ4zqt5V23PkuJTQCHC
	 BeHYGt4EpThMlZfyJ62Kka1d+D/8NSx5UZwpda1uUIeCehK+9L5RfpBw6m+G7Wn1TUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gmaJOqC0;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510FF606A323
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 510FF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gmaJOqC0
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso904447a12.2
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 15:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548546; x=1798153346; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NvtT74zSjWNXJV1F6MScz5s7J+Lqj2rAxYtwvRIRDQ=;
        b=gmaJOqC03QtXkcPAxcGBTPnE//+KbKlfIa42GVmto/VT1FOvh8MSA/xMLAbwbNrteu
         TkK+Mxb1PautQ/vNbsiAQkldmIztgB/58jDmYTJqgAkRwBEetGFxNORPp/ITxoH9yeoW
         50N9F9qGx+WC/cxMi41chlbfbWYhPYy/Fr7tIOQDcooB/p4srlPsAUWxLh6jQ+pGPMEB
         GSn9h9WqtTQ0QDIsFDJZy6w+DTW1V16xQDDBcACbqHaOFpOwkcJ4u/T1e5x40gcdI9p0
         I2vH6IKlM+EU/MOmzH9hnRUFEoIDr8LxtoVyMWGELquRULpKT9vayTivHIqMKbPT3z+z
         D4yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548546; x=1798153346;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NvtT74zSjWNXJV1F6MScz5s7J+Lqj2rAxYtwvRIRDQ=;
        b=PYhYTAivrzr6drtTWwQceD3mT+pRn0MFaTFYpcysqYPm33TojuDXTth2pAu8epKNJB
         Wam2wgr+phYzcmummWu4AAWegsEhRiiXBF3ql931MiSP2BlXr6OufTqJqKbpEqBJ2T3r
         VVYa8nHagjRZ6WaR1yLc4NO9D/tzvA8Si+ajQ1fAp1UUYykg/ouY81vzVROANRt9Dc16
         +IzfaZ1FDZPpB7asoyNNYSxtnNtqQHpCIegkIJcLmVWxzS/rdnZuaENlwsY0z8/G0p9s
         Ep1vbJxlaRKEcNm/VC0gae7HUlUvrq6ZCOgK3W9vIRU9mejM/18Bu1TCoX3KcVMzzgcd
         sXLw==
X-Forwarded-Encrypted: i=1; AL+hErHc+1HD/4IRvGol7P+9Ra9VUz5rYhI4PzWPWb2zzaC4FvROp2WEuS4QOtLenB/U2Sd/zjGk@lists.linux.dev
X-Gm-Message-State: AB4q+uHWZiXsTjJ0dqM5nVMLVG5Nohj94jmcusNpqMZb+dF74H1U7aoC
	IwKy/Da190K+QY0zXSgQwDhFrdAl5m+iVGhG/c5POKm/gvsh1w63SOy4hw1FstS3SY1TeV3sgcF
	ZxJrR5/wdw6mhsZzqUAfAoGdTAg==
X-Received: from plgf12.prod.google.com ([2002:a17:902:ce8c:b0:2f4:c550:f40a])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:4b4c:b0:2f5:577e:77f0 with SMTP id d9443c01a7336-2f5577e7c71mr23749095ad.33.1797548545404;
 Thu, 17 Dec 2026 15:02:25 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:10 +0000
In-Reply-To: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217230214.3170732-3-dylanbhatch@google.com>
Subject: [PATCH v2 2/6] objtool/klp: Add test for STT_FILE symbols containing .cold
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Rong Xu <xur@google.com>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a regression test verifying that an object compiled from a source
file whose name contains ".cold" (emitting an STT_FILE symbol matching
".cold") is not misclassified as a cold STT_FUNC subfunction by
elf_add_symbol().

The test reuses fixtures/basic.c by copying it to foo.cold.c in the
working directory, asserts that the compiler emits an STT_FILE symbol
named foo.cold.c, runs klp diff, and checks that only the changed
function is cloned.

Verified against unpatched objtool (fails with "foo.cold.c(): can't find
parent function" under both gcc and clang) and with the fix applied
(passes under both gcc and clang).

Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 .../tests/generic/test-cold-file-sym.sh       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100755 tools/objtool/tests/generic/test-cold-file-sym.sh

diff --git a/tools/objtool/tests/generic/test-cold-file-sym.sh b/tools/objtool/tests/generic/test-cold-file-sym.sh
new file mode 100755
index 0000000000000..a93437b5a41e3
--- /dev/null
+++ b/tools/objtool/tests/generic/test-cold-file-sym.sh
@@ -0,0 +1,48 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# An STT_FILE symbol whose name contains ".cold" must not be reclassified as a
+# cold STT_FUNC subfunction.  Guards "objtool: Do not classify STT_FILE symbols
+# as cold subfunctions".
+#
+# elf_add_symbol() rewrites non-klp, non-section symbols containing ".cold" to
+# STT_FUNC so Clang's untyped cold subfunctions work with the rest of objtool.
+# Without excluding STT_FILE, compiling a translation unit whose filename
+# contains ".cold" turns its FILE symbol into a cold function, causing
+# read_symbols() to fail with "can't find parent function" (and preventing
+# objtool from processing the object at all).
+#
+# Copy basic.c to foo.cold.c inside $workdir so the compiler emits an STT_FILE
+# symbol containing ".cold" without adding a ".cold" source file to the tree.
+
+. "$(dirname "$0")/../lib.sh"
+
+setup
+
+cp "$FIXTURES_DIR/basic.c" "$workdir/foo.cold.c" ||
+	fail "cannot copy basic.c to foo.cold.c"
+
+compile_cold_file()	# $1 output object, [cflags...]
+{
+	local out="$1"; shift
+
+	# shellcheck disable=SC2086
+	$CC -c $FIXTURE_CFLAGS "$@" -o "$workdir/$out" "$workdir/foo.cold.c" \
+		2>"$workdir/cc.log" ||
+		fail "foo.cold.c ($out) does not build: $(tail -1 "$workdir/cc.log")"
+
+	in_symbols "$out" | awk '$4 == "FILE" && $NF ~ /(^|\/)foo\.cold\.c$/' | grep -q . ||
+		fail "premise failed: $out has no STT_FILE symbol named foo.cold.c"
+
+	record_mcount "$workdir/$out"
+}
+
+compile_cold_file orig.o
+compile_cold_file patched.o -DPATCHED
+
+run_diff
+
+assert_patched     changed
+assert_not_patched untouched
+
+pass "STT_FILE symbol containing .cold not treated as cold subfunction"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

