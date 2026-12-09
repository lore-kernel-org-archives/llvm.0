Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844429;
	b=p6NhaKhhuNxho28TKbiF7VIKnM7S2W00gU4i6sn8ymQKzZf1j+KXwFt3WWdhHX1CfMeZ
	 jP9wXGogzYl8ki1yP+cJdluzzx4JSNordGA+PaHQxozDaRcZZZ+IPlV6gyDa9gVZzsrll
	 Jgog8ddOhoi3N77/x4JsNhWfi7HgtGp5wxnBAM25zmiaOJdAeLB9SGhICyKAqylx7JpEn
	 FWVeByQ/ofjuP0m4rHom6Q6WRrWUV4m6+LUWoDM1J2QvF2ytkT8L/tBQFkxJeYf1MAn1J
	 fRc1Q/3sv4fF095E9CXCaMXjyADi2/qEUg7Eqf25pfwwDw3GkpnEqUv51QMd41U8yeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Z6jIBnKDHxSWx/YDVqupf13j+RVPxNl5BqgSmzAe4I=;
	b=z+nznCO//hwJ2xoknf27EgWEHfGZq+H3+KyQ0V6+cVxfBXYuMAiMwo3K8T57HrsZuZc3
	 u+XF7bKMisyCjhC7ak4c5AuYhsH36XckdK1zL/B9n7CLVoePdhjKeLSbdB8W6HLKBAXF7
	 fPFeJkKTX3w3h/Whm7H5+xrP+XgtXpVEfa81Ges8WbXVmFYt3BeRmK1wtrFFYsx5u04aN
	 Kx4HVlp5n8A5q211641LgWE2+yIlbA4Wl7sJC5Gp/fd7Ck+wXaxilMNgAYc1gYfWh0XIV
	 neIUlK/kISCQuWu4hC2t2HY8j+ktH0HNRbku4xb+bOC+t7oESg5ijh94KWCWVNadlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZhJE8kE;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1F4606A6B0
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 19:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1F4606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZhJE8kE
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so109438f8f.0
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 11:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844426; x=1797449226; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Z6jIBnKDHxSWx/YDVqupf13j+RVPxNl5BqgSmzAe4I=;
        b=SZhJE8kEx7HAhFq3RwKM3uW70W75PugP+pKDEKsAU9qQt/SdhzfaEjCrO0vpqe+7r9
         LbiZO4EPTalTY2Lwodi7vgd5JK6kBXkhbFLfSy3JmdZqZ/EMxFBC4H/F6euENaXzfkWh
         BViqANCrDoOZ5R8v+flF0F0rfx8os5O+oYxXi8THkKQsGKOoTRgwpaAxT+UXmryL1up7
         wZDPfUWgyFqmnURCTNZNy5LC5dSVGbIOQ+tRm4OQPaCBwVUvPSeZ3x7JNdldPwTWCaNl
         xCeBC3sVkTXVj1FePCDot4Krr8kY3rmSIbrHkNmXfLFRNUt1uQmqQOD3zUF7P+pWfJzC
         9fKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844426; x=1797449226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1Z6jIBnKDHxSWx/YDVqupf13j+RVPxNl5BqgSmzAe4I=;
        b=Vv1JGhmiadJEL9+/BZYJciBzPfPbbEy95HZHebei3JFNkGoAaXPHPKHP3S1uo9nz5u
         0gVVnn1TZLsbVuCXiSRUq3KARZvnJCdPZbGEwdh34SHO+1tG5ttOGtjP6pR9x2M4I6RZ
         8VFcaVG8LXk5J1enDSY79BwWw/V811UIwl2JqYM02AQOJsJlfjPp19klFSoEqBBL0l9q
         Y4xd+iVSSfOQZ2sRb9fPCjy+p9tuccdDX9YOPFa1s5DEFc+T9mEzPAOCVPgC7A1V+UgZ
         OCL6U+QeCxApN0QyyW5xp9cm43VsADAiPVisvH3YpP/vcmQJr263xeSypD9/gRlKFEHW
         RnxA==
X-Forwarded-Encrypted: i=1; AL+hErHnn9BEeYfFSZOYpTf2k+Pv/Yb7D+gNjGKzmL3Az/8BhMIJ+ihhnXYMq4nFyC7SHBCYgn2G@lists.linux.dev
X-Gm-Message-State: AB4q+uE1+dat115Xa9lCqAtIjOez/c44VR+Uw799VDvgY0w7o/F/WDbb
	6PUwDC8bhr3Dhjw837fQGnm4DZ2kFmwT+Ob6BbOKsTj22TwoLwCoEn3Y
X-Gm-Gg: AZFdTZdYC773to+uNX0kx7lrYVA6y8N/VgKWvhD/XAHf/U4ANrVVW8EIKivuDDe40UZ
	NvwfHbLpdmdYE2D5A0eEVVJSSuf7oc4UY+h8fuC5rSclXl94hhQpJzIoNRE0FrAZ4LM9zyu/vGN
	h8lGRQd5b51pzVj3oOOUEcD2fr7fXowdwBofhrm4Bgjv8WDBwmMJLpC3ifBh4jchmyLhT0eIUxw
	hdpFkJ9T5AAeyY+VZ0ZrtqgjaYE/XbmSaOQrg6LOcgvonImK0gQ36BS8azk4i2oVsb1lXUBpLvC
	J6JUHGOgoW8zTRzkVMSboZsUNHqrUFhUFa9bz+ocASrYvYvF4V71Ta+uLG0bgdlgQitR3zeBcct
	O1TpR6F+WtsCpcJemtaR+wvJPQB7RkKExnKlrSq+R8HEtayqgpRxQznhFlwghUgpANUqofbBhUI
	HDmwbM8MlhAplGDZIXtnwhe6HGYJsFYy3rUiEEBZD9pksOzQ8BxsHkvh9YWpiIpB4tC348n1CxM
	wI/3EkTypk+ZEQCJqkvqu/7HMKedkK/QK+mKhrZoOjjA6Q13ALSa+8q9YijF6GaGF+SM03ONUZ0
	wt9MZq7R8np5pzD9exRBnsDIJDjNT0btm8lfK3LaMgW46EUpem5cSYEP48faJ8W/4wF29CsJXx3
	HCEK7nFPuruIjWjH1htRBHjX7nYL9j90K7w==
X-Received: by 2002:a05:6000:2b89:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4e1ba840a64mr577754f8f.24.1796844426278;
        Wed, 09 Dec 2026 11:27:06 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:05 -0800 (PST)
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
Subject: [PATCH net-next v25 06/15] net: phylink: add capabilities helpers and track modified advertising
Date: Wed,  9 Dec 2026 20:26:30 +0100
Message-ID: <20261209192644.816952-7-ansuelsmth@gmail.com>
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

In preparation for PCS release and late attach, introduce helpers to
recalculate capabilities when a PCS is removed or added and track which
advertising modes the user has disabled.

To achieve this, add advertising and user_disabled_advertising masks to
struct phylink. The advertising mask holds the full validated advertisement
before applying the phylink user restrictions. The
user_disabled_advertising mask records the modes the user has disabled.

Without an attached PHY, phylink_update_user_disabled_advertising() uses
the ethtool link settings request captured before interface-specific
validation. It preserves restrictions for modes absent from the current
full advertisement so they survive PCS removal and late attach.
User-requested pause changes also update the Pause and Asym_Pause bits in
the mask.

phylink_update_capabilities() recalculates the supported modes and the full
advertisement. For links without a PHY, it applies the user-disabled mask
when updating link_config.advertising.

phylink_create() initializes pl->advertising and link_config.advertising
and uses phylink_update_capabilities() for initial validation.

phylink_update_mac_pause_capabilities() uses the same helper and keeps the
user-disabled mask intact when updating the pause state.

Factor out the fixed-link, in-band, PHY and SFP capability calculations so
they can be reused after the initial link configuration.

For optical SFPs, keep the module's original interface and link-mode
masks. Derive sfp_interfaces from the module mask and current phylink
support. Validate a copy of sfp_support and pass the restricted mask to
phylink_sfp_set_config(). Clear cached module capabilities if insertion
fails. Apply the user-disabled mask during interface selection and clear
it when the SFP module is removed.

For PHYs, validate the advertisement currently applied by phylib. During
PHY bringup, complete EEE clock setup before committing the PHY-derived
link state and restrict the initial PHY advertisement to the validated
modes.

Update phy_set_asym_pause() under the PHY mutex and apply the new pause
settings to the advertisement saved by speed down so they are retained at
speed up.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phy_device.c |   8 +-
 drivers/net/phy/phylink.c    | 785 +++++++++++++++++++++++------------
 2 files changed, 535 insertions(+), 258 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 60440b62e6c7..e544bdbc666e 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -3158,12 +3158,18 @@ void phy_set_asym_pause(struct phy_device *phydev, bool rx, bool tx)
 {
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(oldadv);
 
+	mutex_lock(&phydev->lock);
 	linkmode_copy(oldadv, phydev->advertising);
 	linkmode_set_pause(phydev->advertising, tx, rx);
 
+	/* Keep the new pause settings in the advertisement saved by speed down */
+	if (!linkmode_empty(phydev->adv_old))
+		linkmode_set_pause(phydev->adv_old, tx, rx);
+
 	if (!linkmode_equal(oldadv, phydev->advertising) &&
 	    phydev->autoneg)
-		phy_start_aneg(phydev);
+		_phy_start_aneg(phydev);
+	mutex_unlock(&phydev->lock);
 }
 EXPORT_SYMBOL(phy_set_asym_pause);
 
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 9c8affe65ae1..ffec9cfc9ce9 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -67,6 +67,8 @@ struct phylink {
 	u8 link_port;			/* The current non-phy ethtool port */
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(supported);
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(supported_lpi);
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(advertising);
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(user_disabled_advertising);
 
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
@@ -110,6 +112,7 @@ struct phylink {
 
 	struct sfp_bus *sfp_bus;
 	bool sfp_may_have_phy;
+	DECLARE_PHY_INTERFACE_MASK(sfp_module_interfaces);
 	DECLARE_PHY_INTERFACE_MASK(sfp_interfaces);
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(sfp_support);
 	u8 sfp_port;
@@ -825,12 +828,310 @@ static void phylink_fill_fixedlink_supported(unsigned long *supported)
 	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT, supported);
 }
 
+static int phylink_parse_fixedlink_capabilities(struct phylink *pl,
+						unsigned long *supported,
+						struct phylink_link_state *config)
+{
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(mask) = { 0, };
+	const struct link_capabilities *c = NULL;
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(match);
+	int ret;
+
+	lockdep_assert_held(&pl->state_mutex);
+
+	/* Prefer a Base-T match to preserve existing ethtool link modes. */
+	linkmode_zero(supported);
+	phylink_fill_fixedlink_supported(supported);
+	linkmode_copy(config->advertising, supported);
+	if (!__phylink_validate(pl, supported, config))
+		c = phy_caps_lookup(config->speed, config->duplex,
+				    supported, true);
+
+	if (!c) {
+		/* The Base-T mask ends at 10G and can miss slower links
+		 * whose PCS only allows modes such as 1000baseX. Retry
+		 * with all modes and use the result only if validation
+		 * leaves an exact speed and duplex match.
+		 */
+		linkmode_fill(supported);
+		linkmode_copy(config->advertising, supported);
+		ret = __phylink_validate(pl, supported, config);
+		if (ret)
+			return ret;
+
+		c = phy_caps_lookup(config->speed, config->duplex,
+				    supported, true);
+		if (!c)
+			return -EINVAL;
+	}
+
+	linkmode_and(match, supported, c->linkmodes);
+
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Pause_BIT, mask);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT, mask);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, mask);
+	linkmode_and(supported, supported, mask);
+
+	phylink_set(supported, MII);
+	linkmode_or(supported, supported, match);
+	linkmode_or(config->lp_advertising, config->lp_advertising, match);
+	linkmode_and(config->advertising, config->advertising,
+		     supported);
+
+	return 0;
+}
+
+static int phylink_parse_inband_capabilities(struct phylink *pl,
+					     unsigned long *supported,
+					     struct phylink_link_state *config)
+{
+	unsigned long caps;
+
+	lockdep_assert_held(&pl->state_mutex);
+
+	linkmode_zero(supported);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_MII_BIT, supported);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, supported);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT, supported);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Pause_BIT, supported);
+
+	switch (config->interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_PSGMII:
+	case PHY_INTERFACE_MODE_QSGMII:
+	case PHY_INTERFACE_MODE_QUSGMII:
+	case PHY_INTERFACE_MODE_RGMII:
+	case PHY_INTERFACE_MODE_RGMII_ID:
+	case PHY_INTERFACE_MODE_RGMII_RXID:
+	case PHY_INTERFACE_MODE_RGMII_TXID:
+	case PHY_INTERFACE_MODE_RTBI:
+	case PHY_INTERFACE_MODE_1000BASEX:
+	case PHY_INTERFACE_MODE_2500BASEX:
+	case PHY_INTERFACE_MODE_5GBASER:
+	case PHY_INTERFACE_MODE_25GBASER:
+	case PHY_INTERFACE_MODE_USXGMII:
+	case PHY_INTERFACE_MODE_10G_QXGMII:
+	case PHY_INTERFACE_MODE_10GKR:
+	case PHY_INTERFACE_MODE_10GBASER:
+	case PHY_INTERFACE_MODE_XLGMII:
+	case PHY_INTERFACE_MODE_50GBASER:
+	case PHY_INTERFACE_MODE_LAUI:
+	case PHY_INTERFACE_MODE_100GBASEP:
+		caps = ~(MAC_SYM_PAUSE | MAC_ASYM_PAUSE);
+		caps = phylink_get_capabilities(config->interface, caps,
+						RATE_MATCH_NONE);
+		phylink_caps_to_linkmodes(supported, caps);
+		break;
+
+	default:
+		phylink_err(pl,
+			    "incorrect link mode %s for in-band status\n",
+			    phy_modes(config->interface));
+		return -EINVAL;
+	}
+
+	/* A required PCS may become available after phylink is created. */
+	if (test_bit(config->interface, pl->config->pcs_interfaces) &&
+	    !test_bit(config->interface, pl->supported_interfaces))
+		return -ENODEV;
+
+	linkmode_copy(config->advertising, supported);
+
+	if (__phylink_validate(pl, supported, config)) {
+		phylink_err(pl,
+			    "failed to validate link configuration for in-band status\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+enum inband_type {
+	INBAND_NONE,
+	INBAND_CISCO_SGMII,
+	INBAND_BASEX,
+};
+
+static enum inband_type phylink_get_inband_type(phy_interface_t interface)
+{
+	switch (interface) {
+	case PHY_INTERFACE_MODE_SGMII:
+	case PHY_INTERFACE_MODE_PSGMII:
+	case PHY_INTERFACE_MODE_QSGMII:
+	case PHY_INTERFACE_MODE_QUSGMII:
+	case PHY_INTERFACE_MODE_USXGMII:
+	case PHY_INTERFACE_MODE_10G_QXGMII:
+		/* These protocols are designed for use with a PHY which
+		 * communicates its negotiation result back to the MAC via
+		 * inband communication. Note: there exist PHYs that run
+		 * with SGMII but do not send the inband data.
+		 */
+		return INBAND_CISCO_SGMII;
+
+	case PHY_INTERFACE_MODE_1000BASEX:
+	case PHY_INTERFACE_MODE_2500BASEX:
+		/* 1000base-X is designed for use media-side for Fibre
+		 * connections, and thus the Autoneg bit needs to be
+		 * taken into account. We also do this for 2500base-X
+		 * as well, but drivers may not support this, so may
+		 * need to override this.
+		 */
+		return INBAND_BASEX;
+
+	default:
+		return INBAND_NONE;
+	}
+}
+
+static void phylink_sfp_update_capabilities(const unsigned long *interfaces,
+					    unsigned long *supported,
+					    struct phylink_link_state *config,
+					    phy_interface_t interface)
+{
+	enum inband_type inband_type;
+
+	inband_type = phylink_get_inband_type(interface);
+	if (inband_type == INBAND_NONE) {
+		/*
+		 * If this is the sole interface, and there is no inband
+		 * support, clear the advertising mask and Autoneg bit in
+		 * the support mask. Otherwise, just clear the Autoneg bit
+		 * in the advertising mask.
+		 */
+		if (phy_interface_weight(interfaces) == 1) {
+			linkmode_clear_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
+					   supported);
+			linkmode_zero(config->advertising);
+		} else {
+			linkmode_clear_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
+					   config->advertising);
+		}
+	}
+}
+
+static int phylink_phy_update_capabilities(struct phylink *pl, struct phy_device *phy,
+					   phy_interface_t interface)
+{
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(supported);
+	struct phylink_link_state config;
+	int ret;
+
+	lockdep_assert_held(&pl->phydev_mutex);
+	lockdep_assert_held(&phy->lock);
+	lockdep_assert_held(&pl->state_mutex);
+
+	memset(&config, 0, sizeof(config));
+	linkmode_copy(supported, phy->supported);
+	/* Use the advertisement phylib is currently applying */
+	linkmode_copy(config.advertising, phy->advertising);
+	config.interface = interface;
+
+	ret = __phylink_validate_phy(pl, phy, supported, &config);
+	if (ret) {
+		phylink_warn(pl, "validation of %s with support %*pb and advertisement %*pb failed: %pe\n",
+			     phy_modes(config.interface),
+			     __ETHTOOL_LINK_MODE_MASK_NBITS, phy->supported,
+			     __ETHTOOL_LINK_MODE_MASK_NBITS, config.advertising,
+			     ERR_PTR(ret));
+		return ret;
+	}
+
+	linkmode_copy(pl->supported, supported);
+	linkmode_copy(pl->link_config.advertising, config.advertising);
+	linkmode_copy(pl->advertising, pl->link_config.advertising);
+
+	return 0;
+}
+
+static int phylink_update_capabilities(struct phylink *pl,
+				       struct phylink_link_state *config)
+{
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(supported);
+	struct phylink_link_state state = *config;
+	int ret;
+
+	if (pl->phydev) {
+		lockdep_assert_held(&pl->phydev_mutex);
+		lockdep_assert_held(&pl->phydev->lock);
+	}
+	lockdep_assert_held(&pl->state_mutex);
+
+	if (pl->phydev) {
+		ret = phylink_phy_update_capabilities(pl, pl->phydev,
+						      pl->phy_state.interface);
+		if (ret)
+			goto clear;
+		return 0;
+	}
+
+	if (pl->cfg_link_an_mode == MLO_AN_FIXED) {
+		ret = phylink_parse_fixedlink_capabilities(pl, supported,
+							   &state);
+		goto apply;
+	}
+
+	/*
+	 * Revalidate SFP modes before generic in-band capabilities, so module
+	 * EEPROM limits are retained for in-band SFP configurations.
+	 */
+	if (pl->sfp_bus && state.interface != PHY_INTERFACE_MODE_NA &&
+	    !phy_interface_empty(pl->sfp_module_interfaces)) {
+		__ETHTOOL_DECLARE_LINK_MODE_MASK(active_supported);
+
+		phy_interface_and(pl->sfp_interfaces, pl->sfp_module_interfaces,
+				  pl->supported_interfaces);
+		linkmode_copy(supported, pl->sfp_support);
+		linkmode_copy(state.advertising, pl->sfp_support);
+		ret = __phylink_validate_mask(pl, NULL, supported, &state,
+					      pl->sfp_interfaces);
+		if (ret)
+			goto clear;
+
+		phylink_sfp_update_capabilities(pl->sfp_interfaces, supported,
+						&state, state.interface);
+
+		/*
+		 * Keep alternate modes available for interface selection, but
+		 * only advertise modes that the current interface can use.
+		 */
+		linkmode_copy(active_supported, pl->sfp_support);
+		ret = __phylink_validate(pl, active_supported, &state);
+		goto apply;
+	}
+
+	if (pl->cfg_link_an_mode == MLO_AN_INBAND) {
+		ret = phylink_parse_inband_capabilities(pl, supported, &state);
+		goto apply;
+	}
+
+	/* No media is attached yet. Recalculate the generic capabilities */
+	linkmode_fill(supported);
+	linkmode_copy(state.advertising, supported);
+	ret = __phylink_validate(pl, supported, &state);
+
+apply:
+	if (ret)
+		goto clear;
+
+	linkmode_copy(pl->supported, supported);
+	linkmode_copy(pl->advertising, state.advertising);
+	linkmode_copy(config->lp_advertising, state.lp_advertising);
+	/* Keep user-disabled modes out of the active advertisement */
+	linkmode_andnot(config->advertising, pl->advertising,
+			pl->user_disabled_advertising);
+	return 0;
+
+clear:
+	/* Keep user restrictions so they can be reapplied on recovery. */
+	linkmode_zero(pl->supported);
+	linkmode_zero(pl->advertising);
+	linkmode_zero(config->advertising);
+	return ret;
+}
+
 static int phylink_parse_fixedlink(struct phylink *pl,
 				   const struct fwnode_handle *fwnode)
 {
-	__ETHTOOL_DECLARE_LINK_MODE_MASK(match) = { 0, };
-	__ETHTOOL_DECLARE_LINK_MODE_MASK(mask) = { 0, };
-	const struct link_capabilities *c;
 	struct fwnode_handle *fixed_node;
 	struct gpio_desc *desc;
 	u32 speed;
@@ -902,36 +1203,13 @@ static int phylink_parse_fixedlink(struct phylink *pl,
 		phylink_warn(pl, "fixed link specifies half duplex for %dMbps link?\n",
 			     pl->link_config.speed);
 
-	linkmode_zero(pl->supported);
-	phylink_fill_fixedlink_supported(pl->supported);
-
-	linkmode_copy(pl->link_config.advertising, pl->supported);
-	phylink_validate(pl, pl->supported, &pl->link_config);
-
-	c = phy_caps_lookup(pl->link_config.speed, pl->link_config.duplex,
-			    pl->supported, true);
-	if (c)
-		linkmode_and(match, pl->supported, c->linkmodes);
-
-	linkmode_set_bit(ETHTOOL_LINK_MODE_Pause_BIT, mask);
-	linkmode_set_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT, mask);
-	linkmode_set_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, mask);
-	linkmode_and(pl->supported, pl->supported, mask);
-
-	phylink_set(pl->supported, MII);
-
-	if (c) {
-		linkmode_or(pl->supported, pl->supported, match);
-		linkmode_or(pl->link_config.lp_advertising,
-			    pl->link_config.lp_advertising, match);
-	} else {
+	mutex_lock(&pl->state_mutex);
+	ret = phylink_update_capabilities(pl, &pl->link_config);
+	mutex_unlock(&pl->state_mutex);
+	if (ret)
 		phylink_warn(pl, "fixed link %s duplex %dMbps not recognised\n",
 			     pl->link_config.duplex == DUPLEX_FULL ? "full" : "half",
 			     pl->link_config.speed);
-	}
-
-	linkmode_and(pl->link_config.advertising, pl->link_config.advertising,
-		     pl->supported);
 
 	pl->link_config.link = 1;
 	pl->link_config.an_complete = 1;
@@ -944,7 +1222,7 @@ static int phylink_parse_mode(struct phylink *pl,
 {
 	struct fwnode_handle *dn;
 	const char *managed;
-	unsigned long caps;
+	int ret;
 
 	if (pl->config->default_an_inband)
 		pl->cfg_link_an_mode = MLO_AN_INBAND;
@@ -966,54 +1244,11 @@ static int phylink_parse_mode(struct phylink *pl,
 	}
 
 	if (pl->cfg_link_an_mode == MLO_AN_INBAND) {
-		linkmode_zero(pl->supported);
-		phylink_set(pl->supported, MII);
-		phylink_set(pl->supported, Autoneg);
-		phylink_set(pl->supported, Asym_Pause);
-		phylink_set(pl->supported, Pause);
-
-		switch (pl->link_config.interface) {
-		case PHY_INTERFACE_MODE_SGMII:
-		case PHY_INTERFACE_MODE_PSGMII:
-		case PHY_INTERFACE_MODE_QSGMII:
-		case PHY_INTERFACE_MODE_QUSGMII:
-		case PHY_INTERFACE_MODE_RGMII:
-		case PHY_INTERFACE_MODE_RGMII_ID:
-		case PHY_INTERFACE_MODE_RGMII_RXID:
-		case PHY_INTERFACE_MODE_RGMII_TXID:
-		case PHY_INTERFACE_MODE_RTBI:
-		case PHY_INTERFACE_MODE_1000BASEX:
-		case PHY_INTERFACE_MODE_2500BASEX:
-		case PHY_INTERFACE_MODE_5GBASER:
-		case PHY_INTERFACE_MODE_25GBASER:
-		case PHY_INTERFACE_MODE_USXGMII:
-		case PHY_INTERFACE_MODE_10G_QXGMII:
-		case PHY_INTERFACE_MODE_10GKR:
-		case PHY_INTERFACE_MODE_10GBASER:
-		case PHY_INTERFACE_MODE_XLGMII:
-		case PHY_INTERFACE_MODE_50GBASER:
-		case PHY_INTERFACE_MODE_LAUI:
-		case PHY_INTERFACE_MODE_100GBASEP:
-			caps = ~(MAC_SYM_PAUSE | MAC_ASYM_PAUSE);
-			caps = phylink_get_capabilities(pl->link_config.interface, caps,
-							RATE_MATCH_NONE);
-			phylink_caps_to_linkmodes(pl->supported, caps);
-			break;
-
-		default:
-			phylink_err(pl,
-				    "incorrect link mode %s for in-band status\n",
-				    phy_modes(pl->link_config.interface));
-			return -EINVAL;
-		}
-
-		linkmode_copy(pl->link_config.advertising, pl->supported);
-
-		if (phylink_validate(pl, pl->supported, &pl->link_config)) {
-			phylink_err(pl,
-				    "failed to validate link configuration for in-band status\n");
-			return -EINVAL;
-		}
+		mutex_lock(&pl->state_mutex);
+		ret = phylink_update_capabilities(pl, &pl->link_config);
+		mutex_unlock(&pl->state_mutex);
+		if (ret && ret != -ENODEV)
+			return ret;
 	}
 
 	return 0;
@@ -1201,43 +1436,6 @@ static void phylink_pcs_an_restart(struct phylink *pl)
 		pl->pcs->ops->pcs_an_restart(pl->pcs);
 }
 
-enum inband_type {
-	INBAND_NONE,
-	INBAND_CISCO_SGMII,
-	INBAND_BASEX,
-};
-
-static enum inband_type phylink_get_inband_type(phy_interface_t interface)
-{
-	switch (interface) {
-	case PHY_INTERFACE_MODE_SGMII:
-	case PHY_INTERFACE_MODE_PSGMII:
-	case PHY_INTERFACE_MODE_QSGMII:
-	case PHY_INTERFACE_MODE_QUSGMII:
-	case PHY_INTERFACE_MODE_USXGMII:
-	case PHY_INTERFACE_MODE_10G_QXGMII:
-		/* These protocols are designed for use with a PHY which
-		 * communicates its negotiation result back to the MAC via
-		 * inband communication. Note: there exist PHYs that run
-		 * with SGMII but do not send the inband data.
-		 */
-		return INBAND_CISCO_SGMII;
-
-	case PHY_INTERFACE_MODE_1000BASEX:
-	case PHY_INTERFACE_MODE_2500BASEX:
-		/* 1000base-X is designed for use media-side for Fibre
-		 * connections, and thus the Autoneg bit needs to be
-		 * taken into account. We also do this for 2500base-X
-		 * as well, but drivers may not support this, so may
-		 * need to override this.
-		 */
-		return INBAND_BASEX;
-
-	default:
-		return INBAND_NONE;
-	}
-}
-
 /**
  * phylink_pcs_neg_mode() - helper to determine PCS inband mode
  * @pl: a pointer to a &struct phylink returned from phylink_create()
@@ -2083,6 +2281,7 @@ int phylink_set_fixed_link(struct phylink *pl,
 	adv = pl->link_config.advertising;
 	linkmode_and(adv, pl->supported, c->linkmodes);
 	linkmode_set_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, adv);
+	linkmode_copy(pl->advertising, adv);
 
 	pl->link_config.speed = state->speed;
 	pl->link_config.duplex = state->duplex;
@@ -2152,10 +2351,12 @@ static int phylink_fill_available_pcs(struct phylink *pl,
  * phylink_update_pause_state() - Update the phylink pause frame configuration
  * @pl: a pointer to a &struct phylink instance
  * @pause_state: bitmask indicating the new pause state
+ * @user_config: whether the pause state was requested by the user
  *
  * Update the MAC pause frame (flow control) state for the phylink instance.
  */
-static void phylink_update_pause_state(struct phylink *pl, int pause_state)
+static void phylink_update_pause_state(struct phylink *pl, int pause_state,
+				       bool user_config)
 {
 	struct phylink_link_state *config = &pl->link_config;
 	bool tx_pause = !!(pause_state & MLO_PAUSE_TX);
@@ -2180,6 +2381,17 @@ static void phylink_update_pause_state(struct phylink *pl, int pause_state)
 	linkmode_set_pause(config->advertising, tx_pause,
 			   rx_pause);
 
+	if (user_config && !pl->phydev) {
+		unsigned long *disabled = pl->user_disabled_advertising;
+
+		linkmode_mod_bit(ETHTOOL_LINK_MODE_Pause_BIT, disabled,
+				 !linkmode_test_bit(ETHTOOL_LINK_MODE_Pause_BIT,
+						    config->advertising));
+		linkmode_mod_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT, disabled,
+				 !linkmode_test_bit(ETHTOOL_LINK_MODE_Asym_Pause_BIT,
+						    config->advertising));
+	}
+
 	manual_changed = (config->pause ^ pause_state) & MLO_PAUSE_AN ||
 			 (!(pause_state & MLO_PAUSE_AN) &&
 			   (config->pause ^ pause_state) & MLO_PAUSE_TXRX_MASK);
@@ -2212,6 +2424,20 @@ static void phylink_update_pause_state(struct phylink *pl, int pause_state)
 	}
 }
 
+static void phylink_update_user_disabled_advertising(struct phylink *pl,
+						     const unsigned long *advertising)
+{
+	lockdep_assert_held(&pl->state_mutex);
+
+	/* Track omissions from the current interface's full advertisement and
+	 * keep restrictions for other interfaces until explicitly re-enabled.
+	 */
+	linkmode_or(pl->user_disabled_advertising,
+		    pl->user_disabled_advertising, pl->advertising);
+	linkmode_andnot(pl->user_disabled_advertising,
+			pl->user_disabled_advertising, advertising);
+}
+
 /**
  * phylink_update_mac_pause_capabilities() - Dynamically update MAC pause
  * @pl: a pointer to a &struct phylink returned from phylink_create()
@@ -2224,8 +2450,9 @@ static void phylink_update_pause_state(struct phylink *pl, int pause_state)
 void phylink_update_mac_pause_capabilities(struct phylink *pl, unsigned long mac_pause)
 {
 	struct phylink_link_state *config = &pl->link_config;
+	struct phy_device *phydev;
 	unsigned long old_pause;
-	int pause_state;
+	int pause_state, ret;
 
 	ASSERT_RTNL();
 
@@ -2238,20 +2465,16 @@ void phylink_update_mac_pause_capabilities(struct phylink *pl, unsigned long mac
 	if (old_pause == mac_pause)
 		return;
 
+	mutex_lock(&pl->phydev_mutex);
+	phydev = pl->phydev;
+	if (phydev)
+		mutex_lock(&phydev->lock);
 	mutex_lock(&pl->state_mutex);
 
 	pl->config->mac_capabilities &= ~(MAC_SYM_PAUSE | MAC_ASYM_PAUSE);
 	pl->config->mac_capabilities |= mac_pause;
 
-	phylink_set(pl->supported, Pause);
-	phylink_set(pl->supported, Asym_Pause);
-
-	if (pl->phydev)
-		linkmode_and(pl->supported, pl->supported, pl->phydev->supported);
-	else if (pl->sfp_bus)
-		linkmode_and(pl->supported, pl->supported, pl->sfp_support);
-
-	__phylink_validate(pl, pl->supported, config);
+	ret = phylink_update_capabilities(pl, config);
 
 	pause_state = config->pause;
 
@@ -2263,8 +2486,13 @@ void phylink_update_mac_pause_capabilities(struct phylink *pl, unsigned long mac
 	}
 
 	mutex_unlock(&pl->state_mutex);
+	if (phydev)
+		mutex_unlock(&phydev->lock);
+	mutex_unlock(&pl->phydev_mutex);
 
-	phylink_update_pause_state(pl, pause_state);
+	/* Let phylib detect the change against the current PHY advertisement */
+	if (!ret)
+		phylink_update_pause_state(pl, pause_state, false);
 }
 EXPORT_SYMBOL_GPL(phylink_update_mac_pause_capabilities);
 
@@ -2429,9 +2657,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 
 	mutex_lock(&pl->state_mutex);
 	phylink_parse_supported_interfaces(pl);
-	linkmode_fill(pl->supported);
-	linkmode_copy(pl->link_config.advertising, pl->supported);
-	__phylink_validate(pl, pl->supported, &pl->link_config);
+	phylink_update_capabilities(pl, &pl->link_config);
 	mutex_unlock(&pl->state_mutex);
 
 	ret = phylink_parse_mode(pl, fwnode);
@@ -2544,11 +2770,19 @@ static void phylink_phy_change(struct phy_device *phydev, bool up)
 static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 			       phy_interface_t interface)
 {
-	__ETHTOOL_DECLARE_LINK_MODE_MASK(supported);
-	struct phylink_link_state config;
+	bool tx_clk_stop;
 	char *irq_str;
 	int ret;
 
+	/* Finish clock setup before committing the PHY-derived link state */
+	tx_clk_stop = phy_eee_tx_clock_stop_capable(phy) > 0;
+	if (pl->mac_supports_eee_ops) {
+		ret = phy_eee_rx_clock_stop(phy,
+					    pl->config->eee_rx_clk_stop_enable);
+		if (ret && ret != -EOPNOTSUPP)
+			return ret;
+	}
+
 	/*
 	 * This is the new way of dealing with flow control for PHYs,
 	 * as described by Timur Tabi in commit 529ed1275263 ("net: phy:
@@ -2558,25 +2792,21 @@ static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 	 */
 	phy_support_asym_pause(phy);
 
+	mutex_lock(&pl->phydev_mutex);
 	mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
-	memset(&config, 0, sizeof(config));
-	linkmode_copy(supported, phy->supported);
-	linkmode_copy(config.advertising, phy->advertising);
-	config.interface = interface;
 
-	ret = __phylink_validate_phy(pl, phy, supported, &config);
-	mutex_unlock(&pl->state_mutex);
-	mutex_unlock(&phy->lock);
+	ret = phylink_phy_update_capabilities(pl, phy, interface);
 	if (ret) {
-		phylink_warn(pl, "validation of %s with support %*pb and advertisement %*pb failed: %pe\n",
-			     phy_modes(config.interface),
-			     __ETHTOOL_LINK_MODE_MASK_NBITS, phy->supported,
-			     __ETHTOOL_LINK_MODE_MASK_NBITS, config.advertising,
-			     ERR_PTR(ret));
+		mutex_unlock(&pl->state_mutex);
+		mutex_unlock(&phy->lock);
+		mutex_unlock(&pl->phydev_mutex);
 		return ret;
 	}
 
+	/* Restrict the initial PHY advertisement to the validated modes */
+	linkmode_copy(phy->advertising, pl->link_config.advertising);
+
 	phy->phylink = pl;
 	phy->phy_link_change = phylink_phy_change;
 
@@ -2586,19 +2816,11 @@ static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 		     dev_name(&phy->mdio.dev), phy->drv->name, irq_str);
 	kfree(irq_str);
 
-	mutex_lock(&pl->phydev_mutex);
-	mutex_lock(&phy->lock);
-	mutex_lock(&pl->state_mutex);
 	pl->phy_state.interface = interface;
 	pl->phy_state.pause = MLO_PAUSE_NONE;
 	pl->phy_state.speed = SPEED_UNKNOWN;
 	pl->phy_state.duplex = DUPLEX_UNKNOWN;
 	pl->phy_state.rate_matching = RATE_MATCH_NONE;
-	linkmode_copy(pl->supported, supported);
-	linkmode_copy(pl->link_config.advertising, config.advertising);
-
-	/* Restrict the phy advertisement according to the MAC support. */
-	linkmode_copy(phy->advertising, config.advertising);
 
 	/* If the MAC supports phylink managed EEE, restrict the EEE
 	 * advertisement according to the MAC's LPI capabilities.
@@ -2629,6 +2851,12 @@ static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 		phy_disable_eee(phy);
 	}
 
+	if (pl->config->mac_managed_pm)
+		phy->mac_managed_pm = true;
+
+	pl->mac_tx_clk_stop = tx_clk_stop;
+	pl->phydev = phy;
+
 	mutex_unlock(&pl->state_mutex);
 	mutex_unlock(&phy->lock);
 	mutex_unlock(&pl->phydev_mutex);
@@ -2639,37 +2867,6 @@ static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 		    __ETHTOOL_LINK_MODE_MASK_NBITS, pl->supported,
 		    __ETHTOOL_LINK_MODE_MASK_NBITS, phy->advertising);
 
-	if (pl->config->mac_managed_pm)
-		phy->mac_managed_pm = true;
-
-	/* Allow the MAC to stop its clock if the PHY has the capability */
-	pl->mac_tx_clk_stop = phy_eee_tx_clock_stop_capable(phy) > 0;
-
-	if (pl->mac_supports_eee_ops) {
-		/* Explicitly configure whether the PHY is allowed to stop it's
-		 * receive clock.
-		 */
-		ret = phy_eee_rx_clock_stop(phy,
-					    pl->config->eee_rx_clk_stop_enable);
-		if (ret == -EOPNOTSUPP)
-			ret = 0;
-	}
-
-	if (ret)
-		return ret;
-
-	/* Nothing below can fail, so the PHY can be recorded now. Doing it
-	 * here rather than above keeps a failed bringup from leaving
-	 * pl->phydev pointing at a PHY the caller is about to detach.
-	 */
-	mutex_lock(&pl->phydev_mutex);
-	mutex_lock(&phy->lock);
-	mutex_lock(&pl->state_mutex);
-	pl->phydev = phy;
-	mutex_unlock(&pl->state_mutex);
-	mutex_unlock(&phy->lock);
-	mutex_unlock(&pl->phydev_mutex);
-
 	if (phy_interrupt_is_valid(phy))
 		phy_request_interrupt(phy);
 
@@ -3405,6 +3602,17 @@ int phylink_ethtool_ksettings_get(struct phylink *pl,
 	linkmode_copy(kset->link_modes.supported, pl->supported);
 
 	switch (pl->act_link_an_mode) {
+	case MLO_AN_PHY:
+		if (!pl->phydev) {
+			/* Use the saved configuration before the MAC/PCS has
+			 * been configured.
+			 */
+			mutex_lock(&pl->state_mutex);
+			phylink_get_ksettings(&pl->link_config, kset);
+			mutex_unlock(&pl->state_mutex);
+		}
+		break;
+
 	case MLO_AN_FIXED:
 		/* We are using fixed settings. Report these as the
 		 * current link settings - and note that these also
@@ -3463,6 +3671,7 @@ static bool phylink_validate_pcs_inband_autoneg(struct phylink *pl,
 int phylink_ethtool_ksettings_set(struct phylink *pl,
 				  const struct ethtool_link_ksettings *kset)
 {
+	const unsigned long *advertising = kset->link_modes.advertising;
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(support);
 	const struct link_capabilities *c;
 	struct phylink_link_state config;
@@ -3499,8 +3708,7 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 
 	config = pl->link_config;
 	/* Mask out unsupported advertisements */
-	linkmode_and(config.advertising, kset->link_modes.advertising,
-		     pl->supported);
+	linkmode_and(config.advertising, advertising, pl->supported);
 
 	/* FIXME: should we reject autoneg if phy/mac does not support it? */
 	switch (kset->base.autoneg) {
@@ -3599,6 +3807,25 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 		return -EINVAL;
 
 	mutex_lock(&pl->state_mutex);
+	if (pl->sfp_bus && pl->link_config.interface != config.interface) {
+		struct phylink_link_state state = config;
+
+		/* Cache the full advertisement of the new interface. */
+		linkmode_copy(state.advertising, support);
+		phylink_sfp_update_capabilities(pl->sfp_interfaces, support,
+						&state, config.interface);
+		linkmode_copy(pl->advertising, state.advertising);
+	}
+
+	/* An unchanged mask can be inherited from the old interface. */
+	if (!linkmode_equal(advertising, pl->link_config.advertising))
+		phylink_update_user_disabled_advertising(pl, advertising);
+
+	/* Preserve the autoneg setting across interface changes. */
+	linkmode_mod_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
+			 pl->user_disabled_advertising,
+			 kset->base.autoneg == AUTONEG_DISABLE);
+
 	pl->link_config.speed = config.speed;
 	pl->link_config.duplex = config.duplex;
 
@@ -3612,6 +3839,7 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 		if (!test_bit(PHYLINK_DISABLE_STOPPED,
 			      &pl->phylink_disable_state))
 			phylink_major_config(pl, false, &config);
+
 		pl->link_config.interface = config.interface;
 		linkmode_copy(pl->link_config.advertising, config.advertising);
 	} else if (!linkmode_equal(pl->link_config.advertising,
@@ -3697,7 +3925,7 @@ int phylink_ethtool_set_pauseparam(struct phylink *pl,
 	if (pause->tx_pause)
 		pause_state |= MLO_PAUSE_TX;
 
-	phylink_update_pause_state(pl, pause_state);
+	phylink_update_pause_state(pl, pause_state, true);
 
 	return 0;
 }
@@ -3909,7 +4137,6 @@ static int phylink_mii_read(struct phylink *pl, unsigned int phy_id,
 			val = phylink_mii_emul_read(reg, &state);
 		}
 		break;
-
 	case MLO_AN_PHY:
 		return -EOPNOTSUPP;
 
@@ -4082,27 +4309,54 @@ static void phylink_sfp_detach(void *upstream, struct sfp_bus *bus)
 }
 
 static phy_interface_t phylink_choose_sfp_interface(struct phylink *pl,
-						    const unsigned long *intf)
+						    const unsigned long *intf,
+						    const unsigned long *supported,
+						    const struct phylink_link_state *state)
 {
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(tmp_supported);
+	struct phylink_link_state tmp_state;
 	phy_interface_t interface;
 	size_t i;
 
-	interface = PHY_INTERFACE_MODE_NA;
-	for (i = 0; i < ARRAY_SIZE(phylink_sfp_interface_preference); i++)
-		if (test_bit(phylink_sfp_interface_preference[i], intf)) {
-			interface = phylink_sfp_interface_preference[i];
-			break;
-		}
+	for (i = 0; i < ARRAY_SIZE(phylink_sfp_interface_preference); i++) {
+		interface = phylink_sfp_interface_preference[i];
+		if (!test_bit(interface, intf))
+			continue;
 
-	return interface;
+		tmp_state = *state;
+		tmp_state.interface = interface;
+		linkmode_copy(tmp_supported, supported);
+		if (phylink_validate(pl, tmp_supported, &tmp_state))
+			continue;
+
+		/* Skip this preferred interface if user-disabled in advertising */
+		linkmode_andnot(tmp_state.advertising, tmp_state.advertising,
+				pl->user_disabled_advertising);
+		if (!phylink_is_empty_linkmode(tmp_state.advertising))
+			return interface;
+	}
+
+	return PHY_INTERFACE_MODE_NA;
 }
 
-static void phylink_sfp_set_config(struct phylink *pl, unsigned long *supported,
-				   struct phylink_link_state *state,
-				   bool changed)
+static int phylink_sfp_set_config(struct phylink *pl, unsigned long *supported,
+				  struct phylink_link_state *state,
+				  bool changed)
 {
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(advertising);
 	u8 mode = MLO_AN_INBAND;
 
+	linkmode_copy(advertising, state->advertising);
+	if (!pl->phydev) {
+		linkmode_andnot(advertising, advertising,
+				pl->user_disabled_advertising);
+		if (!phylink_validate_pcs_inband_autoneg(pl, state->interface,
+							 advertising)) {
+			phylink_err(pl, "autoneg setting not compatible with PCS\n");
+			return -EINVAL;
+		}
+	}
+
 	phylink_dbg(pl, "requesting link mode %s/%s with support %*pb\n",
 		    phylink_an_mode_str(mode), phy_modes(state->interface),
 		    __ETHTOOL_LINK_MODE_MASK_NBITS, supported);
@@ -4112,8 +4366,10 @@ static void phylink_sfp_set_config(struct phylink *pl, unsigned long *supported,
 		changed = true;
 	}
 
-	if (!linkmode_equal(pl->link_config.advertising, state->advertising)) {
-		linkmode_copy(pl->link_config.advertising, state->advertising);
+	linkmode_copy(pl->advertising, state->advertising);
+
+	if (!linkmode_equal(pl->link_config.advertising, advertising)) {
+		linkmode_copy(pl->link_config.advertising, advertising);
 		changed = true;
 	}
 
@@ -4129,9 +4385,22 @@ static void phylink_sfp_set_config(struct phylink *pl, unsigned long *supported,
 			     phy_modes(state->interface));
 	}
 
+	pl->link_port = pl->sfp_port;
+
 	if (changed && !test_bit(PHYLINK_DISABLE_STOPPED,
 				 &pl->phylink_disable_state))
 		phylink_mac_initial_config(pl, false);
+
+	return 0;
+}
+
+static void phylink_sfp_clear_capabilities(struct phylink *pl)
+{
+	lockdep_assert_held(&pl->state_mutex);
+
+	phy_interface_zero(pl->sfp_interfaces);
+	phy_interface_zero(pl->sfp_module_interfaces);
+	linkmode_zero(pl->sfp_support);
 }
 
 static int phylink_sfp_config_phy(struct phylink *pl, struct phy_device *phy)
@@ -4140,8 +4409,11 @@ static int phylink_sfp_config_phy(struct phylink *pl, struct phy_device *phy)
 	struct phylink_link_state config;
 	int ret;
 
-	/* We're not using pl->sfp_interfaces, so clear it. */
-	phy_interface_zero(pl->sfp_interfaces);
+	/* The PHY supplies the link capabilities, so clear the optical masks. */
+	mutex_lock(&pl->state_mutex);
+	phylink_sfp_clear_capabilities(pl);
+	mutex_unlock(&pl->state_mutex);
+
 	linkmode_copy(support, phy->supported);
 
 	memset(&config, 0, sizeof(config));
@@ -4178,56 +4450,55 @@ static int phylink_sfp_config_phy(struct phylink *pl, struct phy_device *phy)
 		return ret;
 	}
 
-	pl->link_port = pl->sfp_port;
-
-	phylink_sfp_set_config(pl, support, &config, true);
-
-	return 0;
+	return phylink_sfp_set_config(pl, support, &config, true);
 }
 
 static int phylink_sfp_config_optical(struct phylink *pl)
 {
+	__ETHTOOL_DECLARE_LINK_MODE_MASK(sfp_supported);
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(support);
+	DECLARE_PHY_INTERFACE_MASK(interfaces);
+	const struct sfp_module_caps *caps;
 	struct phylink_link_state config;
-	enum inband_type inband_type;
 	phy_interface_t interface;
 	int ret;
 
+	caps = sfp_get_module_caps(pl->sfp_bus);
 	phylink_dbg(pl, "optical SFP: interfaces=[mac=%*pbl, sfp=%*pbl]\n",
 		    (int)PHY_INTERFACE_MODE_MAX,
 		    pl->supported_interfaces,
 		    (int)PHY_INTERFACE_MODE_MAX,
-		    pl->sfp_interfaces);
+		    caps->interfaces);
 
-	/* Find the union of the supported interfaces by the PCS/MAC and
-	 * the SFP module.
-	 */
-	phy_interface_and(pl->sfp_interfaces, pl->supported_interfaces,
-			  pl->sfp_interfaces);
-	if (phy_interface_empty(pl->sfp_interfaces)) {
+	/* Find the interfaces supported by both the MAC/PCS and the module. */
+	phy_interface_and(interfaces, pl->supported_interfaces,
+			  caps->interfaces);
+	if (phy_interface_empty(interfaces)) {
 		phylink_err(pl, "unsupported SFP module: no common interface modes\n");
 		return -EINVAL;
 	}
 
 	memset(&config, 0, sizeof(config));
-	linkmode_copy(support, pl->sfp_support);
-	linkmode_copy(config.advertising, pl->sfp_support);
+	linkmode_copy(support, caps->link_modes);
+	linkmode_copy(sfp_supported, support);
+	linkmode_copy(config.advertising, caps->link_modes);
 	config.speed = SPEED_UNKNOWN;
 	config.duplex = DUPLEX_UNKNOWN;
 	config.pause = MLO_PAUSE_AN;
 
-	/* For all the interfaces that are supported, reduce the sfp_support
+	/*
+	 * For all the interfaces that are supported, reduce the temporary
 	 * mask to only those link modes that can be supported.
 	 */
-	ret = phylink_validate_mask(pl, pl->sfp_support, &config,
-				    pl->sfp_interfaces);
+	ret = phylink_validate_mask(pl, sfp_supported, &config, interfaces);
 	if (ret) {
 		phylink_err(pl, "unsupported SFP module: validation with support %*pb failed\n",
 			    __ETHTOOL_LINK_MODE_MASK_NBITS, support);
 		return ret;
 	}
 
-	interface = phylink_choose_sfp_interface(pl, pl->sfp_interfaces);
+	interface = phylink_choose_sfp_interface(pl, interfaces, sfp_supported,
+						 &config);
 	if (interface == PHY_INTERFACE_MODE_NA) {
 		phylink_err(pl, "failed to select SFP interface\n");
 		return -EINVAL;
@@ -4236,28 +4507,8 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 	phylink_dbg(pl, "optical SFP: chosen %s interface\n",
 		    phy_modes(interface));
 
-	inband_type = phylink_get_inband_type(interface);
-	if (inband_type == INBAND_NONE) {
-		/* If this is the sole interface, and there is no inband
-		 * support, clear the advertising mask and Autoneg bit in
-		 * the support mask. Otherwise, just clear the Autoneg bit
-		 * in the advertising mask.
-		 */
-		if (phy_interface_weight(pl->sfp_interfaces) == 1) {
-			linkmode_clear_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
-					   pl->sfp_support);
-			linkmode_zero(config.advertising);
-		} else {
-			linkmode_clear_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
-					   config.advertising);
-		}
-	}
-
-	if (!phylink_validate_pcs_inband_autoneg(pl, interface,
-						 config.advertising)) {
-		phylink_err(pl, "autoneg setting not compatible with PCS");
-		return -EINVAL;
-	}
+	phylink_sfp_update_capabilities(interfaces, sfp_supported, &config,
+					interface);
 
 	config.interface = interface;
 
@@ -4270,9 +4521,18 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 		return ret;
 	}
 
-	pl->link_port = pl->sfp_port;
+	ret = phylink_sfp_set_config(pl, sfp_supported, &config, false);
+	if (ret)
+		return ret;
 
-	phylink_sfp_set_config(pl, pl->sfp_support, &config, false);
+	/* Only accepted modules get a removal callback. Publish the module
+	 * capabilities once optical setup succeeds.
+	 */
+	mutex_lock(&pl->state_mutex);
+	phy_interface_copy(pl->sfp_interfaces, interfaces);
+	phy_interface_copy(pl->sfp_module_interfaces, caps->interfaces);
+	linkmode_copy(pl->sfp_support, caps->link_modes);
+	mutex_unlock(&pl->state_mutex);
 
 	return 0;
 }
@@ -4286,8 +4546,16 @@ static int phylink_sfp_module_insert(void *upstream,
 	ASSERT_RTNL();
 
 	caps = sfp_get_module_caps(pl->sfp_bus);
-	phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
-	linkmode_copy(pl->sfp_support, caps->link_modes);
+
+	mutex_lock(&pl->state_mutex);
+	phylink_sfp_clear_capabilities(pl);
+	/* Start each module with a fresh advertisement. */
+	linkmode_zero(pl->user_disabled_advertising);
+	/* Keep interface selection available while waiting for PHY probing. */
+	if (caps->may_have_phy)
+		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+	mutex_unlock(&pl->state_mutex);
+
 	pl->sfp_may_have_phy = caps->may_have_phy;
 	pl->sfp_port = caps->port;
 
@@ -4302,7 +4570,11 @@ static void phylink_sfp_module_remove(void *upstream)
 {
 	struct phylink *pl = upstream;
 
-	phy_interface_zero(pl->sfp_interfaces);
+	mutex_lock(&pl->state_mutex);
+	phylink_sfp_clear_capabilities(pl);
+	/* Advertisement restrictions apply to the module being removed */
+	linkmode_zero(pl->user_disabled_advertising);
+	mutex_unlock(&pl->state_mutex);
 }
 
 static int phylink_add_sfp_mod_port(struct phylink *pl)
@@ -4371,21 +4643,20 @@ static int phylink_sfp_module_start(void *upstream)
 	if (ret)
 		return ret;
 
-	/* If the module may have a PHY but we didn't detect one we
-	 * need to configure the MAC here.
-	 */
+	/* Configure the MAC for optical mode when PHY probing finds no PHY. */
 	if (!pl->sfp_may_have_phy)
 		return 0;
 
 	ret = phylink_sfp_config_optical(pl);
-	if (ret)
-		goto del_mod_port;
-
-	return 0;
+	if (!ret)
+		return 0;
 
-del_mod_port:
 	phylink_del_sfp_mod_port(pl);
 
+	mutex_lock(&pl->state_mutex);
+	phylink_sfp_clear_capabilities(pl);
+	mutex_unlock(&pl->state_mutex);
+
 	return ret;
 }
 
-- 
2.55.0

