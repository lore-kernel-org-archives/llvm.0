Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612493;
	b=jVcOwpai2MmwnHKUydKzhaB8cA5N9ON3T8QTIZTSsljIhXMnYZdwi9BlFXLGX0abd4Eg
	 YxLCnx98zSBWf3ARuGB9GR/RvR54oj8xS1VcQJ9D+IFcVs3NKl9XzT9eOXtoiyl7ed8D8
	 wKqPBE27L7cKLxB7XTxmhdaf21gVxo+MdqfO9vVA8Hr50E10ryskXwQbBHn1Si66duYhX
	 fqb/tVdVg6Eqvx/iiXXgD+D/ZdwKv+SxgJ7PagLu2TKk309spY1foM1uOkr11Jqvdjn9y
	 U1XshJIIvNrmenEk7AcQgw84CnbSiDJNS8Uo05QnbkUnIqX07GCt2DGULntEQ4CfGcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
	b=ESm8LkCsemwRTEyaw8Iw9DqBSXtdxqNWyq/u+0m2/BKWDDloid+TBnBFH0myUnl3mifr
	 WX6zAbRoGB1MZklJ+bIEnBq9hDwPvw6bDf5kV/gUkvt5twjt8H1ooO1IpXqWz3XCbdj8q
	 jOv3H4EW10FVlTuMguaZYFAM31ftA8JLCO58e1UPln9i/rUZrihEz8ethYEDbDC0mdeVz
	 QhHLNyj+rpLf9AV7K49SeFbOQ3IzgVzvM1WSCQhWh1kCFu8Ktb+5/7qPnhgxl1604e47S
	 bTFky4s8gnrZ1PhD9EiPLChpUOmRzwW8a/qLJYNggg9EYgc+BgXwoCnU8+H5kzSEHcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZV3mqu9B;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06DD606A322
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 03:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZV3mqu9B
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso4350276eec.1
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 19:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612492; x=1797217292; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=ZV3mqu9BuLNLYmSKmGhxC7BaOBpeBEx80eYmCMbEnNbIjUJtLDD1KhFhCGKS5LMQ0k
         oKSNtvc9ASP5Rv8HhQo75lptyzX8cYrsGhcpLw3WuANwCaNeGX+QtgzAFnew6LbbnmT9
         Sw7oMOb/Hd11YnGtgyyjCmfwI/EeM31dsK1qM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612492; x=1797217292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=b9hp7x+Sf7A1KY9/nlrgGBtQMJMrI8TeoGTlH7ifpg+cuCJrwPwfkbz/JKWargCaKx
         fjdIc53lqJcdVs9gnFAqsQfKfu7pyMnObQA6SI9IHyIgo9hAuIYIjhLOLyy+YyfWOyRq
         32SaMU5rtuk0g5NVROwffKBpzwbg9G6eGYp26JauwPZ55uRnMQB2ksRtj2MslPR/2lq6
         +FjYx4rZlSikyX6d2kLRB5rj7Gr3QwrWxMKZL73UxQUe0NObFj6VNX4Ni6oa0W74KNWW
         OovpALesXMlZ/nGzkDN/uQM4TkP/kBh0NeNeURA958YA3MbYzituACJcS4nwtUsT7wRy
         9fEQ==
X-Forwarded-Encrypted: i=1; AL+hErEetHWcqT/4ieLVBRfl/bY46HLBiOYwrv2dtftgGMmm/2UMh91jt+xrnWKhwQRE7fvIMPIr@lists.linux.dev
X-Gm-Message-State: AB4q+uHmLaitzoEoLi4+Jp1O0tLKJC4onjPVavy7ksntB7KTK7ECIkpI
	LVIoxmd4Oj55mCZkMHVpwJDaf4ZteBzXQmZAZftxpcTZfWactuaKBVev+9NQyKKWKw==
X-Gm-Gg: AZFdTZepWFK0dmXJN3bjdojU+Hij0CsQo20IZ3gW2bE06o4qUhdYSYijiThC1+zjxnY
	UfnYNgw4OJAmG9jaDae2OLA+vtUDjZL4eM4tdNGE+KPuiPNB6qS/MotFs6O0+CSaKB6AFFhu6rl
	/Q39H6UGAt7AQi6tYwslko0RyTv1qBJXIF7Od0eZeiujZqhc23lEOqxxgKNQc8+siwxuacbg/5f
	yRy0XcOMvnseH732474PiED86aKJa+mCnFlFqo4Gg8cRAqQTnuI4TumTZZAj6HeRiu01btpDI16
	e/gW4HUC940c9etBJGPo2h3qYwbxBlMndYZimBeEKA2EZEMJq30TuBR9NUAhWpvnCBWxVoPzvKr
	4BMCXWEfIMIRpP+D+qsdJxSy3VfbyQU8+aa0pqxiXBRrr50rTocgUFzEwMqr/lJnreN26hqcb8I
	RutzMIi5SRQ/FiQ7GmOIE4WpcPaqZKTTzPyDRPkuATJETMSnoLYHCMDy5P00WOpo4VpCJK0spFm
	ZAXYp2RegeK/qyp0yJek7nnvNvHTl8XZ4DITZH7Yu6T52wCfO2hX0Ewf7maMOtqysI2o5bVuCwU
	kiE5iGZduid0xw6xU7AUoWbliMeaeVuNaAIV4Jwr5aOpKrmWroiwU9Jjh5iYuPjI6VznmenxuwH
	CnkXqaOOAMhkIxg==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr9435113eec.21.1796612491748;
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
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
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).
