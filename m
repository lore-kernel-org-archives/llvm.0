Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698718;
	b=JLQDd0q+V6aD/Qm2dn5rghQ4LQVJV6L/ExxCjA8+yHJLGJwuzHLusDGc1cVTBvUojmV0
	 6/Fm9UsWRTk0PuY+uDSKTknRYXGJLQBHyTDA/hj82Xr0weg/UHfhLgJcEa4AGUPxTsc9r
	 /ssVV3X893i/I+PgfZ6CgfMwB328r09/gi3gNOqVBcHeE0sdvppL0SRV2WcxRYVMPkVxU
	 xn/gTDbDrRtId9uvz+sVmp7KZc+GdYtjNeLysOGu3jDgQZSsCCsfwEiSL9I+Qi4oiTpyw
	 9J8EcBuM5XEwjGSTs3+yQEliHFTsb+psjxK719pdLGtFBqWkJ90qSVuEHz9HVKefPyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
	b=nMXxjzKkrgdl+xci2+9XzE621c0kMzJbw76/YD1z4WPwRqmdFIYcFk42am6bjKGbNkqE
	 tde8G4n5kVjX7q8HvmsatGfUmqsPRh5oZzYbmacs/SXMRhsLERrDNLf5cRZxouRqY7FSf
	 3SuoHOgM+Epl/xkCirXi3fqD3Mjxop2R37zEIQK827AkMW9ISr/SQhSVh+otCBhDov6kw
	 /1e/1K1+j/DzJ2QH93gvucpDYlGsje1y02aYGklh2GA/uL8TK3Ht2vkVNL5zInBFyNI5o
	 xieXmWQrnt3er5hJCvpQpmd29599cOWm4mf/X/SkLr5Fd6uZlL1DvC2aBzYfedBLX5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=A7d7Cpc2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BEF606A334
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 02:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BEF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=A7d7Cpc2
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6d68de53053so220829eaf.0
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 18:58:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698715; cv=none;
        d=google.com; s=arc-20260327;
        b=R65rOclpJBGv4lqaLGcQPYkzdf2lwhgipIf6S/On73SmdlBbrzY8LyULOuHjDrKwxN
         1ZQQJMvGOHCdPJBEKNlCYq+8KYhmcTteUCPLQf+rccmUTGTejUjBLgNSD6an5yVSReQa
         WtPfG2STjjSN2/62QV1QjJtIKhzdyapai+L52YBWz7LOiHm4EHsao2Lg3lwII3Ood0oK
         fwcx0ClUuT+NBooFyQgZ3/9ATOOE8r47VrmMufJ05nFisMcf/uFGisSfRDTmrW5DCess
         O5hbKQuRWGEEY9l93BcnRITNYWqisNubtfsxk7sDB9pFUXHYhjkA1xBYQTr1ASKzl4Rc
         dTnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
        fh=pWmWwYAWXxROHix6zRzyK8lsLQao3AllxNfq3eZrX2s=;
        b=TO9raqKeKpRALsjdDaTyMd3TmajpSbCahSZXQ+A/AMcyUFCSu9O7yDFDWoVNKEg4to
         OyLesUkFpf8UNnMpnVxiXXG8oLmQ45l3IjsW0DvzuFXCytD3XHW6YzqeP5Kpg3cpiZV6
         mtYx2/X9Q/PjGKwEZRJUKjhKA4Pe4zd2dAaET7vpiJq/r2GoOFO6GTOxxnTlJRRvLS7h
         z7ZSrc4qIE55sh6mAh15JPlQiDP4tIMstwVsqetTVCZZSOrD1O0LvghXK1OaSWJ3tcwl
         GtIK0v0PHcrKbYZI7qANIpD2o9c5a7bg0d+CyDi/dHjtMjjVMIIIVWyhQKrx72PSny6m
         91TA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796698715; x=1797303515; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
        b=A7d7Cpc2iUSME3OYBksUOOv3x/8qYNU1JJACrTUCm33eVlWNxFD/WF1UUI8ytZWkll
         ftEbRvn4o1PJQGMJ0LedvXkgVJVBKpTR86/h0IhwNN4duHNJVNRrIgXqYq1N9in7DtCL
         cfJx4wjR4d6+odym19kLaFsmCFaH1q6MyqWfd/5bAuTFDgDarKavgtEQTciBKnXdAPXb
         gCqxW5vlU1gtBGrRcnG81wCO7xkOrZdLbHBGhtRYCmFgQBtg5nV3EmoFpOhMGmla/gP7
         1MyZ1ssDyH5oDHIYKTd5TiGSanhnUXC2s51y9r61tvgrSu65umGdwCprgJscT2ASio+J
         BHCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698715; x=1797303515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNiM3503y8+gblW8duGIDs9QojubKdq+jXXBgCTvkjg=;
        b=eUQv7uwRoQDReRVYjUIzDIAceaaN6tJWswXqslujl6bVU9S4VfzQVurG/eKVMFlRZF
         FKxHAwWQmQq6mQIkIP+td5VA9+e0PdQG7MeWK393+CZ3z1/AtMA1wJ3pcVRUhL029cwE
         9nrF6PMEagYxdwAVhxNDO3tUmAbe8I3gn+yRk0m3Q0GrmOjn3Dtvj1TV4+g/OAuj8KvM
         +XZVOcQFnznkZocKVhKNlzV2FkC2L4n+KACLL3f+Ly1DF4UHBNef8mYMnc+Wqgos89Zz
         +VsC8Ar+0gAgH6icHVmERCitRKCPHAE1HqfPMZJW8e4WIT8kIU3s6xKfTjSA0SBFDXik
         xzCg==
X-Forwarded-Encrypted: i=1; AL+hErF3TyQ8YPKTb3l9BROnm7Wbj8MAyzHCvi5oV1Cq8XFGS/k2p7oNxXhXe9EoCoX1irJ0jUBP@lists.linux.dev
X-Gm-Message-State: APuU4Z8mw6teYYVXxy9egg3F7XGgwAW/XiU99z6UJtdWGZu6lvCBQ5J+
	sozC34o0D879eB6Jp7AajxbTozOILwUheURS/baYDEy9akCN6aPz2c49zIKAgGD6bsgRBDUB+ic
	HEVy4SL+/5lpV/xam56rq+tXH3R5Fo1jtXfg65bqMlg==
X-Gm-Gg: AZFdTZe8m96AL8HqRlHFz65Fay7PaPPWi/kCdtRY5JDMeMtMdVi6MFZlPZgBMAekaGQ
	DokghbgUbO9zvi084mjPEgB8kypIZVnst7Keaz4icYow3xQFtKsi08MVvnUSw18Gdfh0Q3X50zH
	jK5JhV53Qit6051fKv6B72xOwdImcZxxWPj0TuAmVLXemnl/t/UWC6Ue74P6yt0+BGdPpx2cqN+
	ZyyKILQs0wgh8tkE2uNpvuRl88CxCqFt8T2q6w+sGP4+t2b7mYj26Wttsm9uIAe9gFCmyqujlGU
	lEuqPddKyo/hiBhP9K/HmWryiKaHY9WqklVp/qkRLxcwcunjJT6ARbb2FDc21PEawKBW3uH4Zfb
	FCYICnlp+WhD1TOsFhv0OOgI7kvv5ycSplXSMvhRTHxEx+QPpiEdWxJ1q8fM=
X-Received: by 2002:a05:6820:c7c5:b0:71b:bfbf:d457 with SMTP id
 006d021491bc7-71bf21ad7d8mr7588981eaf.50.1796698714796; Mon, 07 Dec 2026
 18:58:34 -0800 (PST)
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
 <CAEEQ3w=+mRwnqw+grEvzJe_WVoF7uG_4w67Hy35eBFTz4MBCDA@mail.gmail.com> <20261207223639.571fcbfe@pumpkin>
In-Reply-To: <20261207223639.571fcbfe@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 8 Dec 2026 10:58:23 +0800
X-Gm-Features: Aa3M54oQEkbeUvJhoMsvU_P37ueTQ5RM5Jv0rIP-3rIMLvGivgL79oyuDuFnHGo
Message-ID: <CAEEQ3wn5KxqmMNj8kzb3ror7ftXMqiS9aQ3-XjCkKdMFQYyX0A@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 6:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Mon, 7 Dec 2026 10:20:06 +0800
> yunhui cui <cuiyunhui@bytedance.com> wrote:
>
> > Hi David,
> >
> > On Fri, Dec 4, 2026 at 6:09=E2=80=AFPM David Laight
> > <david.laight.linux@gmail.com> wrote:
> > >
> > > On Fri,  4 Dec 2026 16:58:50 +0800
> > > Yunhui Cui <cuiyunhui@bytedance.com> wrote:
> > >
> > > > Generic this_cpu operations disable preemption or local interrupts =
to
> > > > keep per-CPU accesses on the current CPU. Provide infrastructure fo=
r
> > > > RISC-V operations to remain preemptible.
> > > >
> > > > Track the registers used for per-CPU address generation so exceptio=
n
> > > > return can repair an interrupted operation after CPU migration.
> > > >
> > > > Preserve this state across exception handlers so handlers can use
> > > > per-CPU operations independently. Make the entry/exit protocol avai=
lable
> > > > to NMI-like paths, including SBI Supervisor Software Events.
> > > >
> > > > Suggested-by: David Laight <david.laight.linux@gmail.com>
> > > > Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
> > > > Suggested-by: Jisheng Zhang <jszhang@kernel.org>
> > > > Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
> > > > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > > > ---
> > > >  arch/riscv/include/asm/asm.h         | 21 ++++++++++++
> > > >  arch/riscv/include/asm/percpu.h      | 50 ++++++++++++++++++++++++=
+++-
> > > >  arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
> > > >  arch/riscv/include/asm/thread_info.h |  3 ++
> > > >  arch/riscv/kernel/Makefile           |  6 ++++
> > > >  arch/riscv/kernel/asm-offsets.c      |  4 +++
> > > >  arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
> > > >  arch/riscv/kernel/entry.S            | 17 ++++++++++
> > > >  arch/riscv/mm/extable.c              | 18 ----------
> > > >  9 files changed, 156 insertions(+), 19 deletions(-)
> > > >  create mode 100644 arch/riscv/kernel/entry-common.c
> > > >
> > > > diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/=
asm.h
> > > > index 06ac38f733b0a..6515adb29dc60 100644
> > > > --- a/arch/riscv/include/asm/asm.h
> > > > +++ b/arch/riscv/include/asm/asm.h
> > > > @@ -81,6 +81,27 @@
> > > >
> > > >  /* Common assembly source macros */
> > > >
> > > > +#ifdef CONFIG_SMP
> > > > +/*
> > > > + * Save and clear the active per-CPU GPR state on exception entry.=
 Entry
> > > > + * paths which bypass handle_exception, such as SBI Supervisor Sof=
tware
> > > > + * Events (SSE), must pair this with pcpu_gprs_exit around their h=
andlers.
> > > > + */
> > > > +.macro pcpu_gprs_entry tsk regs tmp
> > > > +     lhu \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > > +     REG_S \tmp, PT_PCPU_GPRS(\regs)
> > > > +     sh zero, TASK_TI_PCPU_GPRS(\tsk)
> > > > +.endm
> > > > +
> > > > +/*
> > > > + * Restore the saved state before resuming the interrupted context=
. tmp must
> > > > + * contain PT_PCPU_GPRS from the interrupted frame.
> > > > + */
> > > > +.macro pcpu_gprs_exit tsk tmp
> > > > +     sh \tmp, TASK_TI_PCPU_GPRS(\tsk)
> > > > +.endm
> > > > +#endif
> > > > +
> > > >  /*
> > > >   * NOP sequence
> > > >   */
> > > > diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/a=
sm/percpu.h
> > > > index bbb88a42b48f8..4d88c6830a7e5 100644
> > > > --- a/arch/riscv/include/asm/percpu.h
> > > > +++ b/arch/riscv/include/asm/percpu.h
> > > > @@ -3,13 +3,61 @@
> > > >  #ifndef __ASM_PERCPU_H
> > > >  #define __ASM_PERCPU_H
> > > >
> > > > +#include <linux/bits.h>
> > > > +#include <linux/stringify.h>
> > > >  #include <linux/thread_info.h>
> > > >
> > > > +#include <asm/asm.h>
> > > >  #include <asm/current.h>
> > > > +#include <asm/gpr-num.h>
> > > >
> > > >  #ifdef CONFIG_SMP
> > > >  #define __my_cpu_offset (((struct thread_info *)current)->pcpu_off=
set)
> > > > -#endif
> > > > +
> > > > +#define PCPU_GPR_PCP_SHIFT   0
> > > > +#define PCPU_GPR_PCP         GENMASK(4, 0)
> > > > +#define PCPU_GPR_OFF_SHIFT   5
> > > > +#define PCPU_GPR_OFF         GENMASK(9, 5)
> > > > +#define PCPU_GPR_ADDR_SHIFT  10
> > > > +#define PCPU_GPR_ADDR                GENMASK(14, 10)
> > > > +
> > > > +#define __PCPU_GPR_NUM(gpr)  ".L__gpr_num_%[" __stringify(gpr) "]"
> > > > +
> > > > +#define __PCPU_GPRS_VALUE                                         =
   \
> > > > +     "("                                                          =
   \
> > > > +             "(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIF=
T) ") | " \
> > > > +             "(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIF=
T) ") | " \
> > > > +             "(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SH=
IFT) ")" \
> > > > +     ")"
> > > > +
> > > > +#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)               =
   \
> > > > +     ".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
> > > > +     ".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
> > > > +     ".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
> > > > +     ".if ((.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_off) || " \
> > > > +           "(.L__pcpu_gpr_pcp =3D=3D .L__pcpu_gpr_addr) || " \
> > > > +           "(.L__pcpu_gpr_off =3D=3D .L__pcpu_gpr_addr))\n" \
> > > > +     ".error \"PCPU GPRs overlap\"\n" \
> > > > +     ".endif\n"
> > > > +
> > > > +/*
> > > > + * Mark a region where the per-CPU offset and address registers ma=
y need to
> > > > + * be rewritten by exception return after migration.  The three re=
gisters
> > > > + * must remain distinct for the whole region.
> > > > + */
> > > > +#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)      =
   \
> > > > +     __DEFINE_ASM_GPR_NUMS                                        =
   \
> > > > +     __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)                  =
   \
> > > > +     "li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"   \
> > > > +     "sh %[" __stringify(off) "], %[" __stringify(gprs) "]\n"     =
   \
> > > > +     REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset)=
 "]\n" \
> > > > +     "add %[" __stringify(addr) "], %[" __stringify(pcp) "], "    =
   \
> > > > +          "%[" __stringify(off) "]\n"
> > > > +
> > > > +#define __PCPU_GPRS_END(gprs)                                     =
           \
> > > > +     "sh zero, %[" __stringify(gprs) "]\n"
> > > > +
> > > > +#endif /* CONFIG_SMP */
> > > >
> > > >  #include <asm-generic/percpu.h>
> > > >
> > > > diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/a=
sm/ptrace.h
> > > > index addc8188152f7..338612cb5d28d 100644
> > > > --- a/arch/riscv/include/asm/ptrace.h
> > > > +++ b/arch/riscv/include/asm/ptrace.h
> > > > @@ -53,6 +53,10 @@ struct pt_regs {
> > > >       unsigned long cause;
> > > >       /* a0 value before the syscall */
> > > >       unsigned long orig_a0;
> > > > +#ifdef CONFIG_SMP
> > > > +     /* Active preemptible per-CPU operation, if any. */
> > > > +     unsigned long pcpu_gprs;
> > > > +#endif
> > > >  };
> > > >
> > > >  #define PTRACE_SYSEMU                        0x1f
> > > > @@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(=
struct pt_regs *regs,
> > > >       return *(unsigned long *)((unsigned long)regs + offset);
> > > >  }
> > > >
> > > > +static __always_inline unsigned long
> > > > +regs_get_gpr(struct pt_regs *regs, unsigned int offset)
> > > > +{
> > > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > > +             return 0;
> > > > +
> > > > +     return *(unsigned long *)((unsigned long)regs + offset);
> > > > +}
> > > > +
> > > > +static __always_inline void regs_set_gpr(struct pt_regs *regs,
> > > > +                                      unsigned int offset, unsigne=
d long val)
> > > > +{
> > > > +     if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
> > > > +             return;
> > > > +
> > > > +     *(unsigned long *)((unsigned long)regs + offset) =3D val;
> > > > +}
> > > > +
> > > > +#ifdef CONFIG_SMP
> > > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
> > > > +#endif
> > > > +
> > > >  /**
> > > >   * regs_get_kernel_argument() - get Nth function argument in kerne=
l
> > > >   * @regs:       pt_regs of that context
> > > > diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/incl=
ude/asm/thread_info.h
> > > > index 523e95c1eedb8..4a123d40fbf4d 100644
> > > > --- a/arch/riscv/include/asm/thread_info.h
> > > > +++ b/arch/riscv/include/asm/thread_info.h
> > > > @@ -79,6 +79,9 @@ struct thread_info {
> > > >  #ifdef CONFIG_RISCV_USER_CFI
> > > >       struct cfi_state        user_cfi_state;
> > > >  #endif
> > > > +#ifdef CONFIG_SMP
> > > > +     unsigned short          pcpu_gprs;
> > > > +#endif
> > >
> > > While the value is only 16 bits, making this 'short' starts looking l=
ike
> > > a 'recipe for disaster', especially since the field name is the same =
as
> > > 64bit fields in other structures and the local variables are 'long'
> > > not even 'int'.
> > > It isn't as though you've dropped into some padding.
> >
> > Okay. In v13, I'll use unsigned long for pcpu_gprs with matching assemb=
ly
> > accesses, and place it next to pcpu_offset in the first cacheline.
>
> If you just used 'unsigned int' for the locals it would look better.
> It is probably worth keeping struct thread_info small, and I suspect
> the pt_regs field has to be long.

With the current layout, using unsigned int for thread_info::pcpu_gprs
would not reduce the structure size, so we retain unsigned long to
match pt_regs and the assembly access width

Thanks,
Yunhui

>
> Davod
>
> >
> > Thanks,
> > Yunhui
> >
> > >
> > > David
> > >
> > > >  };
> > > >
> > > >  #ifdef CONFIG_SHADOW_CALL_STACK
> > > > diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefil=
e
> > > > index f54c336bf547c..1f0639d807f1a 100644
> > > > --- a/arch/riscv/kernel/Makefile
> > > > +++ b/arch/riscv/kernel/Makefile
> > > > @@ -3,6 +3,11 @@
> > > >  # Makefile for the RISC-V Linux kernel
> > > >  #
> > > >
> > > > +KASAN_SANITIZE_entry-common.o :=3D n
> > > > +UBSAN_SANITIZE_entry-common.o :=3D n
> > > > +KCOV_INSTRUMENT_entry-common.o :=3D n
> > > > +CFLAGS_entry-common.o +=3D -DDISABLE_BRANCH_PROFILING
> > > > +
> > > >  CFLAGS_syscall_table.o       +=3D $(call cc-disable-warning, overr=
ide-init)
> > > >  CFLAGS_compat_syscall_table.o +=3D $(call cc-disable-warning, over=
ride-init)
> > > >
> > > > @@ -52,6 +57,7 @@ obj-y       +=3D alternative.o
> > > >  obj-y        +=3D cpu.o
> > > >  obj-y        +=3D cpufeature.o
> > > >  obj-y        +=3D entry.o
> > > > +obj-$(CONFIG_SMP) +=3D entry-common.o
> > > >  obj-y        +=3D irq.o
> > > >  obj-y        +=3D process.o
> > > >  obj-y        +=3D ptrace.o
> > > > diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/as=
m-offsets.c
> > > > index 50fdfe75eaf78..9cfd0ee8e6316 100644
> > > > --- a/arch/riscv/kernel/asm-offsets.c
> > > > +++ b/arch/riscv/kernel/asm-offsets.c
> > > > @@ -40,6 +40,7 @@ void asm_offsets(void)
> > > >       OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
> > > >  #ifdef CONFIG_SMP
> > > >       OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_off=
set);
> > > > +     OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs)=
;
> > > >  #endif
> > > >       OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preemp=
t_count);
> > > >       OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp)=
;
> > > > @@ -132,6 +133,9 @@ void asm_offsets(void)
> > > >       OFFSET(PT_STATUS, pt_regs, status);
> > > >       OFFSET(PT_BADADDR, pt_regs, badaddr);
> > > >       OFFSET(PT_CAUSE, pt_regs, cause);
> > > > +#ifdef CONFIG_SMP
> > > > +     OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
> > > > +#endif
> > > >
> > > >       OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
> > > >
> > > > diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/e=
ntry-common.c
> > > > new file mode 100644
> > > > index 0000000000000..164505962d131
> > > > --- /dev/null
> > > > +++ b/arch/riscv/kernel/entry-common.c
> > > > @@ -0,0 +1,30 @@
> > > > +// SPDX-License-Identifier: GPL-2.0-only
> > > > +
> > > > +#include <linux/bitfield.h>
> > > > +#include <linux/compiler.h>
> > > > +#include <linux/percpu.h>
> > > > +
> > > > +#include <asm/current.h>
> > > > +#include <asm/ptrace.h>
> > > > +
> > > > +/*
> > > > + * If the interrupted context had an active per-CPU operation, rew=
rite its
> > > > + * saved offset and address registers for the CPU on which it will=
 resume.
> > > > + */
> > > > +void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
> > > > +{
> > > > +     unsigned long pcpu_offset =3D __my_cpu_offset;
> > > > +     unsigned long gprs =3D regs->pcpu_gprs;
> > > > +     unsigned long pcp;
> > > > +     unsigned int reg_pcp;
> > > > +     unsigned int reg_off;
> > > > +     unsigned int reg_addr;
> > > > +
> > > > +     reg_pcp =3D FIELD_GET(PCPU_GPR_PCP, gprs);
> > > > +     reg_off =3D FIELD_GET(PCPU_GPR_OFF, gprs);
> > > > +     reg_addr =3D FIELD_GET(PCPU_GPR_ADDR, gprs);
> > > > +
> > > > +     pcp =3D regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
> > > > +     regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offs=
et);
> > > > +     regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pc=
pu_offset);
> > > > +}
> > > > diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
> > > > index 628b85e3915a7..bb50317deecc5 100644
> > > > --- a/arch/riscv/kernel/entry.S
> > > > +++ b/arch/riscv/kernel/entry.S
> > > > @@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
> > > >       REG_S s4, PT_CAUSE(sp)
> > > >       REG_S s5, PT_TP(sp)
> > > >
> > > > +#ifdef CONFIG_SMP
> > > > +     pcpu_gprs_entry tp sp s0
> > > > +#endif
> > > > +
> > > >       /*
> > > >        * Set the scratch register to 0, so that if a recursive exce=
ption
> > > >        * occurs, the exception vector knows it came from the kernel
> > > > @@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
> > > >       move a0, sp
> > > >       call riscv_v_context_nesting_end
> > > >  #endif
> > > > +#ifdef CONFIG_SMP
> > > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > > +     beqz t0, .Lpcpu_regs_restored
> > > > +     move a0, sp
> > > > +     call riscv_pcpu_regs_fixup
> > > > +     REG_L t0, PT_PCPU_GPRS(sp)
> > > > +     pcpu_gprs_exit tp t0
> > > > +.Lpcpu_regs_restored:
> > > > +#endif
> > > > +
> > > >       REG_L a0, PT_STATUS(sp)
> > > >       restore_userssp s3, a0
> > > >       /*
> > > > @@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overfl=
ow)
> > > >       REG_S x3,  PT_GP(sp)
> > > >       REG_S x5,  PT_T0(sp)
> > > >       save_from_x6_to_x31
> > > > +#ifdef CONFIG_SMP
> > > > +     pcpu_gprs_entry tp sp s0
> > > > +#endif
> > > >
> > > >       REG_L s0, TASK_TI_KERNEL_SP(tp)
> > > >       csrr s1, CSR_STATUS
> > > > diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
> > > > index e252eba55edec..cb64c58148a83 100644
> > > > --- a/arch/riscv/mm/extable.c
> > > > +++ b/arch/riscv/mm/extable.c
> > > > @@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct except=
ion_table_entry *ex,
> > > >       return true;
> > > >  }
> > > >
> > > > -static inline unsigned long regs_get_gpr(struct pt_regs *regs, uns=
igned int offset)
> > > > -{
> > > > -     if (unlikely(!offset || offset > MAX_REG_OFFSET))
> > > > -             return 0;
> > > > -
> > > > -     return *(unsigned long *)((unsigned long)regs + offset);
> > > > -}
> > > > -
> > > > -static inline void regs_set_gpr(struct pt_regs *regs, unsigned int=
 offset,
> > > > -                             unsigned long val)
> > > > -{
> > > > -     if (unlikely(offset > MAX_REG_OFFSET))
> > > > -             return;
> > > > -
> > > > -     if (offset)
> > > > -             *(unsigned long *)((unsigned long)regs + offset) =3D =
val;
> > > > -}
> > > > -
> > > >  static bool ex_handler_uaccess_err_zero(const struct exception_tab=
le_entry *ex,
> > > >                                       struct pt_regs *regs)
> > > >  {
> > >
> > >
> >
>
