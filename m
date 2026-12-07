Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=Y2bqsbkAqYkn4MPrMVfN96+eu1w/H1vSApc+mV7DLY3+h8laiprR771lXM9gRSGE6dhz
	 7ROqU8t42qZ4oKIWUgVPIZ6qyPN3viLio5d7bTC6E+EddcDQGu+NWiNxrCN6pd/Wn9Joa
	 EuB2iIGtMWooXxPBDz93ygwvZZSFVe5w/4ZJi0vf+iXE99NNTYpcMkYHFfCyfTJ6vfSLV
	 Y6P/y9JVv2dfU8eH9++gLSpmG8myfdCZaif/ADSlvvqBqnubogLCgpC18x3BbxbFpqqky
	 69UNgna1OQ7+mXDRZ2SAJNwyVciyfmgb6olZCTbZY1CoAPhzc1ny8pQ4mNVqr2uVNUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=rcTtUEncJx8ODxktugPstjVlSFfvuMtIzbiqqWjcq2e0hoEyKvXg+RUvUJZv4HgpOYSX
	 jp/szKibBS6uHbSBR5b2gsA+49ZHOJxN1IeRW0/DBHXAG+IgKUFBgP6XGvfyHTMJyxHBT
	 JPF4JLal3MemxhtbmcUCqGwzD9ShnpEj8j7jy+b0lXjC9TIhGWXbeFrNEtJvobRUmPQ0a
	 ugXEq+ZwT6qDG4t5m0jyjFUyL4NUg0K0x/Vp3hSE+OkRcp00sy4vf7FSRaRxwXqtUG5Sw
	 Bywj8UfXPJwiI1Ratrl5fr5fyKFZeTYSBPe7d/3FupregPzrSM+lOlKIQpCc2WEknoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UZLhaw1f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF33606A336
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF33606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UZLhaw1f
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55be673e029so41951cf.1
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=D9e7/RlCs1TlxWheLig/H7rU9nr5N067L1ZeCvw2QQQmWv6RDhUfm7xaLOD99o2DDw
         3VAGuszZb2KIU2G4EjnT/rE5BD/iVql+DvzSCOCSi7whbCWKS6THZZJhbbWHl88MjB4+
         9Lu/u9QI5RMviACMemokDup2fv2kDHHxepJ9hLHd+uB17zUVlFMIRs53/2MEaS3flZXu
         FYG0jYz4NmxJOk9UDeA8TynIzYgCW6TWXNMvPjsevMKaczEsmTSUI1zYObBaCO5X2hOt
         FvhZv1lHP8hcOJzmQOq1vlDp+yiMlXH/DvGwwDVQYCcY0tchrzIyJsD5tneEo39yM8yD
         vbzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=2qQCylHxvG+mHVK2a+Uk42LJLQ/qT3k9LoIUSs5OQdM=;
        b=M9lzGhHmmK/oiFB4dktM/4jTBvvqQ42S8G6iFiu821XQK6FFNs8uSUdtgbHCN+6KMu
         pSO1Xp6qI9zWXoIc1/17euzrtssiv5xvxRqNDj7aDqQ7PoGY0i5xoQJSHP7Rs3aER3l6
         joWrxV1PBDH3MFooO2fr24bfoPgkUcBF3Uy4mgzjpeLbAiT0r6iqU48VyUXibx81QYAI
         q8N3ZERoW2JV00mIF4moQ6qhLf7Nj5GMJwUWN2C1Ots7Q4tJm0bqO/qJhpnb8P8inc8N
         zNSMUj8vd5yDdgK0bb8um+WNW3tEhtAYFrbwNGWIBJTEi6m2TuvXVflHKAioGkDFbrM/
         OJGg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=UZLhaw1fIKJZNg8YdP/ciT4MCFKDJR4eDS3M7WfSe0DO1qeds7J6+LMGR0hMl6mwBY
         iW2EAp/AHS1jeJP+JhNj9tHh/OkgHt0rGvP5xmjg04/qJDEVbX/Sj7IJ0YliKtoMHx6P
         YX0WshOHxdb02Zfd1cC9BmkJYeQMfP6Yp6JbEDdJKuLI9yHRdGWvwBB9INEiLNclFcPy
         DdXfE8PCQhOjHWxu/Y8jeyqI0rs+u9KWBJknvbZz/BInd7MDVP4vQuuyW+7ZFLqoGgST
         5L7gkCZQ8QmsECHZu9oVK0B5TFokqM0AJah1tb3Ka8SMnshaTUUJCDJcIbxCOhwuDUw1
         1KAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=cbWVBhxe84iqQU2MpUFgdlJOq/NNLp67YWiUgUAyMarqKj/t4ora/SqhL80Ljkf4n4
         1xb2kWv49cN7YNBtoWVb7lgwfvRWMdoOFgHT2UStR4iMYq0wKqlfTtfcdOGotH8OyOSz
         iDp+/QZ5FFRuegsFYa3kY61Qk26wY2gngUqxMnbRCD7MyccpCJJGt8IfUrNw2UeopMV2
         Lgj1Bc+CcTKY+STPaNWz89ab0B4Iy+imqyb02LzoCanXp+LkK+hxaARTvfU/A7ZDq6Zt
         bilMVn/gMpvE1zVPus0owTVM9OkJ3gwOmJM/x2IQe8kRfzbUSOv8+pkgGRJ9VE71s4Xg
         SLeg==
X-Forwarded-Encrypted: i=1; AL+hErHgjcwmHE3A6vz/wf4m0xCqxnu8psvl6++2ciiH9F8gmSb329FKso7jn74c0F8mRVIo6DzB@lists.linux.dev
X-Gm-Message-State: APuU4Z+DivbABDRJRKHceZ7XVQVEi3pdfc59R873a9SUVajsElJuayEH
	ggbpJL5bwGcdCaon/+VZ+kGfOCuq2dxGZn33ctUrKxWDSN34OvnETqTrJMWo7IwTM6jyUxYVyOF
	folnrI3aCL7aMRvfXwh6xhS2qbKrDQGKPQ7+HpezP
X-Gm-Gg: AZFdTZe6sagcwm1bTLmkeyfY+GAqV+8OexHcBT2eBkeMpLscAi9nfDkV3dMyUv1KwBC
	bFIPXMJMmSIKk4Gc38fGru0Xjr3gmDuGeARjrYcstHIyp3fBRzfojR1wTseVl599VXhWFtUYgtK
	kOo06Smd0YU9QNAiVfCQUOIO1sTfNJmCNKnD/YghmYq1NtePJUH2BAX++FoqEBucmAJclquPgW8
	F/70ij0vxU6ZNbL89wnOGnoclRehifEZxs2x5RFiMB2rfu2LajzH7oEAlKMk6h9JPZvkjKVzppy
	6Yoiy0AIld6No0gBP/J68KieelNmcc5PDgmVHY5jU6ntyIDbyv//YTKRKkrg2qgzsLmwLrm2xJ2
	3PNUv5RQwjdwpmtTU7kT+0aSLZ7hdA4IGPjmmkHspvAkPEkTojBlvF90ApEWKkQQFIDU=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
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

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
