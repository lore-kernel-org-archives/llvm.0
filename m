Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306136;
	b=dAtbrZUOh7kVhn9U3uL0MfNLRopWnwR5BtOtO7BX8/CPcaSWdL4q9ODPIy8B6C9T3Grq
	 nqPDYx3KGGM1yumPo0KZ5Bh5cGw9GNgXqdcEGXArvwVo0r9eUFvKBKLObw/9hM9OS7eKo
	 cJE5h+yB9IMgmUHTRxNYFI4G+raXMZqjHKfaaTxaqelOnoBDO0PLDTNS4Wr9C19vnq1Qc
	 3udZYZpSK+oktm4gtZBRsHxyrHnns+Fm1Skt18KaDljUjQ9kPhISXHOAltCcAHPzCv6+3
	 k8kFoSKiD7Lgqk7EEN9L0VQK5EEt8wUx9RRnBZMSODxK484MzRxkSKcPtwALaYpmVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
	b=U+GGLRLhbcGMNa3/zkgZ2nYgUjA5sLl7x/30LLdj/ZK9RF/xuEUzcU0Ch6CHmmbVkVjL
	 BCDsBlNqMs/M5qOr5G3oJ5goBY1Kodi49/ME1CirYGLap/I8Repa61+chg3OFSTY44726
	 7dJjk1AsMf1q1c29CO/z//Sdjpe+dg3QJGSKrhFCKa6MndRHUyvX0JZnbB46mm+lXbpvB
	 Hf2c+oRG3HXqdf8C2wb4K4Qj2bpyYUbvdP7qxbGid5u/W+ChQenMA2Hjcu4sNFanKGUwv
	 D9b1ilFGNx6CA5r7xWlSq1nXTU8MjHpJwIwEYnzUfg0KVvORw3ys/rgCNKG2jHoKTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e75LiQX6;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00667606A335
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 13:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00667606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e75LiQX6
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso9947019b3a.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 05:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306135; x=1796910935; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
        b=e75LiQX64Mmlfx/0UPOQpHL+1aPc0LspnwyQzgYqrb4vnHDYHBa9LGlRf9AM9dOR8Y
         UhnDNr8M/xIyD4VT72r/wAPWReQLvzDn93XIB/SliLE2QSFmKt4W1uPiNSnrAxjfbnFL
         j7VI3Aj0qBSaRBQVFkJpN4UN6iWDFVwmjs/UQp15zYcmpQknT4ssj/EoWSLetZy8WnbR
         48EMKGopMCJfv5CpTyrPQbcoNwhrhL9NLQv4p5PkLkUyj6cBdAljYYrRxH5gFb2W1GFK
         rrSTFqx3p5BbPENT/7hzpSSrphOeZ/7YC3bVcRnLqUfnBpV4t1gwhIuQigGcUrlkleKK
         HFlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306135; x=1796910935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ON/MnHTUd7jqY/WMAlyK/PQDMnmgukIRKgGTnbvyIko=;
        b=LXtd/ufuWZxnSGB5d8uv2d4Ab34U9UYtM4eMnTglnemgntnYnQfreJVpyC66BA47fg
         dM7p+RZbvVD4/UfGJYe/yMeaqXm2Bjkm+DkVlS7zEvxg9ZHtZPwvdwsv2Yr6ekk3XTpP
         pybcivb2Xm2utU1251TAQkbYANewVNCPYTtkvLRSlXD+v6TQGOqULarFhzr5Fl53BKTI
         MNJxybNIc3Ys21Dz7UbSEbFOR+iOa3u0Nwl0FvciAah4nmvsxqOissmWx9InUHzQWkty
         0P4XyEz4CB/ZtZhXdt0UWXvfeWBHIi6SR4DRYAPBtArOi3uxKTEglHBsOcC7VmT4LyXk
         PI+w==
X-Forwarded-Encrypted: i=1; AL+hErF/iHR79WGypL3Vx1TylPVMAvdl4hqAfavH8C/J3I2rc8fcjuej3ZIOo+WMuBpY0iXTn0Ty@lists.linux.dev
X-Gm-Message-State: APuU4Z/jCP6HQeCoDbXdw8r45nBG8BRgZAeICIofimFUUWv4r0X5QXnV
	R96/ATupYQ0+tpXFBfx/DlFRg4UbetuHfSNyqy9cPkIoaRL2kF/fm8IglxlZrqHFTxs=
X-Gm-Gg: AZFdTZfqcmB9Dc5fMhCREnoAay11ZO8aPDXg0S9JyWWtCwwFB1PDabt0Ugds0FEKe8c
	pcXLLkmOcTNfi/qVu17+0lwKMM+haf3BdBsdN/5FH7m1yV9jMzn16OUIk543lx2CiyjFUgnIuAa
	l0vWDyktLdqM//Zk5skeFljOlg93+KusiPnTYpXwzI9EU0H0Jytrl6SIZo2EKjZCz6qDJg1mInh
	mPICpAlU5qdEiq099sxSmgFVGsuk8i1VQyvfc3AQHBVqgii2A5nClIdOZg1DnlFPXc7/HdAI+Ln
	k6vM8bYogEfOjgMQ7uFgVxTodTmSJ9ZkI9Om08H7H4b/LnInMzMqLp5iWJBJOhCjeqGEhiKy7Fp
	+5Gp8GC98lF8tymSFDPh+pd6dfhM4IBU9Fy0nQZnw/SEdhyoJKxQTGvCt2jMzv9b0tQi6xxuFaC
	zD8rOxBmF1KapUEhUDvhKod0LtpgaODIR8jSfDoly9oJvenNmwlCDZJGy9ydWVRhJfzDuSz3Ir+
	GkeEjbh8j7BRZ7tRSdbOrfdsMGCcOMLEYouVf+JYF2Owaw3FxcDVGzjw63NwwfMvrFYyOPwGSTM
	D8lHZVxNQ8fqQpxkA3LeYgoIFRQ7o1gF4Wvnl0fzDuBnlTPtUOUayZ+kJZIrUd3APb4y
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr46704655b3a.51.1796306134939;
        Thu, 03 Dec 2026 05:55:34 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.55.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:55:33 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v11 01/10] riscv: store percpu offset into thread_info
Date: Thu,  3 Dec 2026 21:53:19 +0800
Message-Id: <20261203135328.32990-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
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

RISC-V currently derives the current per-CPU offset from the CPU number
and __per_cpu_offset[]. Cache it in thread_info so per-CPU accesses can
load the offset directly.

Initialize the cached offset for the boot and secondary CPUs, and
propagate it across context switches. Set it before each secondary CPU
startup, including parallel bringup and CPU hotplug.

Link: https://lists.riscv.org/g/tech-privileged/topic/risc_v_tech_arch_review/113437553?page=2
Link: https://lore.kernel.org/r/20260826012457.ig3rfmji7vywf6kc@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         |  6 +-----
 arch/riscv/include/asm/percpu.h      | 14 ++++++++++++++
 arch/riscv/include/asm/switch_to.h   |  9 +++++++++
 arch/riscv/include/asm/thread_info.h |  3 ++-
 arch/riscv/kernel/asm-offsets.c      |  2 +-
 arch/riscv/kernel/smpboot.c          | 10 +++++++++-
 arch/riscv/net/bpf_jit_comp64.c      |  9 +--------
 7 files changed, 37 insertions(+), 16 deletions(-)
 create mode 100644 arch/riscv/include/asm/percpu.h

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index b8bf842d4c136..06ac38f733b0a 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -92,11 +92,7 @@
 
 #ifdef CONFIG_SMP
 .macro asm_per_cpu dst sym tmp
-	lw    \tmp, TASK_TI_CPU_NUM(tp)
-	slli  \tmp, \tmp, RISCV_LGPTR
-	la    \dst, __per_cpu_offset
-	add   \dst, \dst, \tmp
-	REG_L \tmp, 0(\dst)
+	REG_L \tmp, TASK_TI_PCPU_OFFSET(tp)
 	la    \dst, \sym
 	add   \dst, \dst, \tmp
 .endm
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
new file mode 100644
index 0000000000000..faf9a75ec66d7
--- /dev/null
+++ b/arch/riscv/include/asm/percpu.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __ASM_PERCPU_H
+#define __ASM_PERCPU_H
+
+#include <linux/thread_info.h>
+
+#include <asm/current.h>
+
+#define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
+
+#include <asm-generic/percpu.h>
+
+#endif /* __ASM_PERCPU_H */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..1b11c79847610 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -107,6 +107,14 @@ static inline void __switch_to_envcfg(struct task_struct *next)
 			:: "r" (next->thread.envcfg) : "memory");
 }
 
+static inline void __switch_to_pcpu_offset(struct task_struct *prev,
+					   struct task_struct *next)
+{
+#ifdef CONFIG_SMP
+	next->thread_info.pcpu_offset = prev->thread_info.pcpu_offset;
+#endif
+}
+
 extern struct task_struct *__switch_to(struct task_struct *,
 				       struct task_struct *);
 
@@ -143,6 +151,7 @@ do {							\
 	if (switch_to_should_flush_icache(__next))	\
 		local_flush_icache_all();		\
 	__switch_to_envcfg(__next);			\
+	__switch_to_pcpu_offset(__prev, __next);		\
 	((last) = __switch_to(__prev, __next));		\
 } while (0)
 
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9eca..f10ba62b61016 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -53,6 +53,7 @@
 struct thread_info {
 	unsigned long		flags;		/* low level flags */
 	int                     preempt_count;  /* 0=>preemptible, <0=>BUG */
+	int			cpu;
 	/*
 	 * These stack pointers are overwritten on every system call or
 	 * exception.  SP is also saved to the stack it can be recovered when
@@ -60,8 +61,8 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	int			cpu;
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
+	unsigned long		pcpu_offset;
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1e9f..f4f7ee976cd94 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -38,6 +38,7 @@ void asm_offsets(void)
 	OFFSET(TASK_THREAD_SUM, task_struct, thread.sum);
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
+	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -50,7 +51,6 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_A2, task_struct, thread_info.a2);
 #endif
 
-	OFFSET(TASK_TI_CPU_NUM, task_struct, thread_info.cpu);
 #ifdef CONFIG_RISCV_USER_CFI
 	OFFSET(TASK_TI_CFI_STATE, task_struct, thread_info.user_cfi_state);
 	OFFSET(TASK_TI_USER_SSP, task_struct, thread_info.user_cfi_state.user_shdw_stk);
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index 6436cf1fac067..a40f0c47a238d 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -177,6 +177,10 @@ void __init setup_smp(void)
 
 static int start_secondary_cpu(int cpu, struct task_struct *tidle)
 {
+	/* The idle task is reused across CPU hotplug. */
+	tidle->thread_info.cpu = cpu;
+	tidle->thread_info.pcpu_offset = per_cpu_offset(cpu);
+
 	if (cpu_ops->cpu_start)
 		return cpu_ops->cpu_start(cpu, tidle);
 
@@ -192,7 +196,6 @@ int arch_cpuhp_kick_ap_alive(unsigned int cpu, struct task_struct *tidle)
 int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 {
 	int ret;
-	tidle->thread_info.cpu = cpu;
 
 	ret = start_secondary_cpu(cpu, tidle);
 	if (!ret) {
@@ -210,6 +213,11 @@ int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 }
 #endif
 
+void __init smp_prepare_boot_cpu(void)
+{
+	__my_cpu_offset = per_cpu_offset(smp_processor_id());
+}
+
 void __init smp_cpus_done(unsigned int max_cpus)
 {
 }
diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index a7a7d2f9da85a..23380d12f6163 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -1466,15 +1466,8 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 			if (rd != rs)
 				emit_mv(rd, rs, ctx);
 #ifdef CONFIG_SMP
-			/* Load current CPU number in T1 */
-			emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu),
+			emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset),
 				RV_REG_TP, ctx);
-			/* Load address of __per_cpu_offset array in T2 */
-			emit_addr(RV_REG_T2, (u64)&__per_cpu_offset, extra_pass, ctx);
-			/* Get address of __per_cpu_offset[cpu] in T1 */
-			emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-			/* Load __per_cpu_offset[cpu] in T1 */
-			emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
 			/* Add the offset to Rd */
 			emit_add(rd, rd, RV_REG_T1, ctx);
 #endif
