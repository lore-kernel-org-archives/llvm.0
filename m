Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082466;
	b=QZ4BD/lujNFmGNJG4IWb7Uu4oFkMYfB0PNvKWtlSzCsjhkrN2KSqsYzkY8qP2N2PZsUI
	 3LSjek56wleRVhJtzRUhkaSU+WWvy0oOq9y0YhB33edyiWUeZj69srtQPAzf9Y+XH/zTG
	 GrGgDdGbRDNb6TzEfTOaQpW+7QYU8A1SziJnxditmJ6GIXsS5IssjaU9uKkPudHZh73G3
	 2dO12wU90CweEntWYcVNfi6+98X36n5Otp2xpD+A4B6Ikb87zzlQ7II/DVCcFbHawN0I2
	 SVObY1OKv08nPtyxjKNFeFzo6G6MQ525ZndfVrXn9PwzZp0/vuLpPuQ9EK/qBHZwW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082466;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/WvmnCByCv1C4yL+BFhS2LMig2WFt6p3YwVu2gMwJxc=;
	b=xiW0iYYkSxFGTjuTMq7d6BZSjuFPeW3jNVfYIgnOQAgvJ7PetmORW3w1qQodvXXb1F92
	 xRDIGl1B9cCRWt0vCVm8urxbGS5/Ex9C2YfMBgDtEc+e5uOYPl7GwKCle7DsEzWYRt1/s
	 jN+h/iQ1duznBbIyrL1kE+lmtwVw8lEH/2U2F3I6hJo6C7ntACF3HMt5rZJLM1ToEMgVt
	 HmqOoze4qate9BMSmWwGcwE8OPxeSO7wGt9QlriXeD/zUIEpi847LmNhOMt5Jw0kGN6aN
	 ckPO6GEu7mI5YRDB/FACqHNdgEAUHPUXHuJNzBDtfNIEyBIRc9MoPLqEbPcEoffrswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am7cVxMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6595D606A33A;
	Mon, 30 Nov 2026 23:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Am7cVxMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B64B1F00924;
	Mon, 30 Nov 2026 23:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796082466;
	bh=/WvmnCByCv1C4yL+BFhS2LMig2WFt6p3YwVu2gMwJxc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Am7cVxMIBWFXzbcSqmxeZdoaLZZ6iyhCw31Dee/1DIA8ImPCCjlnAzFWClDOX0DbV
	 dwtzOPMHvXI7nXgzA/Ns3NZuOkix4MYJ53amG7STK4wlhX6A7o7ubiEuk69x+ImeSz
	 acD/zTyzqC5LCFLn73AaGf3n01LhZ2pUilwTWMMQsCr2cOvKHdKNP21ifAQr1BUNwU
	 fs4yUlM7ChLHUgsT63n/Wqby3Udc+OV2Y/fm6l9lpb4Npbk12JeLAgGmfBHYdAd8dU
	 gTasKaP7o8wcIKTZrsTxoQY0I1xkJm8N9jYWGYd4RFuXxCS9KzhpenY6uQjYYFwFpq
	 8P/6/S7zECegQ==
Subject:
 Re: [PATCH net-next v23 07/15] net: sfp: support deferred module insertion
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, lorenzo@kernel.org,
 hkallweit1@gmail.com, linux@armlinux.org.uk, maxime.chevallier@bootlin.com,
 p.zabel@pengutronix.de, nathan@kernel.org, ndesaulniers@google.com,
 morbo@google.com, justinstitt@google.com, rmk+kernel@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, llvm@lists.linux.dev,
 zhengping.zhang@airoha.com
Date: Mon, 30 Nov 2026 23:47:43 +0000
Message-ID: <179608246397.3146.5781345525320123745@kernel.org>
In-Reply-To: <20261129230558.612526-8-ansuelsmth@gmail.com>
References: <20261129230558.612526-8-ansuelsmth@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new deferral only covers a PCS dependency that is missing
  when module_insert() runs.

--

net: sfp: support deferred module insertion

This lets an upstream device defer SFP module insertion. If its
module_insert() callback returns -EAGAIN, the module stays in
SFP_MOD_WAITDEV. A new sfp_upstream_retry_module() helper lets the
upstream retry the insertion once the missing dependency (e.g. a PCS
provider) has registered.

> diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
> index 915156743701b..e5ddd62318bf9 100644
> --- a/drivers/net/phy/sfp.c
> +++ b/drivers/net/phy/sfp.c

[ ... ]

> @@ -2830,6 +2836,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
>  		/* Report the module insertion to the upstream device */
>  		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
>  					sfp->quirk);
> +		if (err == -EAGAIN)
> +			break;
>  		if (err < 0) {
>  			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
>  			break;

[ ... ]

> @@ -3091,6 +3099,14 @@ static void sfp_stop(struct sfp *sfp)
>  	sfp_sm_event(sfp, SFP_E_DEV_DOWN);
>  }
>
> +static void sfp_retry_module(struct sfp *sfp)
> +{
> +	mutex_lock(&sfp->sm_mutex);
> +	if (sfp->sm_mod_state == SFP_MOD_WAITDEV)
> +		__sfp_sm_event(sfp, SFP_E_UPSTREAM_RETRY);
> +	mutex_unlock(&sfp->sm_mutex);
> +}

[Severity: Medium]
Does this retry cover modules that have may_have_phy set?

sfp_retry_module() only acts while sm_mod_state is SFP_MOD_WAITDEV. The
only way to stay in that state is for sfp_module_insert() in
sfp_sm_module() to return -EAGAIN.

Copper modules have may_have_phy set. These are e1000_base_t modules, or
modules with the 10G/5G/2.5GBASE-T extended compliance codes that
sfp_module_parse_may_have_phy() checks for. For them,
phylink_sfp_module_insert() returns before any PCS-dependent
configuration:

drivers/net/phy/phylink.c:phylink_sfp_module_insert() {
    ...
	/* If this module may have a PHY connecting later, defer until later */
	if (pl->sfp_may_have_phy)
		return 0;
    ...
}

So the module moves to SFP_MOD_PRESENT, and the PCS dependency is only
checked later in sfp_sm_main().

If the PCS provider has not registered yet, both paths there seem to end
in SFP_S_FAIL.

When a PHY is found:

  sfp_sm_probe_for_phy()->sfp_add_phy()->phylink_sfp_connect_phy()
    ->phylink_sfp_config_phy()

This fails because the host interface (e.g. SGMII) is not yet in
pl->supported_interfaces.

When no PHY is found:

  sfp_module_start()->phylink_sfp_module_start()
    ->phylink_sfp_config_optical()

This returns -EINVAL with "no common interface modes".

Both failures lead here:

drivers/net/phy/sfp.c:sfp_sm_main() {
    ...
		} else if (ret) {
			sfp_sm_next(sfp, SFP_S_FAIL, 0);
			break;
		}
		if (sfp_module_start(sfp->sfp_bus)) {
			sfp_sm_next(sfp, SFP_S_FAIL, 0);
			break;
		}
    ...
}

Later, when the provider registers, this chain runs:

  phylink_update_pcs()->phylink_sfp_retry_module()
    ->sfp_upstream_retry_module()->sfp_retry_module()

sfp_retry_module() then sees sm_mod_state == SFP_MOD_PRESENT and does
nothing.

Would the link then stay down until the module is re-plugged, or the
interface is cycled with ifdown/ifup?

The later patch in this series, "net: phylink: support late PCS provider
attach", only returns -EAGAIN when !caps->may_have_phy. So the rest of
the series doesn't seem to cover this case either.

The commit message starts with a general description ("when the
upstream device needs a dependency that is not yet available"). Only the
last sentence narrows it to optical SFPs. If leaving out copper and
may_have_phy modules is intended, could the commit message say so?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129230558.612526-1-ansuelsmth%40gmail.com
