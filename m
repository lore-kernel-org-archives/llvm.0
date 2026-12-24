Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145758;
	b=dll677khvsSUrp3mv3ol8Y66icDY1ouPP0l3U3lZuLJ0K6dith3nrbvPg6I74ov/gUpA
	 i4fFO5giKX7nqKue8AchcevJnZ0qHaPApe6Ynmy0ttkF1s2YWB/ICK1fyrtv6OIICLS+A
	 6+4dPYVnAcRjfbvJFhg0BDsHtidjGcYjI+E5JZzFbcKoSAk5HAWu8OkSuSMROwzfvVL15
	 ys3wIYoJ5SC7FS9y1CNrXpRkhU+E3WYmjMquTbYN9uJ/j8ehhGRS4V0BndlY9+jaecIXd
	 Dtxk0xToL03q6no4ij+8sL8RA8VmxgIn5OUW9MjScrN2ee0X3NFD2OSYoooebIsxVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
	b=QaHljiPDpyd2X9NAvH7rpjVGiWj+hMQUBscFkmryn5x6t7cZopV/aaSXrJYnTmGleFrY
	 ezJ1HRx/Mf1uhra4mk/iW5TdwC67TGWDD/hJsyVrzLYd1xWgL8/DPuinhNHrozNGfy+eU
	 IQCzFYiCrXe3+Q4mDsnqJZ3tFRXEZnTUPJT+A3EWw+538LxVAraG2K1euA+9LiXkyBmpt
	 OTEk/HjvRpQmZjNATof6YmvkVY3Q3x60FGCuqwiBNGz4g23MxzxuE1AuklQsYBGF6xst3
	 gs5IDySF6iWd9+ioNi1KjOMdiTWELMhUs3cfYmDy4TalYC+Q4eN5potVxoBa8eDMHZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j0/hILWH";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF66606A327
	for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 20:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF66606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0/hILWH
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso107640f8f.3
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 12:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145756; x=1798750556; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=j0/hILWHGWwyW6utYEf+51snURvDF3FJvVTM+4Uu6xrcyHLqsb9B6UFwHCFLWyj/6h
         0ukEFjbISf37wYhmM/JTmHJvAYXunhcMnHTfD6Qx4VXkRh8+PgXExd5SwLHvy3Nmx+dC
         NGi7P0FqJqiKCYTw3i4I9mKFwVRZr87P4at3hCymlLz20c7AnU8+RGP4PDm5A4eNRC5B
         5uFCTB+fzQlLzX3irzGf4CX8dVuOzf5tdscHynRCMI9wgXsJo1ZGLJFj4DGXIEpXsSHl
         pUXiY9JZwRS5hXCbQe7aJV3pc1HQs96w7+06MW15tbWqLAOjiD5sLl6pt1DCSyFTdKeb
         QrEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145756; x=1798750556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=aMdMSzS0gczReQrybAqAO7mvS5TPLXLv6uQGh6eZS1WfzsRD9GP5+ar7KgGnQFHSnf
         xBGxGAqdwLZtYMxQ+Bpn5dFcLMUBSS7NoIBD1VZXoxChlGa4uqLsQHwcsAzKxvoVs86a
         xiStW6kK01jbeLtFHB98DCslfQHVwqJSUQxjPJHRCGqfeAf0tyN5MKam3ypS5V43Tc1N
         9SooUi+Jyqv4gyJ89m0CQAAve3/jAJ8ZYBYiscNDhTJaeCoCDR483xCnrEy9WjGCf8AW
         mK1WgVJsKp1mp23uTqNqpmtfdSNw6HdYPFn7TCrLkFYugcTCuGOa3nNuE0jQ4ypOpEI8
         qUPQ==
X-Forwarded-Encrypted: i=1; AL+hErHSxXAtJ1QiKMltTbapHWKyCsKvW2XnT1fa3MJsc6blPOsWT/dN1GAF/NtK/ku37/RK75LZ@lists.linux.dev
X-Gm-Message-State: AB4q+uEN4fzHGMMmI8CcHHi5CydTPd5JPjFWyYUpv9gXSTufciGS7vxv
	a9hp8cX9mXjybFasirPvKZ7xTkFEWu41m1mnsGS/KKMJmFkE98wp+bk5cVGBhfYBvpM=
X-Gm-Gg: AZFdTZewkIwqnOek1cQBCXpAeTcTmjJK8AyV1DuaxEKzUqpgE1iKHjAMIBTJJTI+QWa
	bdtgB6Ut+HVcKDBFSDvzS0V6aYZi6ODxmLALCbjkpbqipYN4BakpVC7eKAkiVqJdYkCvwi4TRcW
	eJn9hNe6r22Vu3cLXtlxe1LmBlnDsX8ueE+7wm6FwGgW8npWr7xsMGjzL7NwqsO5aAvrXfofhEh
	xLzKnh8z/aOA1tqw6sb41AVZcFHMfjlEfTpxKauUc5Ku1tVVDdyDEC+Tfr+lBIAxyTQsZgBof0X
	HPWq/Ke31ZZTixa4i2qmq6R/I+sYFpw1ziDAxkuAF/CSDhblJtV6eFB4MGtBry9oAnFBBs2/ymX
	HeYDpukuXibfoaAINp2N/+aPBhgKQrfZCUyUkLKcOVjQv38XjHf8Vp3qsCjs4bnTRRmCGbIOg6D
	pSbO3l4YmHZXUwfzvCUOWEAk/dKe0YHXZ4l30hLREimwM/wR3H66WWrL2vAp7X39M4l/1T4rZvO
	p0VXRz6v87zuMSXrSlAHTN89rSx3NtaThrX5T7Ulvp3l+kbUW2yAnTOX7hsSGVlsx2xGPs32Pqh
	J3Q/tKgc5RCF+0HHChlCuENkochKdstUbC3Mq+wuBGrzLCzGSgpevppvo6vbHPDn1c2Bsdh5H+s
	qFzX3kkYVTMT1y3+i+u+6+mLA88k7BAOjkIZe8Di+LiR4wmxSISOGv5UUEQnqd++hiM1AtfotHo
	6TJiQ+VJTt/wbyz/2Qbu0wyZ+G5n4NKWRdSvnQKfFddzVVbr9qHePnTpXhz4aGq9uJFP/Rzmols
	tw=
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr4457252f8f.41.1798145755965;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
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
Subject: [PATCH 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Thu, 24 Dec 2026 21:55:49 +0100
Message-ID: <20261224205552.40369-2-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

