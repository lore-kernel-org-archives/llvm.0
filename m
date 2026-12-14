Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291578;
	b=Ebf2anijBa6yxC2GphkMB1pe4bpcaGM8hg3VK6O2CAcNcSUfNMbsrDykEm3frIRocw01
	 xlSbyzEhE4XsjEja9n6qW3ZFXb8ophPebI+Vj2RY138OiTZgZeHOiVMho4AbYWcPlpYsj
	 X8apkBFIPp5tvrrVA8hySGHPkm2+q40ZI31ad92OHsxxoWDvJpd+57cnB5MSAs0U1uA15
	 lqUtMPV0VKwRLr2j7tJkZF/PbIiO1UwAZAZqcR3/oPfKtliDRIwvqYNdOSgj8QAAPv/Jd
	 8Q3mbUs8DUYIau/QH1OXq1vdBMYQTeXuxikzV3zjoT8vvrQyF3mBHNGSoD8HaPQmh8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wsJ5rfMpVV14Kga9tELWDGMt+Eppl0G3pioLH05slp0=;
	b=jvzElU4vulJPzM5WezvY2nzEEeLrcxOS86S8wWfK98/A4/BedyoJleEhvakXKQuPsmf7
	 QZuxHK+TB4w9wnAx2b/QN4OC0FbHECFqvcsUo9EpKToSu06W5oBJonwI8HVP+1CCqXDmm
	 ZetCPWSk/4xxIzia3POG7PcaGCCBQpyd3dfSr756Cv4AxyXXwIZYIqNN/kTOFcGwVIhjq
	 CzB9nNrgxxX7buP4tLRotG9crstUgmKIJu82qPUb2ZT/itN2x9oVCnlEjXSlD6rA0gVK1
	 WOta987YYo6MKAmzOB/rYSedoBuphc8WpRVD0scy+rkv+7C3Q/1xMKb3mA4eccaCaAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hWJbiOh/";
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E0B606A326
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 23:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E0B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hWJbiOh/
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b16de75bbso183639eaf.2
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 15:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291576; x=1797896376; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wsJ5rfMpVV14Kga9tELWDGMt+Eppl0G3pioLH05slp0=;
        b=hWJbiOh/xWLQlewZbunZ1P5Cn3z2fuQ/HFYAr2mcoiDn41wKDQe9uiO2PAEQUHisro
         r93Br3Op69QMUTHJJOs6bBx+HhVuBG+qmqONtYUWjs6CwyNLPVBda9bAOrOqbW4aWW99
         2iWA7TktRrU60MnGpCJIyOh7LqTYMRqk5ZmAIJRz6rR0Tz14FTWelwtvnkqrScqnAU0g
         X1zNrczrS9c5UYHNjUMf8pqc87rk7joIcuC5SihFKbrzTGehPJQlR9xhGr3ex7T2A2IJ
         C9x8I4MXLchQ6cJfqXcukawVyQF6fRkhVS40S/uMw0Lz2J5wavDqhNH04LEGuVvFb6fU
         SKiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291576; x=1797896376;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsJ5rfMpVV14Kga9tELWDGMt+Eppl0G3pioLH05slp0=;
        b=ET8qUv+6aDDmL2c99N4F7Kr6QCviLbVhJACU9RmpxJ6ZbQlDZRASZ7UatkjPCHwbgd
         bnYlRIIyZjuvVFNF8kYuehW2fIDb5hbgKYIdXE+G6glNHadYXsI/EXRO0ZlDf17T8rl6
         6WPVdQ7CltdgGbVvL1V4JlEx/0Tvx8iq0lLRI0a8oJa3j3iOppz62qK+2kZwDGoRVlbs
         4Kkd0WEeV3ISm1vqvj4SKUJoWvF9EcaGe+xx0LLsX+woO3Oo/VwMqqxGStG6V9KPo/uy
         PW5QMNRynD7i8ulx+fQQ/+jwmvap9wXo8S71I1nFefFNzQxhLazf13WscZ2+8ObShtQo
         CRMg==
X-Forwarded-Encrypted: i=1; AL+hErG/jAQVvtHj+Tzv7aNNoRpvqqziZsOLhrEU1tIx/45rZB47VUarF7Hm3W7Ne+dfhCJiTUAB@lists.linux.dev
X-Gm-Message-State: APuU4Z/rfTURc+4Hd65zaghHd85Nj5FByy9M8dTDlavkpbRusT1NbHE+
	XvHW1a3Uc2wXbMdyEapCXosp33gfF+0e5kN0MMkgptCG+JBfT/dZlZAS8L3ABURkWBnyqGy5UMa
	d7INQvfVbHw==
X-Received: from ila24-n1.prod.google.com ([2002:a05:6e02:5218:10b0:523:7394:b9f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:26d:b0:6cd:3fdc:a932
 with SMTP id 006d021491bc7-71dfa1fff34mr218348eaf.79.1797291575597; Mon, 14
 Dec 2026 15:39:35 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:18 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-1-irogers@google.com>
Subject: [RFC PATCH v2 00/11] tools/unwind: Add standalone libLLVM unwind
 verifier (verify_unwind)
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Overview
========

This companion RFC v2 series (stacked on the Minimal DWARF CFI user-space
unwinding v4 series [1]) adds an optional standalone host static unwind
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


Changes since RFC v1 [2]
========================

- Integrated Jens Remus's cross-endian decoding patch (Patch 10) and
  SystemZ (s390x) target & symbolic lifter patch (Patch 11) from [3],
  enabling cross-endian verification (e.g. big-endian s390x ELFs on an
  x86-64 host, or vice versa).
- Synced tools/include/linux/unwind_dwarf_cfi.h with RFC v4 Series 1,
  added user_read_access_begin()/unsafe_get_user()/user_read_access_end()
  and <linux/align.h> in dwarf_cfi_host.c, and synced verify_unwind.cpp
  with v4's CIE return-column rules, generalized SP DW_CFA_expression, and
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
  libc.so.6 (Debian)               x86_64   DWARF  0 / 42,518   2,263 / 2,271 (99.65%, 157K)
  libc.so.6 (Debian cross)         aarch64  DWARF  0 / 54,754   2,248 / 2,251 (99.87%, 160K)
  libc.so.6 (Debian cross)         riscv64  DWARF  0 / 76,508   2,226 / 2,231 (99.78%, 211K)
  vmlinux (7.4-rc6+ stock ORC)     x86_64   ORC    n/a          118,198 / 118,240 (99.96%, 5.48M)
  vdso.so (Fedora 45 GCC [3])      s390x    DWARF  0 mismatches 15 / 15 (100.00%)
  libc.so.6 (Fedora 45 GCC [3])    s390x    DWARF  0 mismatches 3,629 / 3,635 (99.83%)
  ld64.so.1 (Fedora 45 GCC [3])    s390x    DWARF  0 mismatches 298 / 299 (99.67%)
  vdso.so (7.4-rc6+ Clang 21 BE)   s390x    DWARF  0 / 72       12 / 13 (92.31%, 191)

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

[1] [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space
    unwinding (companion series)
[2] [RFC PATCH 0/9] tools/unwind: Add standalone libLLVM unwind verifier
    (verify_unwind),
    https://lore.kernel.org/all/20261207212817.1541814-1-irogers@google.com/
[3] [RFC PATCH v1 00/10] s390: unwind_user: Minimal DWARF CFI user-space
    unwinding,
    https://lore.kernel.org/all/20261210165420.4052566-12-jremus@linux.ibm.com/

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
 tools/include/linux/nospec.h           |  149 +++++
 tools/include/linux/uaccess.h          |    9 +
 tools/include/linux/unwind_dwarf_cfi.h |  218 +++++++
 tools/perf/check-headers.sh            |    3 +
 tools/unwind/.gitignore                |    2 +
 tools/unwind/Makefile                  |  121 ++++
 tools/unwind/dwarf_cfi_host.c          |  132 ++++
 tools/unwind/dwarf_cfi_host.h          |   49 ++
 tools/unwind/verify_insn.cpp           |  435 +++++++++++++
 tools/unwind/verify_insn.hpp           |  110 ++++
 tools/unwind/verify_insn_arch.cpp      | 1095 ++++++++++++++++++++++++++++++++
 tools/unwind/verify_orc.cpp            |  369 +++++++++++
 tools/unwind/verify_unwind.cpp         | 1014 +++++++++++++++++++++++++++++
 tools/unwind/verify_unwind.hpp         |  182 ++++++
 18 files changed, 3996 insertions(+), 6 deletions(-)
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

base-commit: 74f21823462f3f74735ba087bebeb8b5a64a247e
-- 
2.56.1.987.g2ec0ab4260-goog
