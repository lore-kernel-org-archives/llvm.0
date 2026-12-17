Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548545;
	b=bvcc9DNMZ9L6AqlcvwdmEdUfCr9CO7za3jeXqYTCcwLHCkZfB2gZ+wfFlxMP+zGUirSP
	 wJKMRcRgKk3tR5+BaM4CvEAytntXDpuM8Gdf5s3Sa5sfsjN45w8iJGcbB+4SSOWnt/xYd
	 IPV2vsT6CAZfPJ7DinlqIE6eRVxQUz6N6k1uECxmNPUqiXeL/1CzKD/qymsq0OSu8Cvkh
	 iYXln09Ocjp3LbyjNTC78XuGuScz4/vyUhWWXBuWHFseNV5u7RfjQN3Ln2lvh61N3Kqd+
	 w3cEf4ST6lZhvFjBEudkeYeWWsQqOSsI5B6AvogEfUPIZCTXorrgRLREhhyFHmVIdhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
	b=Npxn9B2t6XPOQvHrbVaSG6eUb3qmBmfDhKBUunNHH4VtZKZm0lVWSVE0O4+T5hLcd0fk
	 NY70uYXTYTzq6qyjA2kOrmMUD50+DJQuG1ZjdF2ef5B7DLk2qVDzRGumH1YRQesOiSi0A
	 ckSywfbd0ySh6+wA3lAaFe/dTMVl6F3dFZ7Wl3zqfQoQ+jMzFVOLI9VoO92IY5lTXMInx
	 AlVSpRhU96Tw3gVRlYSTYAenjcTCxhuRx+iWXCWVZTz240qIb75tQF34FL7CVj/Kv/7j1
	 jzyTAeFdYVaXanc3uWewQo07y5otj/AzcacxD3YCRPyPIfQh/1U97DApTBJAcXtqnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B6oS4084;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8B1606A338
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 23:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8B1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B6oS4084
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1131546a91.2
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 15:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548544; x=1798153344; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
        b=B6oS40841Kb8zk9hbcbAjH2157Ajr3hYVRpVx+ZbrtMGSofB4KKHbdIpbtI62xBYOI
         YNoVqPSdR6tWXJBKIsCPKIGR5GXBMK7dkmWqcaXVE1Uff3E1p4d2EL+CHmHHcrSvNgGu
         6ZOx0vi7vJ5tvpzsLkBdsynCmfgjZmE9BVtNkmmR+yoUNyvjBQCDCeqrF61yzTkPiWNE
         OQp00KYX8RuXkNESuPuZZ3OsAILOVDeb8o6fWNwvkbr7tdb7qs7/FoBHU1Z2FcgJc8l3
         B0bQvQkl3xc/soSvPfVKn68tB4iFmzm4rYV7p1oWjs7OEJr95DomTZgG5I0uJDkx3sVW
         SnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548544; x=1798153344;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
        b=jdtUt5hnR8Y+iNX9NOdVqG30bsKt68xeZgK+kWFA9Jmd5gzyFz9cgz3tFLJHCjEq8l
         gjhn2K/kJif70pUoGA5pjsl+X8++FRXF3OfaoGZr/yUiH40upxRzCUrdVYlM/pbdThVB
         QV+YVNRkCJXSnXpBIbb+Dg4GML9ai022AFDZrhjvYSkje64vqs/vIvjcYfWGrwrQhcyZ
         B+42xEPz0tp/mmqNtKZ12+njiMxCsAhnunF520C+GS7qgryWbEqph+DgWGfxCFVsVjBJ
         x49+Dt9G0MpsO52CYs6sLL5g8/RlYxRmNayt6Zbef3VyCY72uFjE8PRSv0FKfMUSAQf8
         JSMA==
X-Forwarded-Encrypted: i=1; AL+hErFFpXYXR2D8tTgxH4i2pLo88q+YxwBXdFAVeIJmitqRWSAKnViJ8lfhL+RhvYvs7SEXaUqg@lists.linux.dev
X-Gm-Message-State: AB4q+uEDHhINCzymJriyvbqPoNOrTrT6rjVOz6IQZjsse4vRYxrI8URf
	Y3afiQjWsAQT/D6IvQg/3KkIKfkqN09Al/yAqMUsvdVH5DF+MjF2TSfHUWpJuZc0qW5FxPFStJW
	4bm8RnM6E2PX8o4zfLKuHQvKgXQ==
X-Received: from pjyq13.prod.google.com ([2002:a17:90a:e08d:b0:3b9:13bf:2e87])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3988:b0:3b9:6027:7e52 with SMTP id 98e67ed59e1d1-3b98f67974bmr123642a91.13.1797548544098;
 Thu, 17 Dec 2026 15:02:24 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:09 +0000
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
Message-ID: <20261217230214.3170732-2-dylanbhatch@google.com>
Subject: [PATCH v2 1/6] objtool: Do not classify STT_FILE symbols as cold subfunctions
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

elf_add_symbol() reclassifies any non-klp, non-section symbol whose name
contains ".cold" as a cold STT_FUNC subfunction (working around Clang
missing STT_FUNC on .cold subfunctions).  If a translation unit's filename
contains ".cold" (e.g., foo.cold.c), its STT_FILE symbol is already counted
in elf->num_files and then erroneously overwritten to STT_FUNC, causing
elf->num_files to disagree with is_file_sym().

Exclude STT_FILE symbols from cold subfunction reclassification.

Fixes: 024020e2b6ad ("objtool: Support Clang AUTOFDO .cold functions")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 tools/objtool/elf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec19..21254cbfa6c26 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -556,7 +556,8 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 	if (strstarts(sym->name, ".klp.sym"))
 		sym->klp = 1;
 
-	if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) {
+	if (!sym->klp && !is_sec_sym(sym) && !is_file_sym(sym) &&
+	    strstr(sym->name, ".cold")) {
 		sym->cold = 1;
 
 		/*
-- 
2.98.0.rc1.299.g237ac43ce3-goog

