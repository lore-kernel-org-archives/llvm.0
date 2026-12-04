Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412097;
	b=W7oM82oEdCb5IUs24nyWKJmIav3Nb0fcuBuJinS5FaaZBiTBkAz9Li9qDkd2KakwpsiJ
	 mNo5m3F4C168enm4R3qBPFAB7w4FWwyeNiNJS8mPJHXamgNus3tzRvxWFT1Ew9GovYI6T
	 esazMgSb0ch9EwDHP2QN9CdhWqdCx0ZdTF58ZNIYLDOez6lvwqDlj5o9+Q5nuQOvhcj2c
	 fav2O/4n6AukKc/bvP/U6sDsgHZ7dQJlay5NplQLeWDnLHQGR15M+FxQx8ZOBGGsMbeAD
	 bQWA8wMmmfXrYiASSlCUHdryjZbdugU5wbAhwrpXrw9vEK2fOS5ijTzgxqdreK5ROZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
	b=v+gjzSKeH7gD1/R3hlIWSNa2jjhjDtrHYtpRWTyoSJ/kn/R4D6tCmtQMWOqaN2FAsX9T
	 v8So12bjbpHodxL5MCVmzRUJEWREtVBziLgHcaugKnzSMRQxZnB13nx1GjDczIESAjY5g
	 jyncEaOX1MHCtWPmuZcAz9btvN0rOq0Q7exJ6bJSBjrI/bpKO0Pog6/BUJAgyA/UfWFJb
	 LmjAMsVsMSd/H2WBk+5xS3o5lJCuOGAR5A/WloceDu2RFnGWq+e9XVCmAQ8GU7ilT4meG
	 Xg/5xyNEV2/2V67hpG/G+rBBmufsw4xG+n5otICwaG+yCIANEJg1NhRfu6erYFli6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mkmm89n3;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571DF606A32D
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 19:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mkmm89n3
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862adf80a1eso1774104a34.2
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 11:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412096; x=1797016896; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
        b=mkmm89n3CjunXUvWl7kLTLRfvctf2ZRe7N/vrEXpdgkTkvwnV4Vo7Spj58DjuGBx57
         oX4rTUWbwDsv8JAd2aYVs/F8q+z+iZO+IjFybJLRBVpRXOWLSEsCoMyV3RFx7AxR1YSI
         iPYR1Pn3MM0kMKaM/Ysbpj+hVUkyvJboMq7ZPz8G+2BTleBrfcEfn1rmP5PPeZw4JHO9
         8s5npxSEs8cgp24kkdXirYkcFlHp/0vhtEJNTK/5EqSG8W7G+oEb+wedy0V/ilgxdl2k
         73C6rE3spG83R3/mgeJm2u/vQ+ebXWzUfqvpVamBTwYMc6P9t6FOX6xsBisOL//7f0+X
         J6Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412096; x=1797016896;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
        b=k1CEn/JyyJ43qQlaGPe5xDhMqfKX6VId3yHRV3WqlmMtTaoBK+I9pExs4Q5gp3c2/7
         gV3sfhWJ3aqSU3Gv7+CwKN5OcYzFU/0hWV5r0Qi6XDXwfNRHCYOhQMfezp7XF9i9erJ2
         sGIdCu6bxvFMrBcyheDaknCLQUBTB645lxODPHYPXWpDWXjlKSGp9VjHbmqfULyfi5wA
         N7ZUmNETHm0dOfBe/GuXeCp9bRz1U3/xO/d/w1X4Xi9qAr9z2NL4JmLTgofT06+7JhZ2
         vwv5QsXNUBgu1+nA7SnzFCx5YnnOw25nlNGek01FDvfiQRZLdeTgBmOuy/VYf1pXofLZ
         eaSA==
X-Forwarded-Encrypted: i=1; AL+hErFW8dBPb2yVY6sURB5EIvU4FyKuk6+zbFdJhNmIA9nSrE/s5LEB5tldH6zexSER2SLo0Acb@lists.linux.dev
X-Gm-Message-State: APuU4Z8MoHaS0qxuC6oyn6pVfG/srDeHVTJVDoxc0vPoVTo7UyMfRmQ+
	v8hZwq0U29z9U6qgakuDi4EpGSQYirYX1ehmZEm+Aj5APxN4URsddYF4MwVjVTwZNzsRt+DsQfU
	i7NgR0S6oevsrQNa0qoehZvoP9w==
X-Received: from ioi21-n2.prod.google.com ([2002:a05:6602:c655:20b0:9ea:45c1:e7a2])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a288:20b0:71b:7bb4:bb70 with SMTP id 006d021491bc7-71bf21b04b3mr1949610eaf.68.1796412095992;
 Fri, 04 Dec 2026 11:21:35 -0800 (PST)
Date: Fri, 4 Dec 2026 11:21:35 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMSso1I_5TrXvpe@google.com>
Subject: Re: [PATCH 02/11] clk: lmk04832: Assign .num before accessing .hws
From: Justin Stitt <justinstitt@google.com>
To: Ben Cressey <ben@cressey.dev>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

Hi, 

On Thu, Dec 03, 2026 at 04:15:40PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> lmk04832_register_clkout() fills it before lmk04832_probe() sets num.
> The count is still zero with Clang 20 and 21, where devm_kzalloc_flex()
> does not set it, and on v6.6 to v7.3, which use devm_kzalloc(). With
> __counted_by enabled, CONFIG_UBSAN_BOUNDS reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-lmk04832.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/clk-lmk04832.c b/drivers/clk/clk-lmk04832.c
> index e6e771e8eb145..ad66cf097b9ba 100644
> --- a/drivers/clk/clk-lmk04832.c
> +++ b/drivers/clk/clk-lmk04832.c
> @@ -1435,6 +1435,8 @@ static int lmk04832_probe(struct spi_device *spi)
>  		return ret;
>  	}
>  
> +	lmk->clk_data->num = info->num_channels;
> +
>  	device_property_read_u32(lmk->dev, "ti,vco-hz", &lmk->vco_rate);
>  
>  	lmk->sysref_ddly = 8;
> @@ -1530,7 +1532,6 @@ static int lmk04832_probe(struct spi_device *spi)
>  		}
>  	}
>  
> -	lmk->clk_data->num = info->num_channels;
>  	ret = devm_of_clk_add_hw_provider(lmk->dev, of_clk_hw_onecell_get,
>  					  lmk->clk_data);
>  	if (ret) {
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
