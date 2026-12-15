Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344394;
	b=HYGudRy8j25lRiWi8+7D1WraXunBXeYPxXH0+38IkOPpe44aRim+KPWVMRXUdhjM5CPR
	 ZV8HPAVqV3GBHLIKGgTjx2zozfFtitieskhlLWk83kNzj3Ib3X5aeroj3wE51OIq224A4
	 MnzaOL+a/B+gcFcvexA4YgR4XGg/pL8OZatKPSP1UI37jiWTMHD3RO6gvRlJeyb7Ukmvf
	 uNMtp/+GE2d8Ez5yWTW3z0hqxaG9E9KQRstQNlVIUaQp4TvHNP6vIRcgCa5XhQisu1+za
	 uXXbgnUnMrXjdSQWQk/RxEhX3gDWXz4S96MinBPK5N2iYkMA6SnOy9tAYoqVkW1AlEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344394;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OeDifnI8DHf9PO25ktLVD3/sIdyRQIFkljdmNumalYw=;
	b=XYz9LW+nACwhbsT8+HyieAGE2q1BbhmqKR/RkVQzBAZM9SPREiODYdO8WPld6WCkDrsn
	 nLjddopEJp6XFX9jrOBjwpIkn6WqXqFrGzqc2FQ3Z21fwzM6Ob1ux+eA9I8TeTmiJSxvC
	 QNP594JgQlvSitoXEE/ba1SngRotW6YiieR2u5PAUjnjwiOF+bPutNNFP4Mto5z76CIaO
	 /zXtNXPfib4GY/jylH7IxXaGTez0tjQGlRcYEooz5wOxMn6tH49tvtFeSOxX4VILVQg5N
	 T+ss6mqG7sXt2P3sbN9OYndqJ5IAcAXGfsF/z+kq7ajDVOxH7ulRRbunjfR+I1SNBCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hNQBHtW1;
	arc=none smtp.remote-ip=91.218.175.169
Received: from mta0.migadu.com (out-169.mta0.migadu.com [91.218.175.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A13F606A681
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 14:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A13F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hNQBHtW1
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=6VQ2E8IAa8bngC6WLTXxIVZ3zfhZTVRbgaFZgavFz0I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344392; v=1; x=1797949192;
 b=hNQBHtW1k2Q1X70kHbHDx0Sldag255o1iXOx9uh2O2csukWCiuOUPS0d0pYAsp8hDTSXd5RW
 CLz5DqQzCFXVdqZhMOw2pAox/ZrMRZrraxRqltJjb6D0tDKMw83aQ31JgYqF1t2i0liV4AC2exh
 XhY5ANw1EM3eyLaEpsS5wqxU=
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5c345f5407403312;
	Tue, 15 Dec 2026 14:19:52 +0000
X-Mizu-Trace-ID: 5c345f5407403312
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 02/19] objtool/klp: Fix ANNOTATE_DATA_SPECIAL parsing for local label references
Date: Tue, 15 Dec 2026 06:18:59 -0800
Message-ID: <20261215141916.16384-3-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

create_fake_symbols() takes each annotated entry's offset, and the
offset of the next annotation, from the annotation relocation's addend
alone.  That works only when the relocation points at the special
section's section symbol.  GCC/GAS on LoongArch points it at the
entry's local label instead, with a zero addend, so every entry gets
offset 0:

  - an entry followed by another annotation gets size 0 - 0 = 0, an
    empty fake symbol that is never kept;
  - the last entry in the section has no next annotation, so the
    fallback sizes it to the rest of the section, i.e. the whole
    section.

If any entry in the section belongs to a patched function,
should_keep_special_sym() keeps that whole-section symbol, and the
output module gets the entire section (e.g. the entire __bug_table,
thousands of entries and klp relocations) instead of just the patched
function's entries.

Compute both offsets as sym->offset + addend.  With a section symbol,
sym->offset is 0 and the addend carries the position; with a local
label, the addend is 0 and sym->offset carries it.

Reported-by: Joe Lawrence <joe.lawrence@redhat.com>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 8334d45f0d63..c8efe4128fd5 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1997,7 +1997,14 @@ static int create_fake_symbols(struct elf *elf)
 		if (annotype(elf, sec, reloc) != ANNOTYPE_DATA_SPECIAL)
 			continue;
 
-		offset = reloc_addend(reloc);
+		/*
+		 * The annotated location may be referenced via the section
+		 * symbol plus addend, or via a local label (GCC/GAS on
+		 * LoongArch).  For a section symbol the addend carries the
+		 * position; for a local label sym->offset does.
+		 * sym->offset + addend covers both forms.
+		 */
+		offset = reloc->sym->offset + reloc_addend(reloc);
 
 		/*
 		 * Find the start of the next entry so the fake symbol size can
@@ -2012,7 +2019,7 @@ static int create_fake_symbols(struct elf *elf)
 			    next_reloc->sym->sec != reloc->sym->sec)
 				continue;
 
-			size = reloc_addend(next_reloc) - offset;
+			size = (next_reloc->sym->offset + reloc_addend(next_reloc)) - offset;
 			last = false;
 			break;
 		}
-- 
2.53.0

