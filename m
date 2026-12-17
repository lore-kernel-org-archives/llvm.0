Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548552;
	b=iHzXCa4zyDmQ4dBA5GMmeX1q3ivnsrVkvL2YiCFnhJqJQlVUcG00FgIZUgg4a0UwKygi
	 Jv7toVypR28WJY1EGUhWTmFLqWs5rLCrPJcK412LUGQ309HM/nLioUWKOXpmBiPZYudHs
	 OypdsktVaf/3nd5dNXmIr6zy5KLSjVgcaDoxhnJ1qrWtP2WgoYed9hQIHz5Y3zrxtvbix
	 d4x0WvO1hir2ODhD/x1FYw3cDhNeAIwT89wStlkR+fqXA8cE/1JMgW0dEkNKUszvWT+VJ
	 KHp16mJYGL+ydzpYPqFTRQmq8zoL/KYjxxiebqIWbBfYrq3GZF1DC1Re5Yd0GHq5ncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8cu5qvTzKvQZjeyL/Bql5Cbt8Rn3CywNBY/cdUQom80=;
	b=H83uID7xp+rcpp7PYRysZSDKmcUiPFdiFqH9CN6oBNOGuBnji8t05jSGuSSCItnPXEin
	 LcEO/EM4e+Ivlgehhopkt0uGVIiAuV00djyLZzcr58vF/+4OeOdlX5Y547/1ymLlYGEk9
	 r8oSFhpI3y0q0z94F1zlaeeYd3UCACLQfh2uxuUQkoeN79kTtN78F/lqjnoD3r15trYXX
	 GHRzIRvGBvgWaHOUwuT7/TbVrUrT9MNcy9zl8PGRoC+QS5Tq4Nn6UxTlnX4q2iHBVm8hb
	 KYCsY/9gyg4C6VHaiEd2XpF94+7sqvSE89d5kIxOo25KlMYJOSBlSUbFmr020tQmRWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YgcU2hmq;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCACE606A334
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 23:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCACE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YgcU2hmq
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1262062a91.1
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 15:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548551; x=1798153351; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cu5qvTzKvQZjeyL/Bql5Cbt8Rn3CywNBY/cdUQom80=;
        b=YgcU2hmq22mstRlB14KoOh+jMdJr1TAsXLJE7LsPcR1zeoMxTt1mx3EMQRBMaywSAp
         DRYyPRnW4XzLrPgIFih0A8i4cxWkR+CmmhSc+M89ufwmksGmDX/j0TjrDyU/stwF+86a
         hxLInitEPEifU8kzrWun4TWuNcfAN7y01R+bdI7OZN+BvbdZfEtdLlLL3djkfwqrdrI9
         K0sGMFZpJ2VCiBgI9Z+DwrM7WSMwVa86xjw2OMFWQnv1flNUW+kWGK1V/cJ6jU2Pn8Ns
         6mDW04py06eakzVM0Z4pN59wOOjGqGpLeILfkEn7PPbbj4yD44RfzzkJJaQpJX+DsMw8
         Ic4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548551; x=1798153351;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cu5qvTzKvQZjeyL/Bql5Cbt8Rn3CywNBY/cdUQom80=;
        b=2gVJGZuyKeAzSvE54daoGWiuDl4xRBAPlTXxTOlac215M+wXpm0SNBLPyuqA9ikUFM
         g9rmkgN+B8a1mr2P/NwdFO+7JbvJPakGfpIhHnfK7RbehkkhVCRn+wVA3TsQ0+z5mrWO
         woVcovBiBPbEiyJa2t22oQfQure8YOwekv76K32i1Vf9nihKMb2Ijy0n2306EMkrb8rE
         FOIlQDG82h/rtQrOJEJEYc/pleggtmvjIYAHSMnTGD3Ak4rZoV8lklqx5qVgaHwGnAz1
         +ACWh+EFGKfqfClTWnQ+GUEf4HW3cay0rR27cwKw+1sGxTdMvjn/B8Rpq5giwRHnE3Y3
         MYEQ==
X-Forwarded-Encrypted: i=1; AL+hErG293cs4HmffzsTvz+IzjZldBFGlXX1GTWDlaf9DzOPiQa6KmGMiCEqj54ZcJtsxbfhiuFx@lists.linux.dev
X-Gm-Message-State: AB4q+uGsYHYF+GgFOfeaF2sY/JvBue+JmQ+PtGFZiMahv3TQ98Iptjve
	Abi9ZaitZjyH12iLFZDmSpv9uq8iW91KPIHoIi8UY7saLDuYJ6jSvbhXWvcztinSe/JeG1T+6sI
	mow60uO6ejqzi5Mti/9l5S5EDOA==
X-Received: from pjto12.prod.google.com ([2002:a17:90a:c70c:b0:3b9:56e6:ca8c])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:9a88:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3b98f67976cmr108991a91.18.1797548550833;
 Thu, 17 Dec 2026 15:02:30 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:13 +0000
In-Reply-To: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217230214.3170732-6-dylanbhatch@google.com>
Subject: [PATCH v2 5/6] objtool/klp: Checksum __bug_table entries
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Rong Xu <xur@google.com>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

calculate_checksums() hashes each function's instruction bytes,
instruction relocations, and insn->alts, but does not incorporate
__bug_table entries associated with instructions in the function.

As a result, a patch that only modifies __bug_table metadata -- such as
changing WARN_ON_ONCE() to WARN_ON() (clearing BUGFLAG_ONCE in
bug_entry::flags) or changing a WARN() format string stored in
bug_entry::format -- leaves the function's .text instructions identical
and its checksum unchanged.  "objtool klp diff" then treats the function
as unmodified and silently drops it from the livepatch module.

Index __bug_table entries by the instruction referenced by their offset-0
bug_addr relocation and hash each entry into the owning function from
checksum_update_insn().  Entry boundaries are parsed directly from
.discard.annotate_data (ANNOTATE_DATA_SPECIAL, sorted by target offset
and indexed by r_offset) with fallback to sh_entsize, without modifying
.symtab (which klp checksum writes back out) and without relying on
kernel .config or architecture-specific struct bug_entry layouts.
__bug_table SHT_RELA relocations are collected and sorted by offset so
every entry's relocations are hashed deterministically regardless of
input relocation order or R_NONE entries.

To keep checksums position-independent:
- Skip the bug_addr relocation at offset 0 (the entry's attachment to its
  instruction already encodes its location within the function, including
  .cold subfunctions and --debug-checksum output).
- Hash non-relocated bytes (flags, line, padding) while skipping
  relocation slot byte ranges.
- Hash subsequent relocations (format, file) by entry-relative offset and
  string contents for SHF_STRINGS or anonymous/.L .rodata strings (or
  demangled symbol name plus symbol-relative addend otherwise).

Fixes: 0d83da43b1e1 ("objtool/klp: Add --checksum option to generate per-function checksums")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 tools/objtool/klp-checksum.c | 507 ++++++++++++++++++++++++++++++++++-
 1 file changed, 503 insertions(+), 4 deletions(-)

diff --git a/tools/objtool/klp-checksum.c b/tools/objtool/klp-checksum.c
index ebe25f9c5260a..a762d5a46cd17 100644
--- a/tools/objtool/klp-checksum.c
+++ b/tools/objtool/klp-checksum.c
@@ -1,7 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
+#include <stdlib.h>
 #include <string.h>
 #include <subcmd/parse-options.h>
 
+#include <linux/kernel.h>
+#include <linux/log2.h>
+#include <linux/objtool_types.h>
+
 #include <objtool/arch.h>
 #include <objtool/builtin.h>
 #include <objtool/check.h>
@@ -11,6 +16,25 @@
 #include <objtool/warn.h>
 #include <objtool/checksum.h>
 
+struct bug_entry_info {
+	struct hlist_node hash;
+	struct instruction *insn;
+	unsigned long offset;
+	unsigned long size;
+	size_t first_reloc;
+	size_t nr_relocs;
+};
+
+struct bug_table {
+	struct section *sec;
+	struct bug_entry_info *entries;
+	struct reloc **relocs;
+	struct hlist_head *buckets;
+	size_t nr_entries;
+	size_t nr_relocs;
+	unsigned int bits;
+};
+
 static int checksum_debug_init(struct objtool_file *file)
 {
 	char *dup, *s;
@@ -67,8 +91,476 @@ static bool is_anonymous_const_data(struct symbol *sym)
 	       (is_sec_sym(sym) || strstarts(sym->name, ".LC"));
 }
 
+static bool reloc_target_offset(struct reloc *reloc, unsigned long *off)
+{
+	struct symbol *sym = reloc->sym;
+	s64 addend = reloc_addend(reloc);
+	unsigned long size, target_off;
+
+	if (!sym || !sym->sec || is_undef_sym(sym))
+		return false;
+
+	size = sec_size(sym->sec);
+	if (addend < 0) {
+		u64 neg = (u64)(-(addend + 1)) + 1;
+
+		if (neg > sym->offset)
+			return false;
+		target_off = sym->offset - neg;
+	} else {
+		if ((u64)addend > size || sym->offset > size - (u64)addend)
+			return false;
+		target_off = sym->offset + (u64)addend;
+	}
+
+	if (target_off >= size)
+		return false;
+
+	*off = target_off;
+	return true;
+}
+
+static bool bug_annotype(struct elf *elf, struct section *sec,
+			 struct reloc *reloc, unsigned int *type)
+{
+	u64 r_off = reloc_offset(reloc);
+	u32 val;
+
+	if (r_off % 8 != 0 || sec_size(sec) < 8 || r_off > sec_size(sec) - 8)
+		return false;
+
+	memcpy(&val, sec->data->d_buf + r_off + 4, sizeof(val));
+	*type = bswap_if_needed(elf, val);
+	return true;
+}
+
+static int cmp_ulong(const void *a, const void *b)
+{
+	unsigned long oa = *(const unsigned long *)a;
+	unsigned long ob = *(const unsigned long *)b;
+
+	if (oa != ob)
+		return oa < ob ? -1 : 1;
+	return 0;
+}
+
+static int cmp_reloc_offset(const void *a, const void *b)
+{
+	struct reloc *ra = *(struct reloc * const *)a;
+	struct reloc *rb = *(struct reloc * const *)b;
+	u64 oa = reloc_offset(ra);
+	u64 ob = reloc_offset(rb);
+
+	if (oa != ob)
+		return oa < ob ? -1 : 1;
+	if (reloc_idx(ra) != reloc_idx(rb))
+		return reloc_idx(ra) < reloc_idx(rb) ? -1 : 1;
+	return 0;
+}
+
+static void bug_table_free(struct bug_table *bt)
+{
+	free(bt->entries);
+	free(bt->relocs);
+	free(bt->buckets);
+	memset(bt, 0, sizeof(*bt));
+}
+
+/*
+ * Return 1 if __bug_table has ANNOTATE_DATA_SPECIAL entries, 0 if none (so the
+ * caller can fall back to sh_entsize), or -1 on error.
+ */
+static int bug_table_parse_annotations(struct elf *elf, struct section *sec,
+				       struct bug_table *bt)
+{
+	struct section *ann_sec;
+	unsigned long *offsets = NULL;
+	struct reloc *reloc;
+	size_t nr_ann = 0, idx = 0, i;
+	bool need_sort = false;
+	int ret = -1;
+
+	ann_sec = find_section_by_name(elf, ".discard.annotate_data");
+	if (!ann_sec || !ann_sec->rsec || !sec_size(ann_sec->rsec) ||
+	    !ann_sec->rsec->data || !ann_sec->rsec->data->d_buf ||
+	    !ann_sec->data || !ann_sec->data->d_buf)
+		return 0;
+
+	if (ann_sec->rsec->sh.sh_type != SHT_RELA) {
+		ERROR(".discard.annotate_data: unsupported relocation type");
+		return -1;
+	}
+
+	for_each_reloc(ann_sec->rsec, reloc) {
+		unsigned int type;
+
+		if (reloc_type(reloc) == R_NONE || !reloc->sym ||
+		    reloc->sym->sec != sec)
+			continue;
+
+		if (!bug_annotype(elf, ann_sec, reloc, &type)) {
+			ERROR(".discard.annotate_data: malformed entry");
+			return -1;
+		}
+		if (type == ANNOTYPE_DATA_SPECIAL)
+			nr_ann++;
+	}
+
+	if (!nr_ann)
+		return 0;
+
+	offsets = calloc(nr_ann, sizeof(*offsets));
+	if (!offsets) {
+		ERROR_GLIBC("calloc");
+		return -1;
+	}
+
+	for_each_reloc(ann_sec->rsec, reloc) {
+		unsigned long off;
+		unsigned int type;
+
+		if (reloc_type(reloc) == R_NONE || !reloc->sym ||
+		    reloc->sym->sec != sec)
+			continue;
+
+		if (!bug_annotype(elf, ann_sec, reloc, &type) ||
+		    type != ANNOTYPE_DATA_SPECIAL)
+			continue;
+
+		if (!reloc_target_offset(reloc, &off)) {
+			ERROR("__bug_table annotation out of bounds");
+			goto out;
+		}
+
+		offsets[idx] = off;
+		if (idx > 0 && offsets[idx] < offsets[idx - 1])
+			need_sort = true;
+		idx++;
+	}
+
+	if (need_sort)
+		qsort(offsets, nr_ann, sizeof(*offsets), cmp_ulong);
+
+	bt->entries = calloc(nr_ann, sizeof(*bt->entries));
+	if (!bt->entries) {
+		ERROR_GLIBC("calloc");
+		goto out;
+	}
+
+	idx = 0;
+	for (i = 0; i < nr_ann; i++) {
+		unsigned long end;
+
+		end = (i + 1 < nr_ann) ? offsets[i + 1] : sec_size(sec);
+		if (end <= offsets[i])
+			continue;
+
+		bt->entries[idx].offset = offsets[i];
+		bt->entries[idx].size = end - offsets[i];
+		idx++;
+	}
+
+	if (!idx) {
+		free(bt->entries);
+		bt->entries = NULL;
+	}
+
+	bt->nr_entries = idx;
+	ret = 1;
+
+out:
+	free(offsets);
+	return ret;
+}
+
+static int bug_table_collect_relocs(struct section *sec, struct bug_table *bt)
+{
+	struct reloc *reloc;
+	size_t nr_relocs = 0, idx = 0, i, r;
+	bool need_sort = false;
+
+	if (sec->rsec->sh.sh_type != SHT_RELA) {
+		ERROR("__bug_table: unsupported relocation type");
+		return -1;
+	}
+
+	for_each_reloc(sec->rsec, reloc) {
+		if (reloc_type(reloc) != R_NONE)
+			nr_relocs++;
+	}
+
+	if (!nr_relocs)
+		return 0;
+
+	bt->relocs = calloc(nr_relocs, sizeof(*bt->relocs));
+	if (!bt->relocs) {
+		ERROR_GLIBC("calloc");
+		return -1;
+	}
+
+	for_each_reloc(sec->rsec, reloc) {
+		if (reloc_type(reloc) == R_NONE)
+			continue;
+
+		bt->relocs[idx] = reloc;
+		if (idx > 0 &&
+		    cmp_reloc_offset(&bt->relocs[idx - 1], &bt->relocs[idx]) > 0)
+			need_sort = true;
+		idx++;
+	}
+
+	if (need_sort)
+		qsort(bt->relocs, nr_relocs, sizeof(*bt->relocs),
+		      cmp_reloc_offset);
+
+	bt->nr_relocs = nr_relocs;
+
+	r = 0;
+	for (i = 0; i < bt->nr_entries; i++) {
+		struct bug_entry_info *entry = &bt->entries[i];
+		unsigned long end = entry->offset + entry->size;
+
+		while (r < bt->nr_relocs &&
+		       reloc_offset(bt->relocs[r]) < entry->offset)
+			r++;
+
+		entry->first_reloc = r;
+		while (r < bt->nr_relocs && reloc_offset(bt->relocs[r]) < end)
+			r++;
+		entry->nr_relocs = r - entry->first_reloc;
+	}
+
+	return 0;
+}
+
+static int bug_table_init(struct objtool_file *file, struct bug_table *bt)
+{
+	struct section *sec;
+	size_t i;
+	int ret;
+
+	memset(bt, 0, sizeof(*bt));
+
+	sec = find_section_by_name(file->elf, "__bug_table");
+	if (!sec || !sec_size(sec) || !sec->data || !sec->data->d_buf)
+		return 0;
+
+	if (!sec->rsec || !sec_size(sec->rsec) || !sec->rsec->data ||
+	    !sec->rsec->data->d_buf) {
+		ERROR("__bug_table: missing relocations");
+		return -1;
+	}
+
+	ret = bug_table_parse_annotations(file->elf, sec, bt);
+	if (ret < 0)
+		return -1;
+
+	if (ret == 0) {
+		unsigned long entsize = sec->sh.sh_entsize;
+
+		if (!entsize) {
+			ERROR("__bug_table: missing entsize or annotations");
+			return -1;
+		}
+		if (sec_size(sec) % entsize != 0) {
+			ERROR("__bug_table size not a multiple of %lu", entsize);
+			return -1;
+		}
+
+		bt->nr_entries = sec_size(sec) / entsize;
+		bt->entries = calloc(bt->nr_entries, sizeof(*bt->entries));
+		if (!bt->entries) {
+			ERROR_GLIBC("calloc");
+			return -1;
+		}
+
+		for (i = 0; i < bt->nr_entries; i++) {
+			bt->entries[i].offset = i * entsize;
+			bt->entries[i].size = entsize;
+		}
+	}
+
+	if (!bt->nr_entries)
+		return 0;
+
+	if (bug_table_collect_relocs(sec, bt)) {
+		bug_table_free(bt);
+		return -1;
+	}
+
+	bt->sec = sec;
+	bt->bits = clamp((unsigned int)ilog2(bt->nr_entries), 4U, 14U);
+	bt->buckets = calloc(1UL << bt->bits, sizeof(*bt->buckets));
+	if (!bt->buckets) {
+		ERROR_GLIBC("calloc");
+		bug_table_free(bt);
+		return -1;
+	}
+	__hash_init(bt->buckets, 1UL << bt->bits);
+
+	for (i = bt->nr_entries; i-- > 0; ) {
+		struct bug_entry_info *entry = &bt->entries[i];
+		struct instruction *insn;
+		unsigned long text_off;
+		struct reloc *reloc;
+
+		if (!entry->nr_relocs)
+			continue;
+
+		reloc = bt->relocs[entry->first_reloc];
+		if (reloc_offset(reloc) != entry->offset)
+			continue;
+
+		if (!reloc->sym || !reloc->sym->sec ||
+		    !is_text_sec(reloc->sym->sec))
+			continue;
+
+		if (!reloc_target_offset(reloc, &text_off))
+			continue;
+
+		insn = find_insn(file, reloc->sym->sec, text_off);
+		if (!insn)
+			continue;
+
+		entry->insn = insn;
+		hlist_add_head(&entry->hash,
+			       &bt->buckets[hash_ptr(insn, bt->bits)]);
+	}
+
+	return 0;
+}
+
+static void checksum_update_bug_string(struct symbol *func,
+				       struct instruction *insn,
+				       struct reloc *reloc)
+{
+	struct section *sec = reloc->sym->sec;
+	unsigned long str_off;
+	const char *str;
+	size_t str_len;
+
+	if (!sec->data || !sec->data->d_buf ||
+	    !reloc_target_offset(reloc, &str_off))
+		return;
+
+	str = sec->data->d_buf + str_off;
+	str_len = strnlen(str, sec_size(sec) - str_off);
+	__checksum_update_insn(func, insn, &str_len, sizeof(str_len));
+	if (str_len)
+		__checksum_update_insn(func, insn, str, str_len);
+}
+
+static void checksum_update_bug_reloc(struct symbol *func,
+				      struct instruction *insn,
+				      struct reloc *reloc)
+{
+	struct symbol *target = reloc->sym;
+	s64 offset = reloc_addend(reloc);
+
+	if (!target || !target->sec)
+		return;
+
+	if (is_string_sec(target->sec)) {
+		checksum_update_bug_string(func, insn, reloc);
+		return;
+	}
+
+	if (is_sec_sym(target)) {
+		unsigned long target_off;
+
+		if (!reloc_target_offset(reloc, &target_off))
+			return;
+
+		target = find_symbol_containing(target->sec, target_off);
+		if (!target) {
+			if (is_rodata_sec(reloc->sym->sec))
+				checksum_update_bug_string(func, insn, reloc);
+			return;
+		}
+
+		offset = target_off - target->offset;
+	}
+
+	if (is_rodata_sec(target->sec) && strstarts(target->name, ".L")) {
+		checksum_update_bug_string(func, insn, reloc);
+		return;
+	}
+
+	__checksum_update_insn(func, insn, target->demangled_name,
+			       strlen(target->demangled_name) + 1);
+	__checksum_update_insn(func, insn, &offset, sizeof(offset));
+}
+
+static void checksum_update_bug_entry(struct objtool_file *file,
+				      struct symbol *func,
+				      struct instruction *insn,
+				      struct bug_table *bt,
+				      struct bug_entry_info *entry)
+{
+	struct section *sec = bt->sec;
+	unsigned long start = entry->offset;
+	unsigned long end = start + entry->size;
+	unsigned long pos = start;
+	size_t i;
+
+	__checksum_update_insn(func, insn, &entry->size, sizeof(entry->size));
+
+	for (i = 0; i < entry->nr_relocs; i++) {
+		struct reloc *reloc = bt->relocs[entry->first_reloc + i];
+		unsigned long r_off = reloc_offset(reloc);
+		unsigned long field_off;
+		unsigned int r_size;
+
+		if (r_off > pos)
+			__checksum_update_insn(func, insn,
+					       sec->data->d_buf + pos,
+					       r_off - pos);
+
+		r_size = min_t(unsigned int, arch_reloc_size(reloc),
+			       elf_addr_size(file->elf));
+		if (r_off + r_size > pos)
+			pos = min(r_off + r_size, end);
+
+		/*
+		 * Skip bug_addr at offset 0: it only associates this entry with
+		 * @insn, whose position in @func is already reflected by the
+		 * instruction stream.
+		 */
+		if (r_off == start)
+			continue;
+
+		field_off = r_off - start;
+		__checksum_update_insn(func, insn, &field_off,
+				       sizeof(field_off));
+		checksum_update_bug_reloc(func, insn, reloc);
+	}
+
+	if (pos < end)
+		__checksum_update_insn(func, insn,
+				       sec->data->d_buf + pos,
+				       end - pos);
+}
+
+static void checksum_update_bug_table(struct objtool_file *file,
+				      struct symbol *func,
+				      struct instruction *insn,
+				      struct bug_table *bt)
+{
+	struct bug_entry_info *entry;
+
+	if (!bt->buckets)
+		return;
+
+	hlist_for_each_entry(entry, &bt->buckets[hash_ptr(insn, bt->bits)], hash) {
+		if (entry->insn != insn)
+			continue;
+		checksum_update_bug_entry(file, func, insn, bt, entry);
+	}
+}
+
 static void checksum_update_insn(struct objtool_file *file, struct symbol *func,
-				 struct instruction *insn)
+				 struct instruction *insn,
+				 struct bug_table *bt)
 {
 	struct reloc *reloc = insn_reloc(file, insn);
 	struct alternative *alt;
@@ -163,6 +655,8 @@ static void checksum_update_insn(struct objtool_file *file, struct symbol *func,
 	__checksum_update_insn(func, insn, &offset, sizeof(offset));
 
 alts:
+	checksum_update_bug_table(file, func, insn, bt);
+
 	for (alt = insn->alts; alt; alt = alt->next) {
 		struct alt_group *alt_group = alt->insn->alt_group;
 
@@ -180,12 +674,12 @@ static void checksum_update_insn(struct objtool_file *file, struct symbol *func,
 			__checksum_update_insn(func, insn, &alt_group->feature,sizeof(alt_group->feature));
 
 			for (alt_insn = alt->insn; alt_insn; alt_insn = next_insn_same_sec(file, alt_insn)) {
-				checksum_update_insn(file, func, alt_insn);
+				checksum_update_insn(file, func, alt_insn, bt);
 				if (!alt_group->last_insn || alt_insn == alt_group->last_insn)
 					break;
 			}
 		} else {
-			checksum_update_insn(file, func, alt->insn);
+			checksum_update_insn(file, func, alt->insn, bt);
 		}
 
 		in_alt = false;
@@ -237,12 +731,16 @@ static void checksum_update_object(struct objtool_file *file, struct symbol *sym
 
 int calculate_checksums(struct objtool_file *file)
 {
+	struct bug_table bt;
 	struct instruction *insn;
 	struct symbol *sym;
 
 	if (checksum_debug_init(file))
 		return -1;
 
+	if (bug_table_init(file, &bt))
+		return -1;
+
 	for_each_sym(file->elf, sym) {
 
 		/*
@@ -257,7 +755,7 @@ int calculate_checksums(struct objtool_file *file)
 		if (is_func_sym(sym)) {
 			checksum_init(sym);
 			func_for_each_insn(file, sym, insn)
-				checksum_update_insn(file, sym, insn);
+				checksum_update_insn(file, sym, insn, &bt);
 			checksum_finish(sym);
 
 		} else if (is_object_sym(sym)) {
@@ -268,6 +766,7 @@ int calculate_checksums(struct objtool_file *file)
 
 	}
 
+	bug_table_free(&bt);
 	return 0;
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

