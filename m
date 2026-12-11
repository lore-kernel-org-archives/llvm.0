Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965209;
	b=dEoV4Hyv53BMPVhwcWaepgVNhn9OqIcWm56MrseitrKsx5WQ89ZQdMl6PdqraWVButL1
	 U9VzC8HT6501CRi9rmejIjeJOazLN1RqwLP8x0YHLXbmnrKNaNQAtj0tlQfwGrAejoKt6
	 9qIlF3nah4wuMz+uB4FebN8Vy/dgzD8AptYIny3kESIUQyXUa8oiSJX8ly7HLrU+rmt11
	 XJZpJjBut9HiSDR/LshBmu199UvH0pqNNE8JvqOcdiQdktmUGL7LXV+s7NCQNxF0Ezw9N
	 vKumHZ0lPn5Nn3Wvz8CjQ4mXVUdgm6U9+t8LXT1N2lflzK5RVeic5PhWK+X+htlfjjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=bo4hnKRjBElAdsdOH1KTcKMO1kad0nrdahg5hkGpF28=;
	b=q0AtwtpF4zw5FSgpthrnqxqI3/KfoDWDFK+LNVAoHj3Yph12jZW7inun1DJQ68XoQ5kx
	 2O3t5JZKTceOJjitSMZ/n24QI4O3/IjGa/ybNhIvXRhH861tKyZZnlXDW4vejhRMrdE7V
	 GVKzZI7x1/MaQPVHQOrwkbOCRl00t4wGjmN3YWWVIlHRWQ7kULaRpgJKPSPLfpMWenfx3
	 1lyO0kFH7gUI1hVAsjPEZXPYw9t1BrNASEbfcSvYG1dXn+hMeMIUdWu638zQDnyRsr8/o
	 tWaCcxPreHsMi5oZn9UEbYGVZTaDiIOWHOiS2jnvDyDjVQOpyzI1rXI9SGtyOiQXQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBjPr1y0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2797606A338;
	Fri, 11 Dec 2026 05:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBjPr1y0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661111F00A14;
	Fri, 11 Dec 2026 05:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965209;
	bh=bo4hnKRjBElAdsdOH1KTcKMO1kad0nrdahg5hkGpF28=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aBjPr1y05S8hR26+2hhqBLSIASYO3mX5bo8mW7r44OXcSv2sKUTcwm21ql+FOkO2v
	 8xHUE0sPIEL0vYtDCzTYfR1O97JzWpjkAB9FKvH/q316HAopk/j67RxNcU0LUap/oq
	 hUmeG6Mo1idvsMrrKiwsP3P6odvzi5pse/ltASM1Xj8wIPx8yysU83/k2jBVz7+eNr
	 bXr5Du8VlEt6U5GOQsy92AvdlUj3EzZMCqjk5N1d6Hd9Tnvut6tKL82Ezsed5fDOMs
	 nPwa/z+ivnO+IsW3IqIJYlzmaAOq4FUT/8B+ixt6k/dIOzzTETlZTDreW1YF44xyIQ
	 xjOzRtuU1QR5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AEF3800449;
	Fri, 11 Dec 2026 05:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2 0/2] nfp: fix double-free and UAF in CCM mailbox
 error
 paths
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696520789.4077431.12772901682617165613.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:07 +0000
References: <20261204182035.364657-1-elkin@google.com>
In-Reply-To: <20261204182035.364657-1-elkin@google.com>
To: Elkin Cruz <elkin@google.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, nathan@kernel.org, horms@kernel.org,
 oss-drivers@corigine.com, netdev@vger.kernel.org, ndesaulniers@google.com,
 morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, irogers@google.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 18:20:33 +0000 you wrote:
> This series fixes two skb lifetime bugs in the nfp CCM mailbox error
> paths (both introduced in d3e4dfe060cc):
> 
> 1. A double-free on timeout in __nfp_ccm_mbox_communicate() when an
>    in-progress skb completes with a non-zero cb->err, already freed by
>    nfp_ccm_mbox_skb_return().
> 2. A use-after-free in nfp_ccm_mbox_skb_return() where cb->err is read
>    after dev_kfree_skb_any(skb).
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] nfp: fix double-free on timeout in __nfp_ccm_mbox_communicate()
    https://git.kernel.org/netdev/net-next/c/3f4c65506fff
  - [net,v2,2/2] nfp: fix use-after-free in nfp_ccm_mbox_skb_return()
    https://git.kernel.org/netdev/net-next/c/341b9f70eefc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


