Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759413;
	b=i8xj3p1/dvuXJpLiA1lAMe7eI2Dg1D5LQ632mFdjg+xtoUyErajRqEMvjebxaXqTk7MY
	 pGQm0vvDjTNFdVMHh3n9T//K9kV7OBrtOja3KKGuIXzG1gHkWVYU3AFEXul9ICaLqhLhW
	 9w+PGdzok9ZgDUuCLklh34n7erevwW5NNSV93XD9juM8MSz/vcRaLnFiEyrWGHuZklBER
	 yTPheIAu8CAcS5rx2YoMN8tnLMbr+PiV+wtE5KxDr7GP4KBqHiIfffmj4DRgflQ+g9Iao
	 K/IS/skTLW4qgcp8STBst8wv3bycHceMsWAl0JYdJVFuUOYEoFOGLUEwfSJ+Fd9NVDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
	b=0QUFEI8cITZo18eQ2/QEZfA+JmrVA3fxJISW7RjuBXuMjrMnZRYcAQBcozRFvfRzxy4B
	 cyc1l8aLHyIkvhL//t++i5bfewge/g4ZIz7AR+zihW9Nu4ynQL17Edvj/jpbGyNYm75QT
	 sFA7RLAkyqA78LlpDWhi2RcT+GMvqGxVWoDqrq/gLqY342u/8Aef1uVwShL5KyRKugIF2
	 +EwGQP34gRTc3fsnKaTLquQZVxte7kOVPOzCwIGTBRJl6bVlU6cWr1grNe4xJ66TcLbbV
	 pj9KQ0y+DXamMTUS9dIWinlhYZ2FhDkipgEOKhip6sK28pvReYtAzBU95YUMLNDhIdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qc2otOX6;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA459606A31A
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 09:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA459606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qc2otOX6
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2489971b3a.1
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 01:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759412; x=1798364212; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
        b=qc2otOX6pHnWA+3p/uFrHbDWAbl0we/6uSbm4L31bZoIizDzmArA/Xu/zS6uqhfeYR
         dpAHxGLzNMNoAG+CKyEbl++j5V925zstwBBAlkEPIgOaB54PJXCViVJHWlHns6iQ8B7V
         DjtlUQWIrdOqLqnu5Vfjdyt1xTdlKWKZiJQUYZVv7uZ261ZvdakTI3jb/NLSUNmnLVu0
         srOfiI8OINa4RGocQg5qoMfeiuuMjztwprT6ZJzAY7oRZNKUz++lIleV3LY39l32GM+D
         zCRQXnuC8Koa1IBVDncOdWFDYPQwbRgmkwH+RK3cT9koiXUttTy8XpvCVhovngtEVAuc
         kQDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759412; x=1798364212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mGrd4e0v78V+zPJfak9YSwHzOY//hIxPDw2+JknVAA=;
        b=wYASgevVQHXvw17skPjQOxe639Q3Te3nwvmhSvzrJr3gLbiOR2poUWFX+zrK5AQhZ5
         Y66SXmfDDqWbotHvfkW9fMxD05ozSmy3q0759oXFe4xVJixhhLtsVVih5+O//z/AlAwH
         Ms8PDEahsYB6rv6xFE0LFOejDK2tuq/Rx21ERaXtCJ2rJvryNTb4J/RIm/nNEpuuvGPc
         gIMUtn74alvo5YkVlL1JVYBfLZjhtigQ0x6zhFSHPCXDRHVF/YP2dWZSZ7i/yP1QSjY9
         50RCHRe0dADEq4jVB3WruRsUX07v4DgfvUw9Z53vAiPpYuGGpvUS8jP3O1+eOUln7yNq
         ScTA==
X-Forwarded-Encrypted: i=1; AL+hErEgyGkOFQqOoFb8aNKp8cISW8oIf3qRS5XMrNO1I3u3EsFoaiLAxqkFyKTQ08vPEMem52Fq@lists.linux.dev
X-Gm-Message-State: AB4q+uH2gSxTmovq1+j/RhOFa19x9SOEibfhT3sSubLSNPNRnJaIZlUB
	Sa8FZymX4ULfrfFRRbvxCKELRU/1806mCVpXh4kXMzCiTafoKMAYiQFI+6UpMeWcdWM=
X-Gm-Gg: AZFdTZeCrVwITKdWnp8cmDI91wfnX5sE5qja34eKONwmkUbU0bDA4k1TetoZLSqJ1YF
	pOPGOstYkCkrKz138jS1kmuhBEg2Shhx8thYr+52qAVFP2qtpkwdJI2c7zJk2wYVzCD4OT4bwa3
	63USowlmGCPjLrx3ITU+jvpIAf9k9CsP3S/npyotJNyRbG0+ojfd/SE6+MbABjpaRez719OohFy
	8UxbqLv2KozCU36y+dX5WCRHrYniB+R34J5GJwMjAP5zxf354mCLcWNjUtCYPpYVDgCt+qLD8tg
	9f5aPKZxhhY1IWtHGcXSkQbpFd8FWu4IpCMgaaVzKJ1S2xvCUkMKf29KUDB1rbG+ga72i/VYXzZ
	vnGH5Ph1AG9VKaN+77I0JZ72ruSnUdxf4A8XGrT9E4QyoVivFBEkVHLQlo4CRiwU3yqIIhSXrGK
	F5a7n+sUjBcSol4bmFsZqcoEeXXf8rlOqRAf2N4y/UfpH6JBOWtsyJgr7DfCJtkSi407H87qwXY
	FPPNBiX6bLl+pIthEyC4w6liVTmPCSCKEBAUJil2BxgS+VcwO1basioh2EFfAqDtb+YtxFqR4LN
	GzZmiqPK08nPEIIt2LYU+0grcvnm8JZ9I+JIhaCV04x61ruZKTytzv2DB/bH7VbB+5GlXc8S6yJ
	DIy5+A+zRPPOIiIT7/78=
X-Received: by 2002:a05:6a00:138b:b0:8f2:3b60:ff6b with SMTP id d2e1a72fcca58-8f2460f9900mr2841746b3a.23.1797759412151;
        Sun, 20 Dec 2026 01:36:52 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm2848878b3a.42.2026.12.20.01.36.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:36:51 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	linux-efi@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH] efi/libstub: Mark the hex digit table as nonstring
Date: Sun, 20 Dec 2026 18:32:05 +0900
Message-ID: <20261220093205.29219-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

digits[] is a lookup table of exactly 16 characters that is only ever
indexed, never used as a C string, so it is deliberately not
NUL-terminated. With -Wunterminated-string-initialization enabled
(GCC 15+, Clang 21+), GCC reports:

  drivers/firmware/efi/libstub/vsprintf.c:117:32: warning: initializer-string for array of 'char' truncates NUL terminator but destination lacks 'nonstring' attribute (17 chars into 16 available) [-Wunterminated-string-initialization]

Annotate the array with __nonstring to document this and silence the
warning. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/376
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/firmware/efi/libstub/vsprintf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/libstub/vsprintf.c b/drivers/firmware/efi/libstub/vsprintf.c
index 7fd6589f4..4528041e4 100644
--- a/drivers/firmware/efi/libstub/vsprintf.c
+++ b/drivers/firmware/efi/libstub/vsprintf.c
@@ -114,7 +114,7 @@ char *put_dec(char *end, unsigned long long n)
 }
 
 /* we are called with base 8, 10 or 16, only, thus don't need "G..."  */
-static const char digits[16] = "0123456789ABCDEF"; /* "GHIJKLMNOPQRSTUVWXYZ"; */
+static const char digits[16] __nonstring = "0123456789ABCDEF"; /* "GHIJKLMNOPQRSTUVWXYZ"; */
 
 static
 char *number(char *end, unsigned long long num, int base, char locase)
-- 
2.55.0

