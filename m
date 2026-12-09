Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808465;
	b=FM7olcRpN/9KRUkK4mICt6vn4vr2+dV8SMtC6KOxbZGLLTNXL/nm5IZEPNz3IKWyP6wV
	 +WtQuXASBAJC+2TNFeA/zKTKgPgu3bh3uLt1BCqIeDqjHS0YUuoPvWf5gcxIvE59dHtdZ
	 3MBNCGEjBTMKMnv9ZqcLr39W8CzWGxSmObaBykjbrlc38zE1lvur/hUcv6vzP1VkndqwS
	 LrKPS1dhoLncPD8zpZKx2/HHIAXpVyudwbl0WZKzwZKbo9qKR8QZEOtNErFHGf7u79xEZ
	 CvFBkZNPGH7mhEmylGQOMKkIfBCBayYdesSXa/fO/bG7FyJ5tYiAW5h4/aZlJXHXRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=unR8AIPf5yljsakbg1sajc+n66fVv7aOoKXrKYRhSc8=;
	b=VfRlvPfFYCKBK2oQs+JbNdTS61itn/HTr+UrHG2YMztOccU1lZvyjFL5P3MtxvXlA0jt
	 BXpfuiauaYT5fryWNS+v5DDb41je4dxqH7lE7eJS74cSd9WpU14idPOMmpbkOyBx4yxuP
	 5bvfWj3V/+vqIP7AzUa85lI+PiL28J0REJIfCmAWWFPa5Jj3iSnQmhnuGZksC+9gJ3Af8
	 YsaURJ8o9D8yAIN/TX6ANWubTMUsDErLAmBelxOEpZjbrElL/NqE9YWA24WF2tyHoVi+m
	 M//j6AIjRV19xrERlGS6lM+a6QYS6vcfAoGSI8JWshNwqmMps5226mLfRlbDukPovWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVnHPjJj;
	arc=none smtp.remote-ip=91.218.175.19
Received: from mta0.migadu.com (out-19.mta0.migadu.com [91.218.175.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CEE606A31D
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 09:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVnHPjJj
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Jk4gnzgfH/ZGY9MlEqxaDiqOiSfYuo1QiY4FiXw104g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808462; v=1; x=1797413262;
 b=PVnHPjJjrjk9zYS4Nus6wsuuOmvr340GKVN2qkfjLDf0A79vClHPhxbUFvs9NJgcSzQZfPP/
 WxErnXnbc7dbrodntkbb+amIpuFkt4rqfIiFR0nPHKtf7wzXpX3pkIKPF07xUv559MccjkGLPVw
 dAx6wxSRMX09S+YAGo2mjgbg=
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d627429ef1f74793;
	Wed, 09 Dec 2026 09:27:42 +0000
X-Mizu-Trace-ID: d627429ef1f74793
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the compat vDSO
Date: Wed,  9 Dec 2026 09:27:40 +0000
Message-ID: <20261209092740.1055831-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
__ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
that take operands with the "rZ" constraint. The compat vDSO includes
that header and is built as AArch32 code, for which clang rejects the
constraint:

  ./arch/arm64/include/asm/barrier.h:118:16: error: invalid input constraint 'rZ' in asm

Rather than drop the "Z", which lets GCC pass a zero operand as xzr,
define the helpers only when building for AArch64. The compat vDSO
doesn't use them.

Fixes: 41503c80bfc1c ("arm64/nospec: implement __ternary_nospec() and __ternary_nospec_eq()")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    I hit this with clang 23.1.4.

 arch/arm64/include/asm/barrier.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/barrier.h
index a81bcdcf12bf1..1f7a4908dca5f 100644
--- a/arch/arm64/include/asm/barrier.h
+++ b/arch/arm64/include/asm/barrier.h
@@ -104,6 +104,8 @@ static inline unsigned long array_index_mask_nospec(unsigned long idx,
 	return mask;
 }
 
+/* The compat vDSO includes this header, and clang rejects "rZ" for AArch32 */
+#ifdef __aarch64__
 /* See ternary_nospec() */
 #define __ternary_nospec __ternary_nospec
 static __always_inline unsigned long __ternary_nospec(unsigned long cond,
@@ -139,6 +141,7 @@ static __always_inline unsigned long __ternary_nospec_eq(unsigned long x,
 	csdb();
 	return res;
 }
+#endif /* __aarch64__ */
 
 /*
  * Ensure that reads of the counter are treated the same as memory reads

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.47.3

