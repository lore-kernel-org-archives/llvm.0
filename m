Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737778;
	b=EPs4g0CC2CeSa3wyx2Oe+Y/QQVybM8K7rw2wIFL07rz+l/VxnfeEsYwloT5W8n5sjWQU
	 dlQ7jAEO5xioJjg698Z+xcnaKp9Mug8LzMItwFnS8x5H10P1v1riXxR7D9EMmMzt4XfUN
	 OWxph5tX4+9glNdRKTBCDxvnC/6DsxQgwyita7BKzwZKzYVgTYTKmTcRcaPs8KcbSnCb3
	 MgEgck5rGsXWsmqjYNsf2KBpPh6DlSF2EX7IobAwqtHI9+GzenBOi95o/rIJZn4YaOTM1
	 QeWlTyxGZLPVpY27KUNAp8qZL6VSKMCqja08MvE748wUm0SgM30Sw2PwsNv2RUWxpgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=huYIbwRt6miYAmkVbDkmptNK/ZRARjEdFU5+OSiRrTM=;
	b=M5mK1ANoQx3lIXQK6B80wrrgZfeME5JjeuL+QjsaFY9pD8w2u7qrtyKhDYaayWUbgQg8
	 GwmfbddE633/OgsBIh37SCOWAXPqAfEnRccM9rvp/9zSZTlJPxGm4/a4oaYk7EJbQWJ9m
	 XpNASltjyEWZHnDTKFYKDXZGpn57FalLMPdZhfxOKt4QbnzsdUtceH3tDQ0FtKUt8oovG
	 RFKd5sW1WHPl6d8EGTkhjJkkK5NUo7WozLDmBjI7ZDsVZ3i1u7VWSeThY3YWRo+4+I0yA
	 zZEuS0j6ZGLVPTrLSkkNivT1LucdLwV90mLBBJKNO/CFdrWNo8HH6+8S2yfu16mHbGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXSb5Kf0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908EC606A6A7
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 13:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908EC606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXSb5Kf0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so44589265e9.2
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 05:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737776; x=1797342576; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=huYIbwRt6miYAmkVbDkmptNK/ZRARjEdFU5+OSiRrTM=;
        b=MXSb5Kf0H4iJhlxu1OFdAO0GrKG68EdUmlh1zp8eCMU2aiKhMyh5zYuIYYMkiszthN
         p4iKjmLOw5he+02cuNr1Em8lNKiyZjQ4s3rHRwc90KXC2ILTapm3oMN52LJwfA0sHlbT
         cnyOenLkpgI9BpksfDScQTy9yFNcCDgYE25RhEsbeHvRitPmPwe26NvddNu/2t7Rws6w
         AmljqVWyCrp9TZzQNJEtsaM8qY0jNixcT/bMVozTyioi1RgLJOQ6L7YWXFgJVfDiwLDm
         bs5JftgROMtDQyBKyYK2VH7l/ctNuU1SJQ2O/esN8ZIP1RghaHYAOgEX64J5ReE/M6Fy
         xQ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737776; x=1797342576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=huYIbwRt6miYAmkVbDkmptNK/ZRARjEdFU5+OSiRrTM=;
        b=y3WSXgEbJZ+NQj8tlNOx13sr8S/pZaCPHEBfUNDrIXIK6uGP+pcIwUjRNHi4Xj88+P
         Hot5HY48SgfpDJSiOy6rpw22EpLLu9moWW9CXpkAOAZ+elKNiEyN1DCzO/XCs738xMaY
         uBM7O15qky/g63T/lVyrqCEkebfGSaSBMhWz+xLbpevfzbs6LjNO9+q4uak0UKYq2Eue
         fx5J+/4f2bJqja5RJLmJkaVWTZuRXQCMZs8CwdjwyzBCN1SlxcDFw59Z9xnT5PPb/poK
         KqHD2OBzK6rDF6twJVcZGhu9rIlciwbqRvB3uPRk5ZHnsyfOSrWXDQvusk18wYEG2nqC
         T64w==
X-Forwarded-Encrypted: i=1; AL+hErEdHBp+IgHYRpwst/F+tGo7tjuizOD2MhXhCAGqEleRcQMCJTPSCWJoWPRbLaLVm2hKu6RP@lists.linux.dev
X-Gm-Message-State: APuU4Z/c9PPBmM9bgiPRYL6FPhDUB/anisiMwd5Kx8Hvq9NZq57S0oqO
	ixh7Fg/NEf21UR3Vzw5wXtGEoAzL/Crp49ZurA2HL5WsXRtVzqzzNlC9
X-Gm-Gg: AZFdTZemxH1Ecs413q84Zsqfud0d4xF7pjUNY7BQ5bZGZ2eeiMar3gTtSNWoq4zyQk4
	BSkA75g/H4f3hu9mSghcRdMS4TDZK7g+LXikHzptYmQ9iX4zoPZLgDpp9JdQ7CdXPoN4HlTRG23
	BL/PtzD1VBaTPa5OHpUT9IObbsN8GExO4ryoUui4Nel2FyM0EaE7FxcVJ/zLNlJ00O959Gq4A7C
	0U6GAzxJI9PmfnKH1HZM2wrPxkDegWBq/m26HEG2e5PGXwZ3rAdqfw0DkahTrFP0ZNw8MBMoG41
	TdJV1wOPzaxY4/m4QypCFeXVGSZGZDdOlCwVZgTGCBF0jzwUiW6fHp2jliDtPLF0M6Y6NB860it
	8HUKII/OgPI6HA4pdpJLiEGaW+J/uR6gGWivoyy6lsHsZM87tlTOcsefKCNczosoYgAl9Roe/Mq
	DS2hW1UrGX7rg5LpbvABcZsqvlotY/BCs2++mNPlKQ9bMv5GAP6wcHAkg7dZL5JLREgWGOTl+B5
	Q2be+V26fHWfd3p1Qwv9HdCtcekiOloVGNy2AJtuQ12XdJLEZrd5ousqfDWlfyjh7YZbPm4YYzA
	xkJIStzKjGUMimrtWh1WEuw++vFNeJw77ifQM+yFrjON2uVNrPsE5d7meYh02qazZQWEOQ9ghhp
	4RX6xLuaaHzcPFbu7tQ==
X-Received: by 2002:a05:600c:3548:b0:4bc:696:ee71 with SMTP id 5b1f17b1804b1-4bc0696ef39mr67346235e9.23.1796737775809;
        Tue, 08 Dec 2026 05:49:35 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:35 -0800 (PST)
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
Subject: [PATCH net-next v24 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Tue,  8 Dec 2026 14:48:56 +0100
Message-ID: <20261208134922.236684-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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
index b2cef28367b1..213e925d41df 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -63,6 +63,12 @@ struct phylink {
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
 
@@ -633,7 +639,7 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 static int phylink_validate(struct phylink *pl, unsigned long *supported,
 			    struct phylink_link_state *state)
 {
-	const unsigned long *interfaces = pl->config->supported_interfaces;
+	const unsigned long *interfaces = pl->supported_interfaces;
 
 	if (state->interface == PHY_INTERFACE_MODE_NA)
 		return phylink_validate_mask(pl, NULL, supported, state,
@@ -1808,7 +1814,7 @@ static int phylink_create_sfp_cage_port(struct phylink *pl)
 	port->is_mii = true;
 	port->active = true;
 
-	phy_interface_and(port->interfaces, pl->config->supported_interfaces,
+	phy_interface_and(port->interfaces, pl->supported_interfaces,
 			  phylink_sfp_interfaces);
 	phy_port_update_supported(port);
 
@@ -2111,6 +2117,9 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
 	phylink_validate(pl, pl->supported, &pl->link_config);
@@ -2243,7 +2252,7 @@ static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
 		 * those which the host supports.
 		 */
 		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->config->supported_interfaces);
+				  pl->supported_interfaces);
 
 		if (phy_interface_empty(interfaces)) {
 			phylink_err(pl, "PHY has no common interfaces\n");
@@ -3067,12 +3076,12 @@ static phy_interface_t phylink_sfp_select_interface(struct phylink *pl,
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
 
@@ -3951,14 +3960,14 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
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
@@ -4196,7 +4205,7 @@ static int phylink_sfp_connect_phy(void *upstream, struct phy_device *phy)
 
 	/* Set the PHY's host supported interfaces */
 	phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
-			  pl->config->supported_interfaces);
+			  pl->supported_interfaces);
 
 	phy_set_upstream_port(phy, pl->sfp_cage_port);
 
-- 
2.55.0

