Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993582;
	b=b70PYd8aecKC7f4PRMff2sm3QFzz/lwZwuFOtYKMU1tNnBR1Fb8prHYvW48EAdTkxNwr
	 53S/uZSlOU5So64u5qAmW8sPcQKjyUi2a+zAkIiC68vSwowDuir5TK49zYgoLedu9KcOK
	 DhO3tlf6N7XYGgugtdcitDWhRfLMqlYi/nq+nGNva8U39qlYeN4XpcU+KGPazVSEvWF5l
	 HX31dqPHPGQmJUVzesN2c7wefxkQpQFVoA8zjdLn8o/+oOiZqB/UJJo/iUgYikoem1tKj
	 spsEabKkKB7nKg5f2aE8VtHTKddKvtPTakhXuu4zDwjsZHKpoKTaah2r1EAZ32gmsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
	b=vkwrdDcwP1M1VmGrayeab5BF2OJpRNwkERrEd3Yy5B4leOa9G+soL1f8NhT3jrR8VOjx
	 P9GqQcbV49cYAQFBS0cXZr4QJUYEF2kPXF55slsf0YTj2J2POkH8cUoiTwE7toiCZlFAw
	 psRxLHeBZ8y9P3K41ps3Ymr/czd6z+KxWdUaKa+rSIlDPlnHyN8GgfDKR/iAbSdS8t38h
	 283rR/I7h/a+NpWBF1eUYK1xz45VQ8PLMyPfkGVe2aGRkDZ1E9y3EKkzTVHiHM7IZe0OY
	 S9cnNIyGKOaBdBoRycQWJUZGDvcT7WV9nyp9d/29HJ12+ui3N7ztF0ZsnUIY0I89tLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+ylOsfw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957D8606A338
	for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 23:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957D8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+ylOsfw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7667242f8f.0
        for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 15:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993581; x=1796598381; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=l+ylOsfwYqGpfPsv68Fe+ieT9n/T7C/9aOmPgvoQaFiSSfh2rGrlBh9erpYOshn3MB
         SMN60/uw9ySvKcUottC+EFXbxyPRlFb5bK1FRY6DTAaVLo54O+MYuwKQzxhixw1Qmps9
         PfF/Vtb+ToFy9lB+g6sit7DT8ZEgFUhWYdGXre2HEdxiA6Ki4BYck/j+k68zin+fx+KI
         8ZNIxnXy+pmPTWR1B15w74sXhxzgB7tyrr+X1fl5pWv77YPHoqvWi7rDls71b46rY3YK
         d1kPa6Fi9tQrM1rPfcCaYS5g657rUUDETnCp8QE9M28SD/QejdIkc/8NKkDLARMkHazD
         jWjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993581; x=1796598381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=Uh2OvVyebmQVZnSrTTc3x6/9RBeg9bMCSw0WlJLYZcafKqoX7VYVV6MPySU6IJugWw
         OYKUH0KBRtSRWEHdSOlex+8zITIMDGbga4ZgWpyylVy47S3kBskhLBcHffgsK7DA8lbF
         dQ7lXRRUyc8wmpBVsWEkkd0KgV+Wo3kqTmgYycsUVLKTa/cAsS1riLw6LXT0tkgPxhpb
         a9EEYCjNU6rpGLq9piRwGPfCxMg3Dd8srK6NfdokbzxcT/wyEzKQP9ipxLSA11yEv2AW
         S0m0rAXb3eic/I1iXsPP1eDtZqeBokyPOMG2XwYdmByMjKC0/CYsUPke2AvAF35DLyd1
         TgSw==
X-Forwarded-Encrypted: i=1; AL+hErHqypGZv2s1mWjjNRiIsqOmQxT5B2t27OtM9Qb9psIEoqMXNLzKAFR3fGhSvauzj+LAEhEW@lists.linux.dev
X-Gm-Message-State: APuU4Z+/+PhKhG49m/Il1xoF6Xjz5g7DOBMuIewHNAQ2wWgVflF3LUA+
	ZPW2TlCj/PE8iOaLNkSufTK6ulVluuysMyDi2qg1pQK/4MN4qmmXB2Qh
X-Gm-Gg: AZFdTZdYBsmeZr+RcYFTYAsiOeyskzmeCr8xJK9yp4bIJvMoxNgxiJwkdiiYfiTe7Jr
	u573XuIWR0JP+hYqdev+FM462payCf3Wb4r97+ovfnvSigTuQBNzsW0CebAFsTDwX92AVc7pRI7
	1JwAXtWdaU4Km1CjWvzDkzK7QpyV60LG5sez2gC6XPT+ukyO2pLGhRaC5yDjRB0Gc1WspMgmRsK
	8T6LurLONciRnhafm8XZAJa1svim/OKRmgFMg6rt40FURD812/o0N2FIXxNN4aIKhwE6lZ6SJAP
	9a5skmaTTvqa72Hg3wY/00AB2R1PP4bXFHXd7eFIW31hXWklBxlqzuABhgvUPrDSM8tYi1OY2C+
	B3i265mWFRTYxslVy0p6876yeF91wzLe+C4eEk/ROwHhAmfK5347++QdDXZEXwkfnzZMn2VsLW6
	LAQ1UzJC3DbOqXUdDteytynDL8V0bIhdRywEBy+JX4APEFFcGQtjL2PwY8zMcwT6/fJeXLMdxeV
	TpOrUDn3hHranxaEzX8cjAhbUZbozA39jbuFz5R/OD+3SUXXqyQ0CkTSojBimPK5vrMU9F8djkd
	tojoRkrZwWkOuqDhwaf8k1UKQQBR8HGddFW3tWjUXhRmphXmN7+dGUpmw8eBlUMZT6Hp8jMdpCr
	69B9QyuSNBqAKqOUEOQ==
X-Received: by 2002:a05:6000:2401:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4b42ce46e8amr44931257f8f.48.1795993580865;
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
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
Subject: [PATCH net-next v23 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Mon, 30 Nov 2026 00:05:31 +0100
Message-ID: <20261129230558.612526-2-ansuelsmth@gmail.com>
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
unconditionally synchronize RCU to wait for any in-flight
phylink_pcs_change() calls, even if phylink_major_config() already cleared
the association.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 22 +++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index d1f1142a98a4..d736604b86f4 100644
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
@@ -1295,10 +1296,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			rcu_assign_pointer(pl->pcs->phylink, NULL);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2632,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
 
+	rcu_read_lock();
+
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

