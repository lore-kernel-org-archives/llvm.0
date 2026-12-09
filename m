Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844421;
	b=0xEZuJ3k+AYYu0oKmxRNJgmbJZq6bcXNRANSXLTyy4eDc6a0iRSz5ogBffnh3liUM5PD
	 1Gv/7zPZxSGEcwHGnNpv9n/ER7ATp5IsscV34PXdVr1V5CBF+yLZat7+TnV4/pYrMJMJy
	 UuF685NdRbEaIWOWVtXYOJSNofIpnpTr1VFCXxgdNMA+PUekAiGiBvaM2IALWcvdpDce6
	 8b0c1EQBLxgDuVA4ljDizCbQxDbBT32EEDgL3mb8/GgrURxuNo+5/P0nBHiKHj2gN72dU
	 a8axlF9PryuEg7NRRap2L/GOaQiqU+COy4Nhn8hJV/cFNMQy0gvTQ2G5xw6ZW0vH/lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
	b=vfwi6/paOIGRzgcEVovciZ9fEzGyz6kBpGt4SbMohDJmGU0qaPDp9CNkxxtblaxFedXu
	 ABC1UFJjEco7HJ/GmISIbBkoozcx2u4zA/f2c5sFZiWCOj3SEB3cZ24iNCWxlCYRpr/b/
	 hkBYiY1Y8SoTKHUWBq1dAJPwvFESQj8xYrROjmx3KHGq8E+Lj8ecl96tp8RhJNiWhntlc
	 ng94LwFnTNBqfdBA4gN8bqBT0w+3+78db90kP6WD3S/LGhROZXAc4D6serScNFyWBSqMe
	 ixdqFd+fCTVMkCfjGF9Vtwa+hi0MhJuoKVuLGdgRmQvqYJUP/FkTd34tqMiLzMQe1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwjCl71r;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0BC606A6A1
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 19:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0BC606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwjCl71r
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so928534f8f.3
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 11:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844419; x=1797449219; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=VwjCl71rVLCxZQyQJqdr0yl6qWM65SuF53QBynDaUd9zbickO7Y3/oZsGSmhfGkKG1
         YFAxKtA8pajnjAZ3IqzhmOZT1nHjmTtwPyd/yzNHmfGrbFhn9OGZ0bXiGjaH4ZTZRKm3
         K1vGY61s66CrDgqOLmojeFW38CNUU2001uTu+qFZrl6Kk8pXymTL8Gy8WF34YRYHmhGQ
         7yi3EPrJq8ENckrN7nxHCfUTkh5QWmzxHmjjrliE1REqDLMA5q7KfVBnjfULFMBXnMcn
         Fz09/L5+z8eEYAytD/gPvOm27BqEwAol5Rsy3NfOEwLgYjKmvZK/6DkawE3GG5WSvdu6
         ieqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844419; x=1797449219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yn2pVnA/NvZ9ljBjwQ5M8fVJmI+hMQJMC1Twut9cGwE=;
        b=WavSsEx9Ur3WRnIQBUaNKhEmPdkZw4eQ754nhzWZNfqnHoi3YJwHLfR7TUrln4BvS3
         7cnjePbNU70ThOT0Khtm4Y9Ua592ZNm/SqB97OhDHar/qKhbOcsoPMADGZksLV/1cqmC
         FRCuD3f7GOxkBGpPZ+WeCwDhtLz5CHGdV5+nZ6FPa/urOLvhKYNLCjuHEYn0k3Jr7hVV
         pMnCEFL+oUiag/3qQ9Gpfr0kbLqZa/+3WGwJKU1mRiw+0Uv6kPqL+CG8hHL38kjgdeyb
         pp0iivok3IhhfE/cr1OnCTAK7KniEsbEblSVRm+YYmtjyIO0+dtehsBTmqjU9QYz+jwQ
         5vvg==
X-Forwarded-Encrypted: i=1; AL+hErH2GW8dAMnqDBz8201URLCfZ50Suw1PWxCvQuQjO4iBbM3hSSXdVdN5zVPSeG1ijx4qvSlt@lists.linux.dev
X-Gm-Message-State: AB4q+uHzXu4OUaysWqKQwvLsIcteCv9sEX3GPXhpjgFxyyA05TaIGF75
	42GjqZNr3uOCd5lR2fU7yZmRnPhc4w7UYBScDVgonxnb7/KSGi/USVMC
X-Gm-Gg: AZFdTZea3R5nbWQsdodVjU9URYVXZqmCCpgmDktKhB6Qqf1IRlETT3crB5QghL7HBlA
	5d5KuPhB+dOZ9Z2FqSVdxpwCuKZdmWyDUKGKMurwGENsenXI2qNNYjxU1qLNxKHapaijV6CwJHr
	EIlZ+ZRdC8mbpncbzAkBoabhOBZQFdjMBsd0gIur4BNXNK8llDsNCxWtfC/Ucfq3VgTVdiNMkkV
	almOKEVrUMVg+Yjj8haBsie/EL7Bz4Yes/wLrzJB+XN81v/ZgPXUCgIKOTDJKVd3Zul2ULFVVRw
	BSfuJA3G6qhqwTiYeQrpyu7GOUsppOXnAMDqJB105PXVWXVaUhxdD5JCMkEYJmGFzadh4Z0wibZ
	YViadmBif+iZo6C5vTx19Eq7wQ0X/fJ3dw5nNxGYwl27jAE6jKYhamZ5qyqKcJA359lGxTl44wv
	8be9VOULHWXkYduKITxenca9ReRd8LdUOWWM+z95kR2eQM9etk8PAqjyHkAivDb6DpLyDzS/WER
	VGgWeh31vn7cIkWaB6AQDqNQFEAAnJDnSE6UjStLlGtVUI+aZ5BoUNMNSuGY/lVu4L7eGBOIUHK
	sAaZbl7JXBq+ii2PyI13FUFsgkKCwcKNNDGrDSeg82u+Iw1DIRFJwLrAu/s0BBAq0CYfTxSeb/R
	YPkHAmUsztqXzw/se5s3kd73f+qEJhDWOio2YyEpw+KvRRTVcwQ20wpE=
X-Received: by 2002:a05:6000:238a:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4e04dec2f72mr6896406f8f.57.1796844419189;
        Wed, 09 Dec 2026 11:26:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:58 -0800 (PST)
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
Subject: [PATCH net-next v25 02/15] net: phylink: keep and use MAC supported_interfaces in phylink struct
Date: Wed,  9 Dec 2026 20:26:26 +0100
Message-ID: <20261209192644.816952-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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

