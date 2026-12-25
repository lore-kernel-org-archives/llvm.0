Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160341;
	b=UhwXfRkqK7R9YorVmVtCTnZr4MEPEZDLx0G10LNumGrh/KeVMA6ZjpwUzik5yCfnxO1A
	 tIUPqQVZU1xs8bq3IPwhYEmMizlsDhwEwIKVfxgC3s2Pc8V5xSmcuOgEuRpNmK8n0b+Sx
	 wpQFiDsCAmoVL6tpXQpnBuDlz1aH5pSkQ2Q7a67uSpCmP8D+Bkda6N/fdQcJmGNHz8zYy
	 Ygnb2/D+Jblf8uCOhdkM1zXj8dR64Uq2NwDmwKnx0xvOHnogHCA1C4wdDSQ4wMdMePN0Q
	 E0H0lIS/Xh1no+mXPVRpBgvn7ZmIdMAlKnGHe5CpIKKfNEn5xqSTRnyXrGb2u5jejzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=1eizerZkDB/x9ZkQA9Wzihds/m7LplpoQXstiEPKnezzzhXEOX7aYLf1ncXqzTgltFEa
	 idEzNa4EHET3YMoh4P1aGtuzrDmYVW4BJ02S7Zj+v1PqWG2sRkKtJuavacFmTB2XZi8LD
	 OOch9MKHpRjaPDNDNxJ++H1BM9GypX25DIV55p5ddCCMU7Wh4NSY1Tv60V03Ic5rz7s7y
	 VBYUKn3U+u3iX9TmPwoc+hTxNEyBcKraSbABDorgCOaWX2KtilqQnBrEUA12cQ+48nuzb
	 Kp5U2lUC8sLKuiOQK287WH/uGpGw1LSkGHMljGNaeykn/2KebLoNeBRzD5YyY2xmfbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFLqg7Mg;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9790B60A2603
	for <llvm@lists.linux.dev>; Fri, 25 Dec 2026 00:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9790B60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFLqg7Mg
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so23361755e9.2
        for <llvm@lists.linux.dev>; Thu, 24 Dec 2026 16:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160340; x=1798765140; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=XFLqg7Mgnsg6qO0rgCv/8FCYeZ/JjV+UgQZBCbxI2kc2qM4/SQ/DAsJgVyVuOsN3SA
         a7F2L5ceUiaZQG0rjk5ihY+DN0qlIwrPFB91WbVoft9CKddBSXzYEIpo8eVCHbkmHFXo
         +H/APAYYFOu7ezbI7B4rdAsMzNoWhx4AkhpAv6+cXSk2ews8VteF3F3j3OGXRK+EwEda
         vj1U8NSjvTqjR6I2D+dGcz2Yd5xbnN3hLikVcGzKDYVayAUollhTMkniE0hPCs+QSnAV
         9w++QGkuJfpI0cxEGbUNMvKVF8MAic5Dp7tMje7I5Ip4259rYjK1br0eWkVCuutYNz3G
         HY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160340; x=1798765140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=RNv0RCZc5n6+EB+9NCXL1UqwmdfKmu3yeWkHA13lsIMYEuIcluZS/tiuU+upoeubhR
         6W39oPuCbd6BneicRW+XTQ0DCQEcF+0VDMf1zaUG9yRVwC+PhhZwgCty8rgaNRXuoV5H
         BiGvqlcUtwobIwcoA+XDbNxY+Yka6oz7bEvFCnQzEQgNfnkAgbJtCDJzoSkbE0h3viJi
         vX+JxKPCseat3OiONfmWGVGUWlnVgOk3YH++iSBnTtyY/lYDB7XPpRj600GJANvJJtrP
         Ft3gqOoQF4pME8FVym1rTz16rmrvurlezrcu6dckg913zu9n2x9GjiCDfM7al2tqt3VY
         YvUw==
X-Forwarded-Encrypted: i=1; AL+hErHo/NuQl3DhQBwSi3Avp0ipaujlG0VgAtcSJ50YkujtyG/tZNz64a4z3+KISMwTmmpa4hwI@lists.linux.dev
X-Gm-Message-State: AB4q+uHA00gylJyr7W0M9Rm+ZYpDKSqeKeJ7KwsreeVPBEiY1GcO+jfY
	G/Dt4BduoxfOu10+QjiFehL8jRJh2lLKeS9GXADK8UYgIT7cBR+DCnk1
X-Gm-Gg: AZFdTZfcWkem9YqYxFSD5ZFai/5Rv0MUUymnGBDPPUZEhdFsMclTVCpo4PgZZIm6Hgy
	Dpv71HGBKJGRlqpn4ndkYg4o9gOt/k9VwR0B+1vjiWpQpi9uL/eNg3MN311OJdntHfmBNCA0h1x
	YE0WTKSW/KapHHd4jxQUphRWn88898urLPSpgixLbGXhfZj+P9QP17drvXHGfBHYgcB66YitL2H
	Vx4GUY1qvnBjMHGlc3YsgTNpsM+Azj1v24qWFsSBYzhiwFujHAdCf5KZMpq1kZZSImFsyWbFOm0
	izzfKTOmHeOaay43SxuUpwZuiNgI7TRtdim/uIIXvPnEyYRPMxlsQ8fnOf3vHzw4A5PQmiyjVrU
	YOWTXF5KROGzKFOp4yxYPiCQYXAk3TIuqXGP8odqHDNVjEte1wjlW/H1f9FY50sM+rJmwLc9mrw
	Mb0HthS2QCWqG5rBhevuET/ZTkKk66ychngBJEnepXjAZuWAm7SvvIjtXU6B3HRO25O36jD0Ea9
	WeJGP6CeSrgGfeKC0Yl47FyxYup6V7MFACl1LNx3r5SazBreNgHhDmnj9xhJVdJr11aAd7W0URd
	5/ogNpS57xwlogc+1KhSWK5ELjqzqo/9SknnsBDbQU7ucZ2zXDYG+5FUwM2UCpB9Da7TWsF3BsU
	Q+CGpL3R+Ucp61TVpjnE/mNrpv2GeokJ6Zn8SrkQ4z10rH8F083UjVVxnjAMXTAQFceIqp5isXe
	tluDs7fIpUxHpRVm6eBVL5VPXaTUWubUNqcpl2kd0On6a6cKSI2axVSQRsw9Ft+td5CsZ/+l0X6
	fA=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr179540655e9.12.1798160339987;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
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
Subject: [PATCH v2 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Fri, 25 Dec 2026 01:58:54 +0100
Message-ID: <20261225005854.61216-5-pepe.schlehofer@gmail.com>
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

