Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610020;
	b=LmtZd551T+rjzGXQKN+F1Iosy6BI++fU776IMK4sZ/LXW4skprBG5fHZ2SVU4mqJJlf5
	 k1DyFs1+6GcFQU2r00j9FEjNSNPOG4jSbblneBTBZx2hdQNU35ht1QVzvBRfksYjo/zer
	 r0r9ZDIQV3Q/0Loxi2jV9xQau9H3dWX1C4XqWbkG/H2zS8qf0JCVBuVZAtGUxvC4ulR+e
	 oB1/DZ/2cgiG+m2vyTXfRCQvqb+LsgYPb+IgjfS1yupprjQF1A3LV0/CR3ctnM/eEOAM8
	 dp75TNOWiBQF/qD0rwgtiUIral4nKwVucsmlpAc61qhDMseUv//cOnXEKx4Ci6DF24A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
	b=MebmuL0paxLpAhYOlpFOJyPVcuU+2/tfw4V9Xj/4zXVHtur2POSfFiMwcn+ZOxFK7DMO
	 FBQnBF04pdccOntLoEBWjqICBq7TapBY3riYeBBLnYF3UQKPCQqOPxODnzXKpkqmRXpmh
	 65p+qrVU2o5GzckJNRXEFOECrelgeJhj7yrkkGJfbk1OtlFCjWYwVWGyUMgQOBOTBFcjz
	 LpJAPxYB4EiCKz6+ZPcFfDSLQd9MFeJ4JMG6kgqiblbcerg+Pvqg41sQLbMDMCfDodhx3
	 fa8aiSV5cdEu4geQQ03gS9WxSkRGZ8P4lIXqRUw+Wivg6Y2gfa0GUKE9FwSro+YiDgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RYQXxcTz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA77606A326
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA77606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RYQXxcTz
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-703be215729so1147402eaf.1
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:20:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610018; cv=none;
        d=google.com; s=arc-20260327;
        b=guQmfGmWBk6iw8yreMAzVXh4OhVpeHMnMlIz4Rdh3daYCN16xQJsA79y8qtGTf4Gml
         NLNc2P1WH183eppqmcz+Fye3SSxa/siG6CfaV4wyTd2/B/xj0hIr3H3VOhjKM0xXf7k8
         cQM9hb+FQ7KbueNVqHizIO+hy1yD+INex8OJwFMYyAn0yQo2UmkCmD+0tz9HC1CCW66w
         To9hMQy8bdOzCLtjfPeeRFzovG4sADo/mmWxAoPgkDoo5wXboLdykWT5smFeNS21z0n8
         GY4iAdFPmGgF5QETI+nLZFQkxWEYzmM9JsI9rPZFi/zS9/BRyBOVI1NUNEU0WTaZ4NST
         mzng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
        fh=7h1S8kjuv4Ios21Snviw4NHCos4Pbqv26IF9v5ALVBs=;
        b=JCrabKEz1+1tFoS9dozSSVHYumuAyZLaIojrkfFvBTRdW90QvlxzFGs5VmuyX6rW+6
         82ht8vgHxPPcAaCf2In/t0A4QNFgFNpTcUHDHOPkb3R1Pwsm2MqqMJq1q1HYCDA/PadE
         Gyj6yazCDTlzI4yQ2mHPQga65Dp1sNn2AWB+6s1XggLOfh4/tv/sDB4QUkiBGaOW2D7w
         zpIzegsatcYSH6GBql7uZoWfN0SCSVFCPAxOnm17OHJSDV/w2GcdQiuQNQ7M0xPj+lDt
         JcFQBz8yse0cleTrq36mcnJqbk5qtsfbb4HnyiWBzenxg6dUJDAxlXiSlfuQw56uT6te
         4UBA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796610018; x=1797214818; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
        b=RYQXxcTzoQLlpqSabV4ehDrjBo6SWNwjQDiar4fRdU4aIyvyNWhAZ/cZPzjo/Ppxan
         z/xQuNhl2+KqP2e5G9uAzNyuAtltIOsVGA7w7Fmu/G9mOuWMUV3PI8sKfPaLXfYl6vf8
         ewNxAnxhpMGxHC5Kk3lSpiL7w51eX81ULRZAdyBp5+UKBzX8bDO4tVQDw+17KPMpjeUi
         sS7lDNcvULStkj9zhlM8R2g0549yuJdjCF+74jIkjA9SaV5gWeOVyq5xC3IZm4NVGEiP
         T0qUUfNMg+WV9id+G71LOM16/66a3zon03ggXGJ0SMyiQe2Xi3b8OqzLaPw7HqHuKRyO
         cbMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610018; x=1797214818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dGM+4p7jUfo8CgpVEAMzenQYwKHf0UE/49NTPK1Z6Kc=;
        b=X2GQeMz9q9RMIL+npd5m2GHz4/x3g5IF1xT6w0eBsLXHhYTFDKcaaCwhJShbVNgj7v
         9dQLWI7vkv3nTaygomMNd8reMQF1PDkY++ecUHAl49OPN4Gq5+N92iG05wNZ31injAXO
         AcrHrz3GAWrVI0dcl4n8LiRQOkig4S7NnhcKipGy5uUYLaVJQYsn0O9HKkm/wXoHhrCm
         glMMpFKCgP7X9/1kAFUB/o9Pvv31VW3/zFVdfK9TEsvGKm+ylb5xqFjnQd/nSrqHt5It
         hxLGTkhHJI2zlE4Dj0LsrKBztw4DgXu/KRAZFlkSAYOgN/inWqh6mtVuhMMXBqdrlZAc
         ojqQ==
X-Forwarded-Encrypted: i=1; AL+hErHxaWZw/wZsGEtkkpeKNCMCQXJgOevfLcQy/DWXiCms1hQD/aL36LcJpqOZOSIcA7R5LqpB@lists.linux.dev
X-Gm-Message-State: APuU4Z/p1IcT22Ett1yFdqnzFh/Axh7Q4hXGIk2PwVa62zHbarLxGbAC
	MAG+d5nxA/A/rtEbP2N7c2fV0O1bSHhX5XGD+5KWt3Z9vzhkDygBInt5VKUDqNiQMXZQFW3CM/M
	8F2PLqpLJxcKPoW+tyDadACJl44TGAxqz7+BzjM8b5g==
X-Gm-Gg: AZFdTZdvOI7CTbmu+ASws+uBes/+FdQpeFQArqx3NsPB9TTBX5rBJkTWBhGw52sfX1D
	+Yom2g17KbCNP1ioN86ffUswZowewfHRHtp7en1ZZye17cUXDgI4zu4ag6FUJxVbac2QdUpFQ17
	tcxpZ6PxDXdbeu0odQr/Hbe0krFmirEvDKbRAkKekUdDyOdptBdHC9GHym7RL+hycyDLA+LW8ip
	NLP57M50y+lEna5r7w+c4ZxArhIAc0iwYMSiLrDKD6uF5cgvUScp18PwJ6d3Fth+8Q+UiIxd574
	UONFVreyTdqhUPJvPApPFWr+BGnJizdYO40pkiXzpFo3L7h8cQthxYT499Yn38Jiu5tFU+fDYet
	KCQXJnmj//u1/cL9Hd248saz8YwrIgbg3cmEMeWQ=
X-Received: by 2002:a05:6820:821:b0:71b:79df:90c with SMTP id
 006d021491bc7-71bf20a3726mr7149571eaf.79.1796610018195; Sun, 06 Dec 2026
 18:20:18 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
 <20261204085859.42277-3-cuiyunhui@bytedance.com> <20261204100934.41d214ff@pumpkin>
In-Reply-To: <20261204100934.41d214ff@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 7 Dec 2026 10:20:06 +0800
X-Gm-Features: Aa3M54p68VILgoO9QnsB9po3ggMmNF4TNh7-jftxQAvrBmCLmfl_zx09HEHt5xA
Message-ID: <CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v12 02/10] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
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

Hi David,

On Fri, Dec 4, 2026 at 6:09=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri,  4 Dec 2026 16:58:50 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > Generic this_cpu operations disable preemption or local interrupts to
> > keep per-CPU accesses on the current CPU. Provide infrastructure for
> > RISC-V operations to remain preemptible.
> >
> > Track the registers used for per-CPU address generation so exception
> > return can repair an interrupted operation after CPU migration.
> >
> > Preserve this state across exception handlers so handlers can use
> > per-CPU operations independently. Make the entry/exit protocol availabl=
e
> > to NMI-like paths, including SBI Supervisor Software Events.
> >
> > Suggested-by: David Laight <david.laight.linux@gmail.com>
> > Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> > Suggested-by: Jisheng Zhang <jszhang@kernel.org>
> > Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> >  arch/riscv/include/asm/asm.h         | 21 ++++++++++++
> >  arch/riscv/include/asm/percpu.h      | 50 +++++++++++++++++++++++++++-
> >  arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
> >  arch/riscv/include/asm/thread_info.h |  3 ++
> >  arch/riscv/kernel/Makefile           |  6 ++++
> >  arch/riscv/kernel/asm-offsets.c      |  4 +++
> >  arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
> >  arch/riscv/kernel/entry.S            | 17 ++++++++++
> >  arch/riscv/mm/extable.c              | 18 ----------
> >  9 files changed, 156 insertions(+), 19 deletions(-)
> >  create mode 100644 arch/riscv/kernel/entry-common.c
> >
> > diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.=
h
> > index 06ac38f733b0a..6515adb29dc60 100644
> > --- a/arch/riscv/include/asm/asm.h
> > +++ b/arch/riscv/include/asm/asm.h
> > @@ -81,6 +81,27 @@
> >
> >  /* Common assembly source macros */
> >
> > +#ifdef CONFIG_SMP
> > +/*
> > + * Save and clear the active per-CPU GPR state on exception entry. Ent=
ry
> > + * paths which bypass handle_exception, such as SBI Supervisor Softwar=
e
> > + * Events (SSE), must pair this with pcpu_gprs_exit around their handl=
ers.
> > + */
> > +.macro pcpu_gprs_entry tsk regs tmp
> > +     lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > +     REG_S \tmp, PT_PCPU_GPRS(\regs)
> > +     sh zero, TASK_TI_PCPU_GPRS(\tsk)
> > +.endm
> > +
> > +/*
> > + * Restore the saved state before resuming the interrupted context. tm=
p must
> > + * contain PT_PCPU_GPRS from the interrupted frame.
> > + */
> > +.macro pcpu_gprs_exit tsk tmp
> > +     sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > +.endm
> > +#endif
> > +
> >  /*
> >   * NOP sequence
> >   */
> > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/p=
ercpu.h
> > index bbb88a42b48f8..4d88c6830a7e5 100644
> > --- a/arch/riscv/include/asm/percpu.h
> > +++ b/arch/riscv/include/asm/percpu.h
> > @@ -3,13 +3,61 @@
> >  #ifndef __ASM_PERCPU_H
> >  #define __ASM_PERCPU_H
> >
> > +#include <linux/bits.h>
> > +#include <linux/stringify.h>
> >  #include <linux/thread_info.h>
> >
> > +#include <asm/asm.h>
> >  #include <asm/current.h>
> > +#include <asm/gpr-num.h>
> >
> >  #ifdef CONFIG_SMP
> >  #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
> > -#endif
> > +
> > +#define PCPU_GPR_PCP_SHIFT   0
> > +#define PCPU_GPR_PCP         GENMASK(4, 0)
> > +#define PCPU_GPR_OFF_SHIFT   5
> > +#define PCPU_GPR_OFF         GENMASK(9, 5)
> > +#define PCPU_GPR_ADDR_SHIFT  10
> > +#define PCPU_GPR_ADDR                GENMASK(14, 10)
> > +
> > +#define __PCPU_GPR_NUM(gpr)  ".L__gpr_num_%[" __stringify(gpr) "]"
> > +
> > +#define __PCPU_GPRS_VALUE                                            \
> > +     "("                                                             \
> > +             "(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT) "=
) | " \
> > +             "(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT) "=
) | " \
> > +             "(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIFT)=
 ")" \
> > +     ")"
> > +
> > +#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                  \
> > +     ".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
> > +     ".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
> > +     ".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
> > +     ".if ((.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_off) || " \
> > +           "(.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_addr) || " \
> > +           "(.L__pcpu_gpr_off =3D=3D .L__pcpu_gpr_addr))\n" \
> > +     ".error \"PCPU GPRs overlap\"\n" \
> > +     ".endif\n"
> > +
> > +/*
> > + * Mark a region where the per-CPU offset and address registers may ne=
ed to
> > + * be rewritten by exception return after migration.  The three regist=
ers
> > + * must remain distinct for the whole region.
> > + */
> > +#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)         \
> > +     __DEFINE_ASM_GPR_NUMS                                           \
> > +     __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                     \
> > +     "li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"   \
> > +     "sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"        \
> > +     REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "]\=
n" \
> > +     "add %[" __stringify(addr) "], %[" __stringify(pcp) "], "       \
> > +          "%[" __stringify(off) "]\n"
> > +
> > +#define __PCPU_GPRS_END(gprs)                                         =
       \
> > +     "sh zero, %[" __stringify(gprs) "]\n"
> > +
> > +#endif /* CONFIG_SMP */
> >
> >  #include <asm-generic/percpu.h>
> >
> > diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/p=
trace.h
> > index addc8188152f7..338612cb5d28d 100644
> > --- a/arch/riscv/include/asm/ptrace.h
> > +++ b/arch/riscv/include/asm/ptrace.h
> > @@ -53,6 +53,10 @@ struct pt_regs {
> >       unsigned long cause;
> >       /* a0 value before the syscall */
> >       unsigned long orig_a0;
> > +#ifdef CONFIG_SMP
> > +     /* Active preemptible per-CPU operation, if any. */
> > +     unsigned long pcpu_gprs;
> > +#endif
> >  };
> >
> >  #define PTRACE_SYSEMU                        0x1f
> > @@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(stru=
ct pt_regs *regs,
> >       return *(unsigned long *)((unsigned long)regs + offset);
> >  }
> >
> > +static __always_inline unsigned long
> > +regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> > +{
> > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > +             return 0;
> > +
> > +     return *(unsigned long *)((unsigned long)regs + offset);
> > +}
> > +
> > +static __always_inline void regs_set_gpr(struct pt_regs *regs,
> > +                                      unsigned int offset, unsigned lo=
ng val)
> > +{
> > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > +             return;
> > +
> > +     *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > +}
> > +
> > +#ifdef CONFIG_SMP
> > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
> > +#endif
> > +
> >  /**
> >   * regs_get_kernel_argument() - get Nth function argument in kernel
> >   * @regs:       pt_regs of that context
> > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/=
asm/thread_info.h
> > index 523e95c1eedb8..4a123d40fbf4d 100644
> > --- a/arch/riscv/include/asm/thread_info.h
> > +++ b/arch/riscv/include/asm/thread_info.h
> > @@ -79,6 +79,9 @@ struct thread_info {
> >  #ifdef CONFIG_RISCV_USER_CFI
> >       struct cfi_state        user_cfi_state;
> >  #endif
> > +#ifdef CONFIG_SMP
> > +     unsigned short          pcpu_gprs;
> > +#endif
>
> While the value is only 16 bits, making this 'short' starts looking like
> a 'recipe for disaster', especially since the field name is the same as
> 64bit fields in other structures and the local variables are 'long'
> not even 'int'.
> It isn't as though you've dropped into some padding.

Okay. In v13, I'll use unsigned long for pcpu_gprs with matching assembly
accesses, and place it next to pcpu_offset in the first cacheline.

Thanks,
Yunhui

>
> David
>
> >  };
> >
> >  #ifdef CONFIG_SHADOW_CALL_STACK
> > diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
> > index f54c336bf547c..1f0639d807f1a 100644
> > --- a/arch/riscv/kernel/Makefile
> > +++ b/arch/riscv/kernel/Makefile
> > @@ -3,6 +3,11 @@
> >  # Makefile for the RISC-V Linux kernel
> >  #
> >
> > +KASAN_SANITIZE_entry-common.o :=3D n
> > +UBSAN_SANITIZE_entry-common.o :=3D n
> > +KCOV_INSTRUMENT_entry-common.o :=3D n
> > +CFLAGS_entry-common.o +=3D -DDISABLE_BRANCH_PROFILING
> > +
> >  CFLAGS_syscall_table.o       +=3D $(call cc-disable-warning, override-=
init)
> >  CFLAGS_compat_syscall_table.o +=3D $(call cc-disable-warning, override=
-init)
> >
> > @@ -52,6 +57,7 @@ obj-y       +=3D alternative.o
> >  obj-y        +=3D cpu.o
> >  obj-y        +=3D cpufeature.o
> >  obj-y        +=3D entry.o
> > +obj-$(CONFIG_SMP) +=3D entry-common.o
> >  obj-y        +=3D irq.o
> >  obj-y        +=3D process.o
> >  obj-y        +=3D ptrace.o
> > diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-of=
fsets.c
> > index 50fdfe75eaf78..9cfd0ee8e6316 100644
> > --- a/arch/riscv/kernel/asm-offsets.c
> > +++ b/arch/riscv/kernel/asm-offsets.c
> > @@ -40,6 +40,7 @@ void asm_offsets(void)
> >       OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
> >  #ifdef CONFIG_SMP
> >       OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset)=
;
> > +     OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
> >  #endif
> >       OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_co=
unt);
> >       OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
> > @@ -132,6 +133,9 @@ void asm_offsets(void)
> >       OFFSET(PT_STATUS, pt_regs, status);
> >       OFFSET(PT_BADADDR, pt_regs, badaddr);
> >       OFFSET(PT_CAUSE, pt_regs, cause);
> > +#ifdef CONFIG_SMP
> > +     OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
> > +#endif
> >
> >       OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
> >
> > diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/entry=
-common.c
> > new file mode 100644
> > index 0000000000000..164505962d131
> > --- /dev/null
> > +++ b/arch/riscv/kernel/entry-common.c
> > @@ -0,0 +1,30 @@
> > +// SPDX-License-Identifier: GPL-2.0-only
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/compiler.h>
> > +#include <linux/percpu.h>
> > +
> > +#include <asm/current.h>
> > +#include <asm/ptrace.h>
> > +
> > +/*
> > + * If the interrupted context had an active per-CPU operation, rewrite=
 its
> > + * saved offset and address registers for the CPU on which it will res=
ume.
> > + */
> > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
> > +{
> > +     unsigned long pcpu_offset =3D __my_cpu_offset;
> > +     unsigned long gprs =3D regs->pcpu_gprs;
> > +     unsigned long pcp;
> > +     unsigned int reg_pcp;
> > +     unsigned int reg_off;
> > +     unsigned int reg_addr;
> > +
> > +     reg_pcp =3D FIELD_GET(PCPU_GPR_PCP, gprs);
> > +     reg_off =3D FIELD_GET(PCPU_GPR_OFF, gprs);
> > +     reg_addr =3D FIELD_GET(PCPU_GPR_ADDR, gprs);
> > +
> > +     pcp =3D regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
> > +     regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset);
> > +     regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu_o=
ffset);
> > +}
> > diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> > index 628b85e3915a7..bb50317deecc5 100644
> > --- a/arch/riscv/kernel/entry.S
> > +++ b/arch/riscv/kernel/entry.S
> > @@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
> >       REG_S s4, PT_CAUSE(sp)
> >       REG_S s5, PT_TP(sp)
> >
> > +#ifdef CONFIG_SMP
> > +     pcpu_gprs_entry tp sp s0
> > +#endif
> > +
> >       /*
> >        * Set the scratch register to 0, so that if a recursive exceptio=
n
> >        * occurs, the exception vector knows it came from the kernel
> > @@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
> >       move a0, sp
> >       call riscv_v_context_nesting_end
> >  #endif
> > +#ifdef CONFIG_SMP
> > +     REG_L t0, PT_PCPU_GPRS(sp)
> > +     beqz t0, .Lpcpu_regs_restored
> > +     move a0, sp
> > +     call riscv_pcpu_regs_fixup
> > +     REG_L t0, PT_PCPU_GPRS(sp)
> > +     pcpu_gprs_exit tp t0
> > +.Lpcpu_regs_restored:
> > +#endif
> > +
> >       REG_L a0, PT_STATUS(sp)
> >       restore_userssp s3, a0
> >       /*
> > @@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
> >       REG_S x3,  PT_GP(sp)
> >       REG_S x5,  PT_T0(sp)
> >       save_from_x6_to_x31
> > +#ifdef CONFIG_SMP
> > +     pcpu_gprs_entry tp sp s0
> > +#endif
> >
> >       REG_L s0, TASK_TI_KERNEL_SP(tp)
> >       csrr s1, CSR_STATUS
> > diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
> > index e252eba55edec..cb64c58148a83 100644
> > --- a/arch/riscv/mm/extable.c
> > +++ b/arch/riscv/mm/extable.c
> > @@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exception_=
table_entry *ex,
> >       return true;
> >  }
> >
> > -static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsigne=
d int offset)
> > -{
> > -     if (unlikely(!offset || offset > MAX_REG_OFFSET))
> > -             return 0;
> > -
> > -     return *(unsigned long *)((unsigned long)regs + offset);
> > -}
> > -
> > -static inline void regs_set_gpr(struct pt_regs *regs, unsigned int off=
set,
> > -                             unsigned long val)
> > -{
> > -     if (unlikely(offset > MAX_REG_OFFSET))
> > -             return;
> > -
> > -     if (offset)
> > -             *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > -}
> > -
> >  static bool ex_handler_uaccess_err_zero(const struct exception_table_e=
ntry *ex,
> >                                       struct pt_regs *regs)
> >  {
>
>
