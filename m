Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=Z6gOrHJ0yrU6rU0j8eHKx5UpZifMAZ+wwykcMHk59bAGAMxkFvPkFNfjwE3/hjMkUCvO
	 HZJauux1vUBFk8QxyC5QgTvw0knRBVAU6DqgrzwvB9hXQWLqffoW7cVzKELFVw/CN8EII
	 /s1FiAQTiK0WpIGdS9IKJQfqFhogovWGEWN0oXP4EzAH+AgbJtpwea8Zipt+mXgi81YBZ
	 HeXKnpowA2mB5IgsOPDedqFXM63srfyfHlwfTgElZxS3z+ViiI5qhjv/sWobDjoVs/sU9
	 oVLiK1gVwXjtORbDmh7ei/4xdIBMuUehkDPao/9mhPHXzm9gV2GdbTfJcOm9UD+UR4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=R6BBGhzqMGT45OMH45WOmgb7djnjxLKJVjXDaKm5bW98fwEie6AnNSS8VMKM2UN3Bvxp
	 b8aeAqxv0mnj0hWCZ9+vOnpUZtZyWhVMzpi7CijMS37WSV0Y8WWYM0XYp4bGJng9cc4tF
	 jey958Z3fWFJwgdHKiGNUBQfUN59JX9q03lRDd9K3HhpBw1Otk9XQNZfu5q3ZpuHy5HdQ
	 mpmi1VnUXCmyQYeLxvyR5/AYjFNOZy534vLC49gPjmok22zZeEldXh56hIsTlhcyjFBkC
	 kGfmoDfRiGktblqtquKMUGup9Hamp+9qhKuT8ktsS1Gn/NUXM0GSEP9+yStndJLbXig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qR3hwMAI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807E7606A335
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807E7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qR3hwMAI
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55be673e029so37831cf.1
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=ZhQGaMlHF8aePJyB8itz/midW4ZO0UzLcA4yoc74x+PyV3X6JXouMgmpDF7E8tgEYS
         GAJXbOjhbhtY1vRfhrsXQnHBBQEe4+WoK7n3DTji9REgnEJFSW/I1WOaGfEaBjmQZgn6
         SNmYb3mADjKBjuysJOuv6EG37HqmYPL08Q0JVl/JeZdmgFV/xUYs1FLZ7pSE+g+HtqNK
         zxQHyAg9kdxksD5GKHaUUbhTqljjqzXjGQtkBPgObsPAkq9EoWzlwCqn4y/LA3FqIcQj
         OBmh06oVbyXus/STZr39qeeKe/zwaVMJkmMAJZEjZ5SY2sQu1iLOHkbpvDEwhvswGlBX
         aiDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=xCPM4p+VhJHkO8ac4r5KFbgstKL5lmnj3wWnVgcccIo=;
        b=MWwGAkWYX8eJg979zM9xLvkLdbdkGT7C7EPTFKCMhw+ZtIywH0KDjA8DURvnK1ERiH
         xd41ZplGMKvcMicItF9cVRJe9b9oDLz8U/0dfAu47UKyBpUlNej3xTKdDN1UVwgC2knY
         BkuX+NAE9CnPi0I+/RtEYzPjEXpIgPTl7Drgbr8nVANPbHg788SQe6L+pScLe0gY2fFS
         2XiaDYPcCtAauZoEudHR5GLmiex8kfxt1frTqWF3i1S/i/IZVnHa2SAbtyrDi2v427fW
         hdTrsYOX9pCfCZ1YjfL/1h1+se2wY71pjomEds9lJu2cHCTGmEaUAOHDVrMwquNn+E92
         NivQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=qR3hwMAIx/FOZT8GAsKRrAOlgO5ZD7FDtdMVb1Qn66e/If5Bvk+hcDc19qT9rC5zuS
         LC1uzSFNxc1tJUW/jCdnXupZxOf/PD9LaLfoQpREAVhAxGJSQNcv9qSoL0+kJyYx0N5Z
         C+moj7x5dkBaPZG5dRbSMdmUsg3Ojduaa5hBw6yB1KSvO8EZ3brvtHy+5RnrODoALaLv
         g/0KG43tifKmkro5Z4OMzkhr1DQytwIOhTUPdQW9jV28/520mjfqlqesirHSS1Xl1Nxg
         hd+6gjVXQlT5auHnVQGn+yYBeILrrQDt8BLVWO86NlUxgQesphA2+oSssDey5OFkzSAc
         llBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=pRDjj0uu4SIB+YrZdk4flgGJ+obEqN01JKE+n2NDZmwEcD/pysrPQxDvFxCMw/9Ih1
         YtOBOv2sJHVKZ93wTMDN7E1uqJ5ds6VZWkaw7Rd9OI5lr+KFnMuAAVJnXUw4r8NdvSBm
         Qcf5aMDYvA+hfH0b7oJKTbHn6sbcu1N8IYjSIifGl//1SA7hIaaNu2tOyGFfsMwoVQg0
         JsK0RFtt7zP6Y1RIZMjyBKm+db7+vQ/4T303CPEfG6UYaBcFer5XjMiLlmhygkbBrP9L
         dl5VUE5KSiPGy6I98i15RnDBiXggkBFrekvW5ZoHPkhOF6fTRiybtcVhTQcXZOmNtlRi
         vIHA==
X-Forwarded-Encrypted: i=1; AL+hErHfxECS7ln2gcYFaA4ALqjOsSPJyrL+s31h7v2fWcnhy5AbzomPRRsZu6vFNJhs5umU1ig6@lists.linux.dev
X-Gm-Message-State: APuU4Z/0xqd5eYrD5j+eXEqZc3NN82Rk0RoCtnO8pJYdxXV546PPy3Us
	78uTHK9xfVvqYet08J8Q7eHWjB/hD0mjwJFZjRYsAPK0A9HhxuEBSE+oX28J+e4W587vpjFP7T9
	T+8E7AczLuNuAgsxJ2oPkz8e6eIoW1WM7FeppujBR
X-Gm-Gg: AZFdTZezw1cUnlv0NpWebq0dYnoGRFf2BUWzgKG6Y1i0JrY7qux9gLocKyMoR9u4D2I
	GaMe0jvWS8UaZEUFzSpeoKFytPOcLnSZT8zq6swn6w4Bz5IKcse9OMHT1Nzb4LiHgLAzbJHCp5q
	GUuiL1MCSplxm5me1r4HikdZz9MrasnEua9hrtTd+QPp5uuNuSJUfxO2vgQnY/dpdISUmp6MFe8
	uhqGsxoxfMwaEWk6N6wBwNx2hrOaVg4kaRdyMLObB922fWcplD7CGO9AGAV4vk64gtJoGD3POBg
	g5xjJBCsm5ASgTPe99nyQkZP9sXWWTkA00GERrbtzlcaWlE9Fgho8I8+hIgxHXmy5pRcPVrhZri
	gkn+V9m0lLfHV1X91dRL2rce1dnMxO0Th5JRye3+z8zXdMRb39IW8+KJT1KCUeLHlitw=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
