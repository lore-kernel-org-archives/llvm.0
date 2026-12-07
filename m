Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=eq3RKlpHMCQAEhPeho7nBEyGb8YdI/KoqMrE9Uz9f5kCQQLs4Q86CrlxDosaGU1I/Yl+
	 cpDSFy43h3ms8O+kL20aP8vzge+RZdilR+YcTZe44VzTVUMTCXlSfy9bNOxLaUXUBD6Aw
	 ISBgJK356ZsUutD255PzHQ2Mf5rVLPP1xMcteLCuekFR6lPXooK5aM4vr42MmIkuxeazn
	 ZrgOL1A85PdMtfUPaUHzBOmCz7wb2qbz6NL35aJgbHApV/3G+Xl5akv+JcmRU3hFhq4b0
	 sTs5K8T/HpZ+7mPMfzePTcyIdJ8qGrWc0sJXyi5MrsF5/76f7qlSsd0Hkp+F1yC5LIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=CMH/X0mTYBLnPVG+8EywtkmCZLTDUP9wpCDCfi9eOb+BDDAAMhDhs44u+JO5qyv3uOko
	 paWwj8TZSIALf6wNb3pxL3V8v6fTUSwc9usvuxIjEvmwF4t3w83tCqkgrycs2aS5rsLh4
	 nSy+GEgm1BAOu3Uv2nOhS/G5xmXEAmy4mYLF0GyzedFJo+AeiMKJFRNKNViCWjWMS/BwD
	 i8sMHaHkVV5Sqnpo294xS80KXgwYf2AJjoNgZi5zgF4uu3xtiHNT09ZLLLbuTAsgqdv0a
	 dS9ceQ+/5oHOxkkRhKoNw66TY0S6KwkxL2jXSLuYacUe82xN6+Stl72apQFdAWVM9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PR5+wWpz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AB2606A683
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39AB2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PR5+wWpz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so3910761eec.0
        for <llvm@lists.linux.dev>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=PR5+wWpzoVmskoQsXJwxqmdd66tISfmwX0hyXfdAU35Emqcjppc6dqClFVwYfaaSs6
         wwf2mYqnXFlg9814Ksou3V3/0Qv5pY/bmz46BV+I7WIRDam4qBV7ZNXg0hPelqYQlSyn
         otkzJT3PXr++1nSEdzKBB26M6VUvtgja4vc0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=KArfPejPC5w3/6eu6vjnfjXjSnqCWvF6eqE9sq9ws6oEOSMjBL6QTFBs8+qDFb0Fv/
         ac7WvMHGonbHGWG+r0tzyf/DbbNKtku98A7B5quZ0Ij2uBQp4FYtxjyf89VIwKvTCbQu
         mvnEIBPscIOVALGzmQI1OvTrgK41wM4gWBmX+H35arfrAFnFXFgUh4GzVopIBLzEED7N
         UKBkiU2u9bui9K+3/bRarKPFrsojI/IvXfTyuOdSlPO/BFqHQsRPEzvztuVo353fqsCW
         AbfrTE1+RjgvH9Qw7xOnvcjNeoq+CI0WJhs8e4G6Es1IrymUN7k9sX6NbUHupsaFFpfV
         slPQ==
X-Forwarded-Encrypted: i=1; AL+hErHCJ2wLcGq8Dlyso2jEbpkjnSRxWfmLxPZF1Y+q8RwuaMn0gJ8oSpNFE192PK4RdTZFb07j@lists.linux.dev
X-Gm-Message-State: AB4q+uELMZrBwVcSvIojE2ChY3bihh51T3YMiZ6C/P9WpwL+49bDh84z
	9rt3/4amlQBruzfuOmyKEiMwV8pP1iI8VlrhuWlY678syBc5eWJup11ehS/SDaxqoA==
X-Gm-Gg: AZFdTZfwPmgqyPLH+z/CNfGaXODRDzMP2I3zuzV/3oLlH0Myz5cGhI5jmbDkKAveqtQ
	b1n+oP1xs1ScyWlBT7WfwXfCx2H5x2F991u1ovyGORa2pDGIC+nNds5PFMNVm+6+N+zAETY82vB
	Ax1zsACvdXnldQw9B4WJK0NJO3I2cmDLHNzhnApWGkUlGa1d/79Hl4HzddSeTARBQDERijkTwdv
	3+UFFd8Qm9vDyEuVds5ZcMZQTslH5hFvJn1mZ6/nnINJMsK0H+yk/QePFFcBVtZn9+lY04V9B6e
	bCQfOVU8n/hc2zPHyk/WkW9jDYvevaQD1ik5UpJGH+/j5XD/dTnS/etmQvtiblCrgV3LXW/r4pS
	Yz2/iKwp4iURAXGqkVQHCJDh5iKm0YjS7+V24uiMI/RAJtRCvpDVRdfpgvAeNj16vqTlmsBo8l6
	JeHn95y6/QqYfHrntI0Aj2diFOjUHGwncXY7kUyJv90bBGY9b8zgLQVHE1+17xpxaEKQol1wxBn
	fSmUTm4s0yEgLbMXocRAX5ERpndK+cknw/OqLFmTcVVdoa9tCoHJbX1Q1sJhPFjAieFjBu07r7p
	sCDV9qgr5SKJ59OOgGsauIsmhKMSwkJEKmMBH+DYObFQOpoOEtUNmTHfVIkCSNjdNGRlO7fVu63
	eKpxYePgr4BEkoA==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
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
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
