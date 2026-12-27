Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376495;
	b=dPa4pvOg8qh0FhkOwY+9FshxSN53hgd+/xtfteu7NZrluFzXS9g4nKU+F6A24p5g5zrj
	 J8UkbbvpX3nY3shK5OFXQfVSReRyaEJlL1tZnKPish+5iwrijVslM3JY4zqxnTBhEYWdB
	 MbNEh2voEUW6oWJCEX4UMa6Xj0qQjnDJ1SZCi6rzT0yVnh67c+lVMHXKFQYF2uU1hz7Rt
	 //owaZJpVNQqXstnGXmvY7nA4hDaGo1N9UR9UyAV84c4IeW4sjYd6rXGrJk8XRynKfGLV
	 7WM9b92Ly5oISmqlq9ECbTCxiIK5jvwx1f32Ymaw4sP+afLa5ZJ2BvrKWsHEHLS6xnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
	b=zxttNMawNvyp5D9TbikVEeMXeBNw2O7fisHhl3hsDJ6LpLE0Qn15CIle46FLNHvyknF+
	 qRCBdK1tJ8tPR9w671xdzqbibmoYgkSEBtt/W50Pz3iULSsXP3BJdZ141HFvKZHNOH31S
	 aKxqda3X0LZ3zZLsZVdZjtCQOQ3GTXKQNGCW6mK9sV9CRKcQ/uktwNYgAfNjWnMpra6br
	 7eYA7k9r3XPjlpdp3fqtfgYM1Icnh5s/IQsG/BoorS2WzsC2Z7Ye2tN0irVAh66Q651aJ
	 Oqm0Rrz3AU/hs+CHQAU6IQz/iBivmQ08BkhEGV0HP+Acr3NqGVMSqeJLH8GmyRipplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbDFlYZj;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39992606A31A
	for <llvm@lists.linux.dev>; Sun, 27 Dec 2026 13:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39992606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbDFlYZj
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so42258625e9.1
        for <llvm@lists.linux.dev>; Sun, 27 Dec 2026 05:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376493; x=1798981293; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
        b=xbDFlYZjuipsT4xDAU3Wcbw5FwFAsV/bVv1+FLf1KN4yhBSmNURn1dCTSpGHggU8CF
         8ZmBBqTAif4ffj8tiC6bQw+23hwteR5sr6hRTzaiFvnZkHyK7figH4FK4qAdBNOogjIr
         fG3XQPd9DVSLu5kxLQ3zcjEHgdbkDAm9G55bj9gkn0Eopvqf8ImSSv0fb2PGVIkLnvCt
         2vqcoV+ms/iFB1FoHzXgqPPQv1yRzCQDBupY9XhL+kAQ4Jp9+2/4B5Ih4zoRdQLypUAP
         uOc0DErbh6LBQhcxV11wp+RwAr9W8274FBSUsh1X8KXu55rpmqrfrui2bSHnsu5fIHPr
         JzuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376493; x=1798981293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiR8Y0AwMV/PvKw8HPxVn/6R2AFHPam35r3zd3s69Ek=;
        b=lOYK6KnTEir9X7Di82lTMQ9ToQJQnxjbPkP9DDxqW1SFC0nQXHYmbDkwd2F0AQ22VU
         ngMJSumDk9nXk/p3NZ4RAbp0nhLTRDkYwtHFRL+s7ZTOXt0ketGmxyfrYHEYtUxdS//Q
         mMudYjddmSUAsMf6nbRv7VTPHm7hmDRY0C0lRkojEHTYbUmZ9Xj02OavAoLwT0ZoFiCN
         MDjY1i1gMa1c8bgirvihOk7RPLyVc2RuOtbiunjZp99VPuqd6b4OeJV0KsPXRC6J6Hvp
         NDeRt2WbGW9NBtPh6MRmK3wDiBiqvhlTbuC2waM4+K8tzg4d0moJ+g5+ep+oi79zOjLc
         c5jQ==
X-Forwarded-Encrypted: i=1; AL+hErEEecWeuG1YDIO0GghsZqaw5LVrLF+Kks1zsRbPQgh9y+ZFmjMWYOtq8nt4RSxe5+yXyyh8@lists.linux.dev
X-Gm-Message-State: AB4q+uGeXIguYIKq6ppJGWORBsSudhIfKmS9/cmvNxHC0pD9rD05300O
	T5b2PgSXOOhzjSfVV+14F/pHBavCkcCvSqh9kmcCTKEfXKQtlUmXQA4Y
X-Gm-Gg: AZFdTZcD5hrE+YFzrOl/x8n8bzW1v901JnZomcU/r36UddzzPf4CC/gjoFf4+vPCRMN
	pmAvFaUVvPnpiWjWB1Smx91KkWaoQC89ibXRla3+uRBjC+Ircp8FwZOeWZiu6PHyZBIXJSl2ani
	MVh7cjonSx+XHkbHUgrZOaN0kDCB6pHw2J+uXGRG22cQ2G7z9ms5rhgh25sbP/AGQut4W8egeEs
	uo5Kem9kr/NJtxg7rjkADujXkU1Dp0pl5fjsv2B8cnVXAbQVEsLhO4kCIxZoclSuCSKW+GKepSW
	SR0tNlnztuDsSwUILSB1bsms5EWJZTYeaCS3YVMCKV6bSDk7gsR+2+e7l32MxAO8cFak45xAWMa
	4huVH+yUjwpLexhwHVQXZhCtU+i/+9ozYFwpOumyqqkWp5oOpVq6qBtkIrMVzUB/GsjzP9lBWS0
	G7KkaHkiHU9iX0iPgV1ZEYOgPmAgUkcy5vV4Jm7ZdFWsAk90trAB0E2vvfFKzSzomZdD23CebMc
	iNnSMhMKCTB+oC+v8hutkjG5GKaJSj7czavoZvVA8fTuCMNroHNo7azHU7uQBLGoxVzVaHfeMmd
	7ED2kLLhv57L6blK0k+jnKpO2m5mtIPDXlk9oatapQusxZaUntZcNtqEMxkMCrTLfeb8QphLkM2
	/vXSgbU8mNaRtmlR4Hu+ziVg0/MS0aBkAoXFT0oD19yHGOcSnIsu2puujWV/xfLHegk2BS6/cPk
	p08vzG3K2wmZZlnM/ik45O7ivC9Jpwb/pC5ZLK1nSSaptrXIUciJUnjvuGUB8C3H4RNeBCIdUNS
	SGSAE5xqsYFIJAdzXSJoAE=
X-Received: by 2002:a05:600c:4705:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdcf85c81amr290470685e9.4.1798376493515;
        Sun, 27 Dec 2026 05:01:33 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm54622164f8f.17.2026.12.27.05.01.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 05:01:33 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] powerpc/64e: Align .text to 4 KiB
Date: Sun, 27 Dec 2026 14:01:32 +0100
Message-ID: <20261227130132.31195-1-pepe.schlehofer@gmail.com>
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

The .balign 0x1000 directive in exceptions-64e.S gives its input .text
section a 4 KiB alignment. On 64-bit Book3E, the linker script uses
ALIGN(0) to place the output .text section right after the 256-byte
.head.text.

The vectors themselves are correctly aligned, but LLD warns about the
address of the output section:

  ld.lld: warning: address (0xc000000000000100) of section .text is not
  a multiple of alignment (4096)

With CONFIG_WERROR=y, this breaks the build. GNU ld lowers the alignment
of the section instead and does not warn.

Align .text to 4 KiB on 64-bit Book3E, leaving 3840 bytes of padding
after .head.text. Update OPEN_TEXT_SECTION() in head_64.S to match, so
that ABS_ADDR() computes the correct offsets during early boot.

Reported-by: Nicholas Piggin <npiggin@gmail.com>
Closes: https://github.com/ClangBuiltLinux/linux/issues/1867
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with LLD 23 and GNU ld 2.47 on 7.3.10 (corenet64_smp_defconfig
with CONFIG_WERROR=y and CONFIG_FRAME_WARN=2048) and on 6.18.68 (the
OpenWrt config for QorIQ boards, also with CONFIG_LD_HEAD_STUB_CATCH=y).
All six kernels boot in QEMU (ppce500 with an e5500). The two 7.3.10
kernels also boot when they are loaded at 64 MiB and have to copy
themselves to 0. I did not test on real hardware.

 arch/powerpc/kernel/head_64.S     | 2 +-
 arch/powerpc/kernel/vmlinux.lds.S | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kernel/head_64.S b/arch/powerpc/kernel/head_64.S
index a54f6f979..63e2eb224 100644
--- a/arch/powerpc/kernel/head_64.S
+++ b/arch/powerpc/kernel/head_64.S
@@ -203,7 +203,7 @@ CLOSE_FIXED_SECTION(first_256B)
 #ifdef CONFIG_PPC_BOOK3S
 #include "exceptions-64s.S"
 #else
-OPEN_TEXT_SECTION(0x100)
+OPEN_TEXT_SECTION(0x1000)
 #endif
 
 USE_TEXT_SECTION()
diff --git a/arch/powerpc/kernel/vmlinux.lds.S b/arch/powerpc/kernel/vmlinux.lds.S
index 8fc11d656..84db2c1e9 100644
--- a/arch/powerpc/kernel/vmlinux.lds.S
+++ b/arch/powerpc/kernel/vmlinux.lds.S
@@ -86,9 +86,12 @@ SECTIONS
 #ifdef CONFIG_PPC64
 	/*
 	 * ALIGN(0) overrides the default output section alignment because
-	 * this needs to start right after .head.text in order for fixed
-	 * section placement to work.
+	 * .text has to start at the offset given to OPEN_TEXT_SECTION().
+	 * On Book3E that is 4 KiB, the alignment of the exception vectors.
 	 */
+#ifdef CONFIG_PPC_BOOK3E_64
+	. = ALIGN(0x1000);
+#endif
 	.text ALIGN(0) : AT(ADDR(.text) - LOAD_OFFSET) {
 #ifdef CONFIG_LD_HEAD_STUB_CATCH
 		KEEP(*(.linker_stub_catch));

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

