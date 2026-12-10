Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906099;
	b=SXrBw2i36zoiHJI6sVOgMRxePVTjN9nU5gdNJnqYPVg/JUuMR9/dYRS0M4DqhI71xnBb
	 7jqTmXoNQE3R8+wkcptOhnJGajj1i2vGCaSeGU3C+ACjZOKak7kUpmhA3HooLW6MM5bUE
	 62rhDdq3WcwfCC+HWp9Z4cF6cTP9/XwN2GuOc4OW3rtBtB0k5BTzHSp/C4Z5k6UZm0G1E
	 iZgGD/akW4Hlpf0HWGNP6+0O72c5kKIrfPXWhys1+fxazCHwbU2AbrtVN6xF+WotF2wQc
	 1vtI+hPRNHFUzl2QB2/3l2cLdncSkX6mzr6mRLyhQxjDgZzpZ4KGulb+QpSa298ohXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
	b=JGaG70icyFplq0wFG51yeILEPH4Wy7K3umF6oWM93aORwsgSM4tKThW3T9aqqrXtLdha
	 ZKW57gRuDrK3HVLdbzi4TVhvwkfsBW0Af+R0ndLRt6eaQ5NkPzBqJ3ejHTRQGwCpDCAQH
	 l7wd5Z27yQ/RJhtf32RTG0WlXpcBE7g1uyLFbKYwkiPVrrpwKp+ZEWCPT0tYd7nFnaw5C
	 bRrVn66gdDvp7SCvvVmpujYQrelor+DghJ+PHTud/k6aJ1AA5pHWhpWFteR7GJyQa+OD3
	 usP2MNEEnPc/OpPEJKvsbtoxjsG9xdlzF5zlz66G6PEJCnOjpgTLvu7fZxDmzQwE+uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFMfuCYs;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC20606A334
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC20606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFMfuCYs
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so519747f8f.1
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 04:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906097; x=1797510897; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=wFMfuCYs/9zSmOTDY2J7k6m4cWsZRW7YDe4aRXjx1gwN5gFyibP7RkbXeCSkFSHaFJ
         6FuiLdi/R6eJA2oUDV9ht93jQeZeyYzYV0bTIyiBWCIi0vs2F6WdGbDLTEgDbobYV9ZC
         7OmQc1EwGX3ZhJkB5yyGzDJ8Lc+lnr9/+tW55/FUBP+5f1rEpj6EO13OM4aBrwXmxnA0
         W01v2tqeZwrHtsoEBJB0CkuMxj9nmot9p02rf+qaLHiarhIGeXytNPQA9xAVousYt3j3
         PcVd/Jied+V3xD11LiZABD8fj2ty2D/lddsNwzED7D5gU7nyMdUY7AlXePluT34E8P5x
         hVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906097; x=1797510897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=bVtyNxCxiVBFKpmdCADlyRZoHld8rMA225aJST+W368RI1AgR0/V8B4FCD6VHYhQd1
         J2qUxQ8sEp3ZlLuW/HGr1JILCVoCN7KIXMAvrtaeRyDPS9qdAM/AleVXrV5vnVognX7P
         nUfa2/AosIl02ky2s6SaFmng3b2UH7h1R/kHvzDF7DKJnt96uUY9eJIC7FJ7Jrx6lu/q
         UCafOMMq+LrFGtPHF6/9tU3ZuC9PPMOI2tBTzWwJtZhLeKBHFYEYpXnpuJwuWE5K4Sfk
         6nFT6shuwbquHsz5OqquAhX/bDBht5ZicC/XbrH5dax45V5nDKZ2/sU4LhbnhkIBpfm6
         PbrQ==
X-Forwarded-Encrypted: i=1; AL+hErEm0CGwqgEDShcUoc6LQaz+W4v/YAs/yr0fAqcgtnqrqMEayWQ1D0CXihsYP+bNJKIdLc0e@lists.linux.dev
X-Gm-Message-State: AB4q+uFXbv/Y63z92DZKQVd/xXY5i4JamSMY2Nt/dSFq84a966/8Gprb
	vEZyTVnRppghOpFTiJ8JFTNJwkdHQ8PoxiYkQGC9KOlQnuz5V8zZpeAc
X-Gm-Gg: AZFdTZfv9Rg3g48HyybbYmXXj8WJFMuQ21Zk4lTzYeVvysiXNhwEa2Im8VUQE/qKcBr
	FJeI8CQ6i40PHhjff5jACtt80DJcaLyXrPqjLHTjsuDdbufNQlVCb95WZboAxGkiiouJh3TQyZh
	BrmzMebPYqJKqNM3P7ed9ihPzZC8HM6A9hY5J+SkdeIWlrZoiCrrdDFmvwM6Boz6jPAg6yKhNeH
	tbfL0Ra+CfHQ4M730F+JXTkVhdsziV521oZ82qrYaAzQ6kwn4dVEZDrxV/qaK9+tZubvKbIekXK
	WNTC51Upbd745xJi21tzHs+MkAGSBiFwZP4wFy0A/Y7sIcsGeJwhiF9L3GULRlntDItOdlAhCZB
	1bo4X9D7iLRnH60jgHvwqpu9PsRQ3BEQluBoSVhT6pn5EpNxrGq3a2CHn7JglSUQTUUTJK1h00F
	0Kwqav7So0rrK9WICEWeyto5ugv5iqtkwndowlwjLrxjoYUQDcW8IHHvdFEugNnqmRmqJ462U+C
	xTw8IAlaOmUfVlpmcDAXfQgvQpJ+JFKIK6tkFyVosB7a3QbobdMWbE1cB2yCGmOq54jCO3G6w7o
	/fHkzLWq2Cjtn6u6mBfNHov9Wz3aKBihIW0vXxh+AHxMHk0GYW+mLqLywjzy7G9HRL6xH7kViTg
	vJVfk0d+gofr0Fb9UxcTcF4HBA8Gr0LOHag==
X-Received: by 2002:a05:6000:1849:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4e04737d854mr10512510f8f.17.1796906096649;
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:56 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH RESEND net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Thu, 10 Dec 2026 13:34:29 +0100
Message-ID: <20261210123444.1105789-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

Add in phylink struct a copy of supported_interfaces from phylink_config
and make use of that instead of relying on phylink_config value.

This in preparation for support of PCS handling internally to phylink
where a PCS can be removed or added after the phylink is created and we
need both a reference of the supported_interfaces value from
phylink_config and an internal value that can be updated with the new
PCS info.

Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 479ae87d2daa..d45fad53dc19 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -66,6 +66,12 @@ struct phylink {
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
 
+	/*
+	 * What interface are supported by the current link.
+	 * Can change on removal or addition of new PCS.
+	 */
+	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
+
 	/* The current settings */
 	phy_interface_t cur_interface;
 
@@ -636,7 +642,7 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 static int phylink_validate(struct phylink *pl, unsigned long *supported,
 			    struct phylink_link_state *state)
 {
-	const unsigned long *interfaces = pl->config->supported_interfaces;
+	const unsigned long *interfaces = pl->supported_interfaces;
 
 	if (state->interface == PHY_INTERFACE_MODE_NA)
 		return phylink_validate_mask(pl, NULL, supported, state,
@@ -1818,7 +1824,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2122,6 +2128,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2253,7 +2262,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3077,12 +3086,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
 		return interface;
 	}
 
-	if (!test_bit(interface, pl->config->supported_interfaces)) {
+	if (!test_bit(interface, pl->supported_interfaces)) {
 		phylink_err(pl,
 			    "selection of interface failed, SFP selected %s (%u) but MAC supports %*pbl\n",
 			    phy_modes(interface), interface,
 			    (int)PHY_INTERFACE_MODE_MAX,
-			    pl->config->supported_interfaces);
+			    pl->supported_interfaces);
 		return PHY_INTERFACE_MODE_NA;
 	}
 
@@ -3961,14 +3970,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
 	phylink_dbg(pl, "optical SFP: interfaces=[mac=%*pbl, sfp=%*pbl]\n",
 		    (int)PHY_INTERFACE_MODE_MAX,
-		    pl->config->supported_interfaces,
+		    pl->supported_interfaces,
 		    (int)PHY_INTERFACE_MODE_MAX,
 		    pl->sfp_interfaces);
 
 	/* Find the union of the supported interfaces by the PCS/MAC and
 	 * the SFP module.
 	 */
-	phy_interface_and(pl->sfp_interfaces, pl->config->supported_interfaces,
+	phy_interface_and(pl->sfp_interfaces, pl->supported_interfaces,
 			  pl->sfp_interfaces);
 	if (phy_interface_empty(pl->sfp_interfaces)) {
 		phylink_err(pl, "unsupported SFP module: no common interface modes\n");
@@ -4206,7 +4215,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 
-- 
2.55.0

