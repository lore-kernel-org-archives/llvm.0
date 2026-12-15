Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374462;
	b=sKQzp2N17WzmuW0ueSgGaEtzsH04g4qyeWN5j+BE3lV00TBK8KvDks8ype2sqsRUJrEB
	 ka8SXtNcW2RGbTtnatd84pjFDQ8qOCHkFqK17OhJcdgR1I0KOU9Y3yD07glOqSvZzGagR
	 czJcJ7WtLuqEm3/FX6qlM8gdX3CPUMY9XGm2xQ30wUrJ1t8UsbseJjVsp+e9gwiFnJR49
	 TVYlMZUgGK3DSbV9B9rdZkVoeF+9Ggo04n0dDgHEC/luPHoqCJpcQ3Gr3TSkOBdeYcm3Z
	 COtQP7OdhPyk/WqbkpPxdshf7aS+JLU9zgaUjkfmnx64DbUhDa+6XqiudGS1JKbmfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
	b=IVC1YvdzFEuFkzCzSmEtZ1kH6FjaqoMh8fS6z+t3L+oEk2Kqv4bhlDAGpTtzuCZfrII1
	 s5zJQB8JSNMl96JOPQ9YvG13fvGP3AK+LTiKPmOqvxiAxI1lP2amsXpuGZYj2E4H8XUoa
	 uyKPAncqgJJOo/DkMkRLYv95E0QQDO/CaotV8w6F99JsCKXRiKk0auDtHhONlwj4Lyixd
	 NECXACWtxus1WGkjKIYG+qfQZdlaqRYdJy7r5FuYBMcwvqZfYyDWkPP1bjukAggc6KCvt
	 EgFg9bEDjZKHeK4AtwdrBWBg8lBtSm/jzBIQdWTp+bq2rRjrs9lG1ujhAOVC0L9WsAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ceDXus/u";
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22584606A682
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 22:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22584606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ceDXus/u
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so887312a12.3
        for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 14:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374461; x=1797979261; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
        b=ceDXus/uTiLBoySfnqtlFupwELht2dj4WADV5RpE9I/p7uoa0DsfpdJiCUitLFhbNh
         yMO91YQfMhsnuMpD6Jgv751WT1qRY4miLLLmwNO001ixJ0AbHFzHQE67VcWyKtvrfsYe
         /aD6xS9LogzqrDveMveX2xycM2kvcnCW4HRCw7E45sj3tM6h7honMKQbWgPSr7HRl70J
         2Yx+TE0XAr3XgZuPAaQwt+Ay/+kUIm+odTE0a8nHM72OkS/+eX6N8FUEQP14rGs4Hrnj
         3baRX3JwPB5NCaPN9CPCDmS0N1KFvU0GCLLY4v35ySIxdnD4POycMzb0duhx1jgwhKR1
         aHpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374461; x=1797979261;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yu8EfKT1STHh2Qft22sbzt9tg9WJgez5Iba3L7S1TM4=;
        b=UhYM7+aAxJ6pRIJDlmSci3n1+UetwyxhYKk/ClDS4miVoG3XLj+oFsIpWmW1EeRBdg
         K+h6cFrvtF2mWtCoi7wt4tFkURgoNa9V+MyG6+PdxqOgbq/NP8bAADN1v5ZubjIeK8We
         dEaDJBwxe2nk2FnC3krSFyzAQUReYxwew7lZ1wHMMHtqgSq6BtjMaP/egNLpdHYqVCpF
         QoylrxD+IFOGL3iIK+JZcbj4tMylDuvnLUFqQckq3HbE9fVvzKkiOf0wrrqawJuryO8s
         XCg7UWclqCWTrHI1PTpn34nnwScSD9neOX12dPG1EhnOyvcVxmfVxAgzaOwsMHJE721N
         HAeQ==
X-Forwarded-Encrypted: i=1; AL+hErFHXyHJ1iRPbODGyR0114vXwo/5O4x1FmWf9/eSbM3Z+u9rePDEoK7EJkyuIGP4Niu6yoWk@lists.linux.dev
X-Gm-Message-State: AB4q+uEHFK5IJmg+w9PtVRs+mAmxfJ8GOHSEtu1RnvEscyCLZ371tTXh
	yfAgEVl+EbGoNwGbpiukeTd/UY5RA9vOwroBGHWxJ/9rrqD/pvWRTE1e2/NaW39Z5cOi9sFHcNU
	XIpvI9HbFxg==
X-Received: from pgbfm2.prod.google.com ([2002:a05:6a02:4982:b0:ce1:5510:6786])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7f96:b0:3f9:a6b6:e16f
 with SMTP id adf61e73a8af0-428610c3de4mr271319637.65.1797374461115; Tue, 15
 Dec 2026 14:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:53 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224055.2181602-1-irogers@google.com>
Subject: [PATCH 0/2] perf: Add and apply __must_init in tools
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-perf-users@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Mirror the kernel's __must_init macro (backed by Clang's
require_explicit_initialization attribute) into
tools/include/linux/compiler.h and annotate mandatory fields in perf's
struct cmd_struct, struct test_suite, and struct test_workload.

Built with Clang (LLVM=1).

Ian Rogers (2):
  tools/compiler.h: Add __must_init
  perf: Annotate command and test structs with __must_init

 tools/include/linux/compiler.h | 8 ++++++++
 tools/perf/perf.c              | 4 ++--
 tools/perf/tests/tests.h       | 9 +++++----
 3 files changed, 15 insertions(+), 6 deletions(-)


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

