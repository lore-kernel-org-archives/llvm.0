Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486768;
	b=O8qx68x1BDhBbOAj85AnkH9uKc2iAbVVfhj1LwERBphJwJ+69J7M4oq4p9N583JWI6Da
	 4C478Re9axjeChgUJZmP2O8oRWl9mSEe4qDPd3XaA0yyWkggAFJ/+UFhDj47vd/OkGCVt
	 QjC7H1qeyajIP091UkDy+iIWybGq4FIuzDzlRv7CIH6b6HPGGhBsF92crivZuhC6b3XKF
	 gighrKm2amPN/9P7lejwWBntTK07XfRxn+w49e0C8zCfkHCjkJgWDqQU17ROOZEAxhxDi
	 nUmWO2SUsNR2PAL5QO7ekIajKLop/5j+YHQzgA7InYZ11ntifDMxSMh4AMvMHstL0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nmwDStYaaj0e2H/m/XOFj10XgnFYQma7bBbNH+0voUI=;
	b=VJQrXGKk8pLLc+lOO+veeEMvSIBOIAbykTK0aykiOjNEqlKPKCCdW8U3yDJQ+X0+E1Jx
	 L/V444wqNyNqygE8AK14QuTFMOJncq6c8sEwRiCwT3lck5K/QJ3g/puM5uVspHL4u3Lve
	 BtlTNQ1oxQ1px6huu+aB51epdrHunfn389V9C3at9nDd5svn383Qurj1vwgqMg85hibjE
	 OXPGTUtitlndivwAK9l6ZZRm14dIQQuuMIU6sybvAp1ID7+bqFl4tBgo19a8L0by1yHP6
	 IqKff96lLv79iP8Pqn2wcan/yAKWEGhESous3x8vh5xyguFnZmd9F/Pmp4MsICIQk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PI9ATdle;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F86606A321
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 05:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F86606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PI9ATdle
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so353301c88.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 21:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486767; x=1798091567; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nmwDStYaaj0e2H/m/XOFj10XgnFYQma7bBbNH+0voUI=;
        b=PI9ATdlezrWyG487j2lrCmIJAsOAY90ocr9s76CNwANTmC5EcZHjNv1LAMdmm6EnzU
         wbce35yQV5DFWnuTec6LEYz6GYzzcOZqS8ueBZXt7iUwnF3msdrQMw8WGmr51qekG0Mx
         wE0NRM0q8zURT1Xu4Fhgx+A4ksb2fe88YY0MlunzkBgnx83KiyI0cThMi727Ho5jwIXk
         /f1tUHpk26cPBg+DEyjv34nkNgb1rVf3QpavPpfrTaDxpSc5lUDhQy/2gtDxCylM9kFn
         C37s7lvQIYnqPDu0uq0Mh0+US/2HImxnoSqlu7fCSFD0m7XmJi3TVQiwzfSDzCr8Fryr
         kocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486767; x=1798091567;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmwDStYaaj0e2H/m/XOFj10XgnFYQma7bBbNH+0voUI=;
        b=Raje+K5uNYhfdFSNKaCdWttRl8hjlkOav9ktQc1Ky/h9UkOqE/ut4ZcR228iNoS8mg
         njuipWy0vVFpGLuxqvMPFx6svR5bPTZExhFkfvStXOxuprm1ucRF1UJtXu1Dsw3wn1uL
         RWZAX/4PLi4mAtcvjidIPWkL8vjbMaTykyHCl5qK5YgnAl2ReuT1J5Fcnn9OE6i+hfgl
         Y5saRMI6Z7ywwFgOQ6MpJd8m8XUhPU4KhWkMT9k4ZNElIh7y2uCu1PvacDV/827Vpa0m
         z9vKqBdxUTGuvuWcyLhLAwFEXhPC5w7qs5uk5WdrD23bjK+Cnccbo6ECtnSs1skaAqy3
         WANg==
X-Forwarded-Encrypted: i=1; AL+hErHoDFOrz0DMVgiqIlYkS3CenPrwMzx9tK2fbc+N3KdF2BYdjKxLzYptqAYVxJ4t0U9+ew4T@lists.linux.dev
X-Gm-Message-State: AB4q+uFh8Y/k4zpcZ2lEkH8TVOxZIW5uUThzSWXN6TJyuZALJAw59M+U
	Ym67YHb3jPQaGlsCw+KilfWpvRuIeIWAtB4o/WDUJm87dXJjee7IzMmLp6sVUL6pobaDAZf2UB2
	Mq8FLRGuzVQ==
X-Received: from dlgt19-n1.prod.google.com ([2002:a05:701a:cbd3:10b0:1b6:1308:286d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4188:10b0:1b6:2e5c:5464
 with SMTP id a92af1059eb24-1bc083278b4mr737931c88.18.1797486766877; Wed, 16
 Dec 2026 21:52:46 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:18 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-4-irogers@google.com>
Subject: [RFC PATCH v3 03/11] tools headers: Add linux/unwind_dwarf_cfi.h copy
 from the kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy include/linux/unwind_dwarf_cfi.h to
tools/include/linux/unwind_dwarf_cfi.h for host unwinding verification
tools under tools/, and add it to tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/unwind_dwarf_cfi.h | 231 +++++++++++++++++++++++++
 tools/perf/check-headers.sh            |   1 +
 2 files changed, 232 insertions(+)
 create mode 100644 tools/include/linux/unwind_dwarf_cfi.h

diff --git a/tools/include/linux/unwind_dwarf_cfi.h b/tools/include/linux/unwind_dwarf_cfi.h
new file mode 100644
index 000000000000..f42d2f3256f9
--- /dev/null
+++ b/tools/include/linux/unwind_dwarf_cfi.h
@@ -0,0 +1,231 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _LINUX_UNWIND_DWARF_CFI_H
+#define _LINUX_UNWIND_DWARF_CFI_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+/*
+ * Minimal DWARF Call Frame Information (CFI) unwinder subset.
+ *
+ * Evaluates a strictly bounded, non-Turing-complete subset of .eh_frame and
+ * .eh_frame_hdr tables matching SFrame's stack-unwinding state model (plus
+ * fixed-pattern DRAP stack-realignment, signal-frame, and realigned-assembly
+ * expressions):
+ *  - Advances PC monotonically through a single FDE (no backward jumps)
+ *  - Tracks CFA = (SP | FP | scratch) + cfa_off or
+ *    *(FP/SP + cfa_off) + cfa_deref_off
+ *  - Tracks stack save offsets, CFA-relative SP value offsets, and register
+ *    moves for SP, FP, and RA (ignoring callee-saved GPR spills)
+ *  - Enforces a strict expression boundary: no DWARF expression stack, no
+ *    loops or branches, and at most one memory dereference via the fixed
+ *    affine grammar *(FP|SP + off1) [+ off2] (for CFA) or FP|SP + off1 (for
+ *    register save locations). All general DW_OP_* expressions and
+ *    DW_EH_PE_indirect FDE/table pointer encodings are rejected (skipping CIE
+ *    personality and LSDA fields without dereferencing).
+ */
+
+/* Hard safety bounds enforced on CIE/FDE lengths, offsets, and state stack */
+#define DWARF_CFI_MAX_CIE_LEN		128U
+#define DWARF_CFI_MAX_FDE_LEN		4096U
+#define DWARF_CFI_MAX_CIE_DELTA		(64U * 1024U * 1024U)
+#define DWARF_CFI_MAX_FDE_COUNT		(4U * 1024U * 1024U)
+#define DWARF_CFI_MAX_STATE_STACK	4U
+
+/**
+ * enum dwarf_cfi_cfa_rule - Addressing mode for computing the CFA
+ * @DWARF_CFI_CFA_UNDEFINED: CFA rule has not been established yet.
+ * @DWARF_CFI_CFA_SP: CFA = stack pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP: CFA = frame pointer + cfa_off.
+ * @DWARF_CFI_CFA_FP_INDIRECT: DRAP or stack-realigned frame:
+ *                             CFA = *(FP + cfa_off) + cfa_deref_off.
+ * @DWARF_CFI_CFA_SP_INDIRECT: Signal trampoline or stack-realigned frame:
+ *                             CFA = *(SP + cfa_off) + cfa_deref_off.
+ * @DWARF_CFI_CFA_REGISTER: Transient prologue/epilogue scratch register:
+ *                          CFA = reg(cfa_reg) + cfa_off.
+ */
+enum dwarf_cfi_cfa_rule {
+	DWARF_CFI_CFA_UNDEFINED = 0,
+	DWARF_CFI_CFA_SP,
+	DWARF_CFI_CFA_FP,
+	DWARF_CFI_CFA_FP_INDIRECT,
+	DWARF_CFI_CFA_SP_INDIRECT,
+	DWARF_CFI_CFA_REGISTER,
+};
+
+/**
+ * enum dwarf_cfi_rule - Recovery rule for caller's SP, FP, or return address
+ * @DWARF_CFI_RULE_SAME: Register retains its value from the current frame
+ *                       (or defaults to CFA for SP).
+ * @DWARF_CFI_RULE_OFFSET: Saved on the stack at *(CFA + off).
+ * @DWARF_CFI_RULE_FP_OFFSET: Saved relative to FP at *(FP + off) (DRAP frame).
+ * @DWARF_CFI_RULE_SP_OFFSET: Saved relative to SP at *(SP + off) (sigframe).
+ * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
+ * @DWARF_CFI_RULE_REGISTER: Saved in another register (DW_CFA_register).
+ * @DWARF_CFI_RULE_UNDEFINED: Explicitly undefined (DW_CFA_undefined); marks
+ *                            the bottom of a stack (e.g. _start or clone).
+ */
+enum dwarf_cfi_rule {
+	DWARF_CFI_RULE_SAME = 0,
+	DWARF_CFI_RULE_OFFSET,
+	DWARF_CFI_RULE_FP_OFFSET,
+	DWARF_CFI_RULE_SP_OFFSET,
+	DWARF_CFI_RULE_VAL_OFFSET,
+	DWARF_CFI_RULE_REGISTER,
+	DWARF_CFI_RULE_UNDEFINED,
+};
+
+/**
+ * struct dwarf_cfi_arch - Architecture DWARF register numbers and word size
+ * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
+ *          otherwise, caller SP = CFA + @sp_off.
+ *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
+ * @ws: Target address/word size in bytes (4 or 8).
+ * @sp_reg: DWARF register number for the stack pointer.
+ * @fp_reg: DWARF register number for the frame pointer.
+ * @ra_reg: Default DWARF return-address column number.
+ */
+struct dwarf_cfi_arch {
+	s32 sp_off;
+	u8 ws;
+	u8 sp_reg;
+	u8 fp_reg;
+	u8 ra_reg;
+};
+
+/**
+ * struct dwarf_cfi_row - Evaluated Minimal DWARF unwind state at a target PC
+ * @cfa_off: Byte offset added to the CFA base register (before dereference
+ *           for indirect CFA rules).
+ * @cfa_deref_off: Non-negative post-dereference byte offset added after
+ *                 loading *(base + @cfa_off) for indirect CFA rules (from a
+ *                 trailing DW_OP_plus_uconst, 0 otherwise).
+ * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
+ * @fp_off: Byte offset used to load the saved FP when @fp_rule is an offset.
+ * @ra_off: Byte offset used to load the saved RA when @ra_rule is an offset.
+ * @cfa_rule: CFA computation mode (&enum dwarf_cfi_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %DWARF_CFI_CFA_REGISTER.
+ * @sp_rule: Recovery rule for the stack pointer (&enum dwarf_cfi_rule;
+ *           %DWARF_CFI_RULE_SAME indicates caller SP equals CFA).
+ * @sp_reg: DWARF register number holding saved SP when @sp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @fp_rule: Recovery rule for the frame pointer (&enum dwarf_cfi_rule).
+ * @fp_reg: DWARF register number holding saved FP when @fp_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @ra_rule: Recovery rule for the return address (&enum dwarf_cfi_rule).
+ * @ra_reg: DWARF register number holding saved RA when @ra_rule is
+ *          %DWARF_CFI_RULE_REGISTER.
+ * @signal: True if the CIE carries the 'S' signal/interrupt frame augmentation,
+ *          indicating that the saved PC points directly to the interrupted
+ *          instruction rather than after a call instruction.
+ * @ra_signed: True on AArch64 when DW_CFA_AARCH64_negate_ra_state indicates
+ *             that the saved return address carries a PAC signature.
+ */
+struct dwarf_cfi_row {
+	s32 cfa_off;
+	s32 cfa_deref_off;
+	s32 sp_off;
+	s32 fp_off;
+	s32 ra_off;
+	u8 cfa_rule;
+	u8 cfa_reg;
+	u8 sp_rule;
+	u8 sp_reg;
+	u8 fp_rule;
+	u8 fp_reg;
+	u8 ra_rule;
+	u8 ra_reg;
+	bool signal;
+	bool ra_signed;
+};
+
+/**
+ * struct eh_frame_hdr_entry - Binary-search index entry for an FDE
+ * @start_off: Signed 32-bit offset from the table base (or entry field) to the
+ *             FDE's initial PC location.
+ * @fde_off: Signed 32-bit offset from the table base (or entry field) to the
+ *           start of the FDE record in .eh_frame.
+ */
+struct eh_frame_hdr_entry {
+	s32 start_off;
+	s32 fde_off;
+};
+
+/**
+ * struct dwarf_cfi_user_hdr - Parsed user-space .eh_frame_hdr search table
+ * @hdr_uaddr: Base user virtual address of the .eh_frame_hdr segment.
+ * @table_uaddr: User virtual address of the sorted FDE lookup table.
+ * @fde_cnt: Number of entries in the FDE lookup table (bounded by
+ *           %DWARF_CFI_MAX_FDE_COUNT).
+ * @table_enc: Validated DW_EH_PE_* encoding of table entries
+ *             (datarel|sdata4 or pcrel|sdata4).
+ */
+struct dwarf_cfi_user_hdr {
+	unsigned long	hdr_uaddr;
+	unsigned long	table_uaddr;
+	u32		fde_cnt;
+	u8		table_enc;
+};
+
+#ifdef CONFIG_UNWIND_DWARF_CFI
+
+int dwarf_cfi_eval_fde_kmem(const u8 *fde, const u8 *eh_start,
+			    const u8 *eh_end, unsigned long pc,
+			    const struct dwarf_cfi_arch *arch,
+			    struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_unwind_eh_frame_hdr(const u8 *hdr, size_t hdr_size,
+				  const u8 *eh_start, const u8 *eh_end,
+				  unsigned long pc,
+				  const struct dwarf_cfi_arch *arch,
+				  struct dwarf_cfi_row *out_row);
+
+int dwarf_cfi_parse_user_eh_frame_hdr(unsigned long hdr_uaddr,
+				      size_t hdr_size, u8 ws,
+				      struct dwarf_cfi_user_hdr *out_hdr);
+
+int dwarf_cfi_unwind_user_table(const struct dwarf_cfi_user_hdr *hdr,
+				unsigned long pc, unsigned long signal_pc,
+				const struct dwarf_cfi_arch *arch,
+				struct dwarf_cfi_row *out_row);
+
+/**
+ * dwarf_cfi_unwind_user_eh_frame_hdr() - Evaluate user-space CFI from user hdr
+ * @hdr_uaddr: User virtual address of the binary's PT_GNU_EH_FRAME segment.
+ * @hdr_size: Size in bytes of the PT_GNU_EH_FRAME segment.
+ * @pc: Target user instruction pointer.
+ * @arch: User architecture DWARF register descriptor (native or compat).
+ * @out_row: Output Minimal DWARF unwind row at @pc.
+ *
+ * Convenience wrapper parsing @hdr_uaddr and evaluating the matching FDE for
+ * @pc. Callers unwinding multiple frames from the same mapping should cache
+ * &struct dwarf_cfi_user_hdr via dwarf_cfi_parse_user_eh_frame_hdr() and call
+ * dwarf_cfi_unwind_user_table() directly.
+ *
+ * Return: 0 on success, -ENOENT if @pc is not covered, -EFAULT on unmapped
+ * user memory, or -EINVAL / -EOVERFLOW on invalid encodings.
+ */
+static inline int
+dwarf_cfi_unwind_user_eh_frame_hdr(unsigned long hdr_uaddr, size_t hdr_size,
+				   unsigned long pc,
+				   const struct dwarf_cfi_arch *arch,
+				   struct dwarf_cfi_row *out_row)
+{
+	struct dwarf_cfi_user_hdr hdr;
+	int err;
+
+	if (!arch)
+		return -EINVAL;
+
+	err = dwarf_cfi_parse_user_eh_frame_hdr(hdr_uaddr, hdr_size,
+						arch->ws, &hdr);
+	if (err)
+		return err;
+
+	return dwarf_cfi_unwind_user_table(&hdr, pc, /*signal_pc=*/0, arch,
+					   out_row);
+}
+
+#endif /* CONFIG_UNWIND_DWARF_CFI */
+
+#endif /* _LINUX_UNWIND_DWARF_CFI_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 3e684c851a86..1b1bd04a6690 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -30,6 +30,7 @@ declare -a FILES=(
   "include/linux/hash.h"
   "include/linux/kmsan-checks.h"
   "include/linux/list-sort.h"
+  "include/linux/unwind_dwarf_cfi.h"
   "include/uapi/linux/hw_breakpoint.h"
   "arch/x86/include/asm/cpufeatures.h"
   "arch/x86/include/asm/inat_types.h"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

