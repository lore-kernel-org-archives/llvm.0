Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844426;
	b=aEsj6tatiLjcVAP8CCTL9xnZZjJuTy1R63pQ/U9wycO1Pi8WeXz8/kVz2I1jM6BAzZON
	 sNQrNHzsUMnEaPTZ/auqxpSr4C2Os0yVPymGSobomnfS9M8tlvgzABJbOMkWVhqYew9LZ
	 ZOsMk4ACF78k3kwcKiYI89yUMSybml2LQPh82UxcWPaz0jIVkZYaVfNQFzjv8GQ617xgf
	 1OTkb4xlqkurZ+CCXQ5L5/Q4NN7m7Zcg0KzaFG9998zrK0IiBuAmhamzIIHFhuOBIUcXU
	 YNa6wbQ80qwrMIBHqdpX0NABrPgW+FZkptgS+AvIYKNpvWZ8hO0c1KaL7C+bcTJAgIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iPmOtv4+VoxyrvOdYTY+CwtPlluxoeK1m7OQk+WQEeo=;
	b=vJilrAGd26sOUc+/Z4t1N68Y5pBy99xii6GZV5p4Kv4c25ktUbq4qsvPt4fR5gI3UAJV
	 BYcFLYDBbAm5b8bQcS3v4VVxHH3WK6FMOj0+7AslMrTwvJL7OOea1d0+fkTsZbYwcq9KJ
	 jH00G62bv01wJTsTUipDpXz1vyFPBK6FH2CvDtD5Oa5jqsRbT3E/vYi7R6+LWCZpHsRkT
	 UPXi65yWOkz4N7A2GPRG5h0Gxms/XWHMsrf9fCRU4nbMZmwc1ocBgFCkysjOPUIGfUB86
	 /R8t0ojhhkDc7mO/rkuCssD8hpehW9mhn278CTH/KIQ27/nRoEZMHAzvPxj8myDT5LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wloX/NZ/";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318EB60A2625
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 19:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318EB60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wloX/NZ/
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso13142205e9.1
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 11:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844425; x=1797449225; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iPmOtv4+VoxyrvOdYTY+CwtPlluxoeK1m7OQk+WQEeo=;
        b=wloX/NZ/K6RTHfbBvqq1GcxBep+zwrIaembSmy5i4L3EotH2PiB/NzLe6aMyJwGgZ7
         +XTi6w2oX2wplsgzaVFse+fWBHGb9jspn2g0PZmrMdfNdYMj9uWkPiroh7+7bfhsRurx
         sZcerc5UY/IAlL7QU7/TprFhuYXHBfgKIBEVplaf1MLJ+AgKDwhE3aq8DHeZNRCfwa90
         uzSATZpN+Bev75K9dlzL7i39hxPvKKBgkHME6pqgOan497zux/S+Pb7q14EqwWwfJoxp
         6aure1q3/oNaPIoeBEcWg2WnJwo6G5VDZ8s7b6agzgCvidDR1jHzldS+PNrDY/xHK8qY
         UotQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844425; x=1797449225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iPmOtv4+VoxyrvOdYTY+CwtPlluxoeK1m7OQk+WQEeo=;
        b=z76aQQBQEAJxk6sGVrr+7HAXCOPe55ZljdYl9R0XyKydmIa7qbgGxAQqJXCppj+ouM
         tIFcadNV9x663Gcjcp440j/PU1pyHFdj+QGOFAc0DR0DN/snPvsBXfw5jlQG/Qrs9pSs
         7LkCknhc3e9Ka96mOnVDdA7B4iJ4HULjy/f9YBM70ra0djqSj41Il8W9n0fCCYSr4+/g
         p58ffzB7h02XBn3thZCLnQ/LYRpo1eF2UR/poZjryyFrMLpNIrAWfjJ2Uyu525a6aVO5
         OAkdAgGjhssYWnpgp2p4Gsc7ekZk5ELO4lSIoL8GhaUG0kV0a5CsX33+BK8CVOhe+ciz
         ZxoA==
X-Forwarded-Encrypted: i=1; AL+hErE3iZ/3An5e3/YHpiSzCkpPx27gh21iiLFN7P1XK5Svktwa0EUo204crrTeR3y65IHXLgW0@lists.linux.dev
X-Gm-Message-State: APuU4Z9fghLgdb9p/YLZD3QuU7mQ/vRt5y+0a3TOc1VNIllxbivoq4Pc
	So1383gb1DtjGQR4rWB/lQ1LzgkwR885sY6NpYfJ9XvChb+gvpTwe98q
X-Gm-Gg: AZFdTZedmKbVMLBUQdi5mHwuWsqshAhjRLMfoTJKhww788FVW4rcaLIxcI3heKJmHp+
	fK8D18ErRzs5BMB7widpLwWM1TyxetKAC6ZAwbPnVYGemWo57aQWqvdtvCyW5ibYXpOUnkNJiuS
	J5T+C+jlqzRDZ+alaRKmifjPIO2oSy5q1HtJJlTe4rPRRsksR81ZQZ7uQyOoRsbTeCKWLrrngWu
	GTuDvpaOxRteHICT3GlK6g7YuYjIE1OQCgj8b02FT6adLhrP1XbEis45gzGBqDcrxCykfq05Rg5
	HXlxYLwfWVRYiaujjwVS1kGwh6zIb6uAOxufIFqhL09uGLVnh6PJ9DGs7GZBp48AgO+YsgF1a0D
	UYdFlSvDCVnnliXoC8wnQMDnfQDGpxTSVl35JQ+3rUTVIrhwaecU/h5awfestpmoJ/muVQKGCAM
	NLNKdscGq+M11ZK2pF+NhoRXmvNa/y3cLOgdw0MbMLOL0//pdzCF3Qbvvgmaw6D+e5H0d3ek6d2
	prTPKobPj1sbu5E44SnCs0IweObJInABl0xm9w3IDoHLp1MXJM115/mYoBWhilX1DVOcMwTlE3G
	4vRwucFL4AsuAfe6ApesRY3rOKloE5fzfUq4CkQJw2jm7J3k7ygQT9VXQ0IuDCGNAdROb/5FotO
	IKmX3iDkva7LBdHu75Ctm2kCIjOvoHmnrrg==
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc0ed35848mr69270025e9.34.1796844424426;
        Wed, 09 Dec 2026 11:27:04 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:04 -0800 (PST)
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
Subject: [PATCH net-next v25 05/15] net: phylink: make phylink_validate state locked
Date: Wed,  9 Dec 2026 20:26:29 +0100
Message-ID: <20261209192644.816952-6-ansuelsmth@gmail.com>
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

In preparation for support for PCS release and late attach, rework the
phylink validation functions to run under the state mutex.

The PCS notifier can recalculate supported interfaces and capabilities
while phylink_create() or interface mode validation is running. Validation
can then see inconsistent state.

To handle this, make phylink_validate() and phylink_validate_mask() take
the phylink state mutex. Add __phylink_validate() and
__phylink_validate_mask() for callers that already hold the mutex, and add
lockdep assertions to the inner validation functions.

Update phylink_update_mac_pause_capabilities() to use __phylink_validate()
since it already holds the state mutex.

Take the state mutex when querying PCS in-band capabilities and when
applying the initial major configuration.

When validating an attached PHY, take the PHY mutex before the state
mutex and call __phylink_validate_phy(). Add __phy_get_rate_matching()
in phy-internal.h for callers that already hold the PHY mutex.
phy_get_rate_matching() takes that mutex before calling the same helper.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phy-internal.h |  22 +++
 drivers/net/phy/phy.c          |  11 +-
 drivers/net/phy/phylink.c      | 238 ++++++++++++++++++++-------------
 3 files changed, 175 insertions(+), 96 deletions(-)
 create mode 100644 drivers/net/phy/phy-internal.h

diff --git a/drivers/net/phy/phy-internal.h b/drivers/net/phy/phy-internal.h
new file mode 100644
index 000000000000..56d87495e1f0
--- /dev/null
+++ b/drivers/net/phy/phy-internal.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#ifndef __PHY_INTERNAL_H
+#define __PHY_INTERNAL_H
+
+#include <linux/lockdep.h>
+#include <linux/phy.h>
+
+static inline int __phy_get_rate_matching(struct phy_device *phydev,
+					  phy_interface_t iface)
+{
+	int ret = RATE_MATCH_NONE;
+
+	lockdep_assert_held(&phydev->lock);
+
+	if (phydev->drv->get_rate_matching)
+		return phydev->drv->get_rate_matching(phydev, iface);
+
+	return ret;
+}
+
+#endif /* __PHY_INTERNAL_H */
diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 079c53516f42..a6d6a7c1a96d 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -38,6 +38,7 @@
 
 #include "phylib-internal.h"
 #include "phy-caps.h"
+#include "phy-internal.h"
 
 #define PHY_STATE_TIME	HZ
 
@@ -146,13 +147,11 @@ EXPORT_SYMBOL(phy_print_status);
 int phy_get_rate_matching(struct phy_device *phydev,
 			  phy_interface_t iface)
 {
-	int ret = RATE_MATCH_NONE;
+	int ret;
 
-	if (phydev->drv->get_rate_matching) {
-		mutex_lock(&phydev->lock);
-		ret = phydev->drv->get_rate_matching(phydev, iface);
-		mutex_unlock(&phydev->lock);
-	}
+	mutex_lock(&phydev->lock);
+	ret = __phy_get_rate_matching(phydev, iface);
+	mutex_unlock(&phydev->lock);
 
 	return ret;
 }
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 8e91879bbb24..9c8affe65ae1 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -9,6 +9,7 @@
 #include <linux/ethtool.h>
 #include <linux/export.h>
 #include <linux/gpio/consumer.h>
+#include <linux/lockdep.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
 #include <linux/of_mdio.h>
@@ -24,6 +25,7 @@
 #include <linux/workqueue.h>
 
 #include "phy-caps.h"
+#include "phy-internal.h"
 #include "sfp.h"
 #include "swphy.h"
 
@@ -581,6 +583,8 @@ static int phylink_validate_mac_and_pcs(struct phylink *pl,
 	struct phylink_pcs *pcs;
 	int ret;
 
+	lockdep_assert_held(&pl->state_mutex);
+
 	pcs = phylink_select_pcs(pl, state->interface);
 	if (IS_ERR(pcs))
 		return PTR_ERR(pcs);
@@ -641,13 +645,15 @@ static void phylink_validate_one(struct phylink *pl, struct phy_device *phy,
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(tmp_supported);
 	struct phylink_link_state tmp_state;
 
+	lockdep_assert_held(&pl->state_mutex);
+
 	linkmode_copy(tmp_supported, supported);
 
 	tmp_state = *state;
 	tmp_state.interface = interface;
 
 	if (phy)
-		tmp_state.rate_matching = phy_get_rate_matching(phy, interface);
+		tmp_state.rate_matching = __phy_get_rate_matching(phy, interface);
 
 	if (!phylink_validate_mac_and_pcs(pl, tmp_supported, &tmp_state)) {
 		phylink_dbg(pl, " interface %u (%s) rate match %s supports %*pbl\n",
@@ -661,15 +667,17 @@ static void phylink_validate_one(struct phylink *pl, struct phy_device *phy,
 	}
 }
 
-static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
-				 unsigned long *supported,
-				 struct phylink_link_state *state,
-				 const unsigned long *interfaces)
+static int __phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
+				   unsigned long *supported,
+				   struct phylink_link_state *state,
+				   const unsigned long *interfaces)
 {
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(all_adv) = { 0, };
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(all_s) = { 0, };
 	int interface;
 
+	lockdep_assert_held(&pl->state_mutex);
+
 	for_each_set_bit(interface, interfaces, PHY_INTERFACE_MODE_MAX)
 		phylink_validate_one(pl, phy, supported, state, interface,
 				     all_s, all_adv);
@@ -680,14 +688,30 @@ static int phylink_validate_mask(struct phylink *pl, struct phy_device *phy,
 	return phylink_is_empty_linkmode(supported) ? -EINVAL : 0;
 }
 
-static int phylink_validate(struct phylink *pl, unsigned long *supported,
-			    struct phylink_link_state *state)
+static int phylink_validate_mask(struct phylink *pl,
+				 unsigned long *supported,
+				 struct phylink_link_state *state,
+				 const unsigned long *interfaces)
+{
+	int ret;
+
+	mutex_lock(&pl->state_mutex);
+	ret = __phylink_validate_mask(pl, NULL, supported, state, interfaces);
+	mutex_unlock(&pl->state_mutex);
+
+	return ret;
+}
+
+static int __phylink_validate(struct phylink *pl, unsigned long *supported,
+			      struct phylink_link_state *state)
 {
 	const unsigned long *interfaces = pl->supported_interfaces;
 
+	lockdep_assert_held(&pl->state_mutex);
+
 	if (state->interface == PHY_INTERFACE_MODE_NA)
-		return phylink_validate_mask(pl, NULL, supported, state,
-					     interfaces);
+		return __phylink_validate_mask(pl, NULL, supported, state,
+					       interfaces);
 
 	if (!test_bit(state->interface, interfaces))
 		return -EINVAL;
@@ -695,6 +719,96 @@ static int phylink_validate(struct phylink *pl, unsigned long *supported,
 	return phylink_validate_mac_and_pcs(pl, supported, state);
 }
 
+static int phylink_validate(struct phylink *pl, unsigned long *supported,
+			    struct phylink_link_state *state)
+{
+	int ret;
+
+	mutex_lock(&pl->state_mutex);
+	ret = __phylink_validate(pl, supported, state);
+	mutex_unlock(&pl->state_mutex);
+
+	return ret;
+}
+
+static int __phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
+				  unsigned long *supported,
+				  struct phylink_link_state *state)
+{
+	DECLARE_PHY_INTERFACE_MASK(interfaces);
+
+	/*
+	 * If the PHY provides a bitmap of the interfaces it will be using
+	 * depending on the negotiated media speeds, use this to validate
+	 * which ethtool link modes can be used.
+	 */
+	if (!phy_interface_empty(phy->possible_interfaces)) {
+		/*
+		 * We only care about the union of the PHY's interfaces and
+		 * those which the host supports.
+		 */
+		phy_interface_and(interfaces, phy->possible_interfaces,
+				  pl->supported_interfaces);
+
+		if (phy_interface_empty(interfaces)) {
+			phylink_err(pl, "PHY has no common interfaces\n");
+			return -EINVAL;
+		}
+
+		if (phy_on_sfp(phy)) {
+			/*
+			 * If the PHY is on a SFP, limit the interfaces to
+			 * those that can be used with a SFP module.
+			 */
+			phy_interface_and(interfaces, interfaces,
+					  phylink_sfp_interfaces);
+
+			if (phy_interface_empty(interfaces)) {
+				phylink_err(pl, "SFP PHY's possible interfaces becomes empty\n");
+				return -EINVAL;
+			}
+		}
+
+		phylink_dbg(pl, "PHY %s uses interfaces %*pbl, validating %*pbl\n",
+			    phydev_name(phy),
+			    (int)PHY_INTERFACE_MODE_MAX,
+			    phy->possible_interfaces,
+			    (int)PHY_INTERFACE_MODE_MAX, interfaces);
+
+		return __phylink_validate_mask(pl, phy, supported, state,
+					      interfaces);
+	}
+
+	phylink_dbg(pl, "PHY %s doesn't supply possible interfaces\n",
+		    phydev_name(phy));
+
+	/*
+	 * Check whether we would use rate matching for the proposed interface
+	 * mode.
+	 */
+	state->rate_matching = __phy_get_rate_matching(phy, state->interface);
+
+	/*
+	 * Clause 45 PHYs may switch their Serdes lane between, e.g. 10GBASE-R,
+	 * 5GBASE-R, 2500BASE-X and SGMII if they are not using rate matching.
+	 * For some interface modes (e.g. RXAUI, XAUI and USXGMII) switching
+	 * their Serdes is either unnecessary or not reasonable.
+	 *
+	 * For these which switch interface modes, we really need to know which
+	 * interface modes the PHY supports to properly work out which ethtool
+	 * linkmodes can be supported. For now, as a work-around, we validate
+	 * against all interface modes, which may lead to more ethtool link
+	 * modes being advertised than are actually supported.
+	 */
+	if (phy->is_c45 && state->rate_matching == RATE_MATCH_NONE &&
+	    state->interface != PHY_INTERFACE_MODE_RXAUI &&
+	    state->interface != PHY_INTERFACE_MODE_XAUI &&
+	    state->interface != PHY_INTERFACE_MODE_USXGMII)
+		state->interface = PHY_INTERFACE_MODE_NA;
+
+	return __phylink_validate(pl, supported, state);
+}
+
 static void phylink_fill_fixedlink_supported(unsigned long *supported)
 {
 	linkmode_set_bit(ETHTOOL_LINK_MODE_Pause_BIT, supported);
@@ -1012,12 +1126,20 @@ static unsigned int phylink_inband_caps(struct phylink *pl,
 					 phy_interface_t interface)
 {
 	struct phylink_pcs *pcs;
+	int ret = 0;
+
+	mutex_lock(&pl->state_mutex);
 
 	pcs = phylink_select_pcs(pl, interface);
 	if (IS_ERR_OR_NULL(pcs))
-		return 0;
+		goto exit;
+
+	ret = phylink_pcs_inband_caps(pcs, interface);
 
-	return phylink_pcs_inband_caps(pcs, interface);
+exit:
+	mutex_unlock(&pl->state_mutex);
+
+	return ret;
 }
 
 static void phylink_pcs_poll_stop(struct phylink *pl)
@@ -1541,7 +1663,9 @@ static void phylink_mac_initial_config(struct phylink *pl, bool force_restart)
 	phylink_apply_manual_flow(pl, &link_state);
 	if (phy)
 		mutex_lock(&phy->lock);
+	mutex_lock(&pl->state_mutex);
 	phylink_major_config(pl, force_restart, &link_state);
+	mutex_unlock(&pl->state_mutex);
 	if (phy)
 		mutex_unlock(&phy->lock);
 }
@@ -2127,7 +2251,7 @@ void phylink_update_mac_pause_capabilities(struct phylink *pl, unsigned long mac
 	else if (pl->sfp_bus)
 		linkmode_and(pl->supported, pl->supported, pl->sfp_support);
 
-	phylink_validate(pl, pl->supported, config);
+	__phylink_validate(pl, pl->supported, config);
 
 	pause_state = config->pause;
 
@@ -2148,6 +2272,8 @@ static void phylink_parse_supported_interfaces(struct phylink *pl)
 {
 	struct phylink_pcs *pcs;
 
+	lockdep_assert_held(&pl->state_mutex);
+
 	/*
 	 * A mode supported by the MAC may still require a PCS. Start with
 	 * the modes that can operate without a dedicated PCS.
@@ -2301,11 +2427,12 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (ret < 0)
 		goto free_pl;
 
+	mutex_lock(&pl->state_mutex);
 	phylink_parse_supported_interfaces(pl);
-
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
-	phylink_validate(pl, pl->supported, &pl->link_config);
+	__phylink_validate(pl, pl->supported, &pl->link_config);
+	mutex_unlock(&pl->state_mutex);
 
 	ret = phylink_parse_mode(pl, fwnode);
 	if (ret < 0)
@@ -2414,84 +2541,11 @@ static void phylink_phy_change(struct phy_device *phydev, bool up)
 		    phydev->enable_tx_lpi ? "" : "no");
 }
 
-static int phylink_validate_phy(struct phylink *pl, struct phy_device *phy,
-				unsigned long *supported,
-				struct phylink_link_state *state)
-{
-	DECLARE_PHY_INTERFACE_MASK(interfaces);
-
-	/* If the PHY provides a bitmap of the interfaces it will be using
-	 * depending on the negotiated media speeds, use this to validate
-	 * which ethtool link modes can be used.
-	 */
-	if (!phy_interface_empty(phy->possible_interfaces)) {
-		/* We only care about the union of the PHY's interfaces and
-		 * those which the host supports.
-		 */
-		phy_interface_and(interfaces, phy->possible_interfaces,
-				  pl->supported_interfaces);
-
-		if (phy_interface_empty(interfaces)) {
-			phylink_err(pl, "PHY has no common interfaces\n");
-			return -EINVAL;
-		}
-
-		if (phy_on_sfp(phy)) {
-			/* If the PHY is on a SFP, limit the interfaces to
-			 * those that can be used with a SFP module.
-			 */
-			phy_interface_and(interfaces, interfaces,
-					  phylink_sfp_interfaces);
-
-			if (phy_interface_empty(interfaces)) {
-				phylink_err(pl, "SFP PHY's possible interfaces becomes empty\n");
-				return -EINVAL;
-			}
-		}
-
-		phylink_dbg(pl, "PHY %s uses interfaces %*pbl, validating %*pbl\n",
-			    phydev_name(phy),
-			    (int)PHY_INTERFACE_MODE_MAX,
-			    phy->possible_interfaces,
-			    (int)PHY_INTERFACE_MODE_MAX, interfaces);
-
-		return phylink_validate_mask(pl, phy, supported, state,
-					     interfaces);
-	}
-
-	phylink_dbg(pl, "PHY %s doesn't supply possible interfaces\n",
-		    phydev_name(phy));
-
-	/* Check whether we would use rate matching for the proposed interface
-	 * mode.
-	 */
-	state->rate_matching = phy_get_rate_matching(phy, state->interface);
-
-	/* Clause 45 PHYs may switch their Serdes lane between, e.g. 10GBASE-R,
-	 * 5GBASE-R, 2500BASE-X and SGMII if they are not using rate matching.
-	 * For some interface modes (e.g. RXAUI, XAUI and USXGMII) switching
-	 * their Serdes is either unnecessary or not reasonable.
-	 *
-	 * For these which switch interface modes, we really need to know which
-	 * interface modes the PHY supports to properly work out which ethtool
-	 * linkmodes can be supported. For now, as a work-around, we validate
-	 * against all interface modes, which may lead to more ethtool link
-	 * modes being advertised than are actually supported.
-	 */
-	if (phy->is_c45 && state->rate_matching == RATE_MATCH_NONE &&
-	    state->interface != PHY_INTERFACE_MODE_RXAUI &&
-	    state->interface != PHY_INTERFACE_MODE_XAUI &&
-	    state->interface != PHY_INTERFACE_MODE_USXGMII)
-		state->interface = PHY_INTERFACE_MODE_NA;
-
-	return phylink_validate(pl, supported, state);
-}
-
 static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 			       phy_interface_t interface)
 {
-	struct phylink_link_state config;
 	__ETHTOOL_DECLARE_LINK_MODE_MASK(supported);
+	struct phylink_link_state config;
 	char *irq_str;
 	int ret;
 
@@ -2504,12 +2558,16 @@ static int phylink_bringup_phy(struct phylink *pl, struct phy_device *phy,
 	 */
 	phy_support_asym_pause(phy);
 
+	mutex_lock(&phy->lock);
+	mutex_lock(&pl->state_mutex);
 	memset(&config, 0, sizeof(config));
 	linkmode_copy(supported, phy->supported);
 	linkmode_copy(config.advertising, phy->advertising);
 	config.interface = interface;
 
-	ret = phylink_validate_phy(pl, phy, supported, &config);
+	ret = __phylink_validate_phy(pl, phy, supported, &config);
+	mutex_unlock(&pl->state_mutex);
+	mutex_unlock(&phy->lock);
 	if (ret) {
 		phylink_warn(pl, "validation of %s with support %*pb and advertisement %*pb failed: %pe\n",
 			     phy_modes(config.interface),
@@ -4161,7 +4219,7 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 	/* For all the interfaces that are supported, reduce the sfp_support
 	 * mask to only those link modes that can be supported.
 	 */
-	ret = phylink_validate_mask(pl, NULL, pl->sfp_support, &config,
+	ret = phylink_validate_mask(pl, pl->sfp_support, &config,
 				    pl->sfp_interfaces);
 	if (ret) {
 		phylink_err(pl, "unsupported SFP module: validation with support %*pb failed\n",
-- 
2.55.0

