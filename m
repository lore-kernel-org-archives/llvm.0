Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=UkISrzPCH49CPWb+Rdn494Vlqiv8HU49V60V0ETSkjO4LGZ4I/p2lZh8PvwTNBx8DgKO
	 MfM0JTGgUuJSZwkSx8J9F2x7swFFInxLEsfLEq6UEQBm9BSPcVjkBlQR/GGGAaRW4wA17
	 bdSRZHmvEqLEa0JUSIFebaaxQzp3jk4pWj03aQMg6aXf8ssrSpolCib3St2Dqselr1HVp
	 m/x32qB4Z2BtJ6DQgVaS9p6/gyUWcKZlX3lKs51GgPwRLR4LLaYhL58+FG5MTpGKJ3gin
	 RvgMTpMYBb7jXX32YlRJVAxfJjPUEcHIIUofIhxW72dVfB/0DemPgAy9RliJrUZU6VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=Qti13IfW8TwbYLhRZ8v/NWUSZn5IPR3nYBmRbBlPQLbhAGcKt1GDMAF8qGWV7bsP50+u
	 ZINx59ZVlUvfmJVPgHA/objQzOwAxD97zYqhu1T6nAlO1HUWDsq1NzTac6Xsh0g1iDxjW
	 ahJRiRMacGp/2zOXEnh3vJs5LYPL6hqG8AM6srNaaSKjIFwVjlnGqlxwpnGSvCVP27a87
	 rj7qIvvZk7+A6k5N1J1WT3mnNnvoiHGxpV2Sr9/xOrUTL3wDEz2//qzcaU5PCSdNvv8lf
	 nYvXaEiTW3o8v1Ns519dsQVRXpnFOdtPmr6OmYzfmhiq9XUl6wlv702yeV/VbufyrMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n0CqH47D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06451606A32D
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06451606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n0CqH47D
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55be673e029so39711cf.1
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=HChBSHKOFHv3NUxzHA2SDkCO74cqU7KIz90mDFw0FrnCrlvNfRgej7GwDqcjAzSlMH
         3ECX8mtKPquYeK1FsAYHhZHtcIfXZS6FmDdhNMD+xUJMwj3T3WTgYkTf7ahl4UOCSWke
         b6yQvjorOr2v/B370PJ3+LcaFXjHKmh2vaNgWS+ZBykpu5bh60p8WscI3mNbp84xhSJc
         8c7CVokm8YY1XBsqy2kOENNrGg6e9Gf1b1uDlddBS0bmw8pVPiw5mI4GEL+wZzlicfhf
         8FJchsC6+Jtqup/UQV7taKWYPGtHvC9S90udihUSA7ECtw5/b6c0xWo4HH2ScemOWZUy
         8HAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=bjTVhPFSGoLA9YCTXApd5HsiIRkdU7mbbYhDUTMt3fE=;
        b=TAwRJkHE9qzM0hI6R8rmx1gnpK8F6yootzUtzFmH/MnjIguJgnrsd9bmjge9jLOMI7
         lasBaHytlg6O4A9HPmif+ycD6+lTpqnUZ76GqyjuKDRCIJFXZwJq6vCB8RrEwBGSgj+p
         tyHy4bDNt1dG9MgaZQsFZQkqPjmkcEtu3vrE7q61/0A4YGbA6O9/mr73xo/A/GRzWS2v
         wy4LSTLhPtS46Ja3nfEfFWPkL8z7j2I4AteYqzSMm/iycItP/lI7nmPiib4fGzQcycnI
         W57GOiWLozM8Fq1fvvVm5PCuRXXWuHEOyjRx+ms01akhLasE2LLXaKkHrwcxFdy6pN9f
         /TgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=n0CqH47DC8Ldfxx7eXGVv3TPrYmL9NGT7+xWk1CZ/Iciq75U54kPAq9e1R/cQ/c9GB
         rPCmBs4McE2l4b2sr2bb7wBfIS/Mnpe9+UZLrpqpONBun9P3ycvOd6NaYX4LiVntAtQS
         Umcbo2Pib0cLtxQQMt5E709lQgDlpdEAbOqyvk981aNQ4qpbb1aEthpBNIXWMyRDahFH
         1/1yq8HR2v+8SylAutjtVa+Yu9UH4XO3qRxSlmR/vmLKFWMxSDnal1oR9UFlNWSkJgMJ
         4RTvA6BTQIlQ7ratzF3ubso6g2SvyKM31RAVxE8R1xn+oB/GBBCmYBb+c4+Y94MAwuYG
         F0Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=W5SJrviemNGsvuyvCdttWANEE4PDemCChB2OnEgb1BQo5RqGcURX1lZN/TTEHsVTe/
         HozhlJ/EPPv4zTjmMCizuHggZrcC4qfEx7pOWwoYw4qj6TAYaMY3smfUrGFznAEUumo9
         hvHaQxIpvAwB+hY1TdnMgRdRV4hfneYzolohnS4lhrNA1VhzhoxitDdA6Y0+yFmbOd3y
         gQHwAeqkiyztmuRKg50vNrq4huz9vjuODmilEOfBgEFQ0efHAbD8VSWiIwQ9G0HvE670
         RkOhOiXv3IxPEU4JYQQ4AsgO/YqHL3uiOkyGlymjN6q68ZQ32ASUaJEOQ9C8ut+Puodo
         0+zA==
X-Forwarded-Encrypted: i=1; AL+hErGdv3CMLGwvg+kooKh7Cyp5RTUSVRTCb92odld3E3c4Sp35/PRBGfG9Lf72VBW/5K/I9i33@lists.linux.dev
X-Gm-Message-State: APuU4Z/ljM2va9vgex9vBDdPJ7MoO3roAIVeeByEHkhkysuPxYllUobg
	Gs7YdElplvkFtYbCb21nVCtGE6LzKR7FFnmys3fVVDimjGiFbkDz0q5GX3s0ntm73vxDiqfab5t
	+ztieKXREferl2fb1Qfi4bxRX+mrn2rhzFejscwgw
X-Gm-Gg: AZFdTZfFL67o0UXiQrniOYnXHVU+8QcOK0b+AYZ1IgZDWaIajXnpL0MXkGsK6OqgZUl
	pdTrXaTaFWtxU0IShNvDn0B2gMz1YKY4XhaLg32FJTTqxSVMMf7GVjAGAPn4nvEskgHXF4ABmiy
	6htOM/W56TYkpZaXsBz9wKgaP064KByANCWPJzxXlw9zyXLat44DjkWiiUxPWx27fC/hiDqv5Ty
	8RNV7gkq3u0x6mq2sKMpRy6aVxlERL8fPpSF8SDqP63RdwWs6MCyw+XQHAtosNbD+VaUJqsflTP
	U60/Ur+zkw1+aVzAphnKVHPSsVoxJXAWfZQZpjYKctt6gwuMIyYgusKE2Pz5vEbSDEZup4iK7J0
	/16bkJIS3c0ceKWZ7oRB4qoeVLQ4b8qkOtKKYMJ9mgNs9h2sp6/L55SUN3wITrK61F5c=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
