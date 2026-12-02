Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170534;
	b=km6xffOj3WgvIjyDzX5bWWs6IQW3li1NJg0JiIvFrnrVSVVRq5wMinHyeGRPcYU1KYQX
	 coUCK66gCgl+30ezyA0trlmGqcnGFAWDJzk5Ta7JySHMC9U5JQW4QtvF5DpZyd6YCkjty
	 1ON4HLgcKHZPXXfXY57YqRnMGkoa2L2zcABMqJkxnaSo9cd22hxm/2XyIwP3Psd17LJem
	 qp1pjsGKedWS88ORb3J1yXdh2ULR4T3m/EFhpNGoiDP0Vl6QTiVMTvfijf6JiTEGEMQHl
	 7p5l4n/rdNjEY1M87KQRiZHLqcS5pcCTILHDJrNyM5ALjTGv7XEgOgMRNMVTe+AsEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6yHHQ/qAd9xPpsIcSo0PfHdr8Pud1p9W/05R5Y36cpU=;
	b=K+kqPvXR9L704xiLEyAyGuGPOZgX8+izYrcfA9s4MrwapZC7qQL3utL+AjCR4SCNgpC2
	 QpmNTHGv8kgJcv4Q+fWwYuH2qMG9wRfkNWvXcBZt8+qDjrEXvTXnDnct6WRheF8NTuDPd
	 +loqrD3wH61BtL3FsBFdq4Tbchb0RGm1iXhMAdsHrCowWQ5GpgvO1JZ4NrtzcoGOdXZqe
	 HxoOH5QP/bkm7oqYGut8kftFTLh8Vrgn7tWcXwSsnt81Y2fHz0H/hnhW2ByGWLT09LCGZ
	 Pc/0pNoxMp0sXfDeQX6zQcoHrXsK2wO98JbwZC5BvH4qcHORArpxqhKFOulWOo/OqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MriXkUf+;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014B3606A32A
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 00:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 014B3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MriXkUf+
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45ecb9dd589so6628030fac.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 16:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170533; x=1796775333; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yHHQ/qAd9xPpsIcSo0PfHdr8Pud1p9W/05R5Y36cpU=;
        b=MriXkUf+3oXUNww59Sec5wZY7DuvTH6STE8LgEmw2e1tvW3R6SHHzj6RwdJBvYRqdJ
         70UPmS81fiYkwTw+QIdgpgTOlp3ZL5WHPrgamGz+txIlSNveWqK+mPr19FsC/9qaztyg
         kkzQ/83+sI3f+RVPcO2kbxPYWdV1+nbNlNymfeUQ7kwL1tUDc4ukh29zPrGVFimAPR5V
         8HYddXXnIksjLlkfYXe+cHcZVGl/aP478Qg2cKyjWlVJKx0bLs9eUmWzkrWUa28uAz7E
         WGMNmNsVQN205niYakAdhiXW74cyD+Y4VTVo+pOjAW4/4+NHNJLzKkU7QWfTl1F3Un8j
         5FRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170533; x=1796775333;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yHHQ/qAd9xPpsIcSo0PfHdr8Pud1p9W/05R5Y36cpU=;
        b=KjwuBgPbf4gmdqs7vHc8uJD9YYoRMrTeQN3ufb9BZK5bXMZYMSl4hZmuY76VVizB+Y
         8/S4fWGqGwUxVsMCnR2PzDA9vYYhMMYgMuxZsqB1JO9nJbUQYI1rLeKMCdenIfAwleZm
         OlsRQpuS62CmDHaIKFoKUNcyoZnB5zmH67T0Dj6k012KEGTYFP9kQypl0kT+NbHl36ij
         DKYqYTGHViZmJ5+k666AB+5z0a2YPkHALiwy3taWfOIvdc5sfsE0dJD9MqerntNzZd7p
         WTXTUlHqgScUYrOhBmocSEOXHlyffO0EgD6czqNBZNLapWESGZ5cylEYiyQ3bWXhzfcn
         9Z0g==
X-Forwarded-Encrypted: i=1; AL+hErEY9DlKArm4pKcKVp+ZYbzIfJ2+8CDo7OXlmU2hGJRe43fgKftZNgkPrUHpbJiXJ+Useklx@lists.linux.dev
X-Gm-Message-State: APuU4Z/kkbj6SasmcbXQxGSo8h7zptJ2KyC/GbWK1QmAbsL28myQCpSS
	5kiueoryLuYNQL5xjHy6tNPCJfhnDvMWD+bjWEAjnoR88qAvs9UwrOYLTmCWIPgwNlN5+jaLlyV
	yNpj63skwHLPABQ==
X-Received: from oibkm20-n1.prod.google.com ([2002:a05:6808:6694:10b0:4f5:3dd:a0bd])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3eb:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-57a0a913526mr37746696b6e.28.1796170532544;
 Tue, 01 Dec 2026 16:15:32 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:44 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-15-wusamuel@google.com>
Subject: [PATCH bpf-next v4 03/10] bpf: Add bpf_kallsyms_query_name()
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

KALLSYMS_QUERY_BY_NAME, added later in this series, needs to find a
symbol name or prefix across BPF JIT symbols in one pass.
bpf_get_kallsym() walks bpf_kallsyms from the head on each call, which
is O(N^2) and can trigger rcu_tasks stalls and timeouts.

Add bpf_kallsyms_query_name() to scan bpf_kallsyms in a single O(N) RCU
pass, matching existing kallsyms linear scans.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 include/linux/filter.h | 11 +++++++++++
 kernel/bpf/core.c      | 25 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 06f128632d5c..70ecce4f1a8b 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -39,6 +39,7 @@ struct xdp_buff;
 struct sock_reuseport;
 struct ctl_table;
 struct ctl_table_header;
+struct kallsyms_name_query;
 
 /* ArgX, context and stack frame pointer register positions. Note,
  * Arg1, Arg2, Arg3, etc are used as argument mappings of function
@@ -1684,6 +1685,9 @@ int bpf_address_lookup(unsigned long addr, unsigned long *size,
 bool is_bpf_text_address(unsigned long addr);
 int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 		    char *sym);
+int bpf_kallsyms_query_name(unsigned int *symnum,
+			    const struct kallsyms_name_query *q,
+			    unsigned long *value, char *sym);
 struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
 
 void bpf_prog_kallsyms_add(struct bpf_prog *fp);
@@ -1741,6 +1745,13 @@ static inline int bpf_get_kallsym(unsigned int symnum, unsigned long *value,
 	return -ERANGE;
 }
 
+static inline int bpf_kallsyms_query_name(unsigned int *symnum,
+					  const struct kallsyms_name_query *q,
+					  unsigned long *value, char *sym)
+{
+	return -ENOENT;
+}
+
 static inline struct bpf_prog *bpf_prog_ksym_find(unsigned long addr)
 {
 	return NULL;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index facb0d6d2e8d..9f7ad6597d89 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1113,6 +1113,31 @@ int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 	return ret;
 }
 
+int bpf_kallsyms_query_name(unsigned int *symnum,
+			    const struct kallsyms_name_query *q,
+			    unsigned long *value, char *sym)
+{
+	struct bpf_ksym *ksym;
+	unsigned int it = 0;
+
+	if (!bpf_jit_kallsyms_enabled())
+		return -ENOENT;
+
+	guard(rcu)();
+	list_for_each_entry_rcu(ksym, &bpf_kallsyms, lnode) {
+		if (it < *symnum || strncmp(ksym->name, q->name, q->cmp_len)) {
+			it++;
+			continue;
+		}
+
+		strscpy(sym, ksym->name, KSYM_NAME_LEN);
+		*value = ksym->start;
+		*symnum = it;
+		return 0;
+	}
+	return -ENOENT;
+}
+
 int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 				struct bpf_jit_poke_descriptor *poke)
 {
-- 
2.56.1.911.g883d8bcb20-goog

