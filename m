Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693414;
	b=xrUFXkCJm8gQ5PG+Sm13aWNpggF3j8s8WFcSE0FKz23iSzSd2Fs1i5BIg5vjVm/2ebzs
	 CYtFNqPEuZeXDDb4VL9dKoPTIODcaNGLse94kxU/xg+JpggcHiaLIHjwtXIAqth+/nI/C
	 B0tXNSzptOP4qYhUdPlnYekd0iyNhUB7i/bvDRgTFzCR93G647uYJEBCZZ7wuYi6Manav
	 6SPhWqTWttD13NqwpLHOo6xZImKEL/bdHqt2n4WLGmb2BpwC4HEmRoL1jrrL2cL23bgRz
	 539ceKlQe6pRzVot3oOJZeDrRO2mA+f9AyKZaVjtNHFVeuUbUjX4tjNsXffngT1n8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693414;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KTiUSiAOgHUkbezW5KDFUJQTk0p45vfmAsDJTTsnN9k=;
	b=b21MalXwLi+RuYkj/901XUfgBeJk9plcvBYF7K2tmQ4ZUo1bFeHer6N4wVr2F6Th+H0G
	 zbyPS301YoNpoJH9KNzrdoOY05pBUYZ+Us+r63g21eohqaF0G19VuXodKlmAxBbHuff7W
	 bgyYh/7IfYuFr7MKuyv7flcegX/yBQE2UnyEwatP+7fN37bMbpnghxROaBfV+C4SdLDZL
	 Tyn0dQXHl//oJ976uAp6wAOEcLA9R6Sevli1O/ARquW0KkZC+OH32AOKpibiPMn4g/a3j
	 V/FYbexkNF5LkwS4D5DYh8Lb4Y4odVfBbZBCSRl08XHUY/LU0c2jQLHuv0v50rMAeeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPyRIHVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48924606A68C;
	Tue,  8 Dec 2026 01:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPyRIHVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9EA1F00A11;
	Tue,  8 Dec 2026 01:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693413;
	bh=KTiUSiAOgHUkbezW5KDFUJQTk0p45vfmAsDJTTsnN9k=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nPyRIHVcFnHY5gwxhoERXQ0g/q26vOMYF/KaeGi5S15IW19eDGv5P3ESc4ZB8JjPu
	 +e67wiYTY2yNjPysRN5mRe3iEoROE1o2lyjwvBZwxQeEfTspzH/3YFzSXzCE0Md04a
	 QOa3v3AHEEJ6FieHavIra5eGdXv/hTXPJSXeBs3ws4VvE4f+VLnIu4sO4+cIfwCbnm
	 6ECUXYYiaqhItUoqUNNvHFexEDyCRn1n+QcKUB6Q8vD9jqnccOXxGfzHbuJtNEpV6p
	 AQXAbl3O2X4vypQwAgsKATdav5BoyMVBzdAwPg2FCNH+tyRcrgYm+AJ+Xp1nD8GxNl
	 kV81udlDDT3zA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C733800466;
	Tue,  8 Dec 2026 01:30:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: lan966x: Free skb when PTP TX timestamp
 request
 fails in xmit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669341239.393359.13532549709589429022.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 01:30:12 +0000
References: <20261201174325.1434854-1-irogers@google.com>
In-Reply-To: <20261201174325.1434854-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
Cc: horatiu.vultur@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 elkin@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 09:43:25 -0800 you wrote:
> When all LAN966X_MAX_PTP_ID timestamp slots are in flight,
> lan966x_ptp_txtstamp_request() returns -EBUSY without queuing or freeing
> skb, and lan966x_port_xmit() returns that negative errno directly from
> .ndo_start_xmit. Because dev_xmit_complete() treats negative return
> values (< NET_XMIT_MASK) as packets already consumed by the driver, skb
> is never freed or requeued, leaking the sk_buff and its socket
> sk_wmem_alloc accounting (which can eventually stall the sending PTP
> socket once its send buffer fills).
> 
> [...]

Here is the summary with links:
  - [net,v2] net: lan966x: Free skb when PTP TX timestamp request fails in xmit
    https://git.kernel.org/netdev/net-next/c/a0e707594f4e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


