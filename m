Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483397;
	b=Tei3DKi8zvq4nZEw3DMTf+Htf55s/z2D8plMKVynH+LNaPQDNrkZmAtrj6313rORB1in
	 RQ4ZbAFYr50ccUdpa64Y7MdejHcvvhAvraRORtJ6DzwILBnGAc9UyClnoYV83BVWGTKyl
	 W8gmiRLdUXcTp2jjtjoVysHked/jpPeM+PbQ4LpAKDcmii61doTlzr77L31MfIfkNeCUJ
	 m+B+EcYlLORMPQUy8HDT1psmAsKpqD9UmeVHjWv15s/LEedTI59v3kgkTFG8OzWNRd4KU
	 ZpQKOUv7knSvfZa6pIMnt8/tT92R3lQgk8/KuxFA0MSDvR25NBX6vWiY0nQEwpFtMEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483397;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Eq3ZYb9D+u1bLS0c3zmoRipBNp/OtkVUp1HB8aqciws=;
	b=Wq9FDLtQs2+FvLWXm/CMfnJYmIiAtXfaaPau3kMCxkSwo8PuPhwm3/mUVd0zf87LuLd4
	 eAs+pgrTKFp1Oz/Tas7Ja5DU+9eLN9EAovbg8vVwcHKTtoLSx797TL6gI0mgd4qyZ8bkQ
	 uFdOoe62UflTccDX6XznrbBHodaTsz3weEwhg6FF/sPyFs4JMjUpYNMJjQmaU0Gf6J8kl
	 o/HZnbgT1qrvEju8WucItcLK87q97DoRVDqq4LZ9FXvX+YfnT3dwogXHph6qgbooWVoi8
	 Nt5/utXjk/P5n1liZNN2MKVM/axLzxN4wb4CoLEYXOZaYjyDO9XGBegMC1ZGlznXnIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CGX7Q6mw;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AAE606A31D
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 04:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CGX7Q6mw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797483394;
	bh=HoR7JkDy02cWSYSw1mCykR4np3mZK5W16KIYHghZXug=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=CGX7Q6mwvsgksB8Wkpsqxvc7bLrYONp1tDBRfVHOziAwxywP8sk4GJfKwXERmQ8o0
	 lnPO55A73jBYDhNmooE0wz5D4kKiEidGwOS0+jDadkvQct5RO7jw9ZS5h7cLXtIB63
	 O5GRubhpQBe7ElOYd1oiz9P5wDpcAAs1TW83vceXuKflm3Zwlw4Jo0BuIUQASRGULI
	 1TQCUC9QN6euDfX5rbDlnTRvlLn+LEgmSPt0K4dKC5Cl3YeNkgh8cwKzTeQbvTLebN
	 OLFJatwrMerrPfJGQBC5/qtSDh4bZ0nXkOKKuMwR1MhAK5hGk0i/89lmxHbSzq3yjp
	 8UN3fJstvn2bw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id AFCD817E0549;
	Thu, 17 Dec 2026 05:56:33 +0100 (CET)
Message-ID: <aec74d0f-86a8-440c-a087-4d972f9e5b47@collabora.com>
Date: Thu, 17 Dec 2026 05:56:33 +0100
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
Subject: Re: [PATCH 0/7] soc: mediatek: add MMDVFS support for MT8196
To: Echo Zhang <echo.zhang@mediatek.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 MMDVFS Team <linux-mediatek@lists.infradead.org>, kyrie.wu@mediatek.com,
 ming-fan.chen@mediatek.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, llvm@lists.linux.dev
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261125060037.649659-1-echo.zhang@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 07:00, Echo Zhang wrote:
> This series adds support for the MediaTek Multimedia Dynamic Voltage and
> Frequency Scaling (MMDVFS) controller on MT8196.

Nice - but this is not anything special in MediaTek SoCs (even though it's handled
internally in a different way compared to Qualcomm and the others), so this does
not belong to a SoC vendor specific driver folder :-)

> The controller provides
> virtual clocks

Are those clocks for real, though?

> for multimedia hardware blocks and coordinates their
> performance requests

Coordinates the performance requests to a firmware that is responsible for then
managing QoS internally, so that the platform provides a stable throughput for
those IPs, like the CAM, VCP, DISP (right?) and the others.

See the keywords here: "QoS", "throughput" -> that's measured in Kbps usually.

> with platform voltage resources.

Okay, that's the "V" part, but it's still a voting mechanism that is managed by FW.

> The driver
> aggregates consumer rate requests

Still, the driver is setting maximum/expected throughput for certain IPs.

> and programs the MT8196 hardware clock
> control fabric (HWCCF) voter.

HWCCF, which is a bit broken in some occasions (not for you, Echo, but a reminder
for other maintainers).

> Its VCP/MMUP backend coordinates shared
> memory and IPI communication with firmware.

This is the definition of a glorified mailbox, is it?

> 
> The series introduces the clock IDs and device tree bindings, followed by
> the common clock provider, VCP backend and MT8196 topology and voting
> data. It also adds a read-only debugfs status view and a MAINTAINERS entry.

The series, then, should introduce a way to manage IP-to-IP and IP-to-AP
bandwidth requests, so that the HWCCF - an *interconnection* fabric - does
its job in firmware to both save power and ensure stable throughput of the
SoC internal interconnections.

See the keyword here: interconnection.

Hey! This smells a lot like drivers/interconnect !!!

This also smells a lot like using generic interconnect properties in devicetree
so that all clients can set Kbps votes on the bus fabric, all in a generic
fashion: no vendor specific properties, no obscure APIs and nothing excessively
complicated - along with no vendor specific code in vendor drivers, because the
interconnect API .. well, exists, just for this ;-)

So this should introduce multiple drivers in at least two different subsystems.

I think that's enough hints for now, and should allow you to take a good
direction on how the MMDVFS support should be shaped for upstream? :-)

Cheers,
Angelo

> 
> This series depends on Xiangzhi Tang's MediaTek VCP remoteproc series,
> which provides the public VCP API used by MMDVFS:
> https://lore.kernel.org/r/20260427111446.22955-1-xiangzhi.tang@mediatek.com
> 
> Patch layout:
>    1/7: Define the MT8196 MMDVFS clock IDs used by DT consumers.
>    2/7: Document the common MMDVFS and MT8196 DT bindings.
>    3/7: Add the common driver, virtual clock provider and vote handling.
>    4/7: Add the VCP/MMUP shared-memory and IPI backend.
>    5/7: Add MT8196 topology data and HWCCF voting operations.
>    6/7: Add a read-only debugfs status view.
>    7/7: Add the MMDVFS files and contacts to MAINTAINERS.
> 
> Validation: the two MMDVFS bindings passed dt_binding_check. Each driver
> commit built cumulatively with arm64 Clang on top of the VCP dependency.
> The production changes were also ported to the MT8196 sapphire validation
> tree, retaining its older VCP API compatibility and separate internal test
> hooks. Its full package build and board boot passed. The status interface
> reported initialization with three resource controllers, seven muxes. The
> user, vote_step and force_step test completed with zero functional failures;
> 
> Echo Zhang (7):
>    dt-bindings: clock: mediatek: add MT8196 MMDVFS clock IDs
>    dt-bindings: soc: mediatek: add MMDVFS binding
>    soc: mediatek: add MMDVFS core driver
>    soc: mediatek: mmdvfs: add VCP backend
>    soc: mediatek: mmdvfs: add MT8196 support
>    soc: mediatek: mmdvfs: add read-only status debug
>    MAINTAINERS: add MediaTek MMDVFS entry
> 
>   .../soc/mediatek/mediatek,mmdvfs.yaml         |   60 +
>   .../soc/mediatek/mediatek,mt8196-mmdvfs.yaml  |   87 ++
>   MAINTAINERS                                   |   11 +
>   drivers/soc/mediatek/Kconfig                  |   19 +
>   drivers/soc/mediatek/Makefile                 |    1 +
>   drivers/soc/mediatek/mmdvfs/Makefile          |   10 +
>   drivers/soc/mediatek/mmdvfs/mmdvfs-clk.c      |  447 +++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-core.c     |  651 ++++++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-debug.c    |  200 +++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-internal.h |  361 ++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-mt8196.c   |  637 ++++++++++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-up-priv.h  |   57 +
>   drivers/soc/mediatek/mmdvfs/mmdvfs-up.c       |  275 +++++
>   .../soc/mediatek/mmdvfs/mmdvfs-vcp-memory.h   |  104 ++
>   drivers/soc/mediatek/mmdvfs/mmdvfs-vcp.c      | 1075 +++++++++++++++++
>   .../clock/mediatek,mt8196-mmdvfs.h            |   74 ++
>   include/soc/mediatek/mmdvfs.h                 |   90 ++
>   17 files changed, 4159 insertions(+)
>   create mode 100644 Documentation/devicetree/bindings/soc/mediatek/mediatek,mmdvfs.yaml
>   create mode 100644 Documentation/devicetree/bindings/soc/mediatek/mediatek,mt8196-mmdvfs.yaml
>   create mode 100644 drivers/soc/mediatek/mmdvfs/Makefile
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-clk.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-core.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-debug.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-internal.h
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-mt8196.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-up-priv.h
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-up.c
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-vcp-memory.h
>   create mode 100644 drivers/soc/mediatek/mmdvfs/mmdvfs-vcp.c
>   create mode 100644 include/dt-bindings/clock/mediatek,mt8196-mmdvfs.h
>   create mode 100644 include/soc/mediatek/mmdvfs.h
> 

