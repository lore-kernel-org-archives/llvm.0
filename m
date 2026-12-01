Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116154;
	b=cesnytRhDdov3cC69hppcRDX0dM86Bi+m47ubMfb11DSEld0O89NXRJrr+pOAhke9M7D
	 8Y0jEzfTTzf+r2oVxfAGNt8X4g2mkSomzaMQuzBJc0Pa1cQVy//BW0UZkHc4el9NndNlL
	 JXHFijOfjN+NIrw1xVi+SA89OEa43htZUmxQzONBiApIqTCmX9vs5/IS0ha7gPUlFdM9c
	 JtVeGyf7gVYmh+hi5qxDHkP0GU7G6Gltv1+PvGeF8S7XTWj3O6lj/EYpq5I1jsi38I9Ub
	 1jgpDWk8j1qyi3qdezTN0FETZrq1wha+2xYYIxUZ23ulyUl+gbv8VUERlOCBctsF7NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NA6YzAhhIO0WB2bOlA0a59DT9w430WmZW0ou63rjyuw=;
	b=KVrD/skezrmEE8RwvJprHiX7WxFwpcLVyKmkukRCe8KbyJPMyK75ItMEvHX63esKg0i6
	 5iiTDtO6pPsHXEofyzH3Wb0x0XavdS/WnXefOf5kI+pzZK+7HWjXAd06Z0HKz4NqgZDxp
	 N8ggbCwCfSmti7vdvPMvY4sQkuWZGCNIYCT4RUVxTNJnaBGJ+mUaDlJMTspSLBqo5KvjE
	 UgUWcoYZpmW9CAO2QMH6DNdv0085ib0dxwsKuzEVGystX7yZxPhXERA0lmQbGt/fLGCBe
	 DQZWcHzJY/83mQDiWeQ8ZPkdfxOs3aa/GfIQZIQONqMJW2tuJx6uECZBZH01Fk8osvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L42L3xRK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA04606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 09:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L42L3xRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51421F00899;
	Tue,  1 Dec 2026 09:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116153;
	bh=NA6YzAhhIO0WB2bOlA0a59DT9w430WmZW0ou63rjyuw=;
	h=From:To:Cc:Subject:Date;
	b=L42L3xRKyBbKaY42TuApMt5tbev2Q48mSF3XmncmigEeUdwjErrznsYQmpHHRKHQV
	 l2JRVu4FjSrRupjMcPxP/x+P5KdDDYPnX1dxVkPC1K+Gd6i+WikYU18pucS37R9AMy
	 M5m0/rTPhYwT4XeDD1D9WEL2/d9xNz0+Olgu+yJKYlry0th86cthyfF96ABRkFq3yo
	 Ekxb0Ujp+VcwwrI6KVW/KsL9Ix/JSo7fOJecahiRTVMrc2p0PteFblRgg0uixU2TKP
	 O0bveOJThOyk4bRkf6oRA0OMhDw75JPocI/3AH8GFR0QiAfAcOc3VtCJymfHbfWn2N
	 94IiSWvlcKqdg==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Mark Rutland <mark.rutland@arm.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Mark Brown <broonie@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH] arm64: signal: reduce stack usage in rt_sigreturn
Date: Tue,  1 Dec 2026 10:08:58 +0100
Message-ID: <20261201090907.718820-1-arnd@kernel.org>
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

From: Arnd Bergmann <arnd@arndb.de>

The floating point register state is rather large, and clang may end up
putting both the fpsimd and sve version on the same stack, which ends
up larger than most functions:

arch/arm64/kernel/signal.c:1112:1: error: stack frame size (1376) exceeds limit (1280) in '__arm64_sys_rt_sigreturn' [-Werror,-Wframe-larger-than]
 1112 | SYSCALL_DEFINE0(rt_sigreturn)
      | ^

Since only ever one of the two functions is called here, mark them
both noinline to ensure that the stack usage stays as low as possible.
There is no risk of actually overflowing the kernel stack here, but
addressing the warning helps find real bugs elsewhere if we can reduce
the warning limit.

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 arch/arm64/kernel/signal.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 80398ac83c3b..38774fcd0033 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -313,7 +313,7 @@ static int read_fpsimd_context(struct user_fpsimd_state *fpsimd,
 	return err ? -EFAULT : 0;
 }
 
-static int restore_fpsimd_context(struct user_ctxs *user)
+static noinline_for_stack int restore_fpsimd_context(struct user_ctxs *user)
 {
 	struct user_fpsimd_state fpsimd;
 	int err;
@@ -427,7 +427,7 @@ static int preserve_sve_context(struct sve_context __user *ctx)
 	return err ? -EFAULT : 0;
 }
 
-static int restore_sve_fpsimd_context(struct user_ctxs *user)
+static noinline_for_stack int restore_sve_fpsimd_context(struct user_ctxs *user)
 {
 	int err = 0;
 	unsigned int vl, vq;
-- 
2.53.0

