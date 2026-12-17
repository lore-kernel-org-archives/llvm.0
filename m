Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548549;
	b=14tVbtrOe4VFSxYbskNgIJEAqXzcZ11Tm3mvK7X/QXsySHW6ZOqgl7gcvPBCWxREtySe
	 GK9Th0ex7A/4zUhFOg/yHWl7sD/fZhsqqR88HJB1clLDYuH5wHa+8S2tNrUDjtA5/1Ke6
	 DvZ6RYpmgma4wdeSAzjZEgdBvT3FL9+8xq34QfoB8HcVog29X/eP67OmtVhsOBooOu5gT
	 Q7dL2vX59flTGV/OjtBE1Y0LolkinoBef46i7nMM8MXfLqMtK1HFVAVSqoVlRCs4W5Yg2
	 /xgnwLbDw2kfBXP2lT7EgyTHnPR8+YR1SW9Q/tBNczPk9NbHg4j6MnfV4UxZTjwcSew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
	b=4M1utlfiR1df79wDiipKTBgQLHkxRDwWC+QUmujZa5QXiTSDYr86xEutzVyYHlv+y37f
	 NiZTzj2PHVRgLHWeEhwYlwS3o7TbPnKLgZbXdQ/Rbm3WePVS49upn3yVWfuZAUCONehxw
	 jTYAlb+KFJj3HYFAVt5GR6Eoik+afsMvMFtN5GvdZchCU+sQGdCP50StJOe70rmmdNgRk
	 1cIARM2yJKr9J+H/dyQySWSYovT6v6XbuVA4Hpac5GgeSyAcfGwwlAV9UyJiv0QYzcFMK
	 BXCArI8VpP7kahO+0CEaT+ebR43QtPSvbD68exyyG9PhNj91RA+qKvsNahDRKkWe6qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mTOAbxJL;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA20606A33C
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 23:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA20606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mTOAbxJL
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce19537cccdso664558a12.2
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 15:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548549; x=1798153349; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
        b=mTOAbxJLovF6oxJ7TiVyGVR6+sCfvbEKeWOJe6u7Y2G0EQ+OyN+9AdeDiwvvSAN71l
         1tnTooG1v7/jj9SjHR5zp70zjP50B9LAR/Vb2LgTwryphmhhDgIwSg6q5fE5FdAnJWGO
         2maTaBZoq538yVH9r6FKQ68xF7tvZRvqy7wSu3yzmwfXuc5HGOrpJvqnBPiz0bOyRfW2
         qq4zxNRbdSbgav9IvBwCk6V9SrIIW4gv0TpqAvVX52ipgupL1RHkrsjuOnzOtZeas41U
         ildjm1QwMe+MpCjlmPgtDy2h44tQEP622zMq4aF1G164nkU9rDgZudnTkaQZTumnVwP5
         coXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548549; x=1798153349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
        b=xdgB+PRpfnGjOGRjVjq2c7AslI4Mn/I2qCp+39nTEUZ5fv+XkQrvwhiCb1OazhRc97
         v8audSB7kKhNGMvmeQuyJN1hFsP1yqRf0g36kIHQG7gPtpbwqN6G/Jzf8vTc7r+qNVkK
         FWo2XWne6CGlScR0rxcku+SmBn2tp5A4faadKecBtJacRfb5TImKmYpk81ToT51VQe+t
         b+lFbxAUjktnA0je1WqbzDa43dl/WwPKpTQPb0H79dP5LigHL9BUSH8OdzPoC8HQ0Sud
         70XzkI4hgTGzUE268g0AN+sb9+w/qrPAdtI4qGh3yvyjF3aCl1fmKWruEyItichOAU5l
         bndw==
X-Forwarded-Encrypted: i=1; AL+hErGcAdYcGccpsRiwmje0RH51Gg5VhHtF5OiPq6ST67Ro1y01vLpTGkEiLBZd5OQkgXJYFyCz@lists.linux.dev
X-Gm-Message-State: AB4q+uF6VC68n1f3CNScJTcR451Vk16En2W3zYRm9pGg3cjuKUzB9Ro6
	7muzLRKBzw813RjxJko1jCbgmgsAuhX52tlVPkeAt8B93T9qY6fVWuzNAFwaaLFkthwFCKgPWum
	8EsjUrIbIam8cQd82vLRncp3ZIw==
X-Received: from pguy7.prod.google.com ([2002:a65:6c07:0:b0:ce1:7176:7623])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:c91a:b0:3e0:d038:eb22 with SMTP id adf61e73a8af0-429e8e922f8mr3521829637.17.1797548548570;
 Thu, 17 Dec 2026 15:02:28 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:12 +0000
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
Message-ID: <20261217230214.3170732-5-dylanbhatch@google.com>
Subject: [PATCH v2 4/6] klp-build: Guard empty file lists in refresh_patch()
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

In refresh_patch(), a patch that only adds new file(s) produces an empty
input_files array (and one that only removes file(s) produces an empty
output_files array).  Piping an empty array to "xargs cp --parents ..."
invokes cp with no source operand and aborts klp-build.

Guard both copy commands on non-empty array length and pass filenames via
NUL-delimited xargs -0 -r.

Fixes: 757bd10ff0f0 ("livepatch/klp-build: support patches that add/remove files")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 scripts/livepatch/klp-build | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
index 1fd405d43ef43..7f0c7f2b7a7c9 100755
--- a/scripts/livepatch/klp-build
+++ b/scripts/livepatch/klp-build
@@ -496,11 +496,15 @@ refresh_patch() {
 	get_patch_output_files "$patch" | mapfile -t output_files
 
 	# Copy orig source files to 'a'
-	echo "${input_files[@]}" | xargs cp --parents --target-directory="$tmpdir/a"
+	if (( ${#input_files[@]} > 0 )); then
+		printf '%s\0' "${input_files[@]}" | xargs -0 -r cp --parents --target-directory="$tmpdir/a"
+	fi
 
 	# Copy patched source files to 'b'
 	apply_patch "$patch" "--silent"
-	echo "${output_files[@]}" | xargs cp --parents --target-directory="$tmpdir/b"
+	if (( ${#output_files[@]} > 0 )); then
+		printf '%s\0' "${output_files[@]}" | xargs -0 -r cp --parents --target-directory="$tmpdir/b"
+	fi
 	revert_patch "$patch"
 
 	# Diff 'a' and 'b' to make a clean patch
-- 
2.98.0.rc1.299.g237ac43ce3-goog

