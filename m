Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869830;
	b=VOwqs4rYn/E92iJjHNAA61DcW8m+5gdBPsr1iBXNRj151D4PsFsh2/fNg00B9SoXd2oD
	 MbC7SMrppRSjyYoy0QheSrHL3oE6urVakyxAOw7MWK53mUdd4FwLa8lPeJO148lEHey+n
	 rRxt+umWpdBur9jmf5I4uWUAYaOWtWGy9BDZg719iCuZaE+rk+Z47sXlvOySRw6VZATKZ
	 eAg3WenQmt1o+e5m3BCg2N6wheZ58mmalHQpyHYP2jI/EQW1c0P49nTPELDpt1DFb1rYa
	 Ov7sldqMJ6hyG+zNTU+OjFjhCZYOZogUY2DkM4t17qonPz5b1qDy9Nn7VIpgJA4u6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869830;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=btxY5XX8+ZC1XvVg4D7eAPrTwYCJo8U9OtNFY71ltPs=;
	b=X/9SSmhVTp0YEo11dPdf1365sl9FGJjyv9GiOo3tmRndb9S9uJyXcIDNMq/mv4Jx//cp
	 8nxAO5q97MwhJN5odjWJPBvuBV231zvJkPdJbESU8TdjKB9s9/jUhcvwdgrg4zXcbqlZo
	 tjGdRwhcVZ14rp6EbqX8OcRjDUHcNkGUxLBCe7tEx8uHc0GTq2xitcEzIenLAO8tf7Ot2
	 f1dgZeXQRGChi8L7E/WSF7BAVjsMLl9rtQHqj0uzw73A0KUZ07gzek0XVqFqO5FbPSjz8
	 Br8YDgRRtEPmP39oh114POvlyRTmzGj5CfQNIk+8MH1ERe2bwjQNc9aEe+Z+kCCVFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cV2OyiH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961FE606A33A;
	Thu, 10 Dec 2026 02:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cV2OyiH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2874F1F00A10;
	Thu, 10 Dec 2026 02:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869830;
	bh=btxY5XX8+ZC1XvVg4D7eAPrTwYCJo8U9OtNFY71ltPs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cV2OyiH++/rKVPeUgWg/yTDtXpCXhiwDfaqWsxld2oClH1aKHErd9h+D6WEjmFmQN
	 DvdN7Njd1MKq7ocPJqA4trKNXHp2xHYgq7S3qJZMMKtAqaW7FPPOmxo2z0ModK4kmv
	 bpM9Yh8TqMKbr/XHGjDvwNV3c3Hg0e4dR708S5XaEqNZOJ7ULAiR5ogd0bTo/tVZXR
	 HBtUKXqC2hfOCug+BSYOEngBA99SmZZGrWTzGKaEnlPZ6K9Gr29/vqc2kwFeC8/29Z
	 /+/JJrrLF1WeQFxov1ynRRG2+28uMg8OBybtKYl7dZbIzqbk3YWVnHs2qQt1jqGazn
	 ekyFEh/NmNgTw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC64380AA5D;
	Thu, 10 Dec 2026 02:30:30 +0000 (UTC)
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
Subject: Re: [PATCH net v2] eth: funeth: Include FEC stats in
 fun_free_stats_area()
 DMA free size
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686982866.2773679.17105959830360551984.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:28 +0000
References: <20261203170126.408134-1-irogers@google.com>
In-Reply-To: <20261203170126.408134-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
Cc: dmichail@fungible.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel.machon@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, elkin@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 09:01:26 -0800 you wrote:
> fun_init_stats_area() allocates coherent DMA memory for
> (PORT_MAC_RX_STATS_MAX + PORT_MAC_TX_STATS_MAX + PORT_MAC_FEC_STATS_MAX)
> 64-bit counters (632 bytes), whereas fun_free_stats_area() omits
> PORT_MAC_FEC_STATS_MAX and passes 616 bytes to dma_free_coherent(),
> triggering a CONFIG_DMA_API_DEBUG size-mismatch warning on teardown.
> 
> Define a shared FUN_PORT_NSTATS macro (casting the first enum constant
> to unsigned int to avoid cross-enum arithmetic) and use it in both
> fun_init_stats_area() and fun_free_stats_area().
> 
> [...]

Here is the summary with links:
  - [net,v2] eth: funeth: Include FEC stats in fun_free_stats_area() DMA free size
    https://git.kernel.org/netdev/net-next/c/00ca5ba5d50e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


