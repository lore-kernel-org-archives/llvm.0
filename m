Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871612;
	b=hMdm96rH5YowB3OXsu3vLgidn0cFZ7K/OXQfthwFNzOxdQlgNaRGZIgXoYM1CJLEr454
	 lEtJQrZyAXSg7WF2YjNeYStYVMZZLZ7tXgGCcZ6r7FIwOi7JfvxpZl88n4DGSOOvYhpTF
	 /IMpfvYg5Dci03230P9F5oMrBPhCLbf+PrPGYMIg3NV5MExdUXY9oaLdrNtmexmB7ELTv
	 VgTM+5pdlYSdD9QjoTczdhPfpYtfEvpKuKWzy5qZ7uTtbKH/BvftJ8JQdeyVDhwPhK/yg
	 J2pYpkUbQpQw0M9sfC6XZ+xB5A4iTmVVuqKfmlUM+YMVgsVmqXLOMQFpoAhMexJpD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871612;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=b1OXG3C1LV+hx7LvIxuklZtAyDv/N+TpPc7+k5wdsrE=;
	b=J4HWT7UrvB8dXI+2nJ0qhoJLxBKVzPF54b9SeDxHw3RNNhc+EiAD6KrMAQmcI0Ax0W8N
	 KejT+ISYxuKIc6ESCTkPW1zjKStzFrvVIfjvzrZnQ8+e9/lQ4DBPJ8xrcbfBeYhR9Kb3T
	 Q6FNmoUHA4t/w8WcfkC1wikW2BkYaVcBOm+0iXHnC+P5SIAHRwITUN+ZqwL8kOLCfAsSf
	 mi55RDdj+Ib90O2xgipPLMU/ffN6rpNKdg9/Rxan7axAlyOnlcbSKP5c6Dufd18Y68DyG
	 yTChqvQfs79Y5pijmSJ2zudWHp7yCl45YOXV/K2ZGt8QKw5TDj51/RatHHHfrNYTTOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYMvWhG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12CF606A329;
	Thu, 10 Dec 2026 03:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYMvWhG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A31831F00A17;
	Thu, 10 Dec 2026 03:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871611;
	bh=b1OXG3C1LV+hx7LvIxuklZtAyDv/N+TpPc7+k5wdsrE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NYMvWhG+LG6ITbv82bO35+knktH4T9khgIR5wVDVRPH/72RgzsBl+0RwWcEtAwgSB
	 U+HhW/2i0armtYJS08je614eyBgtRh4DHv9Tvd/Nzs9DzwiTaF9058Akri/2ff8tvC
	 Rva5OFqsbjN5+hAiETJ9YKmz1NQNl8FJtgV7E4shXc+w3gxrcjk4CZNQwUkvBC8tAO
	 O65IBdJK9pO5Bz1Zo+73PB1LcFxJQDxicJJRDnNtqRMjTo5tbLRxvCmKbR8nWDhEz6
	 7vqVZDdKDi+O4JzwRbB5u5xGZjL02F/cB+vv+64YoYI5wBpFoMPY9CfS7u1sNX7H18
	 O6Ql/mH6RngNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B58380AADC;
	Thu, 10 Dec 2026 03:00:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: pse-pd: pd692x0: Return
 FW_UPLOAD_ERR_RW_ERROR
 on I2C send failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179687161014.2786819.12844263831857885573.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 03:00:10 +0000
References: <20261204211837.4039719-1-irogers@google.com>
In-Reply-To: <20261204211837.4039719-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 elkin@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 13:18:37 -0800 you wrote:
> pd692x0_fw_reset() and pd692x0_fw_write() both return enum fw_upload_err,
> but return the raw negative errno from i2c_master_send() on two error
> paths (sending "RST" and sending 'P'), unlike the other I2C error paths
> in the same functions which return FW_UPLOAD_ERR_RW_ERROR.
> 
> Return FW_UPLOAD_ERR_RW_ERROR on both paths so the firmware upload core
> receives a valid enum fw_upload_err and reports "read-write-error"
> instead of logging an invalid error code and reporting "unknown-error".
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: pse-pd: pd692x0: Return FW_UPLOAD_ERR_RW_ERROR on I2C send failure
    https://git.kernel.org/netdev/net-next/c/96b92684c46c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


