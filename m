Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145759;
	b=2CwxrPRcTdvUHHkNJK9YcHK72FFM/l3uR4+a4p+8b7iSm8BYPIOBaSFfUgTsIaI5LJaa
	 Hh7rfLtp5lBaUiCTAenv/m+tT/0Yj+OI43p3ZD0sRFjxknyjU0nh8r73B7erjfcDG6Hv5
	 fDQ32rcFhAOGN1lVYLs8o3yBo66mOoYAMxowZeXSvtw97nSYAW+3zwnEpqHhmjNF9Xiuk
	 u6SuJ5Zg0Dja936VkoDI+1n6+umwts8fI5s00klPJEbsoAXb+qKcXmg56PmodEZwTKc1P
	 5W2vCxTc1RcPcEdVQhn/QPDiUaVejIlyuTh9DblaFcnFSCsmL24R3Nrip4/6ldQ7p8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
	b=tdMIhYKzsS2O9wVktg4FumfPY8jXFE1Rv99XQHOjhuLEnF8ryUGIHgiFMhercjnJ3ul4
	 BNbtC6lKCUil8pIdNhQ4SC4fHvofHNTrX823HWVZs6CBMKY/8NHcgGWA5r60d7Hr1u+ZE
	 ozLN81ySU6Slv9Op1OxPm1nY+vdI/vfWXGlA/ww7Xxn8Bp+ogctqcLTBdMsl/vCvMmMH9
	 kDdXxY9WpbXF4vdqZzBvaSH8GrGI2TC/I0ESi9rdJ8cSRG/8QlnpncIqN+WjN0irdHcw9
	 6IKGSSZMDVfyogqIIFr9WpMMyL3I5u8EEU+tJwacT2AJLsS/3o9rzwvq9x0zr4MhAog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li+1Pnyu;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B860606A33D
	for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 20:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B860606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li+1Pnyu
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1818184f8f.0
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 12:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145758; x=1798750558; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=li+1PnyuFR/upfTMHXHe8+DRqMM1t1E1c+OrhYpCbmjI10AqdOIw2cKzOdecQjbOvL
         dGP9lZ/GQmEGqsOzofCCtLc+kByqej/7671Ded/CokHm9hHmcNKH3ZGjRG5v8ms+0hrX
         Bj7d1hU3udjJHTmWtOabEQRwTE2yZdW2DFgPKbzuyZ4brhVTv9C4XDuirhJR3Nf/IHW3
         1gBl1Dc8jV7cbj7j9ZFoTbrumeGPfcafCx1HG2DXFcP9Ts4yS45V5+CpcK/rzP2mtalQ
         2QDG+agofRN+OvmrnJ2z9PBoNyFwa3TPkKfvJa8ppwMhvmiQkgWVkLXlGUgJ5cwZZUvS
         sUeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145758; x=1798750558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzSWW+8cArooKh6rSEmZx/K8tP5XrHVLiTrj8D46XNI=;
        b=Li0Q4GKwmt3JMiUCqn4MJ54k3sJ++tGaLvnSBwLQuHyihL38+bbRDqEzv7qpIlvAL2
         tHGRKuf9JKrhRwK0FlltxCe5jvUEPVvnCD2mAo/bQ7cezDTpHPDHhEldDQiQNq2zV6Jv
         G7kYr/7ZSj8auoeENbKCg9nu3PKLexJCkpcRDy2HjLRPFt3b27p79b7tY6ilIR3TK4lT
         HhOaQmRSfplsQe7C3fQNjJAJxlVxEOCRDQQwptMFVo03nudjTCYCnIqi8I2AP5ZlqCtN
         UccSfEt4Edr/NCZAo9NBVuFfuvq4MFwfqK1Qe/w/cRy1Q5ygopvbPnptd+KyW4Jwymoi
         OZ5w==
X-Forwarded-Encrypted: i=1; AL+hErElh2z5gEsSau+wLzjUqisorhfl3GtUW6luLylbzgoHlFhW3CeFLYebNH9tPCWvf068tQB1@lists.linux.dev
X-Gm-Message-State: AB4q+uG4D5cHNgFJQmeUnSWBGm93e+EcpIYifxkbIjQciTyV3NdrSRng
	4FMka/CHXm95UadLQEEIatUhqGUNku/QaAXTU12dcr4GThB/IilcDaCP
X-Gm-Gg: AZFdTZdROM02slPvNvLrNX1vEatr4cf04yqJMJxPhT9rczBo5aYymULAIR2tMgJcIsM
	PCYW2alNuJ7Q0+lAQsHEebBbdkPVgD1UIa316pu49MNuvyNQlbThKdb+ph4SCS4TmUcoisIZgHn
	czBof4ojejSN0HmdocwFE5iaMHtyowRJusCT5PfVgtTUa+96PB1Kg2fNLm2WvQO71vATlXx2/X7
	e1PGT4QhxiohMDsjbjfS9zpzyPxNEt6wDB1lo+8WRDmz1vcL4ZCZE0AvVUCsOWlgUbk8arP2F1n
	X6iVQK/wN7BNvR+Gu5rSGzHMLx8lDwfrL7Pp8/tKVirypF7ARVRvTXTuMJN28wahqTpNFKge1ue
	yjYLY032KdHud6F2OoCV/vG8DocQuDDGhA4zSlX9X71FiXW6IqBAwa2Qo6g/PuAD8pJkCRqnhNW
	p94cUfUe7z9XsRyhD73Bi8i5U1g1X3vcek6mlhJydPP3/wpucFhjxsn9mN32UQYXTh2sL8qLKN/
	YJOsAmIbXIhgzFz2YhMQX8JRR1lFsR72lnIiK6Gpjo8modEIa5mqk7uxyAKEfZY9xm9x7JAfDj1
	uLn1JN+3rjn7+plGMBxmHB4rRp1RMUz212/hUiEg7Ry207PzuH8Sj9hZYS5JOno3DfeVlUa8pmT
	Yol8ekZuMgRILW2YLmSb2i56NesQCjc2UCA/Zx7P8I2BK5WA1GOeXsMcwCw/gAAllfU597xgBJ3
	KHQgY6KgiOAFhSZ0Qyho5G9NxqFhxvttAAgyrz419eIlYkdZ/NDi+a4t9OtmG+1mPZn//s5mDLV
	CE=
X-Received: by 2002:a05:6000:2381:b0:4ef:855a:4eb2 with SMTP id ffacd0b85a97d-4effb7a5c47mr17610772f8f.2.1798145757724;
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Thu, 24 Dec 2026 21:55:51 +0100
Message-ID: <20261224205552.40369-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
-- 
2.54.0 (Apple Git-157)

