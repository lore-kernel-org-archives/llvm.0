Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852989;
	b=rCS3WUuw8V6e0ZEU8+x8wuFs6LFXR6pqIpbZu25am++F7TjLap2lkSaj55sw2mn9m19g
	 zILd6CLHFk0I/a9Fb4t8JYLCDilqah57+H80I3eQzP0qQwnJa/lLE3gVrYuFpw79OC2j1
	 pW/rrobOyQMsCOVxZTr9BSqA0ypAPUKAUdF8jXDqoo7URwugcmZIMcCOdmoDSCLVnC64X
	 noVdRMW6wA8cDGtq4GQeZWPavs6wvdOz/jm2sIU2ond2xxFjfGydlU6OhdBiM+r6cTAE0
	 R8AucdxJWeyWFyFGGsIfhqHGzqx5Qf0vauechqVRM8Xn78cHeygKokHmDWAGlyHt9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
	b=OhVacBrIHUtgtvWgxIS3gZRDxU2avybQX4vk+auR4Ibuv0ZLOAK1UbXcPSXLog5/8YHz
	 sJPt7qp6DT7wpHiiR7m9v2ctAWedJRMVloAKpXZAD/QhbSodJq2hNlL3iEMocJiPJStr4
	 ICHyA1xcjtYy+cbHuzLLQVVHWgQqkfuqsjO51AYlzMtutnBjdTT7ONvEVZM9gE3lTEt0Z
	 OtOljY3xjNZNGyxq725P3r+UpMn04glt40wTzVWwL7w5GqfTZIDkBE2Ul/sID1WuzTrx+
	 s0Bh/0zsM+CLa54HIcTczU6+GZY8M69QSZcq1qUE9NY68mJlmVnb36bJOP06+fGvhDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UE5imNL+;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDE5606A31A
	for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 11:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UE5imNL+
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1203854f8f.3
        for <llvm@lists.linux.dev>; Mon, 21 Dec 2026 03:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852987; x=1798457787; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=UE5imNL+/w3FL341TIER8kiMMgiz9r0j3ws+qffOom0c80CStqYf4X/l2ykSA6XJt1
         /LmbiHHLuOxi8sjVG6RfzFXYQBEMERHXeZeSWbGbM0WHp60G58Quik+pRMD0hBD5Acur
         6uMVbrlVpzIzKbZsIQr86+RhiaGzrZx87ld5Pe1zbkV6gTXBTp+RcOFk7j5I9IF9rZB5
         xUKwChEX5X+lKtD/Ws8NDAXAw4lGTV/63u8VkGiIsP1Brrz2txDaM94/tlzTVVN9+KaL
         QchQzHgsVf9iU8cCI5cf+Sf+2KWsjlkH4XBzLpHMOJao1ZEdFV6WRDlrbMEXeOkXj/i8
         ZDhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852987; x=1798457787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptJTshiu29sqnbRCOub4S3kN0H/5XuqBsPYbMPM33Ic=;
        b=wnWR7ncE3GCBrC535EpNdZpvh80t4loqHTwY49gp98GVsvt0CA2uhn0InfwMhH0HBv
         ju6VzJR3dRImm0n6PBunFgQihT7MvVfKkg8ZF5SNX6t6R7XDcv4+aIC+FcVbNbzyed2c
         ihXY/B479FO8SIVHSC/kaAe6EZ3yb7wZuwDlpR6xhFJu3sXd31HShW0jW0a3JEIbcqAg
         U27YlYedaI1Zvp4PP8k3Aj7ac/57G+TrV6h5/23rkzZSJ7LOhepyHJs/9QkzBeeyWCoc
         K9rMK5pbZHkVNRSBi5PDzC30skINed1NDuekMW1DVCuSo/3TCmhHE5dGVzNFaDulj2vJ
         TWlQ==
X-Forwarded-Encrypted: i=1; AL+hErF/PznLdQDzWeYmm4pOmnTu+9rywXVkkWgtlCLhPGDYjBhtbBZGRfbfaaAeqQqsjw2uT/5N@lists.linux.dev
X-Gm-Message-State: AB4q+uFoahWlgl29aVbUVu56sexM4yJDH5UGwKo7zqxt8d2uD4tWUCXo
	prXkRUpt1SYHrrE86HhV2Oy/IN48w89kGMMtOBe51KXWdm7m2ds1m1Lk
X-Gm-Gg: AZFdTZfe8XRCwlJ49+A7WaJykpRnCB99+a8a495Z+3KV9nTOaBedjAP0cCFZPAwhOzx
	gYkWKRWxgdlYt0nnsemciFM31sX+3IGBRELw2+LchlKBNDLSoYtbi5GtLbyqSkN8CzgNFN2VyUf
	F9hEul0R80/SEYYylq6M7HGYnKbRXKTye4OxFikTEUL4y+M0aqpNHM7bP7mdRYUfwEmYxVJtZkI
	Ulm85+yYzZRMyLoM4LbA55rjbmZRpDiptPmT5eEEihCRyaH1M/2SNrKPSs8lKaN5JawoKqXx/ll
	LmqALKOIMLJi9abRo9cnFki6J5dxDIOOqPoMsqcdOH0Flj/w+VBWcurVjh0bcSOfRvcNP4+Aviw
	549m5cmLmbOlSnetkzdNv2VP2soiw6whR9MdnVIojlpD+qN3EWz8h6Q60x6vbSiq1Xz4kbD6IUC
	+Y9807YI6xj6ZEqS8NIU8qAtWiK9M0vMGUsD8QZNycryCtvPqlaE+4maU9nH28hRnrOTMNAZN5z
	0laiqKakYHiMtRXpvMh+Vc6+P+3/ZRroARHrCc5i+OqrSvMzO+GJ8TvuM4HkzhrpWNUfDmiuxM6
	SwxlrIOF/6QYG1JnBcJCfVNSp1pEWd/TZWd3JpvESY/Zj64scqeFGbEnVIzVRj7XBHrryUJNmNt
	KlxHR0lhWxVs0cbtL
X-Received: by 2002:a05:6000:220c:b0:4ef:d9c8:f7b5 with SMTP id ffacd0b85a97d-4efd9c8f8c5mr4447771f8f.44.1797852986549;
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm10839888f8f.12.2026.12.21.03.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:36:26 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Wadim Mueller <wafgo01@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>
Subject: [PATCH] checkstack: Parse RISC-V stack adjustments from llvm-objdump
Date: Mon, 21 Dec 2026 11:35:49 +0000
Message-ID: <20261221113605.3092575-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

With ARCH=riscv LLVM=1, make checkstack can silently miss every stack
frame. For the same instruction, GNU objdump prints "addi sp,sp,-992"
and llvm-objdump 23 prints "addi sp, sp, -0x3e0". The RISC-V pattern
only accepts decimal sizes with no spaces after the commas.

Allow whitespace after each comma and capture the full immediate,
including the 0x prefix, so the existing hex conversion handles it.

For init/main.o and kernel/{exit,panic,reboot,sys}.o built for
RV64, checkstack with llvm-objdump reported zero frames over 100
bytes before the change and 19 afterwards. The output matched GNU
objdump byte for byte and all 19 sizes matched GCC's -fstack-usage
output.

Codex identified the mismatch, drafted the fix and commit message,
and tested the change.

Fixes: 1fd49a0b5c43 ("checkstack: add riscv support for scripts/checkstack.pl")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
On the same RV64 vmlinux built with GCC 14.3 (tinyconfig with KALLSYMS
and compressed instructions enabled), make ARCH=riscv LLVM=1 checkstack
reported 0 entries before this change and 524 afterwards. With
MINSTACKSIZE=512 the count went from 0 to 16. At both thresholds the
patched output matched GNU objdump 2.43.1 byte for byte with both the
default llvm-objdump 23.1.7 output and --no-print-imm-hex.

 scripts/checkstack.pl | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/checkstack.pl b/scripts/checkstack.pl
index f8011e789..8373bfa14 100755
--- a/scripts/checkstack.pl
+++ b/scripts/checkstack.pl
@@ -102,7 +102,9 @@ my (@stack, $re, $dre, $sub, $x, $xs, $funcre, $min_stack);
 		$re = qr/.*save.*%sp, -([0-9]{1,8}), %sp/o;
 	} elsif ($arch =~ /^riscv(64)?$/) {
 		#ffffffff8036e868:	c2010113          	addi	sp,sp,-992
-		$re = qr/.*addi.*sp,sp,-([0-9]{1,8})/o;
+		# or
+		#       0: c2010113	addi	sp, sp, -0x3e0
+		$re = qr/\baddi\s+sp,\s*sp,\s*-(0x$x+|[0-9]+)/o;
 	} elsif ($arch =~ /^loongarch(32|64)?$/) {
 		#9000000000224708:	02ff4063		addi.d  $sp, $sp, -48(0xfd0)
 		$re = qr/.*addi\..*sp, .*sp, -([0-9]{1,8}).*/o;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.53.0

