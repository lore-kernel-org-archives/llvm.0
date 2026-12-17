Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548548;
	b=jnF4yBE3nYZ72twU1HJi3bzYV/RDVLhRrDKm/zI7l2heUhrxVBoVVql70P/Zw9XllH/h
	 2ZFfEzCJdfcm47x4EIFmb8xm5jyOSHEscw3FHSbJ7PIcxQfKN+6a6EDV3dooBxfRJRFCy
	 ppd05KfmExHIQY6Er50NfkEVc0u8Uoidc9+61rDe2xSmjdxCW7FDo6h94LWMgF29xtQIx
	 DK3EsC5M6F6sZP8vuxLw2DktyfjIEmJkGrpqzNqfdPe4+SvILiK+DUbb3Uv36+6HWcrxr
	 8QNVW5mMrShzciMyHjglm9UkxyBIxHv/XItAsM3JmkborvIHtVCWKt0hrsaxovWqvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7qRFI6fOijQvmBJpOGvYZ9WQra2MRQGaMI1ID3kiswc=;
	b=EKHVRra2Y2N2i1Lyz/kmWykMALqOswOdHcrejVAf6JIfVrFUTy5y5HKV36uQxw1jX4dG
	 ur4UGdHYm27PY1uDnvFsSp4tnrVM0guYg1IdPoUHFlNDcvG0LtFhPVm5wNDSqUeJj2BxC
	 qQXo+TuTnTItXDPVb8q/8o2joV0XBZy+mnrm9pGmD2OAY+YEU32LuzQpFiGE7kJwW836D
	 rFwWmHQUTJZy6oxn6ZW8sZhypz2rz7LTcjkABeXm5Mu2W1tVAae8yi1iq+ArN1SOi9kve
	 Xo6Ijf6RI4cfgqYLT+VwHjS6If5T0BmeNXCgjL9QMUBmZWI7i1tH7Wd2gv306PXhUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DidXXv9c;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B38606A337
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 23:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B38606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DidXXv9c
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58032f0f20fso1822656b6e.3
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 15:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548547; x=1798153347; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qRFI6fOijQvmBJpOGvYZ9WQra2MRQGaMI1ID3kiswc=;
        b=DidXXv9cwdbR6QVoy/l1dLd+gkwo2Q49kOFmD0zqQciZU6EJfmHEI4cTgws0XALO/M
         c85eKyhWJwlFNAbhOrSVmEkLdXwYVb25+QFQwggOG7ejqYQapOH8Qmqq0Zj3GBD4J1jM
         rIAchq7PWYpg5/fS08p5keYK/oiBRT3zJUBKj/UKGkGQClYR/a6xpa6J6R+fsnhWeUTA
         P6NxLH6ngwrwebRwPBQ+i54CkkCBouA/URtUyI1LXbyVte0Dn8BNPkcmkMRNBSoE/2mV
         FQszbXxxSkqSS10vmywN01z7NC+Ix2PLHrfoOYFBlkLEE/I5TrDVd6QUaaDd5vKrqwuB
         /dCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548547; x=1798153347;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qRFI6fOijQvmBJpOGvYZ9WQra2MRQGaMI1ID3kiswc=;
        b=T+lh6W58t3ffx5LHnrtPoOVysAlrLgwxn5asic6t4i01VQTSYtUIep+1ti297K/yOu
         nm74nRu3EsHHlhbSi9rah083+u2DLUnACAF1F0Nf3P9A/c5uAMmFwQQN0Njjij0EcfHo
         L2TAAoeIcQbZnqf/lD0MWTETdvdbZNH6/HacRf0b9ZGUcoaNVXVSaaKYDa4CxS6//lnO
         n1wznacmekZoVyrpF7+LvtxVDgDbpUW06acJ1WeQU89v5wCTbU/AEpYja9OUtJx2njz1
         0Sg1UpjmlV8dJZa3icdgyhBDOj1cWd84FAlXTKDOBikOsZ+y+yot228dzUjE9gvmdqRY
         +5Nw==
X-Forwarded-Encrypted: i=1; AL+hErF6BCZkELIKwrc2GpU9Rd1VWffC1w25anNBdWVGsWiaIc5TPkO27jPlzaKUybgqe5j6VoX7@lists.linux.dev
X-Gm-Message-State: AB4q+uGSVRkQkS1dpUBkL1wjoHtrBkcyznUeuilQjTgWElJTZwHd2YW4
	co+ED5F+tIkNVCbvVaP6a2Mqj7eRJsh9SA72blMDKH2eZ0gHti/cFNHGET6U+kfVqAs9l0KGTGT
	sc+IZ7R45Rutjn9CaR/z26U3tTA==
X-Received: from ioca22.prod.google.com ([2002:a05:6602:a816:b0:9cb:41b6:2064])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f06:b0:571:3ee4:9a63 with SMTP id 5614622812f47-583c0cba1e9mr251992b6e.52.1797548547121;
 Thu, 17 Dec 2026 15:02:27 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:11 +0000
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
Message-ID: <20261217230214.3170732-4-dylanbhatch@google.com>
Subject: [PATCH v2 3/6] klp-build: Fix fix-patch-lines on new and EOF hunks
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

When klp-build refreshes a multi-file patch with "diff -Nupr a b", a
newly-added .c/.h file gets a "--- a/<file>\t1970-01-01 ..." header and a
"@@ -0,0 +1,N @@" hunk containing only '+' lines and no context lines.
fix-patch-lines previously stayed in in_hunk mode until the next file's
"diff -Nupr ..." header, misinterpreting that header as a context line and
emitting a bogus "+#line 0" directive at the end of the newly-added file.
Hunks ending at EOF without trailing context lines, -U0 pure additions or
deletions where ",0" was treated as falsy, and removed lines starting with
"-- " inside a hunk could similarly corrupt hunk state or the skip flag.

Track remaining old/new hunk line counts explicitly from each "@@" header
for all non-empty hunks (including skipped non-.c/.h files and pure
addition/deletion hunks), guard "--- " and "@@" header matching on
!in_hunk, suppress "+#line" emission when skip is set, accept empty blank
context lines inside hunks, and exit in_hunk as soon as both line counts
reach zero.

Fixes: abaf1f42ddd0 ("livepatch/klp-build: Introduce fix-patch-lines script to avoid __LINE__ diff noise")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 scripts/livepatch/fix-patch-lines | 59 ++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 20 deletions(-)

diff --git a/scripts/livepatch/fix-patch-lines b/scripts/livepatch/fix-patch-lines
index fa7d4f6592e6b..bbad3d07e6111 100755
--- a/scripts/livepatch/fix-patch-lines
+++ b/scripts/livepatch/fix-patch-lines
@@ -9,36 +9,38 @@ BEGIN {
 	skip    = 0
 }
 
-/^--- / {
+!in_hunk && /^--- / {
 	skip = $2 !~ /\.(c|h)$/
 	print
 	next
 }
 
-/^@@/ {
-	if (skip) {
+!in_hunk && /^@@/ {
+	# @@ -1,3 +1,4 @@:
+	#   1: line number in old file
+	#   3: how many lines the hunk covers in old file
+	#   4: line number in new file
+	#   6: how many lines the hunk covers in new file
+
+	if (!match($0, /^@@ -([0-9]+)(,([0-9]+))? \+([0-9]+)(,([0-9]+))? @@/, m)) {
 		print
 		next
 	}
 
-	in_hunk = 1
+	old_rem = (m[2] != "" ? m[3] + 0 : 1)
+	new_rem = (m[5] != "" ? m[6] + 0 : 1)
 
-	# @@ -1,3 +1,4 @@:
-	#   1: line number in old file
-	#   3: how many lines the hunk covers in old file
-	#   1: line number in new file
-	#   4: how many lines the hunk covers in new file
+	if (old_rem == 0 && new_rem == 0) {
+		print
+		next
+	}
 
-	match($0, /^@@ -([0-9]+)(,([0-9]+))? \+([0-9]+)(,([0-9]+))? @@/, m)
+	in_hunk = 1
 
 	# Set 'cur' to the old file's line number at the start of the hunk.  It
 	# gets incremented for every context line and every line removal, so
 	# that it always represents the old file's current line number.
-	cur = m[1]
-
-	# last = last line number of current hunk
-	last = cur + (m[3] ? m[3] : 1) - 1
-
+	cur = m[1] + 0
 	need_line_directive = 0
 
 	print
@@ -46,7 +48,7 @@ BEGIN {
 }
 
 {
-	if (skip || !in_hunk || $0 ~ /^\\ No newline at end of file/) {
+	if (!in_hunk || $0 ~ /^\\ No newline at end of file/) {
 		print
 		next
 	}
@@ -56,24 +58,41 @@ BEGIN {
 		# inject #line after this group of changes
 		need_line_directive = 1
 
-		if ($0 ~ /^-/)
+		if ($0 ~ /^-/) {
 			cur++
+			old_rem--
+		} else {
+			new_rem--
+		}
+
+		if (old_rem <= 0 && new_rem <= 0)
+			in_hunk = 0
 
 		print
 		next
 	}
 
+	# Defensive fallback for malformed hunks: non-context line ends hunk.
+	if ($0 != "" && $0 !~ /^ /) {
+		in_hunk = 0
+		print
+		next
+	}
+
 	# If this is the first context line after a group of changes, inject
 	# the #line directive to force the compiler to correct the line
 	# numbering to match the original file.
-	if (need_line_directive) {
+	if (!skip && need_line_directive) {
 		print "+#line " cur
 		need_line_directive = 0
 	}
 
-	if (cur == last)
+	cur++
+	old_rem--
+	new_rem--
+
+	if (old_rem <= 0 && new_rem <= 0)
 		in_hunk = 0
 
-	cur++
 	print
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

