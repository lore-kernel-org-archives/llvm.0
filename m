Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935015;
	b=Ua39tMnGA/pQ4rlIzqpDJyYdUQiuxDa0/E4OIyIb75DsSL24I29+6uoOf92zsGkm56Mw
	 /XD550a41ppTOCnwRISCLQ2+/reO5kXX5bExbues90G6vE4bCAvQkpoCtFqWdkUMDeyML
	 LtWjQapnjevM8IJfTJtqCwMIm0TAbzEsnhcCgwzHtN1GW4SaU9qY3nbHkU4Q/aVCl1lqq
	 K5JqaKnOUCNZNY7JDT+YxWxNZUnnW4NIxXv3lY+6/JGYkltsbbW8W2fsUGgqLf68SvZdy
	 ke49FQXJ0dzfgZztSgB0Agbl3GitBLI4wB1Q0fZL1XTtpI8RxF4wS0ciAhVrbmgk1Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
	b=axNYbZrVV1cU5aIrKOu+xxaKzVKMeOcuFAU4Rdsi0r3PNrFUhRDWws8nTyBUrmsilhCB
	 u8/z5lG3Qu7UuqSylOWFVf7SYIoZSrECi/ZR8gXQX8oz+8tEGK/RqW9rV3eULYGdmtrgh
	 hQMhL5kJQIYPXT7iKYIt10VGtpGUr1bAMPrY6kGta86ErAlBE8GYsuii6F1Yl62FZz5zq
	 f4WWXJ2VeIR4y2b5FOVr/ZrTFROFGlovgjnjFZA5ssgENWcuHmXIxRf0c1PVNp/RrhYO7
	 HYHXwF5KhxKilHRpHqwYLmy/79XGqPrCYtwO4eC56gqE+n4vOBrX6p5KFWhbA2PEdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="X/j+I2+o";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9FC606A325
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 20:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9FC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=X/j+I2+o
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce150734d53so165244a12.0
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796935014; x=1797539814; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=X/j+I2+obcnLdyGBl0hzqFdYEcdvWnMw90VUJYfIVgZ/fDYnvu+dl6yyd0u8KGWuHR
         obmP6XvGxNVprJqsLLkDeGGbauwE7JbFyeJwC25rGA9b10BKqO3m1tZXRw8cagsgvMvv
         PIc0aqF+mB66fabHW9EFs9YItfIru41ys/8l9JDZZFNw9xPDYqPQs76bNMyWl3L/8hL1
         UjepWdYR9BTnGGSpzbm0NsETySJOr8zuwLegCafECbEu9LRQMnKjYQfTzrtw60ttS5Lo
         eWRPXMbJ0P6RC/aESl9Xp+bMUTzrMCocK8sMrCW46wJGB2k4K/wUUx91NlZLxEJj+VzZ
         sHEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935014; x=1797539814;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0D9LJks15/rVpCHs7kka1UqcABXXuDzxrmvkfFskTB0=;
        b=Yx0CUIQm5xGtWyHSZjtsZWgfgWX1gTuwp/bLp6rIWghTObPM++6VFvdbriRXcZ08Me
         dN+f7a3sCPtO9K3Y/hDcGPmfxP6L/LnNS21//SrfGQXGcQsXZiVJAmnSXYWYwPP9ilBy
         +uFNIV1DHNUq8GRj/5VgHIq10scL/QW1fefvIR4dc48uZ/ZfJQ9nKc/7vOUBQ/mlIY+c
         y9wDQyN+6wmdCJPfitzp4AOXpfOJf6oCOo7fWw24qqmnAH+i+lZuY8S6uF9UpyaoExW5
         K2nhEtJV5qYfW6VLLCdHpiSLKmWIbW0I3OVA9E75uSKMik8plwdOYPOdSwlfWdJImAVk
         12nQ==
X-Forwarded-Encrypted: i=1; AL+hErG2Q4eIOX9jAb7WfRDonqsL5vPUNZhhKjoIZAYmhHUOwpXLlZvzU6yZ55SnbcwE8CjJM81D@lists.linux.dev
X-Gm-Message-State: APuU4Z9paScKneuhTpR9VE5pkGVv7jVWP/YTYdr5169sU7cT684RJspG
	wl6wAJLwS9qDPlfr/jBUYod0UPZ1PWsnMe1XOE82hM+N0/1dsuQDb9HZhmZtlUW3B6Y=
X-Gm-Gg: AZFdTZdZs+/qX6pwMdFJ+XgWuQDpZGeYKbHiAcm8SCkKpHrjX0oKD8WP81ygDUbEmQ/
	MASXSRuwV7ZJEOHT0sxvRQPQWHjfswm7nTlqK/5i8WVFdJGFFUsZv92+XARv0ocrQzhKbVYhRP0
	9NKFtHsrWaqL1wtcQS5fxRcW/vNJCpPT48h2kOgwUfvD0QsPzOxSD6TBIdNivjkay+VFSW24vcf
	uxgYGDhOk3u8DlP7apQA9s7bvQyplbBP+2vkV+mCC/yUZlX43LuZJC0zzS4tT7cgebDOFCCVrm7
	yTGS0mvrlEK9lhIqK1h6jQp95Aa3kA7kR8p5jZnuLUIjgQwriDhhobr2McQue2xJ9gpTfpGsiZW
	u/QkRdL5GdQkfTUfPAjzy2q9IwQiP+sbJO60uV7RBk5McT2Hy6v9HqvY9sik/5SwHBI8EYYzm6J
	EzrxSUqqdtgSqWOmKw4aYxZwbQxMsPA1jH+oH0HxYfb5Cr/DNmDPtmLPkAfdnfP/DgvN47juFoF
	b2YIMY9hDVoasE5GVpEH9w2EaeM67L3NJZW3xnlu0irhtAEJol3R2e+wLxesm1/Jz6a5qncaA3S
	BrPUtEt+IGDKbZ5uHAUJeIMA0A==
X-Received: by 2002:a05:6a20:c903:b0:400:3d5a:46c3 with SMTP id adf61e73a8af0-41f336cdbe8mr375392637.70.1796935014126;
        Thu, 10 Dec 2026 12:36:54 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce195be3b29sm98336a12.3.2026.12.10.12.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:36:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <7ho6asnbpj.fsf@baylibre.com>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
	<7ho6asnbpj.fsf@baylibre.com>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 12:36:53 -0800
Message-ID: <7hik10na8q.fsf@baylibre.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Kevin Hilman <khilman@baylibre.com> writes:

[...]

> A SiFive HiFive Unleashed A00 still hangs the same way with the series
> when built with clang, but works with GCC, and also works with the
> clang-built kernel when its purgatory.ro is swapped for the GCC-built
> one.  So there's something else in the clang-built purgatory that the
> FU540 doesn't like; still looking into that one.

Correction: it's not a hang.  The clang-built purgatory on the HiFive
Unleashed is just very slow: verifying the sha256 of the ~42 MB of
segments takes about 3.5 minutes, vs. under 15 seconds with a
GCC-built purgatory

It looked like a hang because my boot test was only waiting 60 sec.
With a longer timeout, kexec_file works there too with patches 1-4, so
add the SiFive HiFive Unleashed A00 to the list of boards tested.

The slowness is unrelated to this series.

Why the clang-built sha256 is so slow on the FU540 needs further
investigation.

Kevin


