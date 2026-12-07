Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671707;
	b=iG5aH0AarmDGSfQRqG8US+O4HBt1YxCPOPk/xxv2gRHVQS1eeUCT9saa4eO5Ttyu6QJN
	 qRlsG9DAP0JSnuaIFz+i4Rp4BSOL0WAZ6FEYLwsGEHQuKub18Dfr7Fz/2B8+conOg5aMZ
	 wuzooLLUjx4injNm+ee558aR38rpezDDv2BqzENBZ8t2QGCUnDqRAAJ3zMU7/6EqX0dvw
	 UOXMIHxDIi9UmAWXN1UXG/VI/9BYGcx4c9OaVHOd4LvU6rdB+Ugp5uYsxuo3ir/UQwjOD
	 TVvf+GiVhsFyougrzI/6imkXga/upLCINqtVRksG5569wX72KqWvkpadAXTiUBpVf+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=O5kSdORtULbnQKMVu3V3syte9VGuHueVb7jpOB92nRo6jtwgm4up4bM24UDPhr0aUS+7
	 /1CUUyUBuRvc/TaADDQXhMx3F2CkuXgck/nfNjqQfCLoo6IZzBc1r5FOEAIxZfpn6JZr9
	 /sX3LNL6EkOPEytV+5lYp0JrTNDkKnb5d37kKqE+z1B3pfLNiFXXS5BMXgmJN5rU8CwPb
	 7YPPPk+uZgKkewkJnk7m2FLgQJKvD5x7FD3IcPQS8N1ghZaE7AOOakxrwKuRi+gORdf46
	 I8xXTvuKdtpCIEe1Md/LzRKCKBzobeqJRO55cmsKYa8LlhWqF7q7I7KVtXh72/DEolA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGWHEMGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A418B606A339
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A418B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGWHEMGd
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55c7445cf85so40121cf.1
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671706; cv=none;
        d=google.com; s=arc-20260327;
        b=dIYVxhLy6GL5uwy1Rd3Nyg/KNgZYAA1i6YwrW9dI3FV/eOxyFliLeOxX/n9W8YGYCY
         FEBPODkK/+z4LJ8PasOX9ArYqp+pClbamBsP+XGHqfeizA7nALzydjynXK+vqN27KRVx
         pPyfUEutP1HOGqVCHFjn6MDagN0pNUopOig2oBWvZ2E04rAuLOS38mlUl2IIrnG17p2W
         ZefH3w8WKlNUJluKY1kih0cVpwZjZwIt9faa01XPRYdCwfbNssGajaey7Xoc8fBNPWX+
         n8i27IV5SRhkHbjC3221+Chejk+aJXcW3PpsvnwbyO+c56hpMlGTWiigoSntdxqNZkv2
         OgJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=3ahyVtvP1OLYou+DnuUM7lyc64erVxutwZGYHGQqxM0=;
        b=ESRHEv4cxA5PBTqbJP7ln9irbQoht5vgRCLG2FLlWpIcDgVOwf1XZktOFbGX27X2yz
         IefB0b2JxG+oSJhf18N05v7ikLRq9ZsYuL3/+qOssVCdBVirfy5RshcL+iPrNJKij7D9
         t9mqZJEipqS9dG3BDPv80Z07x1U0QTXjQb9W4xhw7QoFvXgUWoXQJG6Yjtu555ExrFRg
         psiZpzBjUI4lrRmV5dYyjjBab7KJ844o/D160Aj6qvAefp/t6h/2BjL/Bnh6B+jSjtKR
         eZLD8QmRERS5CEf5qEFTJXzdul19M39r5jBBoG/yKabVMExGRppwiEKaz53Crmb2Afq8
         tjkQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671706; x=1797276506; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=RGWHEMGdxuUQ1c5qnclJc7mUktBUKfLzG6OuIYj9wciyk0quEtm/+ffJtebMGkInsX
         Ah/adpf3fkdPOfCciR9Ku0lQX30XXkI88USy5Oar4t4lSivS5VgqGbKb6zSGwhsRtDi0
         NSyx+qxV9qsG3vj3+YDMmNAmQtPJKCoQjN4PPhQQn4TDyCU9HNXOBNvJLolvsgPCUS45
         BjPXQjh39tXWuEHtggqjgLaYRn8RAAET1Xd6p/NMXtSrVZ2iodQ3/JnDdYJcy7mgDWvg
         1xUI0ImTxN0cIVm5umjQnt9Bra8NlfaV8Ktw6Y43V/JWGlmzzxipUmfn1DDvFk4QT+SG
         MWPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671706; x=1797276506;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=hkxrgGR371LBA6lFtqSE9EwBYdX3frO2POtjN9ZABLKzagnCC3vI2hwQlYIrNl7IVr
         OLdHyu6ukYdi7lnszS3A/uQ8wkM96CfRpdY6uuilE9rr5kpzsrVF93w3xbIzYDDz4lJ+
         AZ3XdpgmnSMrznRxpCDFw8ve6A4y2ulA0g65/2VNkpTacVe9+tOKAulYtn4yT9WMiSI7
         Wm8EScSuKt9zTU3ia3z+6nMAz/9FAickGEG6rG9vtYCgZzCgcwaDdqWRFdT76ysa/p2V
         LjyAb5iQ/b7d3LeXy5b/O6PY3YnqxfFaWm5eOkDZI0nqa6i4uivPiEVGK4RBO0qAe8DL
         5cCg==
X-Forwarded-Encrypted: i=1; AL+hErFKuu2ErwL3DmDwjd1/viYmTAAiHzVYw90kxjQFeA3x4zotGhW2O4R1nJSPcbM3pSsZqOsW@lists.linux.dev
X-Gm-Message-State: APuU4Z/8OAFq7ThlTCZKHggVYPse6IsfYB8Y9P0cPxQuoUGh2ZR7VgGL
	uppFZsHcGVXIyLNf98l3y733CDDh0dfooU52/h4utcUAg0PwxfwT7jH2A42Vx0KAUHUso+vIw1J
	eFQiaJiwax9xoo4S9L8U2KLMV2whiQ6ivkGxFdcjf
X-Gm-Gg: AZFdTZcuvbA4x1bYGHfUOL7NdPcujZl/sDXxcSt+bLUWkp2GGkNot4qslB6Jtr6JP3A
	17EqJYJrJ3cZ0wP5EN2E9PoG0Lf0lzLqozSV77HtSACuJzkHmhb9uHydMFZT2H2CXg0UZvCZ3AS
	nO+0iqyqhfPYLFJzogkRb9KLtNaj7JN9Wpd2jT4ubbiZds21xrG8LuaQlWIrLX62Dnc/bRnP9bj
	mNdHvcKgF1ycTd6jFORYt9yyaHm38BqCJVSlqlWECUWa94CWF/DhYzCK6tFhLNc9hrtDAusOyVZ
	KsyW8KRBxjujJuPqruyPcrn+k1v7xGXZg0cg+5juMvuz0U58z9aBm1Lc8XA0YxM98frQmZe4x3D
	WJ1V2R/6m2PWIfivl1Geb4H8LuM7vMYyZkKpPdXYmLNwe8FfsWu4kwFqYoQakjPFoxTo=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
