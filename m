Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098142;
	b=u9wkhGUYJWN3SpSeM7ljGdB4I3XRwVbtFBAiTUoX0ldKXX7YTAuOcAF1ExE3pyTONKqJ
	 78xbibuLDwtKzZu3X3sOITnqCbs5WmGGsoKRlLd8zHFK5Pw/NqmGj2wbsrOkhVhTlwc0v
	 DyJFAsmyO2Gz+tuVt0vdOKyJgIyO0Kr7nvVx6on6HGKfhRsh6p8+vQ2JLUwjO3Pl9rBPz
	 qlmZaNXlim9z4Rax8QnOrh+ikrN5pl/Qw8zD5iGQLYpqtHl1dw/7WVYKXaqyxkeZM0bl7
	 d9Qkr1AjNMAi6UEmQXW1PIv9I1i3+yB2v96x20RcjrOA5nZVF3CP+TLQpFPTG4uvYOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=28D3elyyTYg6ErG0Azb6kBw6Rcdi39tFnRewzin3xuE=;
	b=GILHT5kqBZccsa7scinaV1qsAFxJR+ze0IfQh+VShwv4XIRHitVttwubJCuiz8x8bP+s
	 1L8Rx5c0DR3M2fSF0Dh63WFwoYXfNxTNnbFAG1EYNs4vVB9Cv67XbfgvPaXemVlklD+Bl
	 aGAdOPkZI9N8n5LCQnP3LurYWU/+v+2jDc061q32RR601T3rbLdUhsQQarwYhTTuqQw8i
	 4cSpqOTLER1Ihcgy81V7c57CMiThq7eR+dIQKnBKBc1OHWMv3v0C0n5+y/QT6U65t5mlb
	 ByU+eBywOauF4X3NBUI44Uck2ZGkR798QIdH824pwKNcF9piZ6/YEJ98ofvvpHGrcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ojnd479T;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED013606A31D
	for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 17:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED013606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ojnd479T
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso1998435eec.1
        for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 09:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797098141; x=1797702941; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28D3elyyTYg6ErG0Azb6kBw6Rcdi39tFnRewzin3xuE=;
        b=ojnd479TNyhrRlIQRgJ9njmuJ8actwKH83z/U5bviyuiKTVPJzhOjFZJDodgH17C3P
         HPqsJ9waypSK7/EjzHrEwdyA6XuTxvAKfSu7CUfNqMtGF4LSeeUqEAidIEa2tUFZGXBc
         EEHhNzVVt+ewWbXTM0+MrC3T8yKUAsa/lIUj8KNd1OegpdOulRz7K7bUoVZLoh7clY2p
         +/ioMcMkops0Jupo22gvLdDVBVOPwnIm+4MVUgzi4BXWE0YDSlEqm2QctoWx5bXSrnLN
         cNu37tdIpjYlpqxN1ULCPJPrRbGMhtSNSQxB6x1U9HIP7HCedHS474otRCNDrQwrRkt9
         nbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098141; x=1797702941;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28D3elyyTYg6ErG0Azb6kBw6Rcdi39tFnRewzin3xuE=;
        b=2tmbxbpCjVO1wpRvxhBENEbYfI9V7W/mwDvx7nzMjKrViXcws4WCzkpWpYFGvT1CtR
         gBcLPXjdALvjKY3OIinqdRgY5LX464miuoirN+5dKyC7PhhwgFc4Ej1rw6AzH2Q1WKs7
         DYBXVT7t1mE/Nz/OcEdLyvzDLXTEH7H+D9XMRaGZ1tiPMz96abkuAHJq2KCueItipjIo
         mXsg7Ybu73L7/dc/h2oTkaPa+FMtjYQSSFud+s+6Iza3nm04+oklI2vhLCw6my4FLIir
         mbmGaLbp+Rz3ulXFY2RrdPW5b4HPboOss5DxKLUcTmXNJNbWAYmEEkXsc1S36cg0vGLh
         w7fA==
X-Forwarded-Encrypted: i=1; AL+hErELphYXR/5Kp1QhDe50vTuOeJNz9B4qMihvCpzayKck9jxqBD5PBrRTKF4MUu/ikYqzXwbN@lists.linux.dev
X-Gm-Message-State: APuU4Z8ueoBOv7O2vlxNV+heFX6mNkAKgQBIt0UjiqpEDvWwBUprNTsg
	d2K6XlvdUesC9U9O42RRju3KsDSc6b62u90eUrxty+K+2jqeTPhR2piHe/0EPtXWLlA=
X-Gm-Gg: AZFdTZeP1KWimnpKfntkHlN7tuQ8lt7Vu3nPaVkpvu7VfXsH356M2TcxFtbwlxfIG0D
	4BfGPIu6gjOLg61pZavQpRLtj7qlMTRJaIgTee2ow8KTo6ML7BCN71GWjv9x46Zd1qhoM9eJtaR
	Ead8LBt0SWtCyCIdU0lCwyCfm/waNg6fpeLWvWnfZD2xpnvgj9w3tiZTIa/rgURIc/8BksX0W8r
	mKvXoD2KsNPuj6epBVNF/bLIlz1H2OQsETnNT75ajA183q9BLYIXHWtHZexmS4UMhSCkmVKfXCE
	YcaoDsf5Z5PXg6C46wRqXzUP6h1/Y33Eae6jVA2MvnqJPsoyIrUjqgzGMECCqKWkoht++rd1KBP
	sXtUBBFp0lyoSG3kMpRSxQtspB7dKyD0R/Df79VgFdFdcbCq+VNgDmQH/Ve8q455LiE1bdhteNt
	ANHyG7lBsZwUKCCZywVbjSuw1zwx3kT2eQWFcQjfceg3KPvY6Ul+TIYSU49kmud5BhWVzoU1uJq
	CdEkWTFpMMrt2mj4Mmhd5Y3Xbr4sDSUaw72ek+ZQ7/+rn+kkA3Z4bNH1IvAJPmL3tXB0toe8PzL
	p9X54/HtzUfliPL+bv9iDFBQsvlg/DynGwqs3rJGvAFVU2RKOkMqR0MauovBRjAN7sXAJDL+CUB
	r2mjGk6FlsrPFPmCAchRIhiRwoCiZa9MwMX83Xpo=
X-Received: by 2002:a05:7301:1924:b0:36a:79cd:12df with SMTP id 5a478bee46e88-389f4c6114cmr3785122eec.9.1797098140969;
        Sat, 12 Dec 2026 09:55:40 -0800 (PST)
Received: from MacBook-Air-4.local (c-73-222-201-58.hsd1.ca.comcast.net. [73.222.201.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm16021734eec.6.2026.12.12.09.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:55:40 -0800 (PST)
Date: Sat, 12 Dec 2026 09:55:37 -0800
From: Joe Damato <joe@dama.to>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Martin Leitner-Ankerl <martin.ankerl@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andi Kleen <ak@linux.intel.com>,
	Youling Tang <youling.tang@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <ax2KmZ9voUl78HoV@MacBook-Air-4.local>
References: <20261103060658.696994-1-martin.ankerl@gmail.com>
 <20261211225639.GA2970893@ax162>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211225639.GA2970893@ax162>

On Fri, Dec 11, 2026 at 03:56:39PM -0700, Nathan Chancellor wrote:
> On Tue, Nov 03, 2026 at 07:06:20AM +0100, Martin Leitner-Ankerl wrote:
> > x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> > <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
> > -mno-sse, and clang then drops __builtin_prefetch() without a warning,
> 
> This is now resolved in tip of tree LLVM (should ship in LLVM 24):
> 
>   https://github.com/llvm/llvm-project/commit/9682f1ea33e3f15c40b0405d03c7571465505ac1

Thanks, this is great to see!
 
> I think we can just apply this workaround under a
> 
>   CONFIG_CLANG_VERSION < 240000
> 
> conditional now, which would address Andi's concern of regressing GCC
> and give us a deadline for cleaning this up at some point.

Yea this makes sense to me.

> I think Joe's provided analysis could be included in the commit message
> with attribution to show how this improves the NIC receive paths, which
> is further justification that this is worth working around.

Sounds good to me. I am also collecting production data (the XDP data I posted
was from a synthetic test with controlled packet rates) and the prod data is
still pretty early but looks very promising.

Martin: Are you comfortable making the changes Nathan suggested and sending a
v2?

If not, please let me know and I'd be happy to send a patch addressing
both Nathan's and Andi's comments and include my test and production
measurements as a justification. I'd of course credit you and add you as
Suggested-by / Co-developed-by if I submit something.

Let me know what you prefer.
