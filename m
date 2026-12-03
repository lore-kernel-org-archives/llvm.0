Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265679;
	b=nLFdXSdbouw2PIkijvafAvitP3NpG2uYW8HPpBPuov3o0sAAgsfP0txt/ZUVogfJG746
	 khGLID+pF3TbEK9LiOny9HUVbYpAkgPJAwZAyZHjjvnhqXIwDj4xFRMHd/6OfMXhg4+d/
	 +oV7wDy6eM21wPL2Uu1ySK2P7BpLvmIoG/KMmnbCbG5X2mrJAY7BmZGKlkq9UGQrlp+rw
	 xXWJxCAq1V9wKnUhZzxbBdOlLPa1H56PlsR2tYVquQ1xt3rbFQWybxLuTIKKzWvZq5bdf
	 /c5QdFao42eKa4uadmKTunH/7NwPhZ2fThHFTq3Npcg2tCvpOiQfSwsa8kDDjXVCmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	b=rb2L1IsqCAWrQ8+t0jb8dAAtB3sFHhvDpad3Tp991zxyQ9vg0Gq3xSxI9JOqHukg+XXg
	 /WxU8O/eQ72QaSYF0SunawtHfNjcgzeJjsxy0LZEj9eh4iz/SFcPwLv1CfCWnSS4UfvtA
	 3Xz6U2PcPTPOWYLe6W7qdUsbv9h1WEy4njulK48Nt087CarnRtjkP0ecZydrCxeeS7K1P
	 1bTpFzE+0+/jEkpaEBfs3zEvXxRl7o56vCdJtWv2sbgxvrBSWswEvZKXgnBcye04/jHpM
	 Cjspet0Tb9VgoN5ulXZO8svj4KK0OCNp69rF6akWc/5FMo4NSYCC35YXub5T2l5nWfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JKWOhF4Y;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0F6606A332
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 02:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JKWOhF4Y
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so18783526eec.1
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 18:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=JKWOhF4YTfQHSsgzypXnEX28GT/4H9BUaUcohMleAixZsW5WUbNdMgow2VrqqvnGYZ
         1yFXNyTt6UYc4o8FFeN02bfSraNPgPerXk+cyuOrmQvZEVE31hU+yljf55cUPHSo87ln
         26ZlP9LLlnbFBkq3D1j035nmDXxtKumV0RxQk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=F4Gl5cxtgdVX5Qp9K/TZk1EZaEJSz+URVYCm6M9W3tnr/iuZZ5TYaKhg3mBKOV3WNr
         i07OsTlYAzydsC8AB/mC5r3fFSvwvFZHSXk+6W+3ZXHYY66Ea6SJF6QZegLtvMFfx0zI
         Qy7CxJSfyoZ59+HxvWMX5Oof1h8CgJ1WIJKUW9THP+PkRFBGGzKLTOeGhd8T+cou5NZB
         jApLDqVJbSBC2312DGjy+TRQ+xJWb+e+dldp4puPODwbWoMkVLHdSnPsecG4eUPA5dQj
         xdItiv17w3Xxxr6lcxLT7m0x620xlmkCzT/ZGwyI96tw5g9pl/hNSHz0tgx/niULrXr1
         fgoQ==
X-Forwarded-Encrypted: i=1; AL+hErFk5GI/+IgqJchhD6JCBuhWo6gifQASA5KsSlAacV8iWpfLcapdLxSTwextYunmNAUsRRpM@lists.linux.dev
X-Gm-Message-State: APuU4Z/TRi8PNL+ubPD3aYq55I5/pVMtzvhQDbHs3u1yaQhyglyu1OGG
	BKCt5erLHhfnOd6Uapdmfr1pKEBWpIgqXl9X6Z85LwtuNvF3uDqjy7i2h3FsUTcLDw==
X-Gm-Gg: AZFdTZcq2X1oHDsytACJFGbbo2EdUu23T5XcP85db2OWSw+SzNq/efNJeK6l+fsuKjJ
	/JKYgR3GJQJrHow39HO7WpWEl5QLMdwU6BjlKDIBVLX6mkuJ7j+H/yobHAlIvjLIziWZBrZucdV
	vmsmg4Se9a22nhyXZd6b+7u9n2Uk8sDkBIrUGaeCtNN/Afai2vM3VnR6NtN5U3Ji30U7rCupkWx
	FWqJb84oZvcUn6nCa6sWDcXlK+o924b7kwz0G0UjSneA/b4V+zoY67q9BS/dvox1GWExchR4PQ7
	SD0HR67VOpZWa8cPOLEIt/3CocaHiXFrVpTdo2zvARYwPlvZNlzMlTtZ2djq36qUTaQ3hb/AWS/
	AwHroh5p8grWj0NVSw7qjq0Up6lUpEMjNam8HeaZeESg5BKfO0Y6MfSr8S+07dryqMxNpaYnGEM
	OZdpW/Yxbs8A9OV2Ph81qEWPWDnhXiWAjbEQDJW1LFQp1JPFrQNVGUjat4IIAIEpOY+EVS0I7C6
	/hA3Ajj81tgG2hRvZA8r3uVm2qSGOiV96tIG7RxWEtbm/f8W6OrPWWoXyaLEpFvWmOw2PgXrWVW
	3RUwKBCPgvdo3Amuy/dEdcBcRHUoEDSYl1YHTJpXMQbrfDi2aairGKWWA5yVLQ8O3SMRt4HpRVA
	/5/vpQh6SoiAUCw==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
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
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
