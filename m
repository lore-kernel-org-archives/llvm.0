Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115176;
	b=a19ypOWksxbHlMw++QNNo6M1kCjSg7lwVWLzUhJy+C4cAhiz5UD21pm9TSLHmRsA8/+I
	 nz5pcJToPayKZPVaOpVstxSqFfPEbZaBBYCQUW+qsfWAssxp5jxBLUPJRT9hlRhI8SvFB
	 uPTON9mV61dfvQGCflOp2whqh08Y8zdtE0ttPP67E0wQS4TjJDSjgoonmh7USdn4EDhhU
	 QisMYwmdE9proqSXaLR2xVKTLGtnXM281nLxsQ8mF9KkGcoTna1Wp8h+8TbalM7jfeYuO
	 VLXvQker1S7AmzOGpcwZrbossRqganP/cst/H1qtnlKFEHBkzptywxi4Cwijy4HXMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115176;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=4WANlCjEnKTCHcsWqX/kEOwAAWHpe6jCtZ9RrhX8V+Y=;
	b=1e3ey1/OUV13ENOJeQafbgzmNwKFsPm1D3s5gr5ZGR95C1sGd1N5XyPneWl9XRS62Xgu
	 4gB1mH23IqgOpfb4Ntt1tSeAp4yLtjU5JPsIf5yxals6v4dNWtuGUpF811RmThkpBw93v
	 /gR4HMiakjLkRiaQqJutZwjWV9R+SZWZKrKh2vfxRWE0Uu2uGdYO46GZ4HWRHRXY5xmrr
	 IR3ZKGTx7PKRSKuYvh07e7uoLbKZPoaKrjmD7olzbCyqcplLY5wf8x/QqBsbXJjniN+qo
	 cU8yvfTWTOuwELQZuMw93gwaK6lNtf4xFl45qRyY40bm2rSO0oA3JghfZfC9O1iI65A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ebqWk3sK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v6Lr5Pfq;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392CC606A320
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 08:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ebqWk3sK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v6Lr5Pfq
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.stl.internal (Postfix) with ESMTP id 2CE8B1D005BC
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 03:52:54 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-01.internal (MEProxy); Tue, 01 Dec 2026 03:52:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796115169;
	 x=1796201569; bh=4WANlCjEnKTCHcsWqX/kEOwAAWHpe6jCtZ9RrhX8V+Y=; b=
	ebqWk3sKSkRaabINri/SujkkQarNqpzCoCzbctlmZLx3r/fPP5hmnn2yVmL+aOfV
	bI+ZLbIW5MI0pJdBh/jBTyIFKNTWLbKJCeWeOiok8JMhzyaFGrnLxfLEunPXFyJz
	/Twl9NIqeZISmSASm8iowQaX0+unZHfnzEHxF0N/0l0Vnn6Rv+gMl9JcURb1ew0U
	rBzc+RM+DxbwLMNKiaKBwcN7UF0wNvWN5c6L4BVYfy6FWp49gY0JTgdOuI34pRnR
	dWMt8VX4jwYm8gJHSxNODC6ibN2npFaxxasaCLN8+CxFVLxSp5RVmUyeHELeuhXF
	Q/CTFWN/3ANZert2Z6AeaQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796115169; x=
	1796201569; bh=4WANlCjEnKTCHcsWqX/kEOwAAWHpe6jCtZ9RrhX8V+Y=; b=v
	6Lr5Pfq2oU+u90MTxVMTlcU28HF4L56upWa0iEHQaJvblpyIvwbArDbY+9wg3tY/
	aBz8ejgGUagR506gtHu25moZdWJ/pSE3vpLNw01tKn5lVXyp8aKOQr6O7ErW9I2E
	B3fxskBIuDt1ss7ZDfXae+Ug6Eo2Gls5Bv/PgQ2roCXermM0nIPYjZOad2My+luL
	RONqu867IpuJ2mznLhRRqwX5CqknWnNZHaja/SPUcNI12goJ6PCeq1JIIa8yEkqY
	4RHZ2EZD1SHJx1aHaoWh8SZPBKLILfU2AhU8zKAjc7C1Q/NIpkqlZmcb39i5pP4k
	im5hY+kiGT52N/4VIodxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796115169; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxsdm1AbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:eujTWh8bNlcUmTaMsf9dPbUaIPDNnw8f1r0G7JGzRFnUnEl
	o9Z0OxchY4tKf6BxHAK7/ZSFdY5va7tomicWek6+NjP0NvcTechpc8kAnArFNy/L
	HVCCRh600Mi6g49VwCVmiKG+EluGWbzQ8J3Zwhky7xubWUxGN+FNxqukJBieW4RJ
	VGnmaGM9kRixBcszAk+V7e4GNZbpa8yKupG//K7sDT1+LQA0vxdI9K95MoDZw4aD
	R5+uC12LRxyd23Mq8riI0DBu4RjyzInFb64SZiv2LcI2pVsK+g/iONWu+3j3UCi2
	PJwu3hrtAeJELI36x3gpeIS3/LdYFdnio0v24EA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ic43uz/mP0Oy9pyrNGk2VcijKkUIhE3nse7Af5/Tv+8=:WN/XLdbHCZ5MUx6hHEQopFSLBS5I1oWrKXzpXyvgbpU=;
X-ME-Sender: <xms:3YoOa-3kvO0uTnq3YDEL64fBKd5edwFGS8fPG5zKrdJOrQXtAqCK6A>
    <xme:3YoOa9yyQI1YfAbiZ-aCiff5Nz_g3-Q2OKdznypWwt2mVrKAvTIq8FU8AoyaXHIQJ
    ef95KVz1vKt79SSusHMBUqZkrLc-piVkP3fUSOVTzE_mz7c5ZWn5zqA>
X-ME-Proxy-Cause: dmFkZTGTxyyHdRqRYL8pOfc0tvA67Cl0rXIWIXYIMutcBqolwj45d09FP+w5/6JcoxanMz
    fgDt/7i7Esh4UX/2v0xTnZbt7oCdJ4m5Hc0OB65y+ZfQ4SV2pNPm/fZhlLJwBvqpWRfqXL
    Hol0gaAIk4LHlv+25cJSufFqUd+3F57fSDsUmfUIzX7l3MT9cI2JxcOY6c/t244GQRqWXn
    cXE0IWRDijDWdkAWYCqLkKPCkouD5OdsReruskO3EY36P4VS9X3vh/DNjR/Pxfi4auCs4C
    6xr1Nxrv247xKNEBqzGhaMitTz7fukL3XQ04UzeVTYmBDWOWAmT5t4R0d4Z/GIG4eRn6Qi
    Se8jkMXe9drn0xJwI5Mwr8hYazGIX0qBsJ3ME+N63rIqP6iTCYHWeuPrXbNaQNQKqI20Gd
    M6de6/NtvqEWFLf5P72nE15lFhl39eMfokPT0UIVINqKoRG0tpI0YxeII35bVAXJ9UZgmR
    cgEHo3bV8A+kvQXU7fsqKPZbueYS3WI0u8eYPaTj72KOy7yN4TgS95RWWIHwR9hgxVbFX1
    bW4tNaw0iH+SwxIc5EERPxElC1rUgdVbuJcmk3L/hzIBEDqB2IL3gLxWGT/zO+4b6b/w1a
    R93nbvYIGGXsoQiGwqr0uBcVuy+Z9jZwyYPE5BYpZ5YsAT1SexItA63e4s0Q
X-ME-Proxy: <xmx:34oOa0rzqFobgLkys6PuehcLZCvMZzJlMdVpZ2iVbj-9wcW1Ne6ecA>
    <xmx:34oOaxupF5mC1xjj0EndEfyEChNw6Z1b6N18PNrRuTue9H9i3uJN1A>
    <xmx:34oOaw5kr8lbKWGy3Hh1xX1rNxEAA9707dHF0ZiRmpVSCXiHDziLmA>
    <xmx:34oOayTiiJ6BkRH1_k00wQJ4tch_C-Be6ikJlN4mu6NLWyFozz0Oww>
    <xmx:4YoOa-Y2d2LEbvtHpRwdrYAy9kTdFuCfuxXV7LJtsG4iPRFURuK7Nlqo>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 597F532A009C; Tue,  1 Dec 2026 03:52:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A_PQNvsJLwyB
Date: Tue, 01 Dec 2026 09:52:24 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Ard Biesheuvel" <ardb+git@google.com>,
 linux-arm-kernel@lists.infradead.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Will Deacon" <will@kernel.org>, llvm@lists.linux.dev,
 "Ard Biesheuvel" <ardb@kernel.org>, "kernel test robot" <lkp@intel.com>
Message-Id: <53bf5606-d884-4148-a80a-a71e49c75578@app.fastmail.com>
In-Reply-To: <20261130175121.1358891-2-ardb+git@google.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 18:51, Ard Biesheuvel wrote:
> From: Ard Biesheuvel <ardb@kernel.org>
>
> LLD occasionally errors out with a mysterious 'assignment to symbol foo
> does not converge', usually with a 16k page size kernel config.
>
> This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
> macro using a preliminary value for _end that is below KIMAGE_VADDR,
> resulting in the difference to become negative. Subsequent passes
> usually recover from this, but not always, hence the config-dependent
> error.
>
> So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
> address is smaller than or equal to the start address. This never
> occurs on the linker passes that matter, but prevents the iterative
> algorithm that LLD implements from diverging.
>
> This reverts commit dc0a08394804 ("arm64: Work around convergence
> issue with LLD linker"), which is superseded by this change.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: 
> https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Hi Ard,

I've successfully tested one known instance of the bug being fixed by
this. I'll keep my randconfig tests running to ensure there are no
remaining corner cases that still run into the same symptom. If you
don't hear back from my by tomorrow:

Tested-by: Arnd Bergmann <arnd@arndb.de>
