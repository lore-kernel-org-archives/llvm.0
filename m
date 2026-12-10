Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906097;
	b=yzkVYIULHUZqaQhVemipUnzI95Qrib41yLCJrb/v7Hx1uFXLTD3Py/ioB3DGTFVqATBe
	 IS3EReGaX7jTuy/9WxylQmkF84EXGvhlDyZm5nKIwuHvhcPcnhFqly/1MtMWvErmIj1Am
	 90pe+46+ucOXzOYhDa1mf/x9k/W7LMi5UlE8A0k5ORAUX+/HOqBCY39giWdnVllgDazMt
	 dJrJuZPLOOn49vXNYWkslC34xjC5rq0LwoGw5SZ0P2JLpXcvw55YAY/Psy13A1yED81w0
	 vWRE2nYuvtbeOIjzOp5EIfCfbGNtQ9cf3GER26n7UcsXVBiOmoKAldNM+apP8zc8Ggg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
	b=l42/SSCDTQzvKgIXsg6mbzb2rNznqv0fjKPIF8b2LBU8kfZ+/bIHuyCu1V9dQ0Qx48+z
	 9YwwUSX7mYkxEkBhdsxeGF0Dn5a0UehnIgND7TY8EtpYal8zK34f0fbFRgGGEhmn0C8MP
	 gkCjNI1zcuevIjeCkzwQSHe1H4vp0Qpo93p4orjJihk79icji1JHU4mZkVluKvAonVY3w
	 dHsE9AHSJjw4RpX30w/bRS3ym6QGpJb73SMvu5nFQCj0472Up1hTeoLhzmW+BgwGx4hlK
	 gmC6tNUHi4V9ttzKMNK1d2VdsUDQDTw9XVhxvCIRuqs4lgKVhm8M6CeRIQEFbriodtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYiAjFbm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B646606A68A
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B646606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYiAjFbm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1794356f8f.2
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 04:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906095; x=1797510895; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=JYiAjFbmNwkFtr+EmEF3/cxiAnJWDdmJp+bVCDJG193yqYZE8sc/SLQ0RseTxFc5ks
         Gq+ykZhIwkHY+y+V9PXIA54wDe4QPnzXzS9d47kMy3BQa/oz1745AyrRi7EgsdweXCOv
         KAxfV30GCQzmS0VU4Dt1zNbstDKJkrU48rS/zI9pAcZjCH/Si3vasYfjkP50o6EB6J5z
         PgZK4AwKPdPJ43/tGOq2HEnefRevCI51Deb+cUhtRvYy8nJnXC2z8N0BCd9ulRabfa8q
         eYpBMRqWxyq4uV3J5oAzGe8i5AdoKg359NeDiosp3dQJmU9w05Euh8mnfH4d3KXrg4TM
         Lo0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906095; x=1797510895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=uCmUPCXU24slCzL9hkXAC/B6jxkLbPRAnLBKHRl09/Y3EZ3peYV/TMSIvbJ4VT35Nz
         OAxPkfKNaXJeBuIdsbnPkIomGqPVs9hiy61K4wljSKNhIA1AR1reAYlUR3ADY0fbfmDh
         h7JRuoMjZdBTbpUizFabbO4aL5vlXzjxPM8Cnb9fx+RQhwhwFcnVUVBXzPHfwXv3/xMk
         LJF8eR0hlEu2RsJixcmCuMamexSgTWzSBzjGKyPRJraXhOmyu5DKI9S6dJag5Q8OElig
         GAbUKdlzhCenZ+sDOg1crIcBi8IxejR5qwXalU3EYRG84tTOcLq2mOvMwT/BwLnUn+/p
         LvuA==
X-Forwarded-Encrypted: i=1; AL+hErH9GckkuzLsB+QszvAIkzCVfVow0H6K4ZVU0e6pqI1m29/z+mHTpTaBTd5WL7cBJYCM+dW+@lists.linux.dev
X-Gm-Message-State: AB4q+uHp8wb0YgQbv9+3a6t/tfazVMaBG5hhYJnlrgoOANAejDDGMPCN
	atwjgL1Humh+DGrbAU5wxEU/DR9w2ZhobT9pmbOJ/9Pi/IP0VsFKbKwT
X-Gm-Gg: AZFdTZdvpfV7doR3Rxv0CVxxh9PlWqYVt4ITKGAvADZJriqKiwNNeag4kuJ3qo2h+74
	Rr3ZJ7IYWvacygS2t6BD7P36EgQEQsVdKjBUiQ16IANop/xsRtNuMTVwqIwNvWI/5XP91Iw5HBY
	wKFRbWiWelCZqmza7ZPA8uO/LU/f1af0l6VxYa0FGxpMLKCvoIBA9GnPxwUmjpbvm8VCPdlIn9a
	poBSjECsk57XhctOy6GCLUB9j7D4S39L8rarv0G40SblDw6PMSUv/ew/0RgFJFM7jC74pp12Sq0
	mr5ul95QFOQcLhAGKrvLisfNJbdHNN5y48taw/gOKLt7LGxRGrIXpcci11sU6441hcsljCjCsBN
	CT6xdklUAW5FfMqJj3tK48RHxakbli34oFOC8AMltacrBwR0gKev/O/u7DZvQXjy4fIDwZOIvqm
	XZawBPwXRhysY0VQC1uUV4uPYBpb9Vs2L65rp9QQUtjTOZw7f2HW5tSJ+1Vi/qldgdmYsPWBJq9
	XXg1b/Z1ybDQQxr+1KLcGJqDN2EwMSvG+T/nFsKBbZts4WpIPgKFmyty9UAtAFBxlUIlWhUBsFq
	17PdSTDFZN7Hxnfo3fF7rRlLwvfzTHPL2J29sleghLs77iEMDbKgusWEKjURDGz6UrLS7Vy6HzI
	iWyxZ5QNP2SuWMoqzJYGEKWV13dfHc10YTg==
X-Received: by 2002:a05:6000:2c04:b0:48d:ed0a:e064 with SMTP id ffacd0b85a97d-4e04b781d3amr10535069f8f.24.1796906094761;
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Thu, 10 Dec 2026 13:34:28 +0100
Message-ID: <20261210123444.1105789-2-ansuelsmth@gmail.com>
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Also correctly reset the phylink instance pointer on phylink_destroy() and
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..479ae87d2daa 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * UWait for readers that may have obtained this phylink throug
+	 *  a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0

