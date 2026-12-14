Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277068;
	b=P4BBKn+cOKODbAulyWb6b4AH/rgg6woX/dpJi0X001mHgjrwyMdb5RBqi95wRCXe299g
	 8xZ0zUYZxJrCX3+Od40+fVopsQjH7fqJLi4a+1Sql4XRU+FjZ560X8uHeZaE1X8TFa3J8
	 iaJe3OonXd1P2ImPg51ko1AUHapcBX2gZy5AfQDIX4HZ4cG0q/aU67z1eMD92iagDNnZy
	 etPdZh+wdp4M6MENYuKeHfBje8pIlaAo+cLbqckwOYTL6HHf3X4VunbDL1FDFzjc7OqG3
	 Ww6hZGhJ94yKWM5zwfUkXmSG1VCyB7WJFMxyjj3cQqql12hUx3/E6lisL+2MGqzqu1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=L5UbbUanONSSiDsfaCwBKd3D54Nx4G4Y9cQ1ie6wIdY=;
	b=AGblDs/+D2V81F9EX48OmjrjHx6hzm4FhkxKjN7eEKCQtfshznnEc0zh1F7J4we0U13K
	 jCocfU0JgP7SNSNr1AY66h/uKffcv7T1NGdavhd5pC+MqYi98MsaOZoxwZrDKFL1JpPhB
	 JYYFdMqinfDnwsX5MsO8TBYpgE6xlx4LPTtHf0EnCIaRK51yzqgN01Pa0Z+YFmpXRD3u8
	 8TMb9oVDeU3o+DsFxfK5XfDpMRqflCB2DnuBQicIwucCnwNJsa36qyAO7XCXLrQhZYkYl
	 AebtBozRKg6DTs/M16M42drfv+9Jx6EjYKC7JHm8CP+MudaBlYBsYS9vm4rHJVZOz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qk6nIeuT;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C118606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 19:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C118606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qk6nIeuT
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so8069803eec.1
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 11:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797277067; x=1797881867; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L5UbbUanONSSiDsfaCwBKd3D54Nx4G4Y9cQ1ie6wIdY=;
        b=Qk6nIeuTh94mmSZhN001zTjvFbNapd1qPLYzw2AU0GOuTleacfTdXiYS/rBy1qs43J
         AQwW2SXKH1FkTNCPeSX2iRCNd7PdNZt8n3/d+ZH11kv7oqHX1fWGaL84usySbZ88Zkq3
         S29kwGTHSWX/iFDb47wnKcBibhsT0efsuqxfVcr1g6G1eI6WMDWCSHo0nlOhSaHY9kfM
         koROXX3X2cXgrXTKfP198EavdUtPGUSbF8ufrxY8rtYJtWo4BDwTBGbYlI8oQUYcHNqg
         q4v8UxxhJZyZJRyNqb7ck3eBi6bUB69P7P3jYp7D+k3QVj0q4N74w00IP3chfjBBW4tt
         o7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277067; x=1797881867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L5UbbUanONSSiDsfaCwBKd3D54Nx4G4Y9cQ1ie6wIdY=;
        b=SnT5vMDwYj1PfymqWDVuc3likSeeMqUta7UlB4mS/pumMVkMCcTzh7DVTkqFnfCv+E
         p8pfueZ8edrnak5BrbOM4CTUYRYGuOuTc3kCIRkdVlN0HrsYle4MlZsOuMKqxISxpNj/
         WCyAhNZ77PjFNjJ1LzVZv0G2K/LhX8SfAx/cEMlzbmxv75KhSlgPDR+YeHn4eDKtibXb
         coq33Xya1XaieG+ge2gCGtTd8oTJ6wMR/Nd5SkvQe3CZWS5QF7VWRtKZ4YnssdAqyte+
         lGMXinsfkDlXPsiwcqme0H2Xcs3vkymqkup6ztqw18tDLEnV+xaVP9JTJzb0zhfqrR2B
         Ff2Q==
X-Forwarded-Encrypted: i=1; AL+hErEbqyj1MJruQ81zRWQxm9lIScDKPBaJZFDByYREBIdoid+Aj7+0zb7UHggaO2oHCwH4PXP/@lists.linux.dev
X-Gm-Message-State: APuU4Z/LMVPqDOOrN/s1fr+SwS0NHl2s3rjOfMe4rMgOFzAkGUqEHKTN
	uh7Pl2rU94SjsuJq2oDWsgTX6H1drAWvmQ+HWG5Y4e2eYDGN5dm18yhrg2NCM/maLDs=
X-Gm-Gg: AZFdTZdg+zvyZB1RRKOzAN0kRZfqoQqcA6c4OpYEH9x2xQFwUxnO8iIPPhSeAzr8t8q
	rN+3r81NtnkZ3vV79dOacDtPEE1vL3IfJHwDQeiF+Gf959BWkA3GgVL5FJ3Iab6ugOu9sJ+4szz
	qVNQjlBOer4TjB5E0+2Tj2K9RmRyEPlEOdVrlXLdN2IWROEdvFAwXNiU0VwNwEVqyTLN4Fesy3m
	OzSAS4rF+Eqo0EdlfKxlRKe9LZi2qZDqmFHrfEkaaDGqnXuXLRyTOzlyueYJ9UL+fupFPBVdAuk
	qnwHKC3qSjmoWIcTUQ0qFGl38rVqAtSbK+K2ErKxHm13C+DdpXQW0YXlkemrwJRbHFD8vlKrQ88
	N/m5xUZXjlv0U3jjWpBE59z/GKbNMau4G6kB8jxFmSH1g6930QmUK1BXKvPoFXAqnJ4nKuCxaBL
	LR+r8zD1gTOdKv4flGTiP+8oPobbcTfOLpAvvX6dyYw1MB/1fSMfhb5mQHpM26K9qtK+OL9uArO
	feqpjepWWO+AiTOdaSZULMnJR//h066y3tsbgVCBTTRh9ihqLsllH/LCnbjAsAWky92YhtLyWWq
	PQ3BGZBnJ4UEhih9EI8yAywf16fHJV4awhXC0tnjnBgX9hat4gJAVE7Xc7se4Ybjm/EOTaRT30x
	El+BFcHoQldSCZJErLku1gk+K+84S4RcORRZHyBJp0Nj4nLlD04WjEs2UjzRA
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr9069136eec.13.1797277067041;
        Mon, 14 Dec 2026 11:37:47 -0800 (PST)
Received: from MacBook-Air-4.local (c-73-222-201-58.hsd1.ca.comcast.net. [73.222.201.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm30789720eec.25.2026.12.14.11.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:37:46 -0800 (PST)
Date: Mon, 14 Dec 2026 11:37:42 -0800
From: Joe Damato <joe@dama.to>
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: x86@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, peterz@infradead.org,
	ak@linux.intel.com, nathan@kernel.org, ndesaulniers@google.com,
	morbo@google.com, justinstitt@google.com, youling.tang@linux.dev,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <ayBFhiUSG79b8XE3@MacBook-Air-4.local>
References: <20261213065042.1586041-1-martin.ankerl@gmail.com>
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
In-Reply-To: <20261213065042.1586041-1-martin.ankerl@gmail.com>

On Sun, Dec 13, 2026 at 07:50:42AM +0100, Martin Leitner-Ankerl wrote:
> x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with

[...]

I agree with Nathan and Dave.

This commit message is all over the place. I think a commit message written by
a human could address Peter's question.

Nathan's version is great. Here's my attempt, which addresses Peter's question
on builtins:

  Prior to clang 24 [1], building the kernel with clang causes the prefetch
  instruction to be compiled out due to the build flag mno-sse. This is a
  significant performance regression on real hardware (see below).

  Fix this by adding a wrapper to force prefetch to be emit when compiling
  with clang < 24. All other cases (gcc or clang >= 24) use the compiler's
  builtin, instead, as suggested by Andi Kleen [2].

  When tested on real hardware [3], the patch shows significant impact for
  heavy NIC RX workloads:

   Xeon Gold 6548N
   ConnectX-7 at 200G
   24 queues
   18 Mpps @ 678 B/pkt
                            before  after
   cycles/packet              2423   2046
   L3 misses/packet           2.12   0.57
   softirq, % of 24 cores     47.3   38.4

[...]
> Cc: Youling Tang <tangyouling@kylinos.cn>
> Cc: Nikolay Borisov <nik.borisov@suse.com>

I dunno, I'd probably consider CC'ing stable. Seems like the LTS branches
might want to apply this.

Either way: I would take a long pause before submitting this again without
significant human improvement.

As in my previous message: I actually hit this issue in a real world test
so I am happy to write, re-test, and submit something to get this applied
if needed.
