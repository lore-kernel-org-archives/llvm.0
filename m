Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796306529;
	b=iH/eWH/6dgswSb8LTSRUdQNntmYZbgyI1ids51iFy/mrKJQK7zmH/AwbHKrmv4zvQTVT
	 hoIK0qlA8nHlF7jXDJ1zk2htT3wiV/eFI3Hdjay8J3f2K9inTNlCwNqchmgHxu42mp/fj
	 ZiNZ9TqnPoL2W6I3esnnpeMhyMT5K3T0TnGGs16Kzib8tay2GstLn2JwvX03YYdqCWBhy
	 sInpLT1HfrYe6cMav8BRA1R8uo/uifnia5iYmhB1bmk0RyOLnxhQZZquIXU9PcCJ5bHqC
	 7q/21ZAmKTBy0tsOyVqvQEsHsCQnouigcSdvG3M6d7nu3N1wtbTSyLXCInAB3ZpAjqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
	b=5riFFDRUpVn6YiwTvxLIv4xVJ2x4bMLvCJ5h9SX+ZU3x4A4l+eVkpoBilyhTzRPM8+3e
	 1lJqr7MGUTZM2rM2vfB01Q8jjbFRvNZ2LS2xIB/ndSUSEYZdOPoqNAy+zPc+Tj3O1LNzf
	 RTp66AdCXrOC8f0GlZPYXnrfFT6LSgxZzsgyYhItSmjs0X+5DeHDH+x0Csca4ChXuutO3
	 0AfPVS9iDW/sd2u/6IXXk/BOFuZgLTyNLV5n/GfCRh1ssY1TwETzzoBZw/N52jZZulXbF
	 KLhN+OFQmTtybtv07SOtH52BkKIC2mlxOQCtWaBKET2d5Umz6OBM/6tTVYo++7A8I3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YcnOt+L5;
	arc=fail smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C88606A334
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 14:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C88606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YcnOt+L5
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ac798b8bbso8476451eaf.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 06:02:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306528; cv=none;
        d=google.com; s=arc-20260327;
        b=hpnxMB9RA7MTqniVWJ9VdeVyxcp0k8PbPIJ1wHegxP9D3g7z5VRLBuwRxubj4/wZRd
         IZxjNG866ax0KBwq/5wK6F5mC2mvrT+Ceac0aTMsh0eVRokZQoNs4AiQLQ7lOQqTIdSr
         uEOw3Oc62N8NqCtvR2Y6ApoEv1AufHnseiN980QCebhUNuBRzascPNMbz5fqCI/q6Cl/
         T+mmz+mwEUdQ8T5VPbWttMX4s4CLJqDZo2gYwBf9OrpO6ILJAcXGKqT2ETIOC2aNg1ea
         a4OsY6I1vr661aNHhb/zOcS3JdmGhG8i++iHfaLmLZFiuDTR32gAm0UgkAk/blvOKdMB
         GvDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        fh=rAHyJX6WJmMh0JqczSWJfQi9VbovODnzK5cNjEWd58k=;
        b=STxwlGTzIJIcFdzPiimPjKCgVCLYSl4KdU2YlDs2oc13h0Ozt2i1xsg3t+7Ybk9PV4
         vfUJC4tlZPBeBhD2AGgKimxHH6W5oIoJh3ZjCtwZjIpLfGKA4vnWM7PRfmZCf3fdbW28
         oJNAjGiGqSumXC/OGonv9ZlOXeqv8yril7gzHyDMAkTyOG6EgClazpLyZjBzEPn687KI
         nM86etbNCZtVNmJoeXvs7BHshXLI0TPzLKlaikCZg6qXGjv8WqAf1YrxHI+BOhagHPoq
         nuSspUvStluyhDhC6Uu309Two768cOXII5+MQr+1wjIQAf+sr2bRbqXZuOuWk/OP537v
         9dog==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306528; x=1796911328; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=YcnOt+L5lSBLB7WzWtUimyg5vMDncZ9F2xEiFrR6JSZ2LDuQuKNToxm3891emLRQry
         NL5kZpsELShNYBNqfCDtIPuMPbjBUWG3NCKMZke0oOgL1yM9fc1YflMH/+DOy07Dt7zC
         CKVWzh1SaG7HhWk2Yy2vH4p7iXIa4LgSVteMokirkTz7zgGnMyeXGtn9E0Z8/HDyckqF
         igM72suDtj1GWRJDVi7qY4PEH+ggAereAaph7I3xZlmFl79+k5zfWdtZmKcowoYjXRA8
         wAiplSE0JkhHc7byVkQsO7ZpDwhEeTXBs1SCkbrorzV7zXDXWQAVcoU9FwnVFeFgSGdR
         Ao1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306528; x=1796911328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rThg5+plYnlofF2L9/fRN3Le81p7CX5a7hIQrxZxdmI=;
        b=dMti49uZJLci9nZ82p3WgB9JOa7R8OIbOiG57zCggHyCA4Ty3WO5LP0lx/6145FIbz
         CJkyuKYz7YHI6ZPnWwgnuspC84eKya2Az+5uvj3c7/lN1yKTHlhUCrnBX6vy1g2ACa6h
         zQcYzrMAgXvOhhaxHkEvbHCEmGHEdd7nKZcTL39LO7D+bF/zefml2/DOyhTWoBJBOsN8
         sjn0S7V5s9kSaKaWMYSDh/BeQsWtwlhFYkuCDAaIJd+RJm/ChG7424T3Cz6zk0NqB2Yl
         iLXs8SeXwCAbw1Qq7TqlTSfGs7iPrcqSLT2vfhl2dDSC/Tp3CcVuTjQcN+p6TP8QjPIb
         d2Mg==
X-Forwarded-Encrypted: i=1; AL+hErHhO73cAxfIWbD05VZbRD+Uh5VZboYl6cVynKmeI34s1O1xu1QmSPbAJfyxjL1nxlVsCnBS@lists.linux.dev
X-Gm-Message-State: APuU4Z8ySE3TmLgpyMHuUF86aPVF2Dgb/wETq4+TAk8BsZIFheUr+YQ4
	/Lz344AS3n1cKoJDB7hrbNsgbIqfCjB64A0KwO9PUlIX301p3V9fhLICDFU8DEk9xboRI/INFjO
	CXhwg6E6/7Ng9SazfxYi2lEo6lUzyWx2jlpDMh1skQA==
X-Gm-Gg: AZFdTZfZAXP05tUs+a1VtTiO1zYA8MUIotinL8KDGIx0mLTv1kXYJW5wCFfKPYUjrAR
	EQmD+vVK8sPrQKY2wqUaC8KFipnmlA+jlIjAfQ8dIzGmgfdIiQkjV8p6wv/PQp9mqmHpQOg5+BE
	AFXvv/5zOSQhe0/EJMjyYg9QwPHETzJVryPM0XsOTElGK0q19KuLNofSSjQXG2YqyqljPO7BLLG
	ltYFVWCj8AS74Kck+Gvx98BFSHwfflBJm06szhn+x2s58eyXj8Nk7powD5e/xwjjJPI23Lg7c0K
	IVTiinbuiiVDlVfqoiLDGhnPJl8XcxlI5DpeUD5VtRpjp+RQ/sdrWM7ciJPKly9E4sZSeDspHLq
	5ZEzOGSdOkJyVQXDxbuuX8UiKiMUXf2pyLDxHNXW5RUM=
X-Received: by 2002:a05:6820:1342:b0:71b:78a4:3892 with SMTP id
 006d021491bc7-71b78a43e5emr25854487eaf.85.1796306527954; Thu, 03 Dec 2026
 06:02:07 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com> <avWsuYF7R5Qiowp_@xhacker>
In-Reply-To: <avWsuYF7R5Qiowp_@xhacker>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 22:01:55 +0800
X-Gm-Features: Aa3M54qxhVHGfg4bHy1f6JJ2CKy7ltyfY6POCa28KLdEsYM5ixF2iuahTwEB4yo
Message-ID: <CAEEQ3wkEo4CRZ-V1DLK=b38YdMQJH2W22KGtTMYQVAN0N4UzMA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 0/9] riscv: optimize percpu access
To: Jisheng Zhang <jszhang@kernel.org>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	david.laight.linux@gmail.com, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

On Thu, Nov 12, 2026 at 8:31=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> =
wrote:
>
> On Thu, Nov 12, 2026 at 06:41:40PM +0800, Yunhui Cui wrote:
> > RISC-V has no asm/percpu.h, so this_cpu_*() read-modify-write
> > operations use generic fallbacks that disable local interrupts. Per-CPU
> > addressing also derives the current offset from the CPU number and
> > __per_cpu_offset[].
> >
> > Cache the per-CPU offset in thread_info and implement preemptible this_=
cpu
> > operations using recoverable GPR critical sections. Each operation reco=
rds
> > the registers used to form its per-CPU address so exception return can
> > repair them if the task resumes on a different CPU. Use AMOs for
> > native-width operations. Use Zabha for 8-bit and 16-bit operations when
> > available, or a 32-bit LR/SC fallback otherwise. Finally, select
> > HAVE_CMPXCHG_LOCAL so common per-CPU counter users can use
> > this_cpu_try_cmpxchg().
> >
> > The recoverable-GPR scheme follows the arm64 design. Only the protocol =
is
> > common, however: RISC-V uses a cached offset in thread_info, its own GP=
R
> > encoding and exception entry code, and AMO/LR/SC operation sequences.
> > Factoring these pieces into generic code would share little beyond the
> > field layout while coupling architecture entry paths, so keep the
> > implementation under arch/riscv.
> >
> > As with arm64's SDEI path, independent NMI-like entry paths must
> > participate in the entry-state protocol directly. Keep the save, clear =
and
> > restore operations in common RISC-V assembly macros so SBI Supervisor
> > Software Events (SSE) can preserve an interrupted per-CPU operation. SB=
I
> > SSE support is developed separately and is not a dependency of this
> > series.
> >
> > With CONFIG_PREEMPT_LAZY=3Dy, GCC 15, the same linux-next base and
> > configuration, an in-kernel microbenchmark pinned to one CPU ran each
> > operation 2,000,000 times for 15 rounds. The table reports the median
> > empty-loop-adjusted time; lower is better.
> >
> >   operation                 v9 (ns/op)   v10 (ns/op)   change
> >   this_cpu_read(u64)            5.668         0.333     -94.1%
> >   this_cpu_write(u64)           5.668         0.395     -93.0%
> >   this_cpu_add(u64)             8.002         8.004      +0.0%
> >   this_cpu_add_return(u64)      8.335         8.004      -4.0%
> >   this_cpu_xchg(u64)            8.278         8.004      -3.3%
> >   this_cpu_cmpxchg(u64)        18.713        16.133     -13.8%
>
> Hi Yunhui,
>
> Thanks for this series. Could you plz run some benchmark to compare the
> performance between v9 and v10? We can use some benchmarks used in arm64
> version:
> https://lore.kernel.org/linux-arm-kernel/28978498-348e-4cfd-af72-1146a106=
e96b@arm.com/

The v9 vs. v10 benchmark results are in the v11 cover letter:
https://lore.kernel.org/all/20261203135328.32990-1-cuiyunhui@bytedance.com/

Thanks,
Yunhui

>
> Something in my mind: hackbench, kernbench, sysbench-cpu, sysbench-mutex,
> sysbench-thread, perf/futex , perf/sched and perf/syscall.
>
> I will read the code during this weekend.
>
> Thanks
>
> >
> > With the same configuration, vmlinux .text decreased from 14,369,618 to
> > 14,212,882 bytes (-156,736 bytes, -1.09%). percpu_counter_add_batch()
> > decreased from 330 to 228 bytes.
> >
> > Changes since v9:
> >
> > - Rework the this_cpu operations to remain preemptible using recoverabl=
e
> >   GPR critical sections, as suggested by David Laight and Jisheng Zhang=
.
> > - Put the cached per-CPU offset first, then split the exception/fixup
> >   infrastructure and operation classes into independently reviewable
> >   patches.
> > - Keep GPR-state save and restore in reusable assembly macros for NMI-l=
ike
> >   entry paths such as SBI SSE.
> > - Keep masked LR/SC cmpxchg operands XLEN-wide so RV64 high-byte and
> >   high-halfword comparisons are not affected by LR.W sign extension.
> > - Force both halves of the AMOCAS.Q new value into fixed registers so t=
he
> >   implicit register pair remains valid when either half is zero.
> > - Use TYPEOF_UNQUAL() in wrappers and fully parenthesize this_cpu_write=
()
> >   values.
> >
> > Changes since v8:
> >
> > - Drop the PIO helper patch, which has already been merged.
> > - Rename the first patch and update its changelog as suggested by
> >   Davidlohr Bueso.
> > - Use value-returning AMOs instead of rd=3Dx0 for CPU-local operations.
> > - Remove unnecessary memory clobbers from the new relaxed AMO and LR/SC
> >   code.
> > - Use .option arch,+zabha for the Zabha inline asm, matching the
> >   existing RISC-V cmpxchg implementation.
> > - Isolate arch_cmpxchg_relaxed() behind typed always-inline helpers to
> >   avoid macro variable capture while preserving atomic instrumentation.
> > - Make the cmpxchg128 fallback use the already resolved per-CPU pointer=
,
> >   avoiding the same macro variable capture.
> > - Copy the cached per-CPU offset from prev to next during context switc=
h,
> >   as suggested by Thomas Gleixner.
> > - Initialize secondary idle tasks in the common startup path, covering
> >   parallel bringup and CPU hotplug, and remove the duplicate initializa=
tion
> >   from smp_callin(), as reported by Sashiko.
> > - Select HAVE_CMPXCHG_LOCAL in a separate patch.
> >
> > Yunhui Cui (9):
> >   riscv: store percpu offset into thread_info
> >   riscv: add infrastructure for preemptible this_cpu operations
> >   riscv: implement preemptible this_cpu read and write operations
> >   riscv: implement preemptible this_cpu void RMW operations
> >   riscv: implement preemptible this_cpu add_return operations
> >   riscv: implement preemptible this_cpu xchg operations
> >   riscv: implement preemptible this_cpu cmpxchg operations
> >   riscv: implement preemptible this_cpu cmpxchg128
> >   riscv: select HAVE_CMPXCHG_LOCAL
> >
> >  arch/riscv/Kconfig                   |   1 +
> >  arch/riscv/include/asm/asm.h         |  25 +-
> >  arch/riscv/include/asm/percpu.h      | 701 +++++++++++++++++++++++++++
> >  arch/riscv/include/asm/ptrace.h      |  15 +
> >  arch/riscv/include/asm/switch_to.h   |   9 +
> >  arch/riscv/include/asm/thread_info.h |   4 +-
> >  arch/riscv/kernel/Makefile           |   1 +
> >  arch/riscv/kernel/asm-offsets.c      |   4 +-
> >  arch/riscv/kernel/entry-common.c     |  32 ++
> >  arch/riscv/kernel/entry.S            |  10 +
> >  arch/riscv/kernel/smpboot.c          |  10 +-
> >  arch/riscv/net/bpf_jit_comp64.c      |   9 +-
> >  12 files changed, 805 insertions(+), 16 deletions(-)
> >  create mode 100644 arch/riscv/include/asm/percpu.h
> >  create mode 100644 arch/riscv/kernel/entry-common.c
> >
> >
> > base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> > --
> > 2.39.5
> >
