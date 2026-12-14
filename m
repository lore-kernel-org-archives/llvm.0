Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235942;
	b=2wiDwvOhmr45AD5FNkR1QJNLqnZ25pqDK4rv1fLsot9kvmkjEVMicyV5Q/nTVkpZbYf0
	 Yy41m1WMix6gfpE7DlrNmr6WecABJF2PQXPMcbbPqOaTwh03ncnWltmZnJp1aTr++2cz3
	 55hPlWrhjvUL8L5sGhqvUfbiZNQD7HkDhtahDyW194oymBxIiDXd2Qsmh9l/JSU7HRus9
	 yYKLeuHFcj5aS4afSZlmodONcnezgyDu1LT2384Zxcq1nEWN9rl7Jz6ag1MdivKyeYmbK
	 Pr0IKQkkHuCHDSIOlSpqHDXXJlHWDR4E2ERkNSBpIHDIt3lz0phYAcLsfPBwr35SWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235942;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=6dDQcZWhyrEViNKcCu5IRDDY4G0DijeTmX1Hlx4HZhU=;
	b=M66sWaASck4Y62926Js+PQu8Iv2/WV+SUOHAQnVW7H9n5IwbnbOGJgqgSfu6pOSkzpzF
	 WT1VoZFL+cH2wVnuOMBERNR99OdvAPTc6LOzSpjNx9x6qaveddbf5xW9ftSIpG/AYV34/
	 Zih0eh1/t3FohkSCae5xYgByDqX+cMV0Lxs6VPqq9bGRI1/xdt+mS2QKCWMYNTT/BKtjU
	 NYyYgc23mQ8p05pWfc9qxWPVab4q6V+IJtI2X2HqRZA70jHTttWHgTk2YH57BgDDd6M+i
	 te0urMSsx3Wt3Hsp3Hjeul5XKKnMGv2DEzkmbbyKtTXX+26ogQRU0p6gQxigfvedAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jF9ZAc9P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+jM8htzX;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE8A606A327
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 08:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE8A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jF9ZAc9P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+jM8htzX
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797235934;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6dDQcZWhyrEViNKcCu5IRDDY4G0DijeTmX1Hlx4HZhU=;
	b=jF9ZAc9P/E8H45BddNkNo3VB/cL6nQwGSwoeAKdafz5w7NWQRhJhfwNnHZ7XszNhwWtDDI
	VF/2F12KHTNgQyKx54tnHNQ4at6f1csvy14BoPSuyCOIXWuLbX+efdaw/BcbgqlqUjFD94
	O7RXy5Xng+tRUQrBKKmIl83SWP+m4H3Ewy5n5cRYvgXS0N7PLYl1Hq/C+ADKyXS1QMYBK4
	1gWNXPDg+08Y7vrcEDkwjWRImYMNOHHVrczmUqglzvChFCimOY+WwIqbbMlS66/5XlOGh9
	svlRbN9ZoWb1SY7O6lcS3qjWRm1JTmpRnqLVCBfJuYp2Fs0Re9mzXFrbQUekSg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797235934;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6dDQcZWhyrEViNKcCu5IRDDY4G0DijeTmX1Hlx4HZhU=;
	b=+jM8htzXIwGER44W1ntDfK7/eWvGNAV44Xxo4GkuWm2zED8QE78/cGPQxhVJcf0xV/c++S
	/pb4xbHJTbdmj9DQ==
Date: Mon, 14 Dec 2026 09:12:07 +0100
Subject: [PATCH] time: Gate the compat gettimeofday() definition behind
 CONFIG_COMPAT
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-time-compat-ifdef-v1-1-3a1e230198f1@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBRG4a3IHfdCE5/tVqQDjX/0FnyQpCKIe
 zfa4Tc4ZycPJ/D0TnZyWMXLPEWoR0JmaKYeLF006aculFYZBxnBZh6XJrDYDpZzpJUuK9u+0oJ
 itzhY2e5n/fnb/9ovTLhGdBwnsfjd7nUAAAA=
X-Change-ID: 20261214-time-compat-ifdef-5e38278fb936
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 kernel test robot <lkp@intel.com>, stable@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235928; l=1884;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=yGUX2haSDU4y94Z5uc8/Uono8/gjvlg9CT4vcwGhjeQ=;
 b=VEG1xaE/9fh8993xHcp3lQpwYGa9heBFAmW/zK/sZBTJ1OgGllwgTpXGYKOPrik4qTYjUd9Rl
 wYTeO93lDEqBdI2GQtLBlDzMcqXXWD9uHmUbe/327I63/eoYfw+5/sj
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Compat system calls do not make sense without CONFIG_COMPAT. While the
related CONFIG_COMPAT_32BIT_TIME has a similar name, it does not depend
on CONFIG_COMPAT but can also be used on 32-bit systems.
On a system with CONFIG_COMPAT=n and CONFIG_COMPAT_32BIT_TIME=y both the
ENOSYS stub and the actual system call are defined.

Clang with CONFIG_LTO_FULL detects this:
  ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed binding to STB_GLOBAL

Gate the compat system call behind CONFIG_COMPAT again.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261212222403.fiNPujte-lkp@intel.com/
Fixes: dce21fb3d570 ("time: Respect COMPAT_32BIT_TIME for old time type functions")
Cc: stable@vger.kernel.org
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 kernel/time/time.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/time/time.c b/kernel/time/time.c
index 079ab34f61db..9d179ba93111 100644
--- a/kernel/time/time.c
+++ b/kernel/time/time.c
@@ -232,6 +232,7 @@ SYSCALL_DEFINE2(settimeofday, struct __kernel_old_timeval __user *, tv,
 	return do_sys_settimeofday64(tv ? &new_ts : NULL, tz ? &new_tz : NULL);
 }
 
+#ifdef CONFIG_COMPAT
 #ifdef CONFIG_COMPAT_32BIT_TIME
 COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
@@ -253,7 +254,6 @@ COMPAT_SYSCALL_DEFINE2(gettimeofday, struct old_timeval32 __user *, tv,
 }
 #endif /* CONFIG_COMPAT_32BIT_TIME */
 
-#ifdef CONFIG_COMPAT
 COMPAT_SYSCALL_DEFINE2(settimeofday, struct old_timeval32 __user *, tv,
 		       struct timezone __user *, tz)
 {

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-time-compat-ifdef-5e38278fb936

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

