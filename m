Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412589;
	b=iMfex17CGaBNc+jc3GrYQlctrL4HLpJ8DJc03ZuQKGdnBhlT1Ocjb0D6pbFOLRndH0Ba
	 wnTOm4+rKNw15VgWTHdIlVQOP4/WoE3h/Dl+Aiz+WWgoTkrdAmHSwF34Zn5jM/0WHlg9s
	 6jtkFmydQkBq6MIB7unlNqIyiuazre56ms5A8SklBbD7fV/OHf68y7L/8U4bV5N5kgZjl
	 hEgO1Chq+zlGeHYuHNH6k8Qok73dwaZmDC2dNy6a6RY5ZS8uO4x9bbLEvEeFnyiGcKwGz
	 q0r2dYaXB91lPPSWtCRMnBIkh/n46eKPFCyWEGxIrCv4pFYHIxVjedoqzSlDg270cNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
	b=1UJn3OnNC3nGPdeaWR9LVTwJXennuNJh4G7/ZvAVlitJwSd1PJ0eeCZsu9TNhag0e8f2
	 xa2vUu2aBA0dMqtTLI9aHtsOxgT8oU7dEjJ66HIPxvRr6iSKhSEp7Ovx3Nf8y71pVs+ww
	 8BE4quvbEcAqHjLNfz9D9WZIlAFhdWmH0ATJbgLjw14A9sS3IwbmqcwdBd/0kLcEFHg4h
	 lxIXflIKa7r1uuT20ho5cmSu2I5NSBKJzs4t7LYbfD/CYWnH/CyqYb+omPI/SvHk1yfcD
	 1fiVHotcFHw2ynRFgTPVSEWjxkZZhaVTdPZQ/4z/DQbNcpIjTeIf9GGwTuhsaXKZBBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oRKQ1veZ;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FE0606A322
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 19:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--justinstitt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oRKQ1veZ
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4a41f46d629so1762833b6e.3
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 11:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412588; x=1797017388; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
        b=oRKQ1veZfJgLWa5IiME+Vxayg8uFdOC5mjWEx+GB0Q0UPmZH69wmFmAVSZVdRnyjT3
         XxUzs9o1bYsJsMF+iLw47zavBJhwZoTe9KQPiR165viYOIAOuQp/S7ZtmOfE/4/ML6l/
         nooNBciSbKD3dshqkrxNfoaKQGrXtGEb445D8CbchMbxR+S3hvC2y7lQ0pz+/sbDSgfW
         5scjgx7Xfa5LuYxjEgrAN1KrpdFY1AHUNGCxdvW+xc53hiI5RYsuVTnuCGwiW+tIhEb7
         N7W3s7KNvduRitPQeiq/2Zgs/3OxrAMg4/tT1/gwbQrbhqlcpSjJgtrwnTMkp3e7SPam
         25YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412588; x=1797017388;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
        b=WhaXC/acRszah42L+0Ldd+cozxPJ/wyB6Vuy1KjmXDIzfZ6JprTJDtDtagDsUM514k
         N+GH8CKYg5RyjaVXf9idf9ydSL3TBZYoBgRGKbmSg+MoYZ6r1dPTqmRbhpKKXTbNpBXI
         HPNDY21/44rpE0fCf1+09rxn28XMXIO10TPcC0g10o/0a3Sk8F6FMg9zEXcCoW2NWFRY
         Q45ebvG7Mv/YHCd3x6llzBhCbGyzAY6RwU2/Z72LwW1VBRS9A/4qIyDk9F0UsIYRxON6
         swjw5TrH60XdmfiAXvUwua1MT9u9YNJ9+RMF9d809mTPhO2yRtRHMBb0hqqzMMM4KeMM
         Wcew==
X-Forwarded-Encrypted: i=1; AL+hErFw8vKd0fyxyCF+QjK4TjN0kE4rY+bqVPVvaGGQ5ZoNneHgrJra/z6MHkCHnNrHvBbrR+jL@lists.linux.dev
X-Gm-Message-State: APuU4Z9Scf+TVRidYl+NkeANxCFEaVoxfzTBPHD8gUT200NOnHHjVJ+u
	ISy8Gh0q/69h/G61d2Hm2K4QbBakkCnfYxzP35rN6f3QXTy1VQNjIX/bLOev2w09ulvDHmkrGdO
	mOyZEQqaLHzNlO+ZwCeLaZeXGxA==
X-Received: from oatk25-n1.prod.google.com ([2002:a05:687c:4399:10b0:4ad:6687:8fcc])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14c6:b0:4d6:9153:2965 with SMTP id 5614622812f47-57f208b1526mr3399730b6e.54.1796412587956;
 Fri, 04 Dec 2026 11:29:47 -0800 (PST)
Date: Fri, 4 Dec 2026 11:29:47 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMUomiW0otC7uga@google.com>
Subject: Re: [PATCH 06/11] clk: clocking-wizard: Assign .num before accessing .hws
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

On Thu, Dec 03, 2026 at 04:15:44PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> clk_wzrd_register_output_clocks() fills it before clk_wzrd_probe() sets
> num. The count is still zero with Clang 20 and 21, where
> devm_kzalloc_flex() does not set it, and on v6.13 to v7.3, which use
> devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
> probe. Nodes with xlnx,static-config do not reach this code.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: bb487924b161 ("clk: clocking-wizard: use newer clk_hw API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> index 9f8830b40122a..d1e9b11da2011 100644
> --- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> +++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> @@ -1302,6 +1302,7 @@ static int clk_wzrd_probe(struct platform_device *pdev)
>  				     nr_outputs);
>  	if (!clk_wzrd)
>  		return -ENOMEM;
> +	clk_wzrd->clk_data.num = nr_outputs;
>  	platform_set_drvdata(pdev, clk_wzrd);
>  
>  	clk_wzrd->base = devm_platform_ioremap_resource(pdev, 0);
> @@ -1337,7 +1338,6 @@ static int clk_wzrd_probe(struct platform_device *pdev)
>  		if (ret)
>  			return ret;
>  
> -		clk_wzrd->clk_data.num = nr_outputs;
>  		ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
>  						  &clk_wzrd->clk_data);
>  		if (ret) {
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin
