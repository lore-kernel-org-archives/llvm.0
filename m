Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486759;
	b=iDEXriR1Dkwz/8Y9rIqXzsR3o/cwVfb0Ct7XtORmA551zVXw4AITxm9zcAL4rEAxF/1/
	 y6gOrOO+2GPCtHPWfE7U9RVz20CNV8sHJzc1GCKuVEFDwrZfu4yZMvK8WqwrvTjw3gWmF
	 c9IcbGuowYbhE58CpxYBe2+C0pnDEvb/qcM7+RDAwJGYK1F2G9dL0AyhxXsIewk9AQ32e
	 eTScB6CC/fScKLRj8AHmh2LoonBvI8MqA2et0IMTx6pT+3EodYWbLcfVjatQb0qlcU8Tk
	 5O8qp2+kR/3MNGkVe2zDuONz+3d9EDDKxbOAhiP5WaqLEl1RqbiehU1mOl5WFkI4cHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Jmdq1Cn42gIR8h4BexKJDUe7SJS0jbN1dxIaG1FzOrM=;
	b=lg1QExiSQBAtd15uGd/OCO2xyoaieZjmKsBbqASHTH5vSjRquz6VNIO4IAVhwHsqwVLG
	 A8d1JgpM/0jFN50Rg/amOQd5DDab0jlsz+7qEE/g4Q7Ce1xrB5JwZ2g6Cbym2sWFtTMKc
	 kgsm5ellTWqrbeLCO1N4NVIoj4KMAnLcJ7nT6R0x2zWNLDL4BceivCjcwRgw2o/K6xTDy
	 2Q7lk8gmoPWDovSQe1e5pvawOhgngbPyLAxqU4VF/JBYuElxvVmN/UyD8dX7Ybf156Pg5
	 fRhjTEX7J9Eirt68DY4I3rS8QRN2h5WGgjQW4S2r09SVP+jbehg3aGzPCP4AEg8iBjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gIPRSIw8;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C917606A320
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 05:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C917606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gIPRSIw8
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386df943355so528778eec.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 21:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486758; x=1798091558; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jmdq1Cn42gIR8h4BexKJDUe7SJS0jbN1dxIaG1FzOrM=;
        b=gIPRSIw8Hx+vg15GzQr9Psrn6crnrLp+F1l2TZdzwQd5sa0FXpVjOoXNtQw+5GgXjB
         j0MYU53Q0Mp2pF+tAxEfiS3AsrhpcY+sUV+EpQoI328cOdpqxawjeTx8d+XNrUGvl2VN
         mlJXMcoSp+vcZ/9tU9bNnGO39FWCx6ECd77WLq3+sf2ZuXs/xbXCzWDC8/Y4tpWzLoRB
         rF0uEDLtVvEwLOVqWGgX5kr5SHub18K05zQAtr5DSme9purWLzQ4HVakCTh3oRaiheF8
         hJJ8NXBC/a0KMku644Gr2BGDWijHXSQYbsUTljzvN7eQQm1qovYTIC5efCp01eUciw33
         RRPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486758; x=1798091558;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jmdq1Cn42gIR8h4BexKJDUe7SJS0jbN1dxIaG1FzOrM=;
        b=Jm0VV+FLMIk1EG+ykqPfbS7oB4FSf7MkRs+5uInQyQwq8G+Jlg/ju1LtQUIgrsNeSL
         0zIQGnpujpylHQJlUokEpxPskJKMmtgObiejSnpfhW1fELzg6m8q5sj69QrNol6QP+YI
         wpbiE3NOVDHElQmdknW5vJft62GKAigj1JKsF2QEAIMoKOIhV7BoJ3jN02CUhSMFQvmg
         M0BUMokRNe+fqRGrhx1xjO6yDfFu3gWUp/PIbs7EWNE/f2NgqKCT8V3D6CXi2tyb/eBa
         0b0lDo1Hupv1fPgWUlhFfu2eSzZfVYp60F7FI75Q4kovIzI9QM3Rw2Kb4HFIz1IHvUPS
         ygCw==
X-Forwarded-Encrypted: i=1; AL+hErEO0ohMIPWYCdbcJ2BFF/3h//4ZV4aDu8zLHfOzZ/7TtaV4eLsdFiwQy+cYhlsG0X8YyVvN@lists.linux.dev
X-Gm-Message-State: AB4q+uF+rJ0jKdBP9bTJx+/+CZvPaxrVyfZE5ZsCTc+KLIBXUGrhCLjI
	COkzb2001XCoUqxeZc+OSpnIjK7d8IaqiJ0rWpxKQdbpsHIL59i5BIvoKROr22hbjN0UCKkb8Q8
	v0sT7NyE//Q==
X-Received: from dyx7.prod.google.com ([2002:a05:693c:8207:b0:38a:575:a200])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7496:b0:386:1901:d994
 with SMTP id 5a478bee46e88-38a725a95bcmr964482eec.5.1797486757670; Wed, 16
 Dec 2026 21:52:37 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:15 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-1-irogers@google.com>
Subject: [RFC PATCH v3 00/11] tools/unwind: Add standalone libLLVM unwind
 verifier (verify_unwind)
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

Overview
========

This companion RFC v3 series (stacked on the Minimal DWARF CFI user-space
unwinding v6 series [1]) adds an optional standalone host static unwind
table verifier under tools/unwind/ (verify_unwind), built via
`make -C tools/unwind` or `make -C tools unwind` when HOSTCXX can compile
and link against libLLVM 21+ headers and libraries (and gracefully skipped
otherwise).

verify_unwind validates both user-space ELF binaries (.eh_frame /
.eh_frame_hdr) and kernel images (.orc_unwind / .orc_unwind_ip or
.eh_frame) across x86-64, ARM64, RISC-V, and SystemZ (s390x) using three
oracles:

1. Oracle 1 -- Reference DWARF vs. Kernel Minimal DWARF Interpreter:
   Links kernel/unwind/dwarf_cfi.c verbatim via dwarf_cfi_host.c (using
   synced tools/include/ headers verified by tools/perf/check-headers.sh)
   and cross-checks both the windowed user-stream path and the direct
   kmem path against libLLVM's reference llvm::dwarf::createUnwindTable()
   at every FDE start, row-transition boundary (pc - 1 and pc), and end.

2. Oracle 2 -- Multi-Architecture CFG Machine-Instruction Execution
   (DWARF CFI or standalone x86-64 ORC):
   Disassembles every covered STT_FUNC symbol via LLVM MC across x86_64,
   aarch64, riscv64, and systemz (s390x, z17), propagates symbolic
   register and stack state across basic-block CFGs with lattice meet
   merging at join points and PLT noreturn resolution, and checks at every
   reachable instruction that the unwind table recovers the exact caller
   CFA, RA (including AArch64 PAC-RET sign state), and FP.

3. Oracle 3 -- Direct x86-64 ORC vs. Minimal DWARF Cross-Check:
   Cross-checks every ORC_TYPE_CALL instruction against
   kernel/unwind/dwarf_cfi.c when both .orc_unwind and .eh_frame exist.


Changes since RFC v2 [4]
========================

- Rebased onto RFC v6 of the Minimal DWARF CFI series [1] and synced
  tools/include/linux/unwind_dwarf_cfi.h with cfa_deref_off and the
  explicit expression boundary documentation.
- Added DW_OP_plus_uconst post-dereference CFA addend (cfa_deref_off)
  comparison in Oracle 1 (verify_unwind.cpp) and evaluation in Oracle 2
  (verify_insn.cpp) and Oracle 3 (verify_orc.cpp), removing the separate
  sp_indirect_post_add special-case flag on UnwindTableView now that
  DWARF_CFI_CFA_SP_INDIRECT natively expresses *(SP + cfa_off) +
  cfa_deref_off for both DWARF and ORC_REG_SP_INDIRECT.
- Addressed Sashiko review feedback: invalidate overlapping 8-byte stack
  slots in AbsState::store(); add AArch64 S-register writeback variants
  and LDRBpre/LDRHpre in stepInstructionArm64(); avoid copying AbsState
  in verifyOracle2Instructions() and cache parsed dwarf_cfi_user_hdr in
  EhFrameTableView; use GPL-2.0-only SPDX in verify_insn.cpp and
  verify_orc.cpp (which include GPL-2.0 tools headers); and add
  tools/arch/x86/include/asm/orc_types.h to tools/unwind/Makefile deps.
- Verified against host Debian libcrypto.so.3 (OpenSSL perlasm): Minimal
  DWARF coverage rose from 13,327/13,364 (99.72%) to 13,360/13,364
  (99.97%) with 0 Oracle 1 mismatches across 157,026 transition PCs and
  5,878/5,882 (99.93%) functions 100% instruction-clean under Oracle 2.


Changes since RFC v1 [2]
========================

- Integrated Jens Remus's cross-endian decoding patch (Patch 10) and
  SystemZ (s390x) target & symbolic lifter patch (Patch 11) from [3],
  enabling cross-endian verification (e.g. big-endian s390x ELFs on an
  x86-64 host, or vice versa).
- Synced tools/include/linux/unwind_dwarf_cfi.h with RFC v4 Series 1,
  added user_read_access_begin()/unsafe_get_user()/user_read_access_end()
  and <linux/align.h> in dwarf_cfi_host.c, and synced verify_unwind.cpp
  with CIE return-column rules, generalized SP DW_CFA_expression, and
  explicit DW_CFA_same_value on SP rules.
- Hardened Oracle 2 and CLI/build handling: lattice meet state merging at
  CFG join points, PLT noreturn target resolution via
  ELFObjectFileBase::getPltEntries(), SystemZ branch control-flow
  normalization, strict ELF / non-ET_REL / 64-bit SystemZ validation,
  x86 segment-register / ARM64 PAC-AUT & stack-slot / RISC-V ADDIW /
  stack-realignment lifter precision, ORC scratch-register offset parity
  with arch/x86/kernel/unwind_orc.c, and an inline HOSTCXX libLLVM probe
  compatible with both GCC and LLVM=1 builds.


Empirical Verification Results
==============================

Running `./tools/unwind/verify_unwind` on an x86-64 host across all four
target architectures (including cross-endian big-endian s390x ELFs) and
on Fedora 45 s390x natively (Jens Remus [3]):

  Binary                           Arch     Table  Oracle 1     Oracle 2 (clean / insns)
  -------------------------------- -------- ------ ------------ -----------------------------
  libcrypto.so.3 (Debian OpenSSL)  x86_64   DWARF  0 / 157,026  5,878 / 5,882 (99.93%, 263K)
  libc.so.6 (Debian)               x86_64   DWARF  0 / 42,518   2,263 / 2,271 (99.65%, 157K)
  libc.so.6 (Debian cross)         aarch64  DWARF  0 / 54,754   2,248 / 2,251 (99.87%, 160K)
  libc.so.6 (Debian cross)         riscv64  DWARF  0 / 76,508   2,226 / 2,231 (99.78%, 211K)
  vmlinux (7.4-rc7+ stock ORC)     x86_64   ORC    n/a          118,230 / 118,272 (99.96%, 5.47M)
  vdso.so (Fedora 45 GCC [3])      s390x    DWARF  0 mismatches 15 / 15 (100.00%)
  libc.so.6 (Fedora 45 GCC [3])    s390x    DWARF  0 mismatches 3,629 / 3,635 (99.83%)
  ld64.so.1 (Fedora 45 GCC [3])    s390x    DWARF  0 mismatches 298 / 299 (99.67%)
  vdso.so (7.4-rc7+ Clang 21 BE)   s390x    DWARF  0 / 72       12 / 13 (92.31%, 191)

Real toolchain bugs already uncovered by verify_unwind during testing:
 - LLD 21.1.8 (--eh-frame-hdr): sorts signed datarel|sdata4 table offsets
   as unsigned u32, inverting .init.text vs .text ordering.
 - Clang 21.1.8 (AArch64): post-RA prologue scheduler moves
   `stp xN, x30, [sp, #off]` after `sub sp, sp, #imm` without moving
   `.cfi_offset w30`.
 - GCC 15.2 (AArch64): epilogue .cfi mis-scheduling on certain
   __builtin_frame_address(0) frames with outgoing stack arguments.
 - GCC (s390x, found by Jens Remus [3]): bad epilogue CFI in ydhms_diff
   when r11 is spilled into an FPR and restored.
 - Clang 21.1.8 (s390x): missing epilogue DWARF CFI (caught on vdso.so
   __s390_vdso_getcpu and stack-clashed functions).


References
==========

[1] [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
    unwinding (companion series)
    https://lore.kernel.org/lkml/20261217054630.1711222-1-irogers@google.com/
[2] [RFC PATCH 0/9] tools/unwind: Add standalone libLLVM unwind verifier
    (verify_unwind),
    https://lore.kernel.org/all/20261207212817.1541814-1-irogers@google.com/
[3] [RFC PATCH v1 00/10] s390: unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261210165420.4052566-12-jremus@linux.ibm.com/
[4] [RFC PATCH v2 00/11] tools/unwind: Add standalone libLLVM unwind
    verifier (verify_unwind),
    https://lore.kernel.org/all/20261214233929.2816999-1-irogers@google.com/

Ian Rogers (9):
  tools headers: Add linux/kmsan-checks.h copy from the kernel sources
  tools headers: Add linux/nospec.h copy from the kernel sources
  tools headers: Add linux/unwind_dwarf_cfi.h copy from the kernel
    sources
  tools include: Add linux/uaccess.h stub for userspace tools
  tools/unwind: Add standalone libLLVM unwind verifier (verify_unwind)
  tools/unwind: Add multi-arch symbolic instruction lifters for
    verify_unwind
  tools/unwind: Add CFG instruction abstract execution oracle to
    verify_unwind
  tools/unwind: Add x86-64 ORC standalone verification and cross-check
    to verify_unwind
  MAINTAINERS: Add tools/unwind/verify_unwind entry

Jens Remus (2):
  tools/unwind: Decode DWARF CFI in target endianness in verify_unwind
  tools/unwind: Add SystemZ target and symbolic lifter to verify_unwind

 MAINTAINERS                            |    2 +
 tools/Makefile                         |   13 +-
 tools/include/linux/kernel.h           |    1 +
 tools/include/linux/kmsan-checks.h     |   98 +++
 tools/include/linux/nospec.h           |  149 ++++
 tools/include/linux/uaccess.h          |    9 +
 tools/include/linux/unwind_dwarf_cfi.h |  231 +++++
 tools/perf/check-headers.sh            |    3 +
 tools/unwind/.gitignore                |    2 +
 tools/unwind/Makefile                  |  121 +++
 tools/unwind/dwarf_cfi_host.c          |  132 +++
 tools/unwind/dwarf_cfi_host.h          |   49 ++
 tools/unwind/verify_insn.cpp           |  437 ++++++++++
 tools/unwind/verify_insn.hpp           |  116 +++
 tools/unwind/verify_insn_arch.cpp      | 1104 ++++++++++++++++++++++++
 tools/unwind/verify_orc.cpp            |  370 ++++++++
 tools/unwind/verify_unwind.cpp         | 1028 ++++++++++++++++++++++
 tools/unwind/verify_unwind.hpp         |  178 ++++
 18 files changed, 4037 insertions(+), 6 deletions(-)
 create mode 100644 tools/include/linux/kmsan-checks.h
 create mode 100644 tools/include/linux/nospec.h
 create mode 100644 tools/include/linux/uaccess.h
 create mode 100644 tools/include/linux/unwind_dwarf_cfi.h
 create mode 100644 tools/unwind/.gitignore
 create mode 100644 tools/unwind/Makefile
 create mode 100644 tools/unwind/dwarf_cfi_host.c
 create mode 100644 tools/unwind/dwarf_cfi_host.h
 create mode 100644 tools/unwind/verify_insn.cpp
 create mode 100644 tools/unwind/verify_insn.hpp
 create mode 100644 tools/unwind/verify_insn_arch.cpp
 create mode 100644 tools/unwind/verify_orc.cpp
 create mode 100644 tools/unwind/verify_unwind.cpp
 create mode 100644 tools/unwind/verify_unwind.hpp


base-commit: 1b8aac519d3920f08d36ac36741dc6ed0e15e709
-- 
2.98.0.rc1.299.g237ac43ce3-goog
