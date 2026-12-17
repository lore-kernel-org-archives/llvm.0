Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488920;
	b=Ex/++sL1RRbigfgh0Rkc++GUEgp4zWYGaa+a4bBq1Le+5CPySfOWjlxJPtWKE6XazwXd
	 ChLrv1MtEdj0+xWqb0V09sIm1C8S/NNU+SrMMVZSNYiZeVex9NT0j2edluhpXaLoGHFnH
	 rJi2hMvNojjaohlOwCh+73OEAZrHHocAanEfVvdrwxmD61CiWBAv2KYi2nwEK7GH2wiX4
	 5PC1QUtiYD4ChLtMiqHGiAAXKSB7HKnyxJFp5QkJnnfnrmW6Kfr6PmpPo/hqgK4oT5A/F
	 IHwb+FYyxFjwm9qIzwR6Gqkmlm8DomvnH/ggzwAKlr1KFAoY2PMwT1nKMIEvYZfZ55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488920;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=uCTRtZEzkI+c7kHpf2MdYKbEYtyk5s4UDkYcx48Vc34=;
	b=uXf7279LmMrgX1zwvbR7hGZe6MeJM2N9qgVeK1n9UVHDRH0oXB+34IG2fq0gKfeCLKUt
	 gBYrfaTG65NS7ZkswuSqjuXdJoz+azcK8Mt2RMf447ukP0umCFxFYD6KMGPfio3OORrtR
	 eE0c3CGoH9UVKjBbNSOzCW7ORsZ31S5xFia9hrSXeDgftoctpB5G6BKU+Hq0B7PyBVNSd
	 ucHOchwRgRS2ayWu8sO32bfJYVyUl2VJZkbfQ0gLTq0RsDCvlo3c0QzrKgZJB3aU4Rpf0
	 hY3i16bk4FPAcoBQlpo9FA3PzNqrkyf6wtnAE4JMftiGNWQqJIYSJ0GbI3nXibEHA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZ69Q5Zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98BF606A691;
	Thu, 17 Dec 2026 06:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZ69Q5Zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90E11F01564;
	Thu, 17 Dec 2026 06:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797488920;
	bh=uCTRtZEzkI+c7kHpf2MdYKbEYtyk5s4UDkYcx48Vc34=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=LZ69Q5Zi9GdxlEUTKJVr1bO9V5c3MP0FSrKYqyx35y1/xZnKbBsf4LS6a8e271orC
	 JoAIrNEuIe1FaZwBm9COKxpadL301XzG73EfzQgOU0YZJ86ZnZdwi061ESQVh5tAPO
	 8WnMBl15WPjGlU965mPP8HXOg4SJmTX9iq95LHWtQL6Ty5hegVELZUoN22tuFX8eUJ
	 fnqqrTPkNLk1FAewcL8E8LotHG5YKJku0PZzrcr5BjWaYPKQwbtqhNgg1Zp1wgytAE
	 HAICxqFYuFHWPBlCOz251bzoicDXLvtABqYfMNIk5q5KsUWn6uGiCjOdb8aJHMQv6L
	 Nm5gyynBE2oEQ==
Message-ID: <8160c37a-6956-4bc7-9336-ae361a3ebde7@kernel.org>
Date: Thu, 17 Dec 2026 07:28:30 +0100
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] dt-bindings: soc: mediatek: add MMDVFS binding
To: =?UTF-8?B?RWNobyBaaGFuZyAo5byg546JKQ==?= <Echo.Zhang@mediatek.com>,
 "robh@kernel.org" <robh@kernel.org>,
 "justinstitt@google.com" <justinstitt@google.com>,
 "llvm@lists.linux.dev" <llvm@lists.linux.dev>,
 =?UTF-8?B?TWluZy1GYW4gQ2hlbiAo6Zmz5piO5rGOKQ==?=
 <Ming-Fan.Chen@mediatek.com>, =?UTF-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?=
 <Kyrie.Wu@mediatek.com>,
 "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "nathan@kernel.org" <nathan@kernel.org>,
 "bmasney+clk@redhat.com" <bmasney+clk@redhat.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 "jbrunet+clk@baylibre.com" <jbrunet+clk@baylibre.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "morbo@google.com" <morbo@google.com>,
 "ndesaulniers@google.com" <ndesaulniers@google.com>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
 "sboyd@kernel.org" <sboyd@kernel.org>,
 "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
 <20261125060037.649659-3-echo.zhang@mediatek.com>
 <22b88487-6445-4fe1-ab96-d46b303b7f9b@kernel.org>
 <6d7ad59dde9c3db5145d6396f7bfc0546502ebb8.camel@mediatek.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzk@kernel.org>
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <6d7ad59dde9c3db5145d6396f7bfc0546502ebb8.camel@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17/12/2026 03:40, Echo Zhang (张玉) wrote:
> On 三, 2026-11-25 at 11:58 +0100, Krzysztof Kozlowski wrote:
>>
>>
>> Best regards,
>> Krzysztof
> 
> Hi Krzysztof,
> 
> Thank you for the review. We understand your concern that the
> mmdvfs-mux node in v1 appears to exist only to instantiate a Linux
> driver. We would like to clarify the hardware function that we
> intend this node to represent.
> 
> On MT8196, MMDVFS uses the DVFSRC voter function within the shared
> MM HWV register block. This function submits multimedia performance
> votes, while other functions in the same block handle clock gating.
> The proposed node is intended to represent this DVFSRC voter
> function, rather than a separate MMIO block.
> 
> For example, the MDP channel uses SET/CLR offsets 0x118/0x11c.
> Bits 0-6 encode its performance vote, while bit 7 is used for the
> clock gate vote. A performance change triggers UPDATE at offset
> 0x240, bit 20, and checks completion at offset 0x2c8c.
> 
> We would like to retain a dedicated node for this hardware function.
> The MM HWV node would remain the owner of the shared register
> resource. We will document the voter fields, update sequence, and
> coordination with the other HWV users. We recognize that these
> hardware relationships must justify the separate node; simply
> renaming the existing node would not address your concern.
> 
> The HWV phandle provides access to the shared voting registers.
> It does not describe an input clock or replace the standard clocks
> relationship used by consumers.
> 
> We would also like to retain the CCF request-clock interface.
> Multimedia consumers use clk_set_rate() to express their workload
> requirements in Hz. Each exposed request clock maintains a separate
> request, and MMDVFS submits the highest required level for users
> sharing a mux. For example, VENC, JPEG decoding and JPEG encoding
> can submit separate requests for the same VEN mux.
> 
> These virtual clocks represent frequency requirements, rather than
> additional physical muxes or gates. Their reported rates represent
> the rounded requests; the resulting hardware frequency can also
> depend on other voters.
> 
> For additional context, a newer MediaTek platform already has a
> dedicated DVFSRC hardware block for multimedia performance voting.
> We intend to retain the same CCF consumer interface while describing
> each platform's actual hardware resources. That platform is outside
> this MT8196 series, and its dedicated block does not by itself
> justify a separate node on MT8196.
> 
> For v2, we will revise the binding to describe the MT8196 DVFSRC
> voter function and shared resource ownership explicitly, use a
> generic node name, and include a real consumer example. We will
> also rework the OPP description and explain the authoritative
> Hz-to-level mapping, rather than carry forward the private
> mux-opp-tables property unchanged.
> 
> We will simplify the common/SoC schema organization, remove
> unnecessary select blocks, and keep the example focused on the
> function being described and its consumer.
> 
> Would a dedicated node representing this DVFSRC voter function be
> acceptable with these hardware relationships explicitly described?
> 

Feels like you pasted here LLM output as reply. Not interested in
reading LLM text. Same for all other replies. Also you did not even
reply in proper context (same in other emails), so not continuing the
discussion.

Best regards,
Krzysztof
