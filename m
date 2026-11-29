Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993588;
	b=VESAdrkr6N+heVZg4MdQF2Wj4jLYIccJ04LK44b4TsiKkWna2l/c8CYV8Sd0eNkqa7om
	 5yQSPe/QmW7WVjsGEAKAyJ/zhBQ4x2eR8MR/xuQqVxxyDDFYFN6frh00MrRHTGybqfgSV
	 grkvmLsxJB+52xYp2vDab7/FbmY2HcAnWA0DOkG0WCeDBBwL8p58A/YJ7omI3iRr9h4Wq
	 D5uzg/Sdtmz7kr+RfNPjzq1pAgaNv247VY7X9DAo1eQZklLis4CBAU5IOvV+JaaqeJsYY
	 B5jb6IGiDPurmpp5WcCawF2JVpgd3WbPd5tokbFAU6Rp1aAk6wmGrgTBpJImSjxD+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wDXryE2ji7A2ctWcQ25CCPZL0HaZhiVZi5mcTizyijs=;
	b=wyOUqtTcaAsP7OQrnrcxSZJWU/q5onNP3lU/18MMqC0t2CycfXZS9PzmUYN/wlGVygZE
	 KnBv42a0Ykxfz8GqMlcTISy14c3YMPIt+DDKX7tH4YnZ5FEKlpGODAs/XRz/HDJ8yeH/0
	 /keu+CVV0BTbuoB/cIhBm3RLV63vtk93KpAhkREe+bsxtZaW6YmU/E7cPZB4Tmeilf+jX
	 UOogaUxsebgKWRGUb35wICM9IZHaIOeno5ctszfUweutgSrUnA4onfhF0aetInIa72Wpq
	 rjLGgSZWauIGIdLtX8K7VqumO8omzDmmqHhon9C1Hjehgw36Z05mPa3aVm2HYIxd33A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIhwrO0K;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E818606A32C
	for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 23:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E818606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIhwrO0K
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so8694194f8f.2
        for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993586; x=1796598386; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wDXryE2ji7A2ctWcQ25CCPZL0HaZhiVZi5mcTizyijs=;
        b=TIhwrO0KSu6VawOVvC3KkNRg6vdg8wxma20uFwXaEsLVbpRsCBci771J9uaCc+T56Q
         mv4KdiirymF0jEOhI11ARkPi2nS7f4krEhXzOA+efQgIu0T01aqCXEJ/mKxTHa61aSJO
         brabfLd4NcaWwHoBMHHNY7FZQ+lSK0YbnUBp3HoHa3GCnv6v+rI/bcm0pEKMYIMUxwfH
         tAjq+fitGTUh3Q4a8vFkcMZfU+5dx+4PWyBdOPbQN8rostKS+UDp+3gHSnQIYTrpMR8j
         akqSWbJETX4h8iUcF664jh7inHtGcxbgGQ5lgzcOfLxgq8HeIUIWAXUlIjLDf3FOktIx
         EJPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993586; x=1796598386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wDXryE2ji7A2ctWcQ25CCPZL0HaZhiVZi5mcTizyijs=;
        b=UOXINLE4pZa6RajwZEKICKZMSeR6tfiZ5iur2Vm8xy1NWNRA3+OZWA7CpzJjuVUotg
         fjTXZ1RuGR22vcxBRY0ErXHbSb3tuLQOTNtc1Oh0zH1SVHxxedIjHGgy4wFmPgsWg650
         quHi6lteEYX5MOxMVsn+bszrbcdPEFx/xNB/sl9lU9CE/u9oQy37KrfRQSc6JXiq6l47
         Te08x/XRWncFO0XlfCpZohSx5zdYnplgjeJs6SMQYQO2kZk5M8JZhGleUBxsTwZja5bg
         EwnJhZkSbst8Gzqj+20+B6vjivi9sk/aRj4gON2OaRMAkeiwybYKn3sCFTrmLpK/qZhr
         97bA==
X-Forwarded-Encrypted: i=1; AL+hErHRaU83Pg7d2lKYO/3RNyAIqzKXFwTqO1ZdIFSYWuZWPcFu76J2vZVFTioj37pYwMv8cCc8@lists.linux.dev
X-Gm-Message-State: APuU4Z/LgI8N+lkbhyeo36kDjSf9VyjCrFSrrEY/+3sZo7bUMRiiWvCQ
	4sqTcgtbzyKe3L9zL8Bxt7be//wWv7KOR46Wg7LLrEkiykH78pBMWbOw
X-Gm-Gg: AZFdTZfhMuwgyzlXaYX9arGZGugdgl9yHqrEVLmf1NiqdbAUaSjKaADemKhXHOSEzCi
	yAmZrKpIaoEovbtLgl+lruKMfyiTOhLphcZNxk+9RHcJyJdGNCcPTqrTFnh+Y60kLBB/zig0oC8
	wnyNEpf5T9B8ySqNDN9bkyogsM1FusE2iN9dVoKXMjhje5r/+uNaXOTQggGPyLwiRnqIsHSWskx
	1YVJ/kQcAkWzhlIQxpUiE+L0+9kv5cv6G0B4n6XUtleNygy+8646pfG6cz4ctWeVXDONK67I4/D
	wDi3hDYehp1szhicRQ2kVC51mjLGfCUeBXftoZV2JA2ru6ZdJDgdIzIPV2C9uiVOSEB3M17eFE7
	VzZ1XjuEC9xb02/XpwxB4AKW1sNeLkd5S8IJdhCbnA6lrtGSvrdMIcd4a2ra6dV7RDmdbr9wz2I
	69p/okoJ7JrbnL++JfcMtUcpIOhKEywxtCFgUX/+45NqmFB/cgs04rhnhq4HhjWk2xWYhCcxSBp
	y4I4YJ80OH5+nvZg4hKMOUhhBs6xonI2TmindYuwDlMUypkSD3gdWEGNtL/f1m6wWGd0CGd2AQ+
	tjq/ylCb/pX+GYFxSxfg7biDE9Q2Rz9B9Mvqsx4o0LhFUcoAL2lWwMDNHCo03ya8GzluioXKhPS
	Sful2nx8o/HA6svrjT2mmVZQ64tAKBdWs/I+ovBE=
X-Received: by 2002:a05:6000:27d4:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4abb5db7837mr39308648f8f.54.1795993585629;
        Sun, 29 Nov 2026 15:06:25 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:25 -0800 (PST)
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
Subject: [PATCH net-next v23 03/15] net: phylink: introduce internal phylink PCS handling
Date: Mon, 30 Nov 2026 00:05:33 +0100
Message-ID: <20261129230558.612526-4-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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

Introduce internal handling of PCS for phylink. This is an alternative
way to .mac_select_pcs that moves the selection logic of the PCS entirely
to phylink with the usage of the supported_interfaces bitmap in the PCS
struct.

A MAC using internal PCS handling should provide a callback to fill
the available PCS in .fill_available_pcs in phylink_config and set
.num_possible_pcs to the number of elements in the array. The MAC should
also define a new bitmap, pcs_interfaces, in phylink_config to define
which interface modes require a dedicated PCS.

In phylink_create(), when .num_possible_pcs is nonzero, an array of PCS
pointers is allocated with .num_possible_pcs entries and
.fill_available_pcs is called with the phylink_config, the array and
its size.

The MAC will fill this array with pointers to the available PCS.

This array is then parsed and a linked list of PCS is created based on
the allocated PCS array filled by the MAC via .fill_available_pcs(),
skipping empty entries and PCS instances that are already attached.

Link each PCS to its phylink instance with rcu_assign_pointer(). Use a
global mutex to serialize the ownership check and updates across phylink
instances. Rebuild phylink's supported_interfaces from the MAC bitmap and
the PCS modes that are also set in pcs_interfaces.

Share PCS teardown between phylink_destroy() and the phylink_create()
error path. Clear the PCS associations, unlink the list entries and wait
for an RCU grace period before freeing phylink.

phylink_validate_mac_and_pcs(), phylink_major_config() and
phylink_inband_caps() are updated to support this new implementation
with the PCS list stored in phylink.

For interface modes set in pcs_interfaces, they walk the list and use
phylink_validate_pcs_interface() to find the first PCS that supports
the requested interface. phylink_major_config() fails if it cannot
find a PCS for that interface.

phylink_validate_pcs_interface() applies the same validation previously
used for a PCS returned by .mac_select_pcs. An empty supported_interfaces
bitmap in the PCS struct means that all interfaces are supported.

A MAC using the PCS list must set pcs_interfaces, .num_possible_pcs and
.fill_available_pcs together. phylink_create() returns -EINVAL if the
configuration is incomplete or if the PCS list is combined with
.mac_select_pcs.

The phylink pointer in struct phylink_pcs tracks when a PCS is attached
to a phylink instance. With internal PCS handling, the pointer stays
set while the PCS is on the list, even when another PCS is selected.

phylink_pcs_change() is also changed to verify that the PCS that triggered
a link change is the one that is currently used by the phylink instance.

The .mac_select_pcs implementation is not changed but it's expected that
every MAC driver migrates to the new implementation to later deprecate
and remove .mac_select_pcs.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 259 +++++++++++++++++++++++++++++++++-----
 include/linux/phylink.h   |  16 +++
 2 files changed, 244 insertions(+), 31 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 20759fe47eaa..35e82cccd39a 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -27,6 +27,9 @@
 #include "sfp.h"
 #include "swphy.h"
 
+/* Serializes changes to PCS list ownership across phylink instances */
+static DEFINE_MUTEX(phylink_pcs_ownership_mutex);
+
 enum {
 	PHYLINK_DISABLE_STOPPED,
 	PHYLINK_DISABLE_LINK,
@@ -63,6 +66,9 @@ struct phylink {
 	/* The link configuration settings */
 	struct phylink_link_state link_config;
 
+	/* List of available PCS */
+	struct list_head pcs_list;
+
 	/*
 	 * What interface are supported by the current link.
 	 * Can change on removal or addition of new PCS.
@@ -523,6 +529,23 @@ static void phylink_validate_mask_caps(unsigned long *supported,
 	linkmode_and(state->advertising, state->advertising, mask);
 }
 
+static int phylink_validate_pcs_interface(struct phylink_pcs *pcs,
+					  phy_interface_t interface)
+{
+	/*
+	 * If PCS define an empty supported_interfaces value, assume
+	 * all interface are supported.
+	 */
+	if (phy_interface_empty(pcs->supported_interfaces))
+		return 0;
+
+	/* Ensure that this PCS supports the interface mode */
+	if (!test_bit(interface, pcs->supported_interfaces))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int phylink_validate_mac_and_pcs(struct phylink *pl,
 					unsigned long *supported,
 					struct phylink_link_state *state)
@@ -536,6 +559,21 @@ static int phylink_validate_mac_and_pcs(struct phylink *pl,
 		pcs = pl->mac_ops->mac_select_pcs(pl->config, state->interface);
 		if (IS_ERR(pcs))
 			return PTR_ERR(pcs);
+	/*
+	 * Find a PCS in available PCS list for the requested interface.
+	 *
+	 * Skip searching if the MAC doesn't require a dedicated PCS for
+	 * the requested interface.
+	 */
+	} else if (test_bit(state->interface, pl->config->pcs_interfaces)) {
+		struct phylink_pcs *tmp;
+
+		list_for_each_entry(tmp, &pl->pcs_list, list) {
+			if (!phylink_validate_pcs_interface(tmp, state->interface)) {
+				pcs = tmp;
+				break;
+			}
+		}
 	}
 
 	if (pcs) {
@@ -550,13 +588,10 @@ static int phylink_validate_mac_and_pcs(struct phylink *pl,
 			return -EINVAL;
 		}
 
-		/* Ensure that this PCS supports the interface which the MAC
-		 * returned it for. It is an error for the MAC to return a PCS
-		 * that does not support the interface mode.
-		 */
-		if (!phy_interface_empty(pcs->supported_interfaces) &&
-		    !test_bit(state->interface, pcs->supported_interfaces)) {
-			phylink_err(pl, "MAC returned PCS which does not support %s\n",
+		/* Recheck PCS to handle legacy way for .mac_select_pcs */
+		ret = phylink_validate_pcs_interface(pcs, state->interface);
+		if (ret) {
+			phylink_err(pl, "selected PCS does not support %s\n",
 				    phy_modes(state->interface));
 			return -EINVAL;
 		}
@@ -969,12 +1004,22 @@ static void phylink_pcs_enable_eee(struct phylink_pcs *pcs)
 static unsigned int phylink_inband_caps(struct phylink *pl,
 					 phy_interface_t interface)
 {
-	struct phylink_pcs *pcs;
+	struct phylink_pcs *pcs = NULL;
 
-	if (!pl->mac_ops->mac_select_pcs)
-		return 0;
+	if (pl->mac_ops->mac_select_pcs) {
+		pcs = pl->mac_ops->mac_select_pcs(pl->config,
+						  interface);
+	} else if (test_bit(interface, pl->config->pcs_interfaces)) {
+		struct phylink_pcs *tmp;
+
+		list_for_each_entry(tmp, &pl->pcs_list, list) {
+			if (!phylink_validate_pcs_interface(tmp, interface)) {
+				pcs = tmp;
+				break;
+			}
+		}
+	}
 
-	pcs = pl->mac_ops->mac_select_pcs(pl->config, interface);
 	if (IS_ERR_OR_NULL(pcs))
 		return 0;
 
@@ -1271,10 +1316,37 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 			pl->major_config_failed = true;
 			return;
 		}
+	/*
+	 * Find a PCS in available PCS list for the requested interface.
+	 * This doesn't overwrite the previous .mac_select_pcs as either
+	 * .mac_select_pcs or PCS list implementation are permitted.
+	 *
+	 * Skip searching if the MAC doesn't require a dedicated PCS for
+	 * the requested interface.
+	 */
+	} else if (test_bit(state->interface, pl->config->pcs_interfaces)) {
+		struct phylink_pcs *tmp;
+
+		list_for_each_entry(tmp, &pl->pcs_list, list) {
+			if (!phylink_validate_pcs_interface(tmp,
+							    state->interface)) {
+				pcs = tmp;
+				break;
+			}
+		}
+
+		if (!pcs) {
+			phylink_err(pl,
+				    "couldn't find a PCS for %s\n",
+				    phy_modes(state->interface));
 
-		pcs_changed = pl->pcs != pcs;
+			pl->major_config_failed = true;
+			return;
+		}
 	}
 
+	pcs_changed = pl->pcs != pcs;
+
 	phylink_pcs_neg_mode(pl, pcs, state->interface, state->advertising);
 
 	phylink_dbg(pl, "major config, active %s/%s/%s\n",
@@ -1301,13 +1373,15 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 	if (pcs_changed) {
 		phylink_pcs_disable(pl->pcs);
 
-		if (pl->pcs)
-			rcu_assign_pointer(pl->pcs->phylink, NULL);
+		if (pl->mac_ops->mac_select_pcs) {
+			if (pl->pcs)
+				rcu_assign_pointer(pl->pcs->phylink, NULL);
 
-		if (pcs)
-			rcu_assign_pointer(pcs->phylink, pl);
+			if (pcs)
+				rcu_assign_pointer(pcs->phylink, pl);
+		}
 
-		pl->pcs = pcs;
+		WRITE_ONCE(pl->pcs, pcs);
 	}
 
 	if (pl->pcs)
@@ -1922,6 +1996,58 @@ int phylink_set_fixed_link(struct phylink *pl,
 }
 EXPORT_SYMBOL_GPL(phylink_set_fixed_link);
 
+static bool phylink_add_pcs(struct phylink *pl, struct phylink_pcs *pcs)
+{
+	struct phylink *owner;
+	bool added = false;
+
+	if (!pcs)
+		return false;
+
+	mutex_lock(&phylink_pcs_ownership_mutex);
+	owner = rcu_access_pointer(pcs->phylink);
+	if (owner == pl)
+		goto out;
+
+	if (WARN(owner, "%s: PCS already attached to a phylink instance\n",
+		 __func__))
+		goto out;
+
+	list_add_tail(&pcs->list, &pl->pcs_list);
+	rcu_assign_pointer(pcs->phylink, pl);
+	added = true;
+
+out:
+	mutex_unlock(&phylink_pcs_ownership_mutex);
+	return added;
+}
+
+static int phylink_fill_available_pcs(struct phylink *pl,
+				      struct phylink_config *config)
+{
+	struct phylink_pcs **pcss;
+	int i, ret;
+
+	if (!config->num_possible_pcs)
+		return 0;
+
+	pcss = kzalloc_objs(*pcss, config->num_possible_pcs);
+	if (!pcss)
+		return -ENOMEM;
+
+	ret = config->fill_available_pcs(config, pcss, config->num_possible_pcs);
+	if (ret < 0)
+		goto out;
+
+	for (i = 0; i < config->num_possible_pcs; i++)
+		phylink_add_pcs(pl, pcss[i]);
+
+out:
+	kfree(pcss);
+
+	return ret;
+}
+
 /**
  * phylink_update_pause_state() - Update the phylink pause frame configuration
  * @pl: a pointer to a &struct phylink instance
@@ -2042,6 +2168,62 @@ void phylink_update_mac_pause_capabilities(struct phylink *pl, unsigned long mac
 }
 EXPORT_SYMBOL_GPL(phylink_update_mac_pause_capabilities);
 
+static void phylink_parse_supported_interfaces(struct phylink *pl)
+{
+	struct phylink_pcs *pcs;
+
+	phy_interface_copy(pl->supported_interfaces,
+			   pl->config->supported_interfaces);
+
+	/*
+	 * Only add PCS-supported modes that phylink will select a PCS for.
+	 * Otherwise, phylink may accept a PCS-only mode and configure it without
+	 * a PCS.
+	 */
+	list_for_each_entry(pcs, &pl->pcs_list, list) {
+		DECLARE_PHY_INTERFACE_MASK(pcs_interfaces);
+
+		phy_interface_copy(pcs_interfaces, pl->config->pcs_interfaces);
+
+		if (!phy_interface_empty(pcs->supported_interfaces))
+			phy_interface_and(pcs_interfaces, pcs_interfaces,
+					  pcs->supported_interfaces);
+
+		phy_interface_or(pl->supported_interfaces,
+				 pl->supported_interfaces,
+				 pcs_interfaces);
+	}
+}
+
+static void phylink_detach_pcss(struct phylink *pl)
+{
+	struct phylink_pcs *pcs, *tmp;
+
+	mutex_lock(&pl->state_mutex);
+
+	mutex_lock(&phylink_pcs_ownership_mutex);
+	/* Remove every PCS from phylink PCS list */
+	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
+		rcu_assign_pointer(pcs->phylink, NULL);
+		list_del(&pcs->list);
+	}
+
+	if (pl->pcs) {
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+		WRITE_ONCE(pl->pcs, NULL);
+	}
+	mutex_unlock(&phylink_pcs_ownership_mutex);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
+	mutex_unlock(&pl->state_mutex);
+}
+
 /**
  * phylink_create() - create a phylink instance
  * @config: a pointer to the target &struct phylink_config
@@ -2063,9 +2245,25 @@ struct phylink *phylink_create(struct phylink_config *config,
 			       phy_interface_t iface,
 			       const struct phylink_mac_ops *mac_ops)
 {
+	bool has_pcs_interfaces = !phy_interface_empty(config->pcs_interfaces);
+	bool has_pcs_callback = config->fill_available_pcs;
+	bool has_pcs_count = config->num_possible_pcs > 0;
 	struct phylink *pl;
 	int ret;
 
+	if (has_pcs_interfaces != has_pcs_callback ||
+	    has_pcs_interfaces != has_pcs_count) {
+		dev_err(config->dev,
+			"phylink: error: pcs_interfaces, num_possible_pcs and fill_available_pcs must be set together\n");
+		return ERR_PTR(-EINVAL);
+	}
+
+	if (mac_ops->mac_select_pcs && has_pcs_interfaces) {
+		dev_err(config->dev,
+			"phylink: error: either phylink_config .mac_select_pcs or pcs_interfaces must be used\n");
+		return ERR_PTR(-EINVAL);
+	}
+
 	/* Validate the supplied configuration */
 	if (phy_interface_empty(config->supported_interfaces)) {
 		dev_err(config->dev,
@@ -2080,6 +2278,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
+	INIT_LIST_HEAD(&pl->pcs_list);
 
 	pl->config = config;
 	if (config->type == PHYLINK_NETDEV) {
@@ -2117,8 +2316,12 @@ struct phylink *phylink_create(struct phylink_config *config,
 	__set_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state);
 	timer_setup(&pl->link_poll, phylink_fixed_poll, 0);
 
-	phy_interface_copy(pl->supported_interfaces,
-			   pl->config->supported_interfaces);
+	/* Fill the PCS list with available PCS from phylink config */
+	ret = phylink_fill_available_pcs(pl, config);
+	if (ret < 0)
+		goto free_pl;
+
+	phylink_parse_supported_interfaces(pl);
 
 	linkmode_fill(pl->supported);
 	linkmode_copy(pl->link_config.advertising, pl->supported);
@@ -2126,7 +2329,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 
 	ret = phylink_parse_mode(pl, fwnode);
 	if (ret < 0)
-		goto free_pl;
+		goto unlink_pcs_list;
 
 	if (pl->cfg_link_an_mode == MLO_AN_FIXED) {
 		ret = phylink_parse_fixedlink(pl, fwnode);
@@ -2145,6 +2348,8 @@ struct phylink *phylink_create(struct phylink_config *config,
 release_link_gpio:
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
+unlink_pcs_list:
+	phylink_detach_pcss(pl);
 free_pl:
 	kfree(pl);
 	return ERR_PTR(ret);
@@ -2167,17 +2372,9 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
-	if (pl->pcs)
-		rcu_assign_pointer(pl->pcs->phylink, NULL);
-
-	/*
-	 * Unconditionally wait for readers that may have obtained this
-	 * phylink through a PCS while phylink_major_config() was clearing
-	 * the association.
-	 */
-	synchronize_rcu();
-
+	phylink_detach_pcss(pl);
 	cancel_work_sync(&pl->resolve);
+
 	kfree(pl);
 }
 EXPORT_SYMBOL_GPL(phylink_destroy);
@@ -2646,7 +2843,7 @@ void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 	rcu_read_lock();
 
 	pl = rcu_dereference(pcs->phylink);
-	if (pl)
+	if (pl && READ_ONCE(pl->pcs) == pcs)
 		phylink_link_changed(pl, up, "pcs");
 
 	rcu_read_unlock();
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 27515d0bc57e..a56289ecee58 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -12,6 +12,7 @@ struct ethtool_cmd;
 struct fwnode_handle;
 struct net_device;
 struct phylink;
+struct phylink_pcs;
 
 enum {
 	MLO_PAUSE_NONE,
@@ -151,6 +152,8 @@ enum phylink_op_type {
  *		     if MAC link is at %MLO_AN_FIXED mode.
  * @supported_interfaces: bitmap describing which PHY_INTERFACE_MODE_xxx
  *                        are supported by the MAC/PCS.
+ * @pcs_interfaces: bitmap describing for which PHY_INTERFACE_MODE_xxx a
+ *		    dedicated PCS is required.
  * @lpi_interfaces: bitmap describing which PHY interface modes can support
  *		    LPI signalling.
  * @mac_capabilities: MAC pause/speed/duplex capabilities.
@@ -160,6 +163,10 @@ enum phylink_op_type {
  * @wol_phy_legacy: Use Wake-on-Lan with PHY even if phy_can_wakeup() is false
  * @wol_phy_speed_ctrl: Use phy speed control on suspend/resume
  * @wol_mac_support: Bitmask of MAC supported %WAKE_* options
+ * @num_possible_pcs: num of possible phylink_pcs PCS
+ * @fill_available_pcs: callback to fill the available PCS in the passed
+ *			array struct of phylink_pcs PCS available_pcs up to
+ *			num_possible_pcs.
  */
 struct phylink_config {
 	struct device *dev;
@@ -172,6 +179,7 @@ struct phylink_config {
 	void (*get_fixed_state)(struct phylink_config *config,
 				struct phylink_link_state *state);
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
+	DECLARE_PHY_INTERFACE_MASK(pcs_interfaces);
 	DECLARE_PHY_INTERFACE_MASK(lpi_interfaces);
 	unsigned long mac_capabilities;
 	unsigned long lpi_capabilities;
@@ -182,6 +190,11 @@ struct phylink_config {
 	bool wol_phy_legacy;
 	bool wol_phy_speed_ctrl;
 	u32 wol_mac_support;
+
+	unsigned int num_possible_pcs;
+	int (*fill_available_pcs)(struct phylink_config *config,
+				  struct phylink_pcs **available_pcs,
+				  unsigned int num_possible_pcs);
 };
 
 void phylink_limit_mac_speed(struct phylink_config *config, u32 max_speed);
@@ -497,6 +510,9 @@ struct phylink_pcs {
 	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
+
+	/* private: */
+	struct list_head list;
 };
 
 /**
-- 
2.55.0

