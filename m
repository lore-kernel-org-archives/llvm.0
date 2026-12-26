Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309419;
	b=hP6pF4OjUa7v8PgjEmewkpegeQW2AXfdGGaCkBuyFAYuR5rLkwBL6rUc9A1o89VHDYIw
	 baAFIo1jHqZ1z2JP4OZ4xCBJtK9iAf5HRmz8d6MhIsuTsdEp1hl1Le9ENrP6zvfu2drBl
	 M9Rn059uV0Hz9lHRacMJ0t63zfQjavzWgHACZLhvX5DTHvn5T74WlzdmX/iDx+JYUO0k6
	 UsPx4a0AjcDtKpFsjWHraWltFFkDFTwHi1vS8LIE+FQFDxQMX2JHTDqwRl3R1TXYg6c3+
	 c3nhD3clzzts6GJDTeLf+q7/jAP13KyEAd305agJluHm6GzkB4vl6dmV7GgBmvDuzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
	b=mPwVX+zdrsCRyf7zLt7mMk4HQr/C5eN7BnUR/0ZnKQB6AkGd/FiuxTzAY58O9qLA1eSo
	 sYa+5N4Zh+q5Vn87bl9lWWnwXvdp3AWL6IIZCatrv9Fr7xjqcjtf2/+yiWSJtoIKQZuzI
	 FBNVQ9kMw2NVDi2OhLmDkYhaVuKE1oTA620UFxGpkCzFb0pbwwJtJD9+dhpSuCQc2f+D9
	 0fFAGAo0ZhJtxVcEp8Pl3vgOdLDtcGsTIT1HSdnwnv3YzpVOHk/iidIunHPPTOqzycKpJ
	 S6zn9TPpxWv1JboK86MQltK33lsbce5Lzdqq0cGKXMi/Ru7Yb70YKO2bkLWGJCj5Ejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvmFdSzG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859B5606A31A
	for <llvm@lists.linux.dev>; Sat, 26 Dec 2026 18:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvmFdSzG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso905410f8f.1
        for <llvm@lists.linux.dev>; Sat, 26 Dec 2026 10:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309418; x=1798914218; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
        b=cvmFdSzG4TKEgqJVNb0+37tE7370el4oxwlZDiJ3lLc9E4+oPPmLjnW2rdVdROK8ke
         i8O3JEWpQIZHzg3bDwMHYXeiRKzpIkuMEOUU4WSB8HFHzpCcohjy+yo7zqOANT7YRLah
         UE/LuyJ6RdLAIiUmYkSKBfFCXvBXf3PCrDrkfXzaqN6nlrtA3YgeoAqIHKQuVs1NGxgS
         T37nepzmjuzwYT5j+gDMOxcsTxorujtKQs00I89BfdMxBwfCJHEWj+2IhNyn8VJfWuts
         bfUJJx5J+6B7b7E4v4zgHkBVjWEKpBU4l/bEYl1h7Yoco37GTu2vSoNNspi4BD+CFrUx
         leEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309418; x=1798914218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvXcHaKMIquH0GnCMmUIjHaXgNoqDHXJV6fnVydsLOc=;
        b=C4W/tjco7n+mHI/S3ag3kGYga/gMc3W6A1Oifcn9YHu67nBnrnlPS5YQT4QaGrVJcc
         t2mSI/w08J1/aeGlcVWIAYsLRoNnV9ENG/rX6Lvx2cBZiXh3IkOcW/ZVPmtgCiMPK+h7
         KOXPoAZO8UZcSyalke8KqBZQ/fxEbY5OYyWelq8OXUU/nhbkTMc/nU8nwwgt0vR4/xpE
         RqUQioqp5lwr2IIQtwTsiT8UelXBnJdlBcp/fgXqNxrdPg/hUCz11gwBckBwB/BkefhV
         WF/iVmqU72uNl1eKxLVOYTTAIefqEBt1n2BlzqHwTdZhL12paZpZhxFrICxMqVu5Jfjo
         Z6dQ==
X-Forwarded-Encrypted: i=1; AL+hErEKHeF7muh+a1GnADLNXypg6dNjBljvR7wJ2SoZD+J1WySWR+w8TsQYePtZDiCYKIzjc/9k@lists.linux.dev
X-Gm-Message-State: AB4q+uFKseyklsOMihSItVCQ1iysEx44FdzydLTc8wI4l0Lp8s1CW/LE
	sM1xCP3u7Tmv1+uJ8bAXw4xYzwh9k4R+rLmdAJK3KUewMiDyfbjqp/c4
X-Gm-Gg: AZFdTZcx4RKYNKvVD/8GK6sPJgVBKZZ/Bb/m7NyYWZos/Mb29LcWLggqrJWqzZjWNhU
	HNRMLqzr5+Ka7S03/ZO9E3inzQaVG3qEprqa33ZbFvuejuDldlZaGcIGHNTQGllSX6lxGLCU16+
	+EYkIFhKMjOMkCqGU+UE1bBPxzbEv4xAGJw4aJ01dRWxF3Qi7gWDR+GzUPuEipUmpFU2STCqqWe
	AbG0xj9iwb5AFaw/N+wIO2vYmuTz5JYVyarnFglhDPqpgJ7eS4xzcIInjfMiD4Bi/+FQzmpx606
	R/BA+t/xejKi6h151bgrDdSXxHDWVRdkKHCwsIR+55DfInLTLJBQLGjuieWJtneavjgYXy3K5lS
	xcHXHHrnJE9qS8CgizlmoK2tOkX2800uc1oh0bcL3IxSKjgDwDbdxdI+mlWDdKFlGlTDZQwi/Sj
	3W0tSFTYcerKkXXHU5FXE1EeksdvMsYfFlguNuM76yWxozSn3Me1cAOfLFi9y+b+tc4nzmMeHwL
	i3DmsMgdP0TmDPPemPNGVfmWVuylnmLNl+fUaVVpFOEscx2nh3x2Mu6fONBYViGCbnhZuSc1LK3
	xnelhQSYfO5X+KXWwsgj+5mhhfa0sxJdA2jyxNuuJybJa188uaMfG5ZmTLHdAWDBaN5rTKvvSgc
	DW/aWOL2YAJZS/07oehp3VhSwGhufrJZkifRBYUZcqDNE3nmGHZRZ9QPZWzz5/x5RhJTYBcaayF
	+2GAkk1X1JpIh9t/olPRpk3zNh4pY9PkjhZ88YiMh23RG3UJs7nBBl9/zGfiTiC826NN/fFDFd0
	y0=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr255840435e9.24.1798309417811;
        Sat, 26 Dec 2026 10:23:37 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-bcec-8e5f-47e5-7dd6.ipv6.o2.cz. [2a00:1028:8388:a84e:bcec:8e5f:47e5:7dd6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm18048651f8f.3.2026.12.26.10.23.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 10:23:37 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Date: Sat, 26 Dec 2026 19:23:36 +0100
Message-ID: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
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

Commit 28187dc8ebd9 ("ARM: 9025/1: Kconfig: CPU_BIG_ENDIAN depends on
!LD_IS_LLD") disabled big-endian kernels with LLD, because LLD could not
link them at that time. ixp4xx_defconfig asks for a big-endian kernel,
but a build with LLVM=1 silently turns it into a little-endian one.

LLD supports big-endian Arm since version 17 [1], and commit
ce3267a39a92 ("kbuild: Bump minimum version of LLVM for building the
kernel to 17.0.1") made that version the oldest supported one. Remove
the dependency.

ixp4xx_defconfig was only built, with LLVM 17.0.1 and 23.1.8. The boot
test was done in QEMU with a big-endian kernel for the Versatile PB,
which needed local changes.

Link: https://releases.llvm.org/17.0.1/tools/lld/docs/ReleaseNotes.html [1]
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
I have no IXP4xx board and QEMU does not emulate one. Mainline does not
allow a big-endian Versatile PB either, so I changed its Kconfig and the
register accessors in asm/io.h for the test. That kernel boots the
OpenWrt root filesystem for IXP4xx in QEMU 10.0, and KUnit gives the same
results with LLVM 17.0.1, with LLVM 23.1.8 and with GCC and GNU ld.

BE8 stays behind BROKEN. When I allow it, an ARMv7 kernel linked with LLD
23.1.8 boots in QEMU too, with the same KUnit results as from GCC and
GNU ld.

A test on a real board would be welcome.

 arch/arm/mm/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/mm/Kconfig b/arch/arm/mm/Kconfig
index ae4ae680e..856c16d4c 100644
--- a/arch/arm/mm/Kconfig
+++ b/arch/arm/mm/Kconfig
@@ -773,7 +773,6 @@ config CPU_LITTLE_ENDIAN
 config CPU_BIG_ENDIAN
 	bool "Build big-endian kernel (DEPRECATED)"
 	depends on ARCH_MULTI_V5 || BROKEN
-	depends on !LD_IS_LLD
 	help
 	  Say Y if you plan on running a kernel in big-endian mode.
 	  This works on many machines using ARMv6 or newer processors

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

