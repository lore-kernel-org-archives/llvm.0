Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412636;
	b=4p26wWMQfuu8sMR3I3sKGphBl8HQNN+O8ydD9AHfr7lt6BZsKqw2KVJDT/x/Br7wW/L/
	 AU769tKmyuEJU/czPsxMKXcRjUKul0R5O6z8CcNEqTiPLmrI7/+WvYFkXQUl9oYymgC0r
	 CuKYVWi3u/EqzpYXZeuKPOTDnZujiEuQ8wlLEEfYPijuBDxBqkfQoZaecXC58mHNYnLWT
	 XMwVkcJgrsz0tXmUtK8o1GYkSTZNPBMcc48kXQiqFr3Jd4SlVsmwKEMrNnaC117L1tNyf
	 Uou7WucTlJnawaktjZbbvNtUMREtiPWxIMegTrsjRUJ01RKJBh0xtnLm9k6bkiiHeZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=puqzQgW7tX/RZxAVf+l7zu5bTZEqp1CKu/YwQed2Y/M=;
	b=jFnD6DXgOv0jOdlsj12ML3Tta5t1tL3zbaoDOW8D23ghk/WKpGLBjV62wik8mfXTdYNZ
	 82b/3uYkKvzbGAaI4wouMCuaz4w++ghJ3yDUS3WVTOgJC+355Z38rXlYhwQHBw+MFfrk9
	 9AIbrBYEMadYJAyZmYIVS5JSEUqQ8S28/FED3mDKMeQ2+bs/vjien01T+M8BefX/SFoMB
	 Amzdmmf8VjNVf6mMdAtv2c7j2odc0GcHe1WE99/8gYSYak022Y7MoD5rc8+a8sYKdWzDE
	 BeBYg2Zigv9HICaq7ob5+3ioQmlnk2LPkq86+01BELUjvbEPp+TKRMATw82yYCgypsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lKhnglVF;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390E6606A32F
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 19:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 390E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lKhnglVF
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71aca016fdcso1752213eaf.0
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 11:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412635; x=1797017435; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puqzQgW7tX/RZxAVf+l7zu5bTZEqp1CKu/YwQed2Y/M=;
        b=lKhnglVFsUCZdgAqu1H2udUzm2iq2bnfQbtk/Lf40pOxQ/VMl3quQevihUIB1AWSND
         sTQrmXzMEYddXPzGpqyOU9/lCg9D4yDafpL9WY9w7svScBZJ2+95IyPI6CMlU4Wjzgym
         hDBDZOGo46dQ3YthJM78ZtE6YswY6RC/0HNDCro9NJLxvCwvABPHpiJba+aDoFwZqUby
         PIlajreYAQ/A+muQludIFQgeEakjITQB3O2HWv6a602s9jAX04gjfO70nQZsc6UsM+AU
         j0RUkp3M0CJfbSzJe8uFtt3RgoIZGfaE4vs0fMlNXSIut5twOmNVUmHO78WfRkVG4BXJ
         z8kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412635; x=1797017435;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puqzQgW7tX/RZxAVf+l7zu5bTZEqp1CKu/YwQed2Y/M=;
        b=Y5Q/RYekCPMOwBv0Scj/eYbP/0V3OvqLrzlWMMHfIL6cbVVO+b29SH8mvFCxj5hGoy
         6fLq7r0KWlkVUt/GXj1hF7GDJeZ82Sq5qar8+ouDCypIUhQ4Nl9dv/VglCaPT1AEdrqG
         z9Dm2vqf/5PKzej1ujeH6G5TaAG0/dVCQAPFtflVPvAG1uTX3DWYrsvdAjlxxRFoaS1e
         hLGge4cCYWsnwj2sauP8NKTLUzCflEELir25wyh4xWwKuv0LZo8Rp8N8uY2SHP774num
         pGcFbasCI7Gke1kbT1DcD7HW8LAN2URRWHOkt8obzG7RKqHU7M3K+NNZbjDnDCwaQSPF
         eImA==
X-Forwarded-Encrypted: i=1; AL+hErHvDvKJM6J5TI7IxX0H28OGeQkkmTg1HVOhTWDlka/DKB8b6fzujkzyLAkJc8hlXBDATcV1@lists.linux.dev
X-Gm-Message-State: APuU4Z/SwuhK7UNsoe4LwGcEwQhR08urOhoA5M3DE5OOzqsaGAgJPocY
	kNPi1ClpahHzzK2KpkFXdp6xtEtOZ10i9tUimQBHoDmO8DqAN8nhxkclE47r9XftEmnblPo3I2e
	ocftstncHV9TB4iG9ApD61HXWdQ==
X-Received: from iofl6-n1.prod.google.com ([2002:a05:6602:8386:10b0:9e8:9d0f:5a50])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1691:b0:6df:d73a:1267 with SMTP id 006d021491bc7-71bf2087f58mr2553913eaf.40.1796412634909;
 Fri, 04 Dec 2026 11:30:34 -0800 (PST)
Date: Fri, 4 Dec 2026 11:30:34 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-7-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-7-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMUzpukUU2AR6zw@google.com>
Subject: Re: [PATCH 07/11] clk: clps711x: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:45PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but clps711x_clk_init_dt()
> fills it before it sets num. The count is still zero with Clang 20 and
> 21, where kzalloc_flex() does not set it, and on v6.6 to v6.19, which
> use kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during boot.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-clps711x.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/clk-clps711x.c b/drivers/clk/clk-clps711x.c
> index 27a57a9b3cb34..e2185b3daac99 100644
> --- a/drivers/clk/clk-clps711x.c
> +++ b/drivers/clk/clk-clps711x.c
> @@ -57,6 +57,7 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
>  				    CLPS711X_CLK_MAX);
>  	BUG_ON(!clps711x_clk);
>  
> +	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
>  	spin_lock_init(&clps711x_clk->lock);
>  
>  	/* Read PLL multiplier value and sanity check */
> @@ -139,7 +140,6 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
>  			pr_err("clk %i: register failed with %ld\n",
>  			       tmp, PTR_ERR(clps711x_clk->clk_data.hws[tmp]));
>  
> -	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
>  	of_clk_add_hw_provider(np, of_clk_hw_onecell_get,
>  			       &clps711x_clk->clk_data);
>  }
> 
> -- 
> 2.56.0
>

Reviewed-by: Justin Stitt <justinstitt@google.com>kjA

Justin

