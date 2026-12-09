Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793634;
	b=xIJ+UJ7wGRQhx6gLesKpH/p3lJG51dFxbvNkADJVs/Ustj6ctRI6gY3impG/4XuLSt8X
	 UkZdfkuqc1eZd4zUi6BL5EZwWfaBl+2CJY5oxE0Kk9uNqO0wxB9z18lKcA0eZOPZrsM7q
	 8cBzF3GSEozuOy+tVNXLuaUwaSotUqkV08iHnNe1QYMCbUYC1Ox+ySwUog1y7lk1siYx8
	 hwJ7d7MqM75UmR+T0WeKamgzK0eGckwXgXmp9HsWFKq47lzDs+PyX6dz4XvJgLopbbc4u
	 BUBXowO4mBJOih/43hnt4obTjsHL+Cu7n+CHlpi0aMZofweZIUXj+fQZETesd+tZmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793634;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Rl/BMewsvLk9r0+JOy+a0po+BnYetfU3MqmAYQBToSc=;
	b=nxzH0LkFU6cjyFuZHfrP8x1uVXbpKuCHlyMKXfeUyog8Ku48zPCiDs1ZRCJBwKqEhO6k
	 3A8y4CMQKqeet9kTzgwcEbck7ZK/qo1S7XdxTnyKD0BSfcEONNffBL19piTDktbqrdTKs
	 MbM8KFGR38vlKv2XSw41ogTI7YkRdjWSqXAq6j8Lek0k5BleqqcwuHNVTb9J5OjyVdpao
	 gQ9ash+HjaUineom2uQDdMqtUdijkdPxVuvIAuSLART8aj9mxVtwRUEwrddrSsFxRVFJ9
	 bVEENCn0YDR93uYUjuaOxt3SuWrwFvNWKhsNpTZMd6aSJlP7gaqZWCJQTefvMWefo7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE3Ilh5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97914606A32F;
	Wed,  9 Dec 2026 05:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE3Ilh5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69D941F00A04;
	Wed,  9 Dec 2026 05:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793634;
	bh=Rl/BMewsvLk9r0+JOy+a0po+BnYetfU3MqmAYQBToSc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZE3Ilh5DTDTjKk3LQzyIEe6UFUbCSlbsj8v/XPQgPsaq0AOOIbmAtTEQv2tM+5cVM
	 Q0CRYI5YiY+nCUNnn5wC5hp3Mmil4TzqA3gbXMmYW+f03U35i2uPYCC49154z+hs5G
	 Ac1r4noSjuriAlS8U/oKOTBK8gXEz9BYxxLbQ4bHHYm8ckRR6xJHy2Bbydft2mE2sN
	 hX8KPeThobAODtijo/csQrIi1y7VPgWXQsxFi2rCaZ9K+5ouwuDB9xOWOk2xTN+04F
	 5zTzlwXm5ywdEwfvCVHDsKqGdmXC0MG4oN7nDcKkYWKjrL1sw+Q9U6xPX0R5YtZA3j
	 jQeBi4sVxTKhQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B1C3808236;
	Wed,  9 Dec 2026 05:20:34 +0000 (UTC)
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
Subject: Re: [PATCH net v2] tipc: validate peer address attributes in
 tipc_nl_peer_rm()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679363289.1636849.14789303062007634776.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:32 +0000
References: <20261203165930.404266-1-irogers@google.com>
In-Reply-To: <20261203165930.404266-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, tipc-discussion@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, elkin@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 08:59:30 -0800 you wrote:
> tipc_nl_peer_rm() documents TIPC_NLA_NET_ADDR and TIPC_NLA_NET_NODEID as
> mutually exclusive ways to identify the peer to remove, but checks them
> in two independent if-blocks with no fallback. If a TIPC_NL_PEER_REMOVE
> netlink request contains an empty nested TIPC_NLA_NET attribute (or only
> unrelated TIPC_NLA_NET_* attributes), 'addr' stays uninitialized on the
> stack and is passed to in_own_node() and tipc_node_find(). If both
> attributes are present, TIPC_NLA_NET_NODEID silently overwrites the
> address parsed from TIPC_NLA_NET_ADDR.
> 
> [...]

Here is the summary with links:
  - [net,v2] tipc: validate peer address attributes in tipc_nl_peer_rm()
    https://git.kernel.org/netdev/net-next/c/456df3a6853e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


