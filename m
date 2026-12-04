Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411838;
	b=UnmX8Nqq98RPnKwoOc3i1itvqibqjmCG9DLWHfPxVczeIgGV4omBEGbAfu7coqQFDn07
	 6ERPR9w0j29UvqRATDSXxkJrdOCLKyHICJgh8GGkwN/9MvL/5f6RQux4EJafd7Uorb7Rk
	 JBBkM6B54OolVXzaWt62p+JSDDZfOXgf9go7MMjFDuZY8fnKeI0igXzn89bL2fTasVUKS
	 DZZP+pNxeXw0zQHaAZ9TmXU4JXYMwrXoc2j1QRBWkhqnbyp3b3/MLCsZeiZyOrb2VVKws
	 +/k3H/oNeig8X9QGTezsxSRA30/skhg/pTXuAu5OFhCDNALIdzO+jJL7SyhLBybDxVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
	b=A0fYampaDdfBHTQMWt8Hlcrq/fNDgvA9odLh/qVFq0qzQFBI4STU/45WyfXyUew6bGeg
	 29+TKHS9eQ+uMBtxcLSQn3Q6QK0HL/m+/i6P0ypyVLkVah0ZpawwAizv1UL3KSJJDFsZY
	 yb7dTfxvdG8gl3pCLKeF/NCWeDqZ9bJQmprrPr7f/4hh4jE0RjLrzqZF+SegA78m+jJ8W
	 +l9SU+GpYhJafC3C+869ISTWfNf8uC0FzUo73ZOlOJqi6TiCWnRPiUhNAjMswoQIWaYVs
	 d/oWmr1wrI9FH4+BwwcP/5EUiMDoVwUP4GcdaGxLbZLUV8ER2GRZOgXU2e0Tz44fvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QkoixVlR;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A841D606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 19:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A841D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QkoixVlR
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-7044b48537dso1167398eaf.2
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 11:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411836; x=1797016636; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=QkoixVlRXsYeKqLsZ96yKsiqNkSDJeHUg0N2CK//XWHVBBEMniJWBcl4nJZxTPubic
         xuYlzfTdaUBwmDtm6SuB1WwLkXAVCP6T3j2ptcuS5RjCpol0yZhVEMMzYPo9s0in+Huz
         QqyR/2AjsV2ON/zI9j3e3UUWnPXPcsfz191CZi1+qRZT02gZP8khBFdue2fFTfRzP5A4
         hUCN2voiz0MPcYqeXc2FHA82wBqzvSUc93dl7O+10RzuZGGg1nN7Pt1DgBIBTklcgbC3
         fQ3SqsFYk25tZXZlP63PLYsJZt+2oMTrEqjtjjOilV7aaaThzJ0T7skXI4WeiFxHjPBu
         Zf2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411836; x=1797016636;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=QMY3DeH+02YLzNhaiv3RXMpCOp+e+NY4I/6oreMRn0+Cu8ZCQpKDDxmwvjU6iM4qZv
         jT0GW7kgRJZx0JSxpAUfrKqebYdPdkKvphwg25bpspGmzsJxvArtM7m6SCfQ6kvPBMrT
         zKdqio1xlyaVMUgMWpdC6jqeELMQXzULiYFZ3UXVmFeJk6yoa+2tXDYMBcgunoxib7uP
         2U2rxcRGpb1fz2nxwolwPe83yvgx9xgm1zSv1zCV0e60o5sVNrb3OjEYmbM6zBRq33b3
         p8Xl033uE4H9DxDCQ27REybinccFDBbQwPR4WQQdHin0FgrlhHl94i6cc911kWTLjn2l
         si5Q==
X-Forwarded-Encrypted: i=1; AL+hErEkr1EYp1txram98VTOOeSUsfwYQRV+JbuXoSyFQ9Dx3rgwqA2TFq96Hd6a2yIl/qwi39ZN@lists.linux.dev
X-Gm-Message-State: APuU4Z8nZRIHMG3SskxKrwXiO7XBtmLoon6icWcl1yANapnPE3x4aXJF
	LsRRAe77mlawikiZDUqA44cIPWUGy+xnpmFmMAQNPfva/R7QR9o4y4e8EoQhd1dl1V9mNkp4Txd
	f42RwAW8rSlyV3dUp7LzJwNAUhA==
X-Received: from jabdy34.prod.google.com ([2002:a05:6638:1d62:b0:61c:b9e6:7e1d])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c85:b0:71b:8a74:fc20 with SMTP id 006d021491bc7-71bf2063655mr2902120eaf.39.1796411836320;
 Fri, 04 Dec 2026 11:17:16 -0800 (PST)
Date: Fri, 4 Dec 2026 11:17:15 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMRndsHnLlBs-le@google.com>
Subject: Re: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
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
	Changhuang Liang <changhuang.liang@starfivetech.com>
Content-Type: text/plain; charset="us-ascii"

Hi,

On Thu, Dec 03, 2026 at 04:15:39PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
> fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
> leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/anlogic/cru_dr1.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
> index 478a52d5fa36c..b4ab385455e8b 100644
> --- a/drivers/clk/anlogic/cru_dr1.c
> +++ b/drivers/clk/anlogic/cru_dr1.c
> @@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  	if (!priv)
>  		return -ENOMEM;
>  
> +	priv->num = nr_clks;
> +
>  	for (i = 0; i < nr_clks; i++) {
>  		const struct cru_clk *clk = &clks[i];
>  
> @@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  		priv->hws[i] = clk->hw;
>  	}
>  
> -	priv->num = nr_clks;
> -
>  	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
>  	if (ret)
>  		dev_err(dev, "failed to add clock hardware provider\n");
> 
> -- 
> 2.56.0
> 


Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
