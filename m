Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844419;
	b=fHe0ny7UIg51a8nRRr3AtLQWBxgN7SZMufMLEvCOvaGncHNTsbUXazCIknGmHxNhJ5jF
	 UzW2NflDYqxcx0pVRbo2Bv00mMztMX0F41TkCRrjwHCViAdKaoVGcY0jvTeQyhdfhZegZ
	 XtcvjOh589ibT4EyoVHDVQOCO78XSeZkBuPILzfImJypr/vgmr0kgwZWUriNWv5RvFbGT
	 ilZWqUXL6NPmcB/+wBCelTuM3H9wIaxI6QaTCObBAGrd0/XafjQqdyYXgCg/hJJnDeQEx
	 pSlgiHFMm3sbq1ur0sKYAlZKmDe6lVfQF9Crshk6hzuK5rC32bdbEDuw10fBY5pMH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
	b=AU4EVVygj1pmpIKwwDSSHuxFf81saPlSUNM4vS8pFhK6jGL4KCBJdsGafpVYCinPGIwm
	 SFcyNkBZaiNC5n/rAAp/+fqOgZUU4YeXLYmvZ9Qffm2EAfglHZ2VgtuSTMzuqjABkqNnP
	 43+lOgDtWyGWfAWCoRd5dXLC4ImQKTGEpvWrmQ8WDUu41CgVCITSvDd0WyHMf3Ohhn6eU
	 Pq6GpUTAsSO5WS41psah0Nq09PGsrsW0SlDoGzoU+hOPO+CcD0FGjjMF1VtvD3J8rDC/c
	 zQJs1qJ4iCI8uasSnC2tMVay2tZqgwGq61ZpBC3bYKeadfV5N5teRqpmG9XsNcjnDBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0Z+1M5R;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAAD606A686
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAAD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0Z+1M5R
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1365763f8f.0
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 11:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844417; x=1797449217; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=V0Z+1M5RVkziCPDj9sqTokUKybn1OpRRzAEve/aDq70Tl40ARoihlphNFCB7eVb9Sk
         i/5+Hwbvw6L5q8yscP01shUz22c3O7f9/KRqSHw7WBRLfQipkuXMiOFMMUkFwkGua+Fg
         D8xVHcFwe8uG6QSK1sQ1N1ryRM0Sp886gl/Lf1tTM0HXW/nWbEblPwHhfvESsPnc4W7v
         GdA9CnnNmxqrJI9DzsZCyZEeMmK0IPJLgBF1u9N1snXF8zkfWBDtz+b5rmRAkzjHjx/d
         Eo0N98fakYFCmcdwRsbh3GLsLGXZtP/7toOL4y3KzS+tIwqv2ILFcrng/reMlE8IRiWi
         x1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844417; x=1797449217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=GQXD7jQfwWclsB7du2shfyJ5U8wLcyaGXT5YOLPWyx+MZBjwYHdYsg4gz5+VLK3Q/r
         zWz+uPk2Ao+lmc1iUJ1qBAGxrjPupb9K7YteETLflUgaRMZ2SC4wuFpu8A4RG/qWqsLU
         PXz1J5A2OpFgNYFzEve5QDpLxtHa6LEB2hjJ5q39/TEk5ogiUU9SU/prEVp8CsdSpO5Z
         EHDYmQ8De0X6GWjLEhxSl43z59NxU6/HIz0uhtV9cyki/t+DIoYLXffhPaYUgvwS9V0K
         0fhld7XsmJlRKNJVj3n+uYHx9xUDnmQeAv6zQzUN6wsNiM5l3HVbw7arZ0wPfbK2HH8D
         r8Zg==
X-Forwarded-Encrypted: i=1; AL+hErH+Y+hE6Db1VMKdyKuIRRxjOC6nVouW2je2F+i0j31B/OgoVsnlTyYu4xYOeVIc2UIEES4Q@lists.linux.dev
X-Gm-Message-State: AB4q+uH/czFhXzQQ260tGZrDzEo+7sMuBEweqVwg7kzkZPjGnDQ/Je3k
	zgIiBdztlIoVDR7B2fql3VGCPCParyzNEw0dkhChnjEAI8YxhOnM3Geh
X-Gm-Gg: AZFdTZe+MEbo6jV4w6QcSLan1ApTZbDKOpI0aFZA20ISAu5YSeoHCQmHEM06Yn5SfMY
	K1UzPIm1hB6UMonNGBeAwhWI2gsj8HjYjWR421WZGp0wUhf+zNSOQtnimBUjjXsu2dkY5NW6V60
	fxemd9urJwiBTuFFkYi9mZtUOsgx5PkgqBA8kvdHtEjE3EJmG77GUuYan7OP3Zc9UR2hD8sEtJc
	P5QSj90HU2eI2TYQJWjYhwO5DoOLIopbzCZ3a3H8LFjHKAfhfATMUsNm0nlQxkGs5D5bv97v224
	g8xcaI1HZiECgRDJxiSkejuMXlvzQWaue7HAj72OfcwY8ISrMeh65Hn5TgZe+FLhsXOc6X0h1SG
	kAeT/VkyYv1dtme/su1TR4wniVaTyemHi2VvHSzEwtuvmadJq1FBXBY6doyMgJKNJYNgRGJ5nHe
	dx4TJGtPtY+cIx+v4XOouVdfhEpjYwU+xOzKdPSqCCDH4gHP/a6x+SMmz+fapl7gBc/T4Vzl2wW
	VHXea3xpeyrBVXTlEOaiWhpT551kd2ckYIZM95Fsh2nZsjoI+01reUlbNfJDFpwB+p9Xy3I6vVK
	OoyciZRb5gvbHR3LOal4FJFUS6cioqcMyYmPckT1Jwwo31s/PRs3uNfxUPmZa+xWGB407v/x6OT
	HAmYJZg8BYSEsXc0czianxAa1dRZMmYeSHqY=
X-Received: by 2002:a05:6000:3101:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4e03fc97ad4mr7661883f8f.4.1796844417469;
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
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
Subject: [PATCH net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Wed,  9 Dec 2026 20:26:25 +0100
Message-ID: <20261209192644.816952-2-ansuelsmth@gmail.com>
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

