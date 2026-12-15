Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344477;
	b=nT+418rY3n9MuaLKppSi1LOPINN6resib5K/xXiRZphu49h/AKOS68RrHsgnff+xkA9j
	 c1P1bhN9WaDh6j/sKbN0UgF7O75Wvd83E+kwTPFrkXq3Uy+0mKHW8KX2h33zLgI/zkyx9
	 uoE4FYfuOJmRwXN1CI3KHq+B3QU2C8Hnx/hNlXzCW62pqp1jCihAoUOeURpJer8M9QcfB
	 gzG/NELexFoatADrqzmxX/fjTAYZfhNONxaljVHsf9k6oahi6YRJshtHZkE4LIBbu8qeu
	 /kHXs5aOhg1YG2udqGDDYcPprcyFJZ5DCzzje569Ngj9lhvzXlx6T/Vwxu2tlb2Zw4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344477;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UJO9dD1W3C3pFqL9iSBCqZ3cmAzeCR6tpHERFNiOmRM=;
	b=322HNSUXKJRsO4f4My7Y6Z452+5jiuRNn3lC623OU1cPcJtgFoPZaBthugT5i4ULnqDX
	 pC4JERuIj45y+Ed66JD/EW9srakuLNKJi1dX04uyAT7yOAZjctdg9wstAIFJFK0AiDWtt
	 G2Ty1GPVDzGCpxgbRYu14UpQZ9gpYEoEpKb8XvWNNvdYjAuD0YORMg8zBCFzGdcIH+ADJ
	 Oet6vmTzSTYk2f6NLlFkoXsiwHTx6I1ydvSxg5D5PN8J3BMz2SBk62iDn1ChWi/jfTf3L
	 URtBwGloE3LGbp5Qf7SgTDwTS1mjBtfynrlOllGtoyp1qMPtcqFrGOa0GK3guN313Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="azd8QU/A";
	arc=none smtp.remote-ip=95.215.58.114
Received: from mta1.migadu.com (out-114.mta1.migadu.com [95.215.58.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D03606A322
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 14:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=azd8QU/A
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=AuUsJMmCKwY/P3wFgOOaxnCz0amJ1bzy0FQ14KN78CI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344474; v=1; x=1797949274;
 b=azd8QU/AuV/cdvSmj965T+v3HGB7N5I5ReA19XQj4OvwKEJXWnq8GsEgBdUGizgOEMpQZ7Vf
 4TpJpqPL0ZjSzlZV0Hbz+O3O/EkcBM//EztJS/H41BczM25mYaH8o6tfz9J8AXOgKMFJHwdf42V
 5ZVUoCL11p8OUVwnKz/I/wRc=
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f8ad37cbb522772c;
	Tue, 15 Dec 2026 14:21:14 +0000
X-Mizu-Trace-ID: f8ad37cbb522772c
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
Subject: [PATCH v5 10/19] objtool/LoongArch: Add arch_alt_ignore_new_reloc()
Date: Tue, 15 Dec 2026 06:19:07 -0800
Message-ID: <20261215141916.16384-11-dongtai.guo@linux.dev>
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

Since commit f9aab77c454e ("objtool/klp: Ignore replacement offset of
empty x86 alternatives"), klp-diff calls arch_alt_ignore_new_reloc() for
each relocation of an .altinstructions entry it clones. x86 and arm64
define it, but LoongArch does not, so objtool fails to link when it is
built with klp support:

  klp-diff.c: undefined reference to `arch_alt_ignore_new_reloc'

LoongArch alternatives work like the x86 ones they were modelled on. An
alternative with an empty replacement, such as the second entry of

  ALTERNATIVE_2("orig", "repl", ft1, "", ft2)

still gets a relocation for its replacement offset, but the label it
points at is the end of the previous replacement. The value is only
ever used with a length of zero. Ignore that relocation, as x86 does,
so klp-diff skips it instead of converting it.

The offsets follow struct alt_instr: 12-byte entries with the
replacement offset at 4 and replacementlen at 11. No LoongArch
alternative has an empty replacement today, so this only matters once
one is added.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/arch/loongarch/special.c | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/objtool/arch/loongarch/special.c b/tools/objtool/arch/loongarch/special.c
index aba774109437..ad9ce70e1a4a 100644
--- a/tools/objtool/arch/loongarch/special.c
+++ b/tools/objtool/arch/loongarch/special.c
@@ -1,8 +1,36 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 #include <string.h>
+#include <arch/special.h>
 #include <objtool/special.h>
 #include <objtool/warn.h>
 
+/*
+ * As on x86, an alternative with an empty replacement, e.g. the second entry
+ * of
+ *
+ *   ALTERNATIVE_2("orig", "repl", ft1, "", ft2)
+ *
+ * still gets a relocation for its replacement offset, but the label it points
+ * at is the end of the previous replacement, which is also the beginning of
+ * the *next* entry's replacement.  The value is meaningless: it's only ever
+ * used with a length of zero.
+ */
+bool arch_alt_ignore_new_reloc(struct section *sec, unsigned long offset)
+{
+	unsigned long entry_off;
+
+	if (strcmp(sec->name, ".altinstructions"))
+		return false;
+
+	entry_off = offset - (offset % ALT_ENTRY_SIZE);
+
+	if (offset - entry_off != ALT_NEW_OFFSET)
+		return false;
+
+	return !*(unsigned char *)(sec->data->d_buf + entry_off +
+				   ALT_NEW_LEN_OFFSET);
+}
+
 bool arch_support_alt_relocation(struct special_alt *special_alt,
 				 struct instruction *insn,
 				 struct reloc *reloc)
-- 
2.53.0

