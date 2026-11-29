Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975209;
	b=fkd5NZzzvbZPY4zvHTqK/vWp6QaNf3ETsAJkCtV37QPwXt/lSMsDuRrKF0DQfvE4SxjI
	 w3LBFr629vKYrMz+kQnpH1q16QJ3Ey14iTr2/KjYOXUsotATG7j5O4hUx3cS3PGdOWL4T
	 Hd59l7jZvhUwmk07uET+8g5LaVCNdQARs5vyalO8GXxWPxuSArUGK8iSXXbJMgmcjQNDY
	 Tp090tQpB+vBx+ayU2H8FzQzBEoaSIlHF9Vhm9VeRGvY8+8Ek2unqrQoRcjlotaa3aJG3
	 VA9uhkJK5fMrsLPXPk1jTb9nI7SBf/qOUO8VWdaGp9TXBV1XcCzTQ9mi0Wk5nb+xJrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7PHM64Lpl6dIuTc9JHJ3riPuvzfd+EKv/ZPV2CFFRjE=;
	b=oiCcJDz+LFTdtFc0ilwbQ1kUZcmbAGhrZaylmt9oDdRUchpKIT7pFlK2Xyvhc6KAWz+0
	 3M7bLtGzgjSxB2FK0pFKdCeYFCXEDrBJSAqHBbn74OChcxVqyCzTUionF7hxtTzjSWD4v
	 5LDG7XHuPflouRoCF6JHipPjjEd6RWo/ShP3jDU2Pn9br/SKzr9OUgGM9wtvkiPmCDzs+
	 iSOyRtPFB3BqDR3NYLpo9CSHRfmkp5SQGy0hGrFWGd3JyyVWCQrxZIGCn4pK9V3mYgFci
	 1QEoWF6TdrxtGbQ617n/o9kfIqksWDAfTZRo7EtT2+ptqhn6uAnGwY9QvS1kMdK/EWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0Y07DVo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4CB606A684;
	Sun, 29 Nov 2026 18:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0Y07DVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87AD51F0092B;
	Sun, 29 Nov 2026 18:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975208;
	bh=7PHM64Lpl6dIuTc9JHJ3riPuvzfd+EKv/ZPV2CFFRjE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L0Y07DVoxHFtQVd7vlgWS57Ju8nYxUL4EbLXayQvrKLG7lqkQiDXzy0qX3iUMCUU0
	 L/+D/zJLAXgYfDnikpGrqLJmFNDbp0Jw2Hy20gMDELlHBtAskRX/+afTT6R+zucm96
	 GjTnXXiRhzeURWBFiG1vqt6Eg6yLbQVMXqq/45aAMOOqErB2cqZWC/LU3v+k3h89a1
	 YoiF7O/G4soLM/zRCEpJTrBNr6Z1k1BPzwNeoUdSqeqmJeybZvBrbeKYTJO8TGCUT4
	 3A3Jpt00Z6mSB4HfC+Z6dPm63i+cyvoTIk42NI0D/S7xjAqOD2L+vGJIi3cgiIXIXl
	 Q//C6ejtYBnMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 716FB392E9E2;
	Sun, 29 Nov 2026 18:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: marvell: prestera: Fix skb leak on error in
 prestera_rxtx_xmit()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597520699.2381430.12406197956467251967.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 18:00:06 +0000
References: <20261122045305.17511-1-irogers@google.com>
In-Reply-To: <20261122045305.17511-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
Cc: enachman@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 elkin@google.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 21 Nov 2026 20:53:05 -0800 you wrote:
> prestera_rxtx_xmit() is invoked directly from prestera_port_xmit(), the
> driver's .ndo_start_xmit() callback, whose return type is netdev_tx_t.
> When skb_cow_head() or prestera_dsa_build() fails, prestera_rxtx_xmit()
> returns NET_XMIT_DROP (0x01) without freeing skb.
> 
> Because NET_XMIT_DROP (0x01) is less than NET_XMIT_MASK (0x0f),
> dev_xmit_complete() returns true and dev_hard_start_xmit() assumes the
> driver has already consumed or freed the skb, leaking the packet buffer.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
    https://git.kernel.org/netdev/net/c/ab65bae7b4d7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


