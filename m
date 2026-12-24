Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145760;
	b=AWK3pxgGgnVXH/7dcsZcLMzV49D0tU0ds1nQUhugpr8IrzMtkU2791ulJq4/MWHq3rbW
	 KwEW7fHJLLx2bj9P0I7WaJP9nCW+bMCBacL07g59fBXXrmarfexQovNu7np8vuCGr2e0t
	 AUQgr/UIRYs+rdRjyMiby34oBv6yACLT4fchMe0HrHgqRaSV2MddzAcO+58Ru/0s3xBC6
	 uFQC2M3VZ32i8wXMxCa6EvCWyQrquh5BuaQxzS+sdtzldFg5vhHc8GKNThgeDZrK6T5qN
	 fn75CfrDFEi9zLUtZGo1Mqdgg9DcTyTUjmZDpuIBM4KmEKww98IPsGXbKCAC3SutdgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=qV5GCPIc+0DGAnMnx1DTdhP0Tjjy0AtD6TW9uWSFutvw8B3YWTzbbkDfSdxnJMJsa8Gi
	 OuHxmG5/pMY32s9hD5EDXY8TUYsC8KDSVYk4M1DJVk/dQLTnG687WX6scg5YJwCpjj1Sh
	 P5dt6VSoHYt01JaJDyalVIB9TYZHl0ErvDXetLJVu/I0vgQSRNnfzAefHVjQR+TzNh8Ms
	 sfNeDWZvJhKh6WqRqA25f0PfvlStvudiW3PuezURldMNKj3gw9gd6EWFUaPi+3ai+QSqg
	 OdTgMQtHKYg3RBptuUe+ElK2d+/DUk3ZBDiE5PIgB0h13wKCyn1DnXxT9ZN0JHvOhgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/RhTWPb";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B9A606A6AD
	for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 20:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B9A606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/RhTWPb
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso24726815e9.1
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 12:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145759; x=1798750559; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=G/RhTWPbaIOMdDmExHCAhA8Gas7GfrdJtaZsdrILcSD8sZG4VG7CzAw3vyJWeV9SyO
         uMyOROaTTPp4tmRCFFFf0jjyyiqRKpvqbczn4Q/CFQqe0zJpRIP2nFIvfMSm0xxIVraF
         H46T+AnkoEZpbseScBvTDt8PnZIm5wE6GZSijFG/vzde2w8P/3f5Hf/rJscRgxSxIOLE
         7v6BqNtbj4SIrXvrrkA1PGzHCZT7ti0Cfhy5JjPlmKMLM1HI0vobS5k1VUU9gxn9tA15
         K8A/Zcgz5qCGXs/tQj4rBKnu71/O168gLQds7yWN8FHQ0ERAwnsWWCRRl1hRWf+DxrmF
         u6zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145759; x=1798750559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=kzscnxu/EbGHA6PPrz59jZ+yft9fAvfUbwyDBq1n+WepRA1UX8BWWaY3hxtf3z0+cp
         cTrv80W5UUxpN6zuwRuUFnY5iFFsLcYYxL77inlYUL+v1zLIzE5mkV6GefiqFBw6Ng0G
         8Hkzy5w1crVX63eQYLB66YtVlmrnkkfPRHYl9bW1yApwwRaCUVX2/Z42qYRcu59hPHDf
         Sto3zbdtG3lyWQfWXOfV4wcl7KBaOw5TIBbFno6i1iOcJS76kNx+Ck4e6dj4j9414B/g
         SoST5uvAeUD5sScpT8963JpVE6PitohWMrZDh/JsZg85YdI7KzrysFnAj+ylD+0oQqgg
         CcGA==
X-Forwarded-Encrypted: i=1; AL+hErEWSbSKOqMQP7SPJet9LeUOnG6kX9x2Rkv8U54R16gzZXAKpOE4o8HOVvK5J0Ouw6LxUz1k@lists.linux.dev
X-Gm-Message-State: AB4q+uEwbtvSWB0z64PlsLf7qYVc50lOMiXAAQgDDkhUK/Pr6GDtwjh+
	bsFyorw/dCt/fvEmyz7CYsXYN1fYv5uku/ZYEgyP9sxQ/m7IUHXszOww
X-Gm-Gg: AZFdTZfwjcPJSTmA0MYGnhK9QgFinuFiLkAmOZVbouGOLdwUfFW8BLIAtFZcleyKMZm
	GFlOYA7/RnhHlIoJDL71c2CEYMu/DsQ3duPjg0SWODqgZyYIOWsj8938cUo7knfCAS6c9LdSac3
	+8DWw7n0KDMcx5JGYuBBrkY3Fg10L7dlLxtl3NshyVi7hnvd2G2frcs0NEZ2XRuuU0U1FvMX8o3
	+PJutfzEH+gfcUwvkoockcfBg8CedY0vB/X5mmFKLpBL3Ret3z3+EJfYV/uNWHxOODw/opjjV4Y
	lvus97oxJm4ch99tdJKJq2+J4RS6td8Czc3ERnbheGRS3oVNWn28KpCTmhFdh7jV9NS8PJ4+naB
	bQZV5LVKpgBEBwQbcBB0/AwP/IRFFJZBU6vSq/K/oPL9xF7klQxsjfX7VTA9g4JrowRRNwUKYrR
	BTUXMNHvBwcyWMvJquoJy+2Nty1CivaQ46w+RP8B9EvSArmoMKdaFk3YmZDmyzbNteDLcLoHwNL
	l1J+82n7fcH1wHyF0emGDIic/AuLIXtATR/h1ayjAsI0+zhSl1V/4PEu5nOyJoFOh0cKL6BJHtZ
	GMHpOKEdx4tRl6/fIXz7JU6svh/5Ms0QxezKvGceXKgIToEWH6+vvv0ydh/vyBcf7cmoYZtFmuM
	nlgUp7dda6iB/G2nXHDx98WJ3ujd5DXDVvrz6RoKDh2ZhX7k5jSJkJxpjZvNRTToT9lVErODGhB
	yHTibkc9Hq+FC0Ko36zpFxRrgsXCAqJedruok4LJcTcVAmmc5dxbocelUCa4XRyacxNkBthLwzI
	/8b7bST69Z7s5/FV9SOpO66
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr189708795e9.30.1798145758581;
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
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
Subject: [PATCH 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Thu, 24 Dec 2026 21:55:52 +0100
Message-ID: <20261224205552.40369-5-pepe.schlehofer@gmail.com>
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

The module loader expects two empty sections for its trampolines in a
module, .plt and .init.plt, and sets only their size. ld.lld has its own
.plt section on 32-bit PowerPC, a writable table of addresses, and merges
it into the one of the module:

  ld.bfd: .plt  NOBITS    AX
  ld.lld: .plt  PROGBITS  WAX

With CONFIG_STRICT_MODULE_RWX no module can be loaded then:

  nfnetlink: section .plt (index 7) has invalid WRITE|EXEC flags

Without it, the loader copies data from the file into the table instead
of leaving it empty, and do_plt_call() can write new entries past its
end.

Set the type and the flags too, like arm, arm64, loongarch and riscv do.

Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..d367460a9 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -125,6 +125,7 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 			      char *secstrings,
 			      struct module *me)
 {
+	Elf32_Shdr *plt;
 	unsigned int i;
 
 	/* Find .plt and .init.plt sections */
@@ -139,11 +140,20 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 		return -ENOEXEC;
 	}
 
-	/* Override their sizes */
-	sechdrs[me->arch.core_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 0);
-	sechdrs[me->arch.init_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 1);
+	/*
+	 * Override their sizes. ld.lld merges its own writable .plt into the
+	 * one of the module, so set the type and the flags too.
+	 */
+	plt = &sechdrs[me->arch.core_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 0);
+
+	plt = &sechdrs[me->arch.init_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 1);
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

