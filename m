Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678919;
	b=jSgU4EH7NniyYn+OKXaMBEBkCddg1EBygsLrksnO7/+cSjaPrKkV1kZqLe5LLWlDyEMj
	 RnzrOMKEbEYAMh//TLaouSvM6NTwBkpeNT4+O34NUKdjZ8DsV03s+nb8toanwMeodwDVB
	 kkkcQ9WLgMNcoNXhLQYEpiderh1kA+TV7MPCOiDNx+Q/6DgjRaUUmLg8Hh/UPVQpST6Ax
	 1LAADwG364NfGJFbztBTrXLE/RAXDweqb6d9CzSTvG7Cr3nfFkxyq2N6gr9buPmtC3h9x
	 bebsGcpC6HBvZbFss/BdZcU1QKEaAY64Ie6GE6tHIApTWnZK73+majGmhxDy2fNfEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
	b=v8SDmyGyPHwznpvQFP6YDg2bGPe75V8Lo7up4tN6Y9PGAwtnsuJsWi9Izk/yOWRWcuB3
	 m9aX+1u7UddbEB/3oPFOmZTO7jvjmriXi0KIcVS1NMURKHXIvvDvhskZ9qNiZIUUZcn7r
	 b4oTs7iryT9WIwK0NfRHZe0yfur12nLJ+6IRsPyOHyTZrZCxnvjcme7CbmUHPUuXIlBmd
	 vwVN2Tfkuf5h76J7EtFhWTzPUu5YvggA/+N/Pn4l+fFy8bRJ/rhDr3hrSzBhvdv21FTT6
	 h+/vh1lmqJEW37n5BBu8rfaH342DnTv1LSUTxg4/G1VZF5OAKxYaIvTctI0ODKk9PHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IVfKO3Ap;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF92606A68A
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 21:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF92606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IVfKO3Ap
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e4dso4814379b6e.2
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 13:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678918; x=1797283718; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=IVfKO3ApGG7aFc0VOBqjsxfbxUfUzk+3quY0q2fjhUnnxm7PmL1B6mOl7ud5yd2w16
         QfhFlYcOC9RrH/67j6kAKGxVXy2liMBl2+Df8MfS2gmaDtXqHWk6Zjw4251NRMOVnrQs
         y7dURHmNzoXOuXPzDvOn+gQQ1k2TQbAjIYEqmvfT3c1CsblTdoXEUBDs9vcNJpPvPd3W
         Ea5BJ2GnQShwtAQ6+HrVjEchyzeRTRpvK5lEcB6fiS6uKEpyg/rzT2WAhJV6v8or2u+g
         bM60xjARD1JEjpMaqRQrqRzTZZ/qstOXaqLZQhz4E1f5Vz1TRn7ctlpZv3LShZmM/q9b
         r82w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678918; x=1797283718;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=u65Kr7Z2gZS7knHZR6jLLqmZ80itUjsUXxaKyl+T0jSwnQ2tvEuunvsLoWxVXZE0mt
         ja8SfrfkNBxFZUcGwj2gGkbfyv3FMYNbziMCQ08hjvE3heuiybu9cm0+aKAK0pImdsWl
         vNvFOLYw6RirGut4l3dvRmwPKugBNJTQkuekNhL2JWVsTY+0krE+qqfYMidrG7sQCn1Y
         SCQ6XzpNs5pVT4Q9llb4l9o8l8E3eiT6kOPgpi1293rgOO6V2m6H0kZQBbMpd394I8Pw
         NuhwekBqSBNSyRXsVBKGO5VbO4VprT2UT/NYH95cLAsiu/nXlFzydUST66NAtunOHkPc
         6ljQ==
X-Forwarded-Encrypted: i=1; AL+hErHWarsywCZMA5+ONEQfNx3ae/TzIwqFnNpspz+qOuaAgR50AhMAb8fZY6e9vmtlXOBUz85k@lists.linux.dev
X-Gm-Message-State: APuU4Z+Psd/Rs8TzsXi1QKpHF2CNeftWJbQY9rkiQGITYSHZbGBGM9Jc
	899TpqrxYH7rHf5dAMGMLjh7l8JqilnQrPMPoqJLHWEFfNb1dv5Fo6SpeVtwQ2ihA++FfSrMd4R
	Exrg/kxYiVw==
X-Received: from oigv2-n1.prod.google.com ([2002:a05:6809:6c2:10b0:4f4:549a:d85d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1986:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57f207be25cmr10369808b6e.27.1796678917695; Mon, 07
 Dec 2026 13:28:37 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:11 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-5-irogers@google.com>
Subject: [RFC PATCH 4/9] tools include: Add linux/uaccess.h stub for userspace tools
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

