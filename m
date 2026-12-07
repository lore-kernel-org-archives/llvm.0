Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612292;
	b=pgymM50d4+690VdiMVQpXOW+VFK5BFLra+Y7KbDz8OwScRcRW3lkSiNsiS//aQXvidzj
	 Ol+09YX7V7wzh9pk4f19a0eYT7KIlxC9pZPS62HTOy9j6ixloFgMaM2JHeozLxsS7pLkv
	 DCcrpAOp6dWqsfwleN0SwgdBBH6PfzDvRDOgafNpYqAirGQVymEafWC992n8475ep0svh
	 B+OLBDNlNiQCuCd4EUSKXKZRZvXoUwsEi/SWk6HZS7LAAufS4K2mEp7AyrTm/yWsGyrJj
	 NXAnDJfqI9wuP0kyNRrtvq7wxNQDTorByx5s1spTsQ0tIsLPOuhIhoJV3/bZ+SXz6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
	b=HL9lcGjWk3PwO9iFb+Dvt2DK3H0KMPQ5rSDMVe4PuFRtB+CL7N8XSFWAJStuk36LkeF3
	 reXml8zAmZM3RulVzizlRIELOHPcbeyikjhrX7h/+pv0ZsIV5FirDNnYgG3MN0ynGxy3r
	 YFDY8ljwYSgPEE6w9xH3LxyrjYtL+8U6htVc3vlYJR3etQfDtEfopJHMRPYD1B0PpDQ//
	 NUsb7FcRlvJkGy2ACfL02q0LZEYBOUFsHeOU3CN7nS5A8Ddh8KeJmV25mVE+VCN7DwFnI
	 cHq3AnvQe7KiC3moLtgCA4pmy3oDLS7QOkJOX1xb5SQSRHQgz1nftLaDzxolqURQTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cYSyMkQR;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3365B606A335
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 02:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3365B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cYSyMkQR
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so6536548c88.1
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612291; x=1797217091; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=cYSyMkQR1+CkucuNdSbUIVsF0/ilxfZpMn6Q+6TddoVMhvjmuTllP0JPVh4i1oaQ5k
         MxqGB2lVxr9ka9SMa4UCRabkd6osESPNzyMvPLOv0ZDT3wq6c5Q38DuMCGY9puP5i9q0
         HGKiRhB/sZo8Fn/O+mKENr0kBbiAtLBif2BiY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612291; x=1797217091;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tNyrEgyfvaOEfS1Db7PU6E0LQtz/oa0I8Ok+0LS6C8=;
        b=MkeZiL2l0b9pO6k7XkCsJ5p0UC8Ughboa/8ski3rPObtOrCVfysrsTSbt3GZ1yAV51
         fhAmaPm1CCGSZQ3z4aaDSZINZcVMo2tiDHPsLsygbFQL2ksauCb9Oj4yinEJ8KturQOG
         Uj87H+of/4VMyliBZ3Glzpq2eBph+ummNSp77s37TtLVwQV8p87dEix7+wAQmsPjYUoN
         hkt+qZ3N8c/ldrvwguxqndw222BjepLKzuKq4TPiGZs4f0sTcdd5MP+ltdHu+wQiYqr/
         r0GiPy7AOcGrx8ec7EhcZkimRcJZlSL98xR5Dr7Zzf8zWjXVR0wTTEpipHlAs3nEGU0r
         nF2g==
X-Forwarded-Encrypted: i=1; AL+hErFQhKGsy2NWhPZiUOvUsmIES89PIF40NlOTbR+4XbNb9RBJ+tGHAd0lEWXFWbeOHlXYGDAL@lists.linux.dev
X-Gm-Message-State: APuU4Z8ea0wMJzDo6zpF7m7+d6CjhXgfpPcOF4ZEPNzUGIrBO3dyt6tR
	RJRt+QLxMMFjsMdHozCDgX2ev/aiMcUj90NDquCI0xMX4LgkHhjPbm3T/P2zUJ8UPQ==
X-Gm-Gg: AZFdTZdFnVfSaPEpY/AEqbvaYWV1a1SokTlj4RtQEpk0vwuTVW5i79cMZayXQvqTuUh
	Z4nKoNc86cbtKsnGGvXuJLukQm3cmtJStjO5eJQS10fKzzLdev5yOj/QPgjeGlbDWJk9jiXDkE9
	+KooYovhe3D/WqqelkBTUN6RLHop3Diy0o/OkyIKQfbsqKi4SI14kl/4i+A872gadlse6NbmSaJ
	6g+it5W2DaNmkepd4S7VtHEnh7+HmtnS8vOCoP2AlwcmPSxCwPECr+AaG3z8NOpeTPcGon8h1xK
	moyCldObyagr8AqYXGye4SHFQ3VBOrmIvPp0A7EYjSzU2lmhk9K4sa81XrW9+S7ree41crHnmtO
	maXg5ux5d3xoDTNAthAMO9vBF3X850omGLUo+NX6rm2HFQI6TFcw57cB+4TZJMl2//Htlg0M1lx
	2OpOJV8RFr1CZFJVlbgpoI6CYyRlFjTwVJLo3tybMrtDuqoIjWc1ajiRONEgQ2r0Y5rsCxZQijk
	J3rNSMWTIlkHT62YJoRRnvpwN70mo0luP+1cv21/r629jtu7SSQUEgfBgi/BdrNS+2YtRtB4znk
	8cWK+VYNCx0A56IG6dCKq6wLU3G5IbGfvSxcVyHxZO0v0T59LPEAntVtgPfCKkVsykPC
X-Received: by 2002:a05:701b:270d:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5d710bb33mr9853377c88.30.1796612291287;
        Sun, 06 Dec 2026 18:58:11 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm34601597c88.0.2026.12.06.18.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:58:10 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:01 +0900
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
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYgcgKnVdGxkv2M@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>

On (26/12/02 18:33), Michal Wilczynski wrote:
> lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> than x86_64 has general-purpose registers, and tests for an external
> dictionary on every candidate, even when none is loaded. On the 4K
> pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> replaces.
> 
> Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> up the hash chain search without a dictionary": input without a
> dictionary gets its own copy of the search, without the external
> dictionary branch, which checks the maximum match length on pointers
> it already holds. Output is unchanged.
> 
> The pull request is not merged yet. If upstream changes it, this patch
> follows; once a release has it, the next re-sync replaces this patch.
> Note the change in lz4_deps.h's description of upstream/.
> 
> Link: https://github.com/lz4/lz4/pull/2216

Worth noting that this and next PRs are not merged upstream yet,
as far as I can tell.  Do we want to wait until they are merged?
