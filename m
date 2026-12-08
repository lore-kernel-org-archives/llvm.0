Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737790;
	b=gKG3LPg6/1RG9zKf+XRZobA5DtGjTfmdTV1uRiM/MWPQhyZRJbh0LHaXsR2Gua+ZqV9x
	 SggX1SSFDT0xHPAqoo+NzA7q0JPTWNtmai9I5qcXHF0VzJT4YEHzTsYt0PJ1VwLfUuw1y
	 s/7CcRcWXmb0E2lwoTJofg6EuY38QAFmv5hlyDsRHpPFXjviibwWTEVX1B+r17yUEw9Vd
	 tEPQea9ZkL2NEW1NJIAisgf1lYAVDan2wVzfqLqwaJC8tW/69NR0HcSgwqhAI4+GU0+Xt
	 cu7iDcDcMAgl0sMALOah/CyQ8t2FRhCLGN3OQ3CKVAU2ticmg4XuOtejpqbw9GG/QAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uy/lUZeoFIgsQekdEsCK0zhH31siz/VvEjgFY572J7E=;
	b=AI+3koSrSJy8HY3uIpkLtWIP0qCzAgTHGEvzz/pHeH+VO7+zMHCKhACpo8VrEqdlsrdL
	 /ZX5uWPbASX4rExkGZuyha30SayCvSObGIj5s1py+bmH2pF+OxH7igYJu5eFAyXQUVI94
	 gZqse3wSca8AU1Zwn6ZsB0ENe6QnrkllVFtbk1JnpfFx8IoqmS2PnJEtPidb/bhCyR2+b
	 /z0SSqyQzRWY8ENiHbKApQhHVrKZFhh1tn6OEQtEjY2p9spq7kURaHAltXGXRSvkeW2ld
	 k1HNav8tP92q0RVIr8xqG4I2NcxYnA86Z/N6TTozxwEEJIVA7h6iPRGniVRjXbZu7gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kunpb8Ao;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B66C606A33C
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 13:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B66C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kunpb8Ao
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so33290595e9.3
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 05:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737789; x=1797342589; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uy/lUZeoFIgsQekdEsCK0zhH31siz/VvEjgFY572J7E=;
        b=kunpb8AogVx3MSRJldnECmWM///OEmpBlp/X0sNUCO16HCYVSSvdAA8xEno5XoezhL
         +1dJhIsd5tGgwRY6q0UMgg/Y7PhpiiRamQwZCgkOAcoLdZSdVfgU//G1Pql/SN8jf4fi
         FRFXR1duGJIcKDWjBXV1VS276PU66cAhRX6eeXAm8XXG/4nm1XH/16H9I5ts0IB5t3Bp
         a7w+QeeYG68pwSteZXrpMED7TB6/IS9iv60ifPrJAT0JELkXqW3FGAIKWp3rBGspLEzE
         TRT2hQit6miOc6qMWVUsNI9sg8gXe4fzkAp/XWAoqSjSfbsIAUJGY3ETwvCP6ttCC5QZ
         DGJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737789; x=1797342589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uy/lUZeoFIgsQekdEsCK0zhH31siz/VvEjgFY572J7E=;
        b=LWCJtsWxG/xw8olyfhtsqa3OWlghGJx/6AbN62oobv1rpm9EixQ8n0VUTK0XGcxCBl
         tNz4jE9bs0hA3+sBC6AtLAWW5VfPWJ/wtHm1eaBl3FkWHhjdRgfgBfaWgW2sSdLW/IOw
         lFGYUmETXNr2cLx6FG4EECiis0w3vM90WKLZ07Uk6X8QfQa4jRqJftUmunVS/k1TshGB
         BhGW10KE3JH7lcoGOHCKSCOLeYOvBXz02uh0Y6SJ49orDWpfEeV/8/pNHS/25MvNhVMn
         9cdv+IRxc5c9dnd3oo4Fy/QZo65yLD5sV9D1o15kD03d2Hd6cItxQ3Ie3/byGHT7fayJ
         mw4Q==
X-Forwarded-Encrypted: i=1; AL+hErFyCQDXpA/vyb8gJYCg3TaxqFuH4biGw8CBcOLrpcRoH/2xqh1qICrhmnR3RQFC461M+UKm@lists.linux.dev
X-Gm-Message-State: APuU4Z+r08kwETcm/wrF9i1ggymlJsy/g2mykSZsNEVf50uzjm7LXji0
	A7q1d0Xivhid7KYKz/ytOtfciBli8R1U04sZDGl1JUMSrdq8UG7SzIWS
X-Gm-Gg: AZFdTZcffw9BBeGYbHKCJ9bQtFsxhgB2U/m0JFmB+aURR+eiRe6VAuYnanosSVFnrhL
	Lz4BrT6Zux+qPaKgXr2PomL6WaNAy37PnyPCeZ3f9iI7Opr28NCHL1H2SxYjb39q4NJoxdzVyAq
	zHLDyYUTTOTpZP0dfcUkFenArlGSePPIv7mXEmA3pgxXSpLuwOzaxH8FLU/3jqEf6mojaVESGzZ
	FyQ/2wMCoJsIf1HcGs7CS0Qed7E1Az/GlJnXdJVUKcUlvIP3Yx7zmmMO0u8OBOMvyNtha/72Np9
	h59nb+kktRbHWMnS+WqZvsD/axofhq7zZDKSj3GnXjfZIxFLjdLaQvcrmZnKRPtM3P1E3h7QjJw
	p+uGIsEju9OrDWnXwGMFCypRS8aIkYCZEVqEJxnApQy/tkqfbAPBMBa2bSTMWBOJ/Aq9O1z13xX
	WyMyZpL1x04x5ig3HFwfmrE9AtYY0kAeiWheiOxhMpErlKOyy37DLflstB3dFBKCunVIUfFE3WH
	NUXGxNFDpaNfFj5VLSjKWl4nE6Xww3HZgWEueP7fDGbFf9RuyZDcAg4GR4qe0WT7iVuLj0CuZ+i
	AEHKCY0dtQO4EH7iuC7HAbqC6aquFLIJ5xfp9O5pmot74/gULQJOHlvNuTTc1W7MwIXZJUU9BV9
	dXfnQYyxryJUVV7CCbA==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr277476365e9.27.1796737788954;
        Tue, 08 Dec 2026 05:49:48 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:48 -0800 (PST)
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
Subject: [PATCH net-next v24 09/15] net: phylink: support late PCS provider attach
Date: Tue,  8 Dec 2026 14:49:03 +0100
Message-ID: <20261208134922.236684-10-ansuelsmth@gmail.com>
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

Add support for late PCS provider attachment to a phylink instance. Add
FWNODE_PCS_PROVIDER_ADD to handle the case where a PCS provider becomes
available after a phylink instance has been created.

The PCS notifier emits FWNODE_PCS_PROVIDER_ADD after registering a provider
and releasing the provider mutex. Call fwnode_pcs_add_provider() and its
devm variant with RTNL unlocked since the notifier can take RTNL.

On the add event, refresh the phylink PCS list through
fill_available_pcs(). Attach newly available PCS to the phylink instance
and refresh supported_interfaces and link capabilities when the list
changes. If the PCS list changes during creation, finish any pending
capability updates and SFP retries at the end of phylink_create().

Defer optical SFP insertion with -EAGAIN when none of the module's
interfaces is currently usable and at least one requires a PCS. Retry
deferred insertion when a PCS is added to the phylink instance.

If major_config_failed is set on a running instance, the next phylink
resolve retries interface configuration and reevaluates the autonegotiation
mode for the selected PCS. A follow-up resolve checks the link state with
the new configuration, allowing a link torn down by PCS removal to come
back up.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/pcs.c            |  4 ++
 drivers/net/phy/phylink.c        | 63 +++++++++++++++++++++++++++-----
 include/linux/pcs/pcs-provider.h |  4 ++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 63 insertions(+), 9 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index f04888432a42..6e7df0c792d0 100644
--- a/drivers/net/pcs/pcs.c
+++ b/drivers/net/pcs/pcs.c
@@ -71,6 +71,10 @@ fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
 
 	mutex_unlock(&fwnode_pcs_mutex);
 
+	blocking_notifier_call_chain(&fwnode_pcs_notify_list,
+				     FWNODE_PCS_PROVIDER_ADD,
+				     pp);
+
 	pr_debug("Added pcs provider from %pfwf\n", fwnode);
 
 	return pp;
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index d25bf602dcc2..1a0fa33c4368 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2618,6 +2618,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
 	return true;
 }
 
+static void phylink_sfp_retry_module(struct phylink *pl)
+{
+	struct sfp_bus *bus;
+
+	ASSERT_RTNL();
+
+	if (!pl->netdev)
+		return;
+
+	/* The SFP callbacks publish the attached bus under RTNL */
+	bus = pl->netdev->sfp_bus;
+	if (bus && bus == pl->sfp_bus)
+		sfp_upstream_retry_module(bus);
+}
+
 static int phylink_update_pcs(struct phylink *pl, bool rescan)
 {
 	struct phylink_config *config = pl->config;
@@ -2627,6 +2642,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2642,7 +2658,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2687,10 +2705,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		phylink_update_capabilities(pl, &pl->link_config);
 
 	mutex_unlock(&pl->state_mutex);
-	if (rescan) {
+	if (resolve) {
 		if (phydev)
 			mutex_unlock(&phydev->lock);
 		mutex_unlock(&pl->phydev_mutex);
+		if (rescan && added && ret > 0)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
 	}
 
@@ -2763,13 +2783,15 @@ static int pcs_provider_notify(struct notifier_block *self,
 	bool skip;
 	int ret;
 
-	if (val != FWNODE_PCS_PROVIDER_DEL)
+	if (val != FWNODE_PCS_PROVIDER_ADD &&
+	    val != FWNODE_PCS_PROVIDER_DEL)
 		return NOTIFY_DONE;
 
 	mutex_lock(&pl->pcs_list_mutex);
 	mutex_lock(&pl->state_mutex);
 	skip = pl->pcs_state == PCS_STATE_DETACHING ||
-		 !phylink_has_provider_pcs(pl, provider);
+	       (val == FWNODE_PCS_PROVIDER_DEL &&
+		!phylink_has_provider_pcs(pl, provider));
 	mutex_unlock(&pl->state_mutex);
 
 	if (skip) {
@@ -2787,7 +2809,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2800,6 +2823,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2810,7 +2834,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending)
 		phylink_update_capabilities(pl, &pl->link_config);
 	pl->pcs_state = PCS_STATE_DOWN;
 
@@ -2818,8 +2843,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 	if (phy)
 		mutex_unlock(&phy->lock);
 	mutex_unlock(&pl->phydev_mutex);
-	if (pl->sfp_bus)
+	if (pl->sfp_bus) {
+		if (pending)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
+	}
 }
 
 static void phylink_detach_pcss(struct phylink *pl)
@@ -4844,6 +4872,7 @@ static int phylink_sfp_module_insert(void *upstream,
 {
 	const struct sfp_module_caps *caps;
 	struct phylink *pl = upstream;
+	bool defer = false;
 
 	ASSERT_RTNL();
 
@@ -4851,11 +4880,27 @@ static int phylink_sfp_module_insert(void *upstream,
 
 	mutex_lock(&pl->state_mutex);
 	phylink_sfp_clear_capabilities(pl);
-	/* Keep interface selection available while waiting for PHY probing. */
-	if (caps->may_have_phy)
+	if (caps->may_have_phy) {
+		/* Keep the module interfaces available for PHY probing. */
 		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+	} else if (!bitmap_intersects(caps->interfaces,
+				      pl->supported_interfaces,
+				      PHY_INTERFACE_MODE_MAX)) {
+		bool needs_pcs;
+
+		needs_pcs = bitmap_intersects(caps->interfaces,
+					      pl->config->pcs_interfaces,
+					      PHY_INTERFACE_MODE_MAX);
+		/* A late PCS may provide the module's only usable interface. */
+		if (needs_pcs)
+			defer = list_count_nodes(&pl->pcs_list) <
+				pl->config->num_possible_pcs;
+	}
 	mutex_unlock(&pl->state_mutex);
 
+	if (defer)
+		return -EAGAIN;
+
 	pl->sfp_may_have_phy = caps->may_have_phy;
 	pl->sfp_port = caps->port;
 
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
index 368c8bb1fd1a..78849209b1d1 100644
--- a/include/linux/pcs/pcs-provider.h
+++ b/include/linux/pcs/pcs-provider.h
@@ -35,6 +35,8 @@ struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspe
  * A PCS object belongs to one provider and must remain valid until that
  * provider is removed.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
@@ -76,6 +78,8 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
  * the PCS hardware inaccessible, use fwnode_pcs_add_provider() and call
  * fwnode_pcs_del_provider() before shutting down the hardware.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
index e7d1fcd65357..6a5f0b6858ab 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -5,6 +5,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 
-- 
2.55.0

