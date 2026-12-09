Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844433;
	b=Ssztbvcg+lIVmoDW+tSRcXUfNavcn57QPK1hfpKNIMzrFvOo0CUOedKclCg3Hv+pyIJr
	 DM4sA54l6MnLJviwToIrCt1SSolWvDvfBIOU3ezOOHbAHW7ZR2OGvub9q47yOUuwFqIKw
	 2URtT8e8f+XQ+fGaGW03KZX62x89n1eyEI1sGRiwEF0SuqucvsFwHveNJ4TlgctcFR2i+
	 k/mhEqw53VW861lPxOXd2LnFLNa9JVf0PuyDjufbk6tegViEehynAQcxx9OMF/hjoam0H
	 riJhxwKxORkW7NqaWe+1itMzl8Hachg+a2iY+Y8IHBgk9i7LspESA8Ac5tq1+w4BAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tLnzL8ABWMv302zuwNkiihT61jA2e1O5wloDAQS2xuY=;
	b=YXsVo+kWsptrlClyPh1K67d3bt/zWmwSCXbZWgNZox6Lo+AlPNiwZivLcbZIxWLtx4za
	 IiK97HTa42DoBYMb528nwacYqk6/5FNznIKwXbYGS7BlzHsW6f6Ubgky090o5OJmyPEQg
	 Epzn8T0jL0NakyC7l/Fq4bL1fWnf6aoCZJ8X2dG8P/I+9GyvO19pW3+ziyvRNKGcKJ5gN
	 Lxj51I4jQ8L/OfB1neFA3hEt2HfUDTGDw0VJGM80n1QtYUtttmOKf3X7BoizhNZz3y1vu
	 AYcnlBYfr5NeUpMGefEdJ4eIL+FNDnKKEsGj+7ea9VY9pW2CB2+ce5kdGw9UFFvcGIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlOx2kJ6;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1881660A2610
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 19:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1881660A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlOx2kJ6
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so770068f8f.1
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 11:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844431; x=1797449231; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tLnzL8ABWMv302zuwNkiihT61jA2e1O5wloDAQS2xuY=;
        b=zlOx2kJ6VZV+hXfQpJZXBBvUMBwlx9lnYSmVOGDs8MKLdX6EDzyBtDb5JDs0b3p7Dz
         oWHkhfKlQnrKjUc56IbM+8466YIAxV+4Ph1iIN2mXxQMW9bzrbsrW3cLYhe9ohJ08qLS
         bOdjl7YH6w/8ragHSsKLAjFonshpA927UoXrJd0WxV4n8Pd3Xq/lD9JIOGjTfy2jHGdu
         j66XaMI9TI7Upp7XzT3KmvMzcssezdMGESw6AfCMpCuE5KxcHRkeubYEejPBdZ4vSfAw
         LT+ex+s+zt6LN21FeTj4JcMrBV5M6c0EU4cq3aOlRSbi03GgEdmBAQCzdjoMWcjPrXtW
         Hj+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844431; x=1797449231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tLnzL8ABWMv302zuwNkiihT61jA2e1O5wloDAQS2xuY=;
        b=pvf7wrzBXNjL653sOkdJe4HrtD6ZEoUjKe8asnwfa03o4ACWDQP41njR0nC4vdt/xS
         +pHejIhNcsf/Q9/mWgUogFcqhJR7hBCiLxnfgTiKdUxmyQFBvYm9bvAghL7MhYJOVGRU
         8M99ghU+nVZwcR6CprWi8ivHA+iQNiqSdWSc7u03beC2C/FPOBkiimNfbtaokVuGaTvK
         cdu2KZSIfPefD7sgdN+AicP9f/icbmF7uHWzqDABrHJym/npvN/ZkFenHVH1IN8G7ZaB
         GeiWutOcHJIhlkxUsi/z5cKqgcMINE+l1fg2ntzxB9GQCV3i6MoEPVlkz30nPQp+p1xG
         6C1A==
X-Forwarded-Encrypted: i=1; AL+hErGeBHkTuGBs7ShbuVmgBh2pIGKuqqsLWReHK8gRdS+8ZDePLiQC0oPdX/M/i5zaFOiPrlcp@lists.linux.dev
X-Gm-Message-State: AB4q+uEq6fwi+fgia6OhZoi30kPfgjAJMoLJBwUUJM8BBUis4Sh269YX
	5v+bCAznraK0uKjC3j4Xf0xmhuFgFXDG3EftDYxJMs92kHvS24/8wnAr
X-Gm-Gg: AZFdTZcCoqqHMdd8jLbflUpyvpriLJN1YKoijGJGWa+imRB9H42h8cs9vvy2ebWzquE
	62TweWD95fgKYKTEzYcABfHlbF6p2AfQ5C3DkSLnRxrA+m2GNfCE1j6lhxS0jVfnpdPF+LDG90q
	lYTXfhBnlTaurqSB8v5tERyTh1ZNbqxNPkHsQ/+Rb7hcBfpAVymnMqB3q6FYTEqjW7LUYqeWz+t
	3R7FMJsoLsASDv9VXMiUqI4emHAoQooZer0sh0swh5fXJq1U20y9baaDYULNeggh5pN9qyBkJFZ
	pdbxoghgsaeOCXOJsZsvC7CbThXsAEf3oIPCrIJSIG4A/24PvJ09TF5NiCEuc5x18gw3CMp+L3I
	eEz4UZ9iyfl4qy9No/3qtNiuExETGBG674RFu44UCm6Quow/Rm1ypS4JZ+9lnyZESVdYdqgNSDg
	1gOPDdhle3OY078i9d5hCQT3co7uIZ4dgGxc2m4ZsVBYHdRPjQ6CWK2n008CQEluLBM9CK2/yaT
	wkLOBK39AWVTXAjaqG+z6WWDz48d7GM69BaLXeTpWJDD4V03Pns5MWm9yyRmHyVCL3lnTsoZ8pR
	y+pPQQ7b/a3osrVBpBC6mnWi9PBvElDfB/GSrzYSpms45hEMkfq6E1a62JYNxdPCTgjxn5vXwm5
	2Ph4JkakvEo/hQTewMvyW/4zT4lO+hRGOwA==
X-Received: by 2002:a05:6000:1887:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4e0484b875dmr7351060f8f.35.1796844431453;
        Wed, 09 Dec 2026 11:27:11 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:11 -0800 (PST)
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
Subject: [PATCH net-next v25 09/15] net: phylink: support late PCS provider attach
Date: Wed,  9 Dec 2026 20:26:33 +0100
Message-ID: <20261209192644.816952-10-ansuelsmth@gmail.com>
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
 drivers/net/phy/phylink.c        | 64 ++++++++++++++++++++++++++++----
 include/linux/pcs/pcs-provider.h |  4 ++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index bddb08adcbac..b18ced144c22 100644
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
index 62ada8befef3..e5483d3d72b2 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2720,6 +2720,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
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
@@ -2729,6 +2744,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2744,7 +2760,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2788,10 +2806,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	}
 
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
 
@@ -2861,13 +2881,15 @@ static int pcs_provider_notify(struct notifier_block *self,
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
@@ -2885,7 +2907,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2898,6 +2921,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2908,7 +2932,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending)
 		phylink_update_capabilities(pl, &pl->link_config);
 	pl->pcs_state = PCS_STATE_DOWN;
 
@@ -2916,8 +2941,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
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
@@ -4963,6 +4991,7 @@ static int phylink_sfp_module_insert(void *upstream,
 {
 	const struct sfp_module_caps *caps;
 	struct phylink *pl = upstream;
+	bool defer = false;
 
 	ASSERT_RTNL();
 
@@ -4972,11 +5001,30 @@ static int phylink_sfp_module_insert(void *upstream,
 	phylink_sfp_clear_capabilities(pl);
 	/* Start each module with a fresh advertisement. */
 	linkmode_zero(pl->user_disabled_advertising);
+
+	if (!bitmap_intersects(caps->interfaces, pl->supported_interfaces,
+			       PHY_INTERFACE_MODE_MAX)) {
+		bool needs_pcs;
+
+		needs_pcs = bitmap_intersects(caps->interfaces,
+					      pl->config->pcs_interfaces,
+					      PHY_INTERFACE_MODE_MAX);
+
+		/* A late PCS may provide the module's only usable interface. */
+		if (needs_pcs)
+			defer = list_count_nodes(&pl->pcs_list) <
+				pl->config->num_possible_pcs;
+	}
+
 	/* Keep interface selection available while waiting for PHY probing. */
-	if (caps->may_have_phy)
+	if (!defer && caps->may_have_phy)
 		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+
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
index 67664b747842..ab327fbece07 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -6,6 +6,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 
-- 
2.55.0

