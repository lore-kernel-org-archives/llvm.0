Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906105;
	b=Gn6c06RReEZBcFVY+qDv+uxMZX0On0kke+OdQfBuucltm+PVVaTbu9Vm+jrwGcKHUkWO
	 p+7tHHzg5LPsT0D1hFGiWDQHUQUVWQiHQVp0lLpl80IARQCqp/K3zN9IK7Y/+aOFa5RKl
	 pP3GiLmYeW6A3ClaeWrjGjWkcxVm7l20K8JIde6h1r+0yTR8ooPJVwWyH77ooIrm4+g8z
	 amSa2kNsYwDfgzQhngabJHhrV7Wd/azzPpGh3b3IkUwC+8ZjmIsRu+okRUNHtaLMY9K23
	 ftjYjSDpCM1DrsKc0fzriRoWZxPyZ2ZArqDpwa2y+Ins43BLkEmkimcIHS8ezzXOE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iPmOtv4+VoxyrvOdYTY+CwtPlluxoeK1m7OQk+WQEeo=;
	b=Bm2AuKOLwnXrtko6rBRWrBeXz4dPbm5Y7loBHvn/YAvuwDwJ32aay1xUHO/gR19e0ixV
	 d1Cg2RjsbV9ggbkK9B12LEtPOWiu1StI8dyPF3iCiWQAwwAyB9LBwGXi5E5QXLwqIneEe
	 CUkVZDBXk2Do/fYFb+Wnl4zYI2NUGQphZR7ACRxf1pgdwu17r0JRUS4bYOAvWDmN7KY5J
	 Vi81QslOFyVTinytwJIzE8gO6DOSpcp006j/7JBQ/ZsvzTkosntROhjvJBFm9TMQtFHfY
	 Lxa0ctSc6moNAvhlq4S2bH16Zoq3+vhb47GgmJcvozoPtud7KiU5OwC1XiSTOFEdv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbYAVjGK;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD1D606A6B2
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD1D606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbYAVjGK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so442264f8f.3
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 04:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906102; x=1797510902; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iPmOtv4+VoxyrvOdYTY+CwtPlluxoeK1m7OQk+WQEeo=;
        b=rbYAVjGKGvHnpdhqvSG+MiaGQIXeDkuq8nZ1F8ldYA2WiY7Tf8a0qP+PpIYLMcmqIk
         l1ZAZYzp9h1k664K5VhsDqEvOacljFkKghyIbwOD+pBC7vNTxLqC150UxMigYAu3e8Tn
         XizmdKIfscHjxj3p/gL1MW+C7FmMhDPB90zdj46Y1/GVJNq1C14zYt4a8rZ1Ca9gbvRx
         YIqsKptR79Lud6PUw7krgdcazm+JFUga60ZK8uvn6KGeLTtov13p7mtHmKnXIi3SiGqv
         LnjmX0RxdtZNeWov1aOiWpVwvukq1XKxzcFPddpJ/Hd/6ZSgR9Kyt8uxFo+U+r69VNaK
         aISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906102; x=1797510902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iPmOtv4+VoxyrvOdYTY+CwtPlluxoeK1m7OQk+WQEeo=;
        b=w4gv7AWdAACl0MWLF3M+K9I/owxSQh4XXfdGv0xmuvHva5niRBSJ8HIc36sorP9YKO
         sfV/oexiac3s+yFCi7GLqWhe8170sPYE2YweAr6Yar7HmiRVTzcAVUp5mBTLqXxapg1u
         159J9f54TaGWcO/naYWuWO/6pGGtDNgin3zlGj7TykvmzzEt0xXgnhZ7QG4LXZcr20QJ
         Inb3wdwmEiHJxseLWw7DJLQTQOtNcmiKEtDyCjnQR6LmbwzZK0WVZkQ+Djx3ZLV1Y5cS
         sfL9s/m1Aym+i737Ecix0Uu1VGPzOG4CiX2MZ4N+xjGtcmHM9drtq4kEGbKX8N+pYlTg
         KDuA==
X-Forwarded-Encrypted: i=1; AL+hErFCzGIfwtjqMO9A+XaW9ObHWaeKUbcEghRwEE7BgeDg16ipYBl44/h8RaVk9naVR8y/dXHg@lists.linux.dev
X-Gm-Message-State: AB4q+uH4jDqrkbm+fbxgVLs7oPH7EppS2taOCE2f25II+9GFXU82QtKl
	TW4dWZhl3H695zPVhvSIOJzBtJKVryGL7as+4Sn5rXvXgm63pEq7f3Rm
X-Gm-Gg: AZFdTZfVKKj9qecxb0XIkx6ZFT3oB/spDG8VLQva1SSdKHb6W+6K6f8/Tg1W7gkZhxs
	uQSXzWOa0rO0+AbOIKc395TSAp6nyr14L2cgIgYSg4Hy9BthjsGTE31ZJZaRwpPOfZ0XDyJ7yL3
	+BQuhjqJkbcve04g+4+6/H8wEBA8+T4qBgKBzU2heAKYhW9RXHcRZi/YuQbbPEgESSAHZh+aG0v
	FmGnki2NcPAKMPLcgEd5TzxWX63jhd+B0rYIxDXgl8hhs3zI4utDY+FMPKsgKVA+fhLAVaL0Dwx
	F9YNqD5yl4f9fX4EprCmJl0ug3sOXL5vt6eCeGAnEevAjGHju49pKKjR8zHpdY/FIGdj32micC4
	Elkg54LCovZA6DN0pZD3Z40GFrD5m+j7qbaue3NUkde44zRZfAruotM/+S4Gy5ojFvtZtJxazeN
	2UFk0zLEQmAt8G9WxpQa3Hbns3tHi6Cw0E2jTAlEGA9ifFocKguWX8fB0r9NE+PbvKKmMZ7FRUG
	q1GMTqELUv6wfCx6QQxL34jN4LT2QR4TlOBPbNlDhuRIPSLXiqe/5ObBErVy/1aM4HXM7W6+31l
	OlYZFt4PyHeiQ9s7lownFGMPowokl9OHS3nRqd4vV6h9Jj2BUjs1SqhlKkz8b5xyu/DK1LFam7Q
	MWpn+MiuIMuhSpVlYDJJfuukW9lISnz0MmQ==
X-Received: by 2002:a05:6000:2b87:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4e040444dbdmr7319190f8f.1.1796906102245;
        Thu, 10 Dec 2026 04:35:02 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:01 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 05/15] net: phylink: make phylink_validate state locked
Date: Thu, 10 Dec 2026 13:34:32 +0100
Message-ID: <20261210123444.1105789-6-ansuelsmth@gmail.com>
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

