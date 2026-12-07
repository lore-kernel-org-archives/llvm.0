Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677669;
	b=QhKB3HpDSah6l1EjSqHk0ztl2JNziAtI8vtseOd9D4dZfGX3oDIpySXDXR4dehxIYxHG
	 5TxELtDV/vzKptoK9NjRfPz/cyGv/XHpcjbFhJdVbPun7yW7GCeyybdltcC0zb2nRnLzH
	 3d2u2sumOP5LNyy6bsgpfE+eJyjYKccfuC11EFsmu42bThx9AycX9otKuZ41r+kt4bzzv
	 o8qN8E5JS8dZbi8gnLji6Jzc1ylERxmd2CJrPtd7C60Og577zppvPfn+OnSauU4OQ+I0V
	 PbWfuUCMABnQ1leUENFLVTWGFwfOTLG1F2/th1jl3Yws8acy/Z5WMb9DBLr2lldAH5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677669;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date:Message-Id:In-Reply-To:
	 References;
	bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=;
	b=btdKNzy/HUsWQQ6em7zXGRDM/bpqDgjz6bnHaC2SvXmQ8OBoUhSXw3eFUM2CgmE0QLJK
	 NkbmHemC3QGyxIxNbHspBcgl2OZ7YqvmK/MJBZHQs4K+sBbet2DHRPbJv1sov1sQPeA6f
	 iVDc0K9rXf9On0ZlXqNRFs1wZfQAwoTOLz/ChOqu0UtPWGMv1SKtdH9sL80sy6/3NNhHt
	 qr/A9hgr+hwd8dBKCv9Fpl8nvV6pCO44B1tvr77V+cY/Vl3g6YVm61thZYtZreyMca+/g
	 t/z5N1dwQudz3xBqgHkGaqSGbzPo+vsqvUWZHyOIc6cEI6b69ryAKdCOL/SxEoix+4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hZ1dvjIZ;
	arc=none smtp.remote-ip=91.218.175.42
Received: from mta0.migadu.com (out-42.mta0.migadu.com [91.218.175.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66559606A31D
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 21:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66559606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=hZ1dvjIZ
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796677666; v=1; x=1797282466;
 b=hZ1dvjIZfUM75SIvHDNOM2HUf+MR9HFUys+DxUqOmP4JzlPwrdDdDR1Xe5qBZFUB8SDI6bwK
 QNubWCY2VkF58Nox3Lba9fXKzsdWdVQ25N1xWl73WRoyQDohINlBSI8gszMzn1NapgTvMWFE9/A
 dLW3bJqusM65HultkrDfgh3mmBRSHbkKx5UO5r86QRXhMQAVps2ack8ix05BIJRlyUWG6t49BZ9
 a+srf1ReUHLPAL6fySgntwZzEB/TwxN2ylyTZSruZtuwtKQdgP/5UTgkRKUg9Y0H42THLGBM1G5
 3Wk71xXvQoZjYKTtzpsFWB1DvITVAqzR9O/K3xyryHsiw==
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fc18894c4aee3ff8;
	Mon, 07 Dec 2026 21:07:34 +0000
X-Mizu-Trace-ID: fc18894c4aee3ff8
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
To: Kees Cook <kees@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, linux-riscv@lists.infradead.org, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Subject: Re: [PATCH 00/11] clk: Set __counted_by counts before filling the arrays
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Mon, 07 Dec 2026 13:07:13 -0800
Message-Id: <20261207-re-5fb4b4278814@cressey.dev>
In-Reply-To: <202612041547.9D0124861D@keescook>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
 <202612041547.9D0124861D@keescook>

Hi Kees,

On Fri, Dec 04, 2026 at 03:49:24PM -0800, Kees Cook wrote:
> I was considering moving the Clang version support for counted_by up to
> where counted_by_ref isn't broken, as that would "fix" this too, and be
> "future proof". But it removes coverage for old Clang builds.
>
> I'm fine either way: if the clk patches are tolerable, we can do that.
> I'm just worried there will be more instances of this problem sneaking
> in.

Brian has applied the clk patches, but there is at least one more
instance. I have the same fix for a dmaengine driver, where only Clang
20 and 21 are affected.

Should I send that fix, or would you rather raise the Clang minimum?

Thanks,
Ben
