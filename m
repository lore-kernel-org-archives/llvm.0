Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518000;
	b=HJ4gJ0E9WcDzt2P5uCDqIx/Xl2ba7FDKjE8gbLCseEMNd8k6QpMkCUe8OvE+DltsuBPU
	 fGwL126FraI9jYP6Zn+e821zsO8vszJ2E/8ICXBwT5KxG42V5p1i+MzdeRHAbfs3sE3uq
	 auUuX4y8Rh81SQV0+F/UOJfzEBrk1t12zVCDdSBbC2vuzkHJPHVaAM4dLI/cmh1QcdaIA
	 4DA8T9dAw9cW89f2leBb83Oq2L5rO7IbjPlJ02Mc52tM43arh82qIdsBTcxzidcwxim2M
	 z4TvJE2MelJW9NeNmi6RMn3UEv396P1P75Twh99WQytPezfq3qbB95DHd8VmuapIeJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U+ko7+SUA+WW9k/OWk6/uDJHAk/n4NXugEYum57spzk=;
	b=Rlj8NQXuJalqwOBOFbGn5pszyrYH+gMRVWRGYf74l8u/mHY5jrsT/AkJV1fnemDFcn28
	 oPo0k9gAEtZniYl9hEAMZUEVBgYiXwrmKSdtsCMZT2T4y1ZHurVSZHc4Y1wkPhMhWZALb
	 qbQmLeUli+xM973Rqmv/k3wzi4P3gfZygeTONnq87j+fuUqCrTkk5En5IA5xgKW3rqqnU
	 EcEBrHM6LL83VddS9kM3k+HO76/wElx9+sSlnkU6Fcx/MEnU7BLe4UYm1cPm1LBmLRESk
	 a0EYTvYvb7D7nR+T9ffVRN70W0KZaWR2A4/F15I/dIAAacdBbNSvxjYNlsblpijWcqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZE7jb9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E49606A31D;
	Thu, 17 Dec 2026 14:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZE7jb9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568FD1F00936;
	Thu, 17 Dec 2026 14:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517999;
	bh=U+ko7+SUA+WW9k/OWk6/uDJHAk/n4NXugEYum57spzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AZE7jb9mE6jVGUg+MhxA3hf4Bkqj5+RbXb1T51jeggAfFiufTPIIdKCTSYxyOPN5F
	 FysSPfKjShwIODpO3JBiGJwFvIe1nL3k/97P7l3kdf3P4mB+NIO8TUaBQdKGHG0lM8
	 B0xVGA9HGsUQ69PDASPP/4JY24d65MG3R5Aj0hcSOlbAz4v60QD1kfkgduClFS+HOS
	 KwXcRte8DFN27LNaPpd81YfqRuE316MLZiSo8HiBOJ2+OHX9Q/gT+h8NIWrkVhKuk5
	 6GdBpbLDZUi/iGGbd/QQWxuBkFrG4EEcHb3ogFl0TUX747ozvYDUPdr5SGwihtwdvd
	 gFu7/AnbPoKXw==
Date: Thu, 17 Dec 2026 08:33:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, joel@jms.id.au,
	ryan_chen@aspeedtech.com, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, andrew@codeconstruct.com.au,
	srini@kernel.org, linux-aspeed@lists.ozlabs.org,
	billy_tsai@aspeedtech.com, ndesaulniers@google.com,
	morbo@google.com, nathan@kernel.org, krzk+dt@kernel.org,
	justinstitt@google.com, llvm@lists.linux.dev,
	devicetree@vger.kernel.org, neal_liu@aspeedtech.com
Subject: Re: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM
 provider
Message-ID: <179751799741.72688.8402936282395252045.robh@kernel.org>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
 <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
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
In-Reply-To: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>


On Fri, 11 Dec 2026 07:52:26 +0530, Prasanth Kumar Padarthi wrote:
> The AST2600 secure boot controller also provides access to its OTP data
> region. Reference the NVMEM provider schema and use unevaluatedProperties
> so common NVMEM properties are accepted while unknown properties remain
> rejected. Cell offsets address OTP data rather than controller registers.
> 
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
> Validation: dt-doc-validate and the selected dt_binding_check target passed.
> The binding target used dtschema 2026.4 with a local diagnostic lookup fix
> for trailing # in schema IDs. No validation rules were disabled. Two
> unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
> The valid example passed, and an unknown-property negative control failed
> as expected.
> 
>  .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

