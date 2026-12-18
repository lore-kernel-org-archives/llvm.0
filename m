Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570924;
	b=ReaxzMup00eYJm/B4sUXLvlJQQJNkLU1TX7pdfzPs7XVTU2V1Yyke08LsiaDzz7T9j99
	 a5y+9rLLGOCLtRi8udl0Tz3p0qH3KpkjIFw5PSPfdfd9bVwkHr5WGQyXIlrjzprkFdawq
	 KNbdD4bZhHlNrN1d+V3lUTK9ie2t0zmVNfv4BBVULL53ebZiRyNx4QWrrw3RbXzAb2NtF
	 0J1SLKxfqW7WYYiNEo+ZzpCpJITPwd0A0kwuf/J19BUQExFyRDus7nneBg8bAX5aG4TL+
	 HWrbQ2i1lpYF4uMHulAaHxqVUNSCTZ/8mJuhehysV8O9h5s5JgATPeRvfasUgeUi7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
	b=GSR0WP7f9OtgI8lVx62gvmTXioEkzR7jAYzOUkl+ERmsqFRX+YnYCYJOgkNKD3uYjKei
	 IUJFPTbRfqBrAKEPzedr86eeXBvrHSRT4IMcNr5mzB2aDQorR1h0mNDn5wdE49HZggLrN
	 Z2hUD16NcN5q5CLuhtfJL2WSsHXWVAQ28wWPBezPrn3BDdTTXyRwsGzkqa6VxWjLY56gY
	 fFL/oT+ZNr3wuNMAEYm7blWf08uwau7q8owxAb8afDjIIxmLDh6gJYEbMP8ee4yPb2/0u
	 8jBbYp0RK363e4GneROvfVYm1hjXWDUY0mjBDiN/Fzy4EbZpyKZ3QLPbpuOEMgm/lRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=h7FjpkeH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E7A606A32C
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 05:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E7A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=h7FjpkeH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so13023165e9.2
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 21:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797570922; x=1798175722; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
        b=h7FjpkeHjyscvYC6ZxIO2cZW3kv+WhsBx8CbfOw4x9sVKFvm9oSG6Ojyd48U6nQf4+
         hn0OfRq0iv5f+opxVf/wpsKgekVqxLHt3i/9QxwK+5E3LpKKhgMnj8lvFJeeAaZSi2iH
         MmsFAGEFr0u/K/3vvwsqKKlQYHtVmGfxMstwO4WWjQZAgOEzu090HBfp27YiLZzz6OrH
         fI30odYs1YBMY7aJhrmAu0gDPpUIFLgSD7HxU56HH6bcCmvx+z8cA7/rl5+UylEyvkgy
         7uMdEDKg127Yq4RqThFLM45RQgSqXllWzsaKuinBCiWZB+BDF1XF/5Jm9E2A43JG1rwa
         vQIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570922; x=1798175722;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wmy1IfmNZBN0sirgvixGJKgcvvkajZwRsPx5Ba0FVIs=;
        b=GMt1CT8a+YEvNWfUBhNU5V8jkTz32prgGwnDIweW6+3JPXQ3IOAnhhNgcXtMCJTta0
         XviStCJR/UXzaqMBsIH50YvrIpPUMa1Vn830UKJnzdB3klA/T0ERbSz72BHP4WKHH6pG
         M0rftofaq24s0d0qkMGqWQDwkU+WJijj+mzeXKXaz4zlCjxyg1JKiNIrdIHULZudDX/F
         4Kqm+QUhy/8Sl4awEtQX+TPeGtcoTysWZAnOKtKq461s62u0yG6ifZFT9jDuB6kZSfDb
         cGS6F9qdF/d5EE/iUPzE21yZ+EHVWBYZ52VUvW9CKqrZQGmsw7yVHanQNi+nTe5NTjmy
         ikZQ==
X-Forwarded-Encrypted: i=1; AL+hErEETTqQvCVjTmgSv1iFvpQUxuxJdj8ZjWJqsJtpV6sNmHUOQ9JDMi2IaD4+k+qBpq1fys7h@lists.linux.dev
X-Gm-Message-State: AB4q+uFNkHClwnSZzdt5KdYQjmQeCFcVZEjDBmRlxTgUVbO44nFClJE2
	teJ1ze7/bdog/d3WfAVeBNJ/pscdghOe+FDw2RCgUfYX0rW7NG4rPwRFYKsGRoRzgts=
X-Gm-Gg: AZFdTZdz4LWLkSC++mPj77fIvn3WxTs65/wLJekqooW0RBPeIUEeJ5DMpA/qf9r7qGv
	1GHQsIXG/NHflqW9NY/PMxZ9fnPfkew5jy1qXtOdIgcA+7INMeiOYX/J0N3wleDijs/9fv7HRXh
	PnwoSTxvQLU52sGAo4tMGXbDQaOHHFQsg2h31bAfNo0Y/sk+D8ZvTyqQt8NtwjYsJEvidqVrN/y
	0b4CCUSwYkzKV6VrlH8yy2W5P7qKGYA0f/44ZzGpqCUVEXHe5ZpYI5+XIN2VbmdrQCoKXubjxXC
	YytzItmkxZf0pFrWC8e/U5hWrH6aNwIZvfEvKIi2fsY1R6TfKspq4zxLJPzH+3vH980UiZzDS/N
	p9FfhPOI8ovUpacK+habSeY74J3WUuBuW9ebQmX2Hg/m+Cd9YT4nC4DSv8lCUntBQU4da5ay40P
	LHBBzKrwB+Gq2jSFPIzN6rOCrYtOw9gBDaBJSlszDQleH1tyGZ+CwQckDKc/lns68JRZlyGbm44
	XZOJbBI85m9zGxueCKOcjEByjgkBSMOd1OCfl/XMbGSE5Wm2SVa7L1ggnSGxF9JHeJKWMeD8z6M
	0gYftXz8QQbWa97UA11rqvYwtEfosGKhngsAIa13nXwhdFn79kQwtdI9NKCPGSNrXdfGbbZNMq9
	ItbXxK7Mwb8bL4yHPgxu7qeJRTlj8zkC26iA7+9/p5p5q8fGCGUZOzeia6T5wDwUWfPu7HUhLMF
	FcFw5vLfo=
X-Received: by 2002:a05:600c:3494:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bda5f72c23mr10349685e9.32.1797570921751;
        Thu, 17 Dec 2026 21:15:21 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm786714a91.4.2026.12.17.21.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:15:20 -0800 (PST)
Message-ID: <35871b3e-a968-4c78-b187-2595b0c23a2a@clyso.com>
Date: Fri, 18 Dec 2026 06:15:12 +0100
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] libceph: Avoid unsequenced accesses to jiffies in
 dump_linger_request()
To: Nathan Chancellor <nathan@kernel.org>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
References: <20261217-ceph-wunsequenced-v2-1-ab00c1284ed9@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261217-ceph-wunsequenced-v2-1-ab00c1284ed9@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Nathan,

On 12/17/26 6:45 PM, Nathan Chancellor wrote:
> After a recent improvement in clang to warn on unsequenced accesses to
> volatile variables [1], an instance appear in dump_linger_request(),
> which can break the build with CONFIG_WERROR=y / W=e:
> 
>    net/ceph/debugfs.c:269:42: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
>      267 |                    req ? jiffies_to_msecs(jiffies - req->r_start_stamp) : 0,
>          |                                           ~~~~~~~
>      268 |                    lreq->is_watch && lreq->committed && !lreq->last_error ?
>      269 |                         jiffies_to_msecs(jiffies - lreq->watch_valid_thru) : 0,
>          |                                          ^
> 
> Per C11 5.1.2.3.p2, accessing a volatile object is a side effect. Per
> C11 6.5.p2, unsequenced side effects on the same scalar object are
> undefined behavior. Per C11 6.5.2.2.p10/p12, the evaluation of arguments
> in a function call are only indeterminately sequenced with regards to
> the function call, not each other.
> 
> Add a local variable to hold the value of jiffies before the function
> call so that there are no unsequenced side effects, clearing up the
> warning.
> 
> Fixes: a407f9961902 ("libceph: include current latency in debugfs osdc dump")
> Closes: https://github.com/ClangBuiltLinux/linux/issues/2200
> Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
> Reviewed-by: Alex Markuze <amarkuze@redhat.com>
> Signed-off-by: Nathan Chancellor <nathan@kernel.org>
> ---
> Changes in v2:
> - Update C standard references to be more accurate
> - Slightly reword commit message based on my improved understanding of
>    the standard
> - Pick up Alex's reviewed by, as there are no code changes
> - Link to v1: https://patch.msgid.link/20261115-ceph-wunsequenced-v1-1-6910c560ba9b@kernel.org
LGTM.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
