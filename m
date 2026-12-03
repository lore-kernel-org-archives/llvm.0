Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264817;
	b=Ox5K18ToQJ1yJdmLTRWCJaUVjEu0r9ddYwEG7JKtKAMyoUrGphShYtuh7B7I089Rr5C0
	 T+VxaI4LQJ1aj6lW0/aPMPhVh6QVTxPv5OYP6lDqkMH97RT3PofmDtkQHd6JbGiMaFAf9
	 fFt7X1VkXMZYpXlJasuz+rlcu3DyO2kFDrDKSrb5dhw7QL8KGnw3BibQaG6tqLLYGdXyD
	 m4in97sChyI1AdlnmbWT3FT5wi6jlYeywDrdzx/WBGMkCL7OALHfLOgqAydRVDqAfjCbn
	 GMpNAL0WiI6L5HBOZwqlDxRtyrI80dcd/jo81zpqr0MCtPV0COJQmWckjPGvrLGvhCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=HDrcvScVHF7NU+4s8OSXhMA+X+1qk2tnr0G8CCTKmRA/K+BRHsop06gNxgbvBcO2ROsw
	 hVzfcfh2CXG2AlUcZfIzn8MBpaCAubLTJJurfcw4AMgKt0QDKG+gXr4fokoO5OxXZz81l
	 c8OWPKq1N0KBQ1CLaJlepQ+Tqa40W3o5CYE7wcjD6o2sy2sw2+uyu2MwMf49IChAs1W8U
	 W3tasFjtzy8INDareO0uSCdCM53CuO1MNn+KuP7wuwyl+HjpOBWUCeado9WKdlzI9vMgb
	 CchK14ERSubnxpNO+MC+xabg7czG4vC9Yapvw7+WOi8rmFUOD8LSqinTZzmhPp9oULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SXoJJAVC;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DF2606A322
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DF2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SXoJJAVC
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a05b210703so6542155b3a.0
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=SXoJJAVCHMQG9HFXkW0DzDZcF15coib6Gj4Ni2BLrIusWtBr0H+vwiRQOXcTxEGbEg
         q/4081jblPPIjdId4beEGmOX/OZbvnJzhKGr367TwYT+G8YV6AoYBJP0v1+kNjotcPn+
         4X6Rpb0G5eCfQbK4vfDHQrZOkERWZl5ni4aSg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=uaX23DY6ta2tmgGH4sHSR+kYm+nWGpLTWvKcg7zJ7A99yVWbH0zxf2Qv02iDMKTgYu
         aiLdyIN18RtOo5CvXqDthhO/Ahn1V0kpAth7AcLmJReFgopa/grkDEkVT25DyXe591FY
         RPQuUWmAAOKs+GmFV8vNcClVBhM8pIGp9EkcwDBPwZ8sqiAa/iuho8HTf2Ry7ALIsEW1
         n1YMarU3IpIXyxx+aBi6tWQ2MlSrx9SnbNnaVs2SpXKMVsVKKuuwRlAbFkKIR+KTPgLl
         k96IcIom3A736EfL8m6AZrNyHeU1uAC0u4UaTVtLpWxjkoc8HDmyX7q5h3S/kCER4ya2
         JD/Q==
X-Forwarded-Encrypted: i=1; AL+hErFlM5vwPqE7Tnidq7oTiuEW7wNXkY0LJk+93gVmvKQyHBOOgFYpBN7pVZKrzQVQY+PwlqQD@lists.linux.dev
X-Gm-Message-State: APuU4Z9gn3NefbTI1LQsgd/nPkLEBBq7A4xY2O+osi//fU32nQh7Sxkc
	KXXo2+N8HCyZpYa9Qx2b7s0NG+FBlf7U/Y4pJAlPKsfJGdvhAwZoVM8hv4CG+B2mIQ==
X-Gm-Gg: AZFdTZeOeOSwQ2e8Qqj8+G2xqQQCUk6V76jjxrWBzdDz86Ebc4BFEZcu830Bqg4OVFI
	i8n1ViSsLlBd4VEkTJFU+A3mtosBMoVcNMvhJn6fApwQr7ASrVfseEcUQyPk32LCNRtB/tXNwBN
	xHyya30AJygfP6sLpiVcL2M65TeYmm6K+3SnJXF/zGT88lmayJzaLrK2vM5ZdysRv6Nwp9Enh1S
	9oiY9TL7974Aw3a+6KYsuCCrRn5BZSzARiiZLvfL/ZeoMArYr5nn7bwq35PIXIExGhtquiDiKxf
	e/S7T+T87MKsYBz0PntBcLXqiQAaDLGrI+4E4lKqNIG8bvMBGcz6cKqXcs08ZPGsPZQo3+EHRBV
	w7zlPZPYYZwXTNpOV1280cnes3CEmqCsZQ7r7pFkRnGxqTn9CaEt23EC88zCNaHrlvLIMCM2Wju
	yNWBLuNiBVBu7gylDZLTcx3WUEqauDJTgOdTwztyBlH+1WOuGKr8zb4DvolLJ94PQKL5zFtbpjO
	cgxJj2G1zEV3CMylJC13QoX3Nx7wbl8vHwmF8ZQFh/YmE+lQZrVsCPTe1h7aJSzc57+PdgB/Tk5
	0zZ+49oQvXMRrimujjbXSJ33cSIRUUZur3cutsBZs5h2jLe3xFE+bHe2RtDa+meuOkstzw==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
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
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
