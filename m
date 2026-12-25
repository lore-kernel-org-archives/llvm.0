Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160341;
	b=T7dcSvh8F1tyAQkpmDmBSnq/q1DZo7RExlyQ9zP5d6/Fw5Vw+4PNqwUANYZOzhcbus46
	 72H1K81RDF4Rrm7jDmcFsxvD3TgsCGSWnZBdJU/tOHpwr7GIUsv5BucbKs5BCnxNrbZkJ
	 TJzBWh6183VNQLspm0p5hgdS5EZ33eGfbFhcJZ9TSByvknCs9YbavBOHBflTVHMFFnJd0
	 yrCpNqMJd6fUZIs2ff6zy/aLU9dmB3wfKuyytbnGpay+I+Wk2ETGZ7kZiSU0AOZ4sQYIl
	 UgeKrlY1X0jNSdRnwxD668h6RBkedg+BBxhk+Rve9ajSjEHyXOFj/aDzdymygSdSVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
	b=oqfb6Mit6MXdCyfB4VmftSnmxV7+aMyC1Mgoe+QB9MfQDmJ/mn9EAIxZ2GxOPSTQyM75
	 CK4iVLgWs5ZBZ5UWx/nHBGGbbLquMRwERZQFWVm2gOuSQkXbDtljFMb4RTv5E+jB6golg
	 RVj0xAH+vPC025cPlHf8Hm4Ncuj0qL4FZy/eCkMf1cvrmz1IA/TQWBX3rotx/Vc1hZQhz
	 IMPE9b1ODAZqRjBxuN6goWrKunWIda+XGVbVmC9Eq5GVZBJbYQso+Phfc2yUnMB5sMJYb
	 YINecyqrAE+kzbd/20Z+cIes+FXC/Di4mpZve0Wt6vg8srr+Ubp3lE5kNvGdxc7ZI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMyLXagI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D6B606A6AE
	for <llvm@lists.linux.dev>; Fri, 25 Dec 2026 00:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D6B606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMyLXagI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so30078825e9.0
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 16:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160339; x=1798765139; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=kMyLXagItkKCTT/IzZdvlO/WA9lZXvV8e7mCNeaC9CWUxbPl8ViiZU1mlA3Ndd9TBX
         y7dOfAOfJky1WZkovaHM0FCpVPSGisfRAHOBbjWae1xm+aoqgutPZUWpGg72HxJ+IcY5
         Hz9nhYK4aXslSIZ+vmCpvSyZbYqUi63UpcSSTNURNCdyAnxLi13tNre2/+oyVot+vkFW
         i5Wpie+Agxs6iMmTKhFEpHfEoiaBV45PXvyaEbk+22Sr2InGCKGomP8K1PjRdM8hNl/M
         F0gsob5lOxXA9DyJzK21Bo42KFoihHfa69cPTzLWjsS5Z8OXnAjiWx/wc5pGi+4MRWvJ
         vJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160339; x=1798765139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=slKm7mrW4P9vWIPpjuviUJxBGvqHkhPQ0e09L0997wS9INS9I6LPZFBNFMSthHMBsp
         TeWOToY2I0GoCpPYmqUmQCpGo5gAfkpCWgoJLjDiaKIfOubCRIXw5LW3zfW+MMjc1tVS
         xpcYPDsxCHU/sFHAkYig7tj7S9Qz3wIZoRxnLatVrdAM9ykmLvgLcxrU29YhRWS9Atq3
         d0EmuphreP1UX1e7bP52wzI/0rcGKyjHOBb+jVkzPqPMg/q+n3BqlF2Q6zmODi2zO+yA
         hfCrtrmEDmbcbwMBZ3KYWIE3z9Y0RXHlDXkjVEbpgMYdhbLXn0jpZ67I/4PU4DPchYF5
         HkCw==
X-Forwarded-Encrypted: i=1; AL+hErHQYDCrdzH4xpSdh3xwUD10O966uGt5F2EBY4r+kD1fPp/sj9qxAd1bBucN75MueIkiEYi6@lists.linux.dev
X-Gm-Message-State: AB4q+uGDQ5AufeitTkgFhuIKKv0fd1wmYyA6onaMppTeC0wcPsIw9lsY
	iKwFJnJUMZMLyh51z5cBnZpgc2CmzjtYPjr+vdIHyrOwMUOgzNIB9jcg
X-Gm-Gg: AZFdTZf2L58BL2asNY62mzTtKvd8Aevp8lL43KXQpFM6PEy1EE4JrylY8Dx+Gn2L9N+
	/TMG9AaoBs1O/H4B9aJ/ADqVHxV3BHxQ3Z1mPShZA8ile9nZHS9znN6hFLIAFI1Mq6vs2edllnC
	K4LM2xsw8tQd/IQ6e31fTZAopztBJaW3JtnSOJOiep0OYbWqlYpXCsGRhr9Xp2h3OrXHAdcctlU
	mCDhgtSCEXXhe3OCpB5zhATgNxP/7ONHt4BzTrZ/5lIDeIg92pCdM84s5JXY3RO0LpeGTO5nuZE
	Iker5qqlcVhtQxZVyPh8Kz9Y0IuV09BObDJaWvdeO/QC50fhMBsRzpHgVHVWcMYaxmSeGAw1y6Q
	cdeqXagqzDXf3BkffohW4XhzktskX9Ohttkg1Y1U/Os35hsun0CxtBb9Y5IUxw76YOUFMfd0HAs
	GZPYJKmBGe3/QHLvewDcaImMMYv/0AHiTHQ/ybTZLujj05OWYt3vb4qbAHVHSa0x7uk7rEH9qky
	i8bADxZ6BNeCNdTW9db2gOs+kS4Nm4tW2pbwI037E40JE0qgLU9688NR57Hi0rI2phVCge+2ZTG
	h9LX75qpyiQroK+fKHVCAa4Eq0SagiYcVLdPZbc3NfEpLji6Ye+j6FbTXyTfqOcqMpcDMUa4oKr
	0u17GdcN3T5Eu6Q6Q3AzmIIWZ3iKsFtEVZCuj6ffo9DUo269G/fH7MVNRXgG/0Earcskmtkyb6+
	1O/WLS2T8DEXRLOQPBjCxhpP7btO+UAXVPkhiaWkhnKyfaZzBTTzK+tN6OlV5vC5nwsFBvUKjiR
	Qo=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr130769975e9.13.1798160339202;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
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
Subject: [PATCH v2 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Fri, 25 Dec 2026 01:58:53 +0100
Message-ID: <20261225005854.61216-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

asm/synch.h tests __powerpc64__, which is not defined when the 32-bit
vDSO of a 64-bit kernel is built. With the include alone, that vDSO would
get sync instead of lwsync. Test CONFIG_PPC64 there, like commit
1f1676bb2dd5 ("powerpc/barrier: Use CONFIG_PPC64 for barrier selection")
did in asm/barrier.h. The code of 64-bit kernels stays the same.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 arch/powerpc/include/asm/synch.h   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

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
diff --git a/arch/powerpc/include/asm/synch.h b/arch/powerpc/include/asm/synch.h
index d0e9765de..ef5b941de 100644
--- a/arch/powerpc/include/asm/synch.h
+++ b/arch/powerpc/include/asm/synch.h
@@ -46,7 +46,7 @@ static inline void ppc_after_tlbiel_barrier(void)
 }
 #endif /* __ASSEMBLER__ */
 
-#if defined(__powerpc64__)
+#if defined(CONFIG_PPC64)
 #    define LWSYNC	lwsync
 #elif defined(CONFIG_PPC_E500)
 #    define LWSYNC					\
-- 
2.54.0 (Apple Git-157)

