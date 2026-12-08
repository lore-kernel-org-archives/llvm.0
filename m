Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737776;
	b=qC15y2df+h3VaRWuK7qdsX9VQljS4LdEm/56sWg0kJmrsuuqZ8Ix1vxNgzXXKt/GtgNP
	 JAMsnOm3rbYVJ3NiGOp2he1yzT5EbrSOVbx4DbsWZ1MlwtjUQpd5MY4DB9CbHtJeSVgaV
	 PiuBaPv+YmKN8VRiegCYLmr7w8KG1JzthXSvDriV59QxWvoDoRe4fXCAjZa0hdzu+BGSR
	 UqwJcrn/34+0ts87K7QDs+fAUXQYH/NvTosEq+AVfT94QsnD3l7HZKJ+ITg1CDMDSByTo
	 ooV06FVCTUe+m/e6gBeoeSdv3sI8xb1Rm623gezdJOdiboA6Ms/eElVlz6QkDOfGnwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
	b=DQcCjnPOUMICGJDJciM/SVWfyz/v+4naeV/gFiCPxC5vJvPik0e/hsri1GsNIALIg71d
	 nolkF6fM1fN6M+T1KnZxo7hfRT35gf+Lqm0KANRlsSdqEbsKyTKTRwlPBJurb/FmW4zqy
	 biMKOkE4AQaamIGnGlETpfD8TqASu1sAD5zEc6wHL4bDlFC7QNiMMmfFfsZEOiebc3hDa
	 VSAmNqQK5Y/w2CKHzUhtT03DlQPZI9RFHW/MOuo6a2eFOepTVMYR3wuk1ev0dFnzoJ0Z0
	 f+Hj2itGVR3lzG+yIOPrUHLkLvut0PwSnOfs118ItCti+PDAqjpF6oP77F+ytdvx4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfcSkEW3;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BC5606A684
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 13:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BC5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfcSkEW3
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so4246585e9.3
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 05:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737774; x=1797342574; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=lfcSkEW3B/Pd1KdjxsthA66j0L/L0ol2Y1cB5pd3dQqDnC71W1zgLbGeA0cLJkvCyY
         ZTV7ClojANjfe6PWoKB+UTw1cekOqNmqNPcxBjTJQukTQmPLuDZkrbeBDyVskF9SxWmf
         IdhqCQOEuFjmSaTjIoGlFO90iIXykHF/6qTdd4NjsE5S6zZO8vysxKPhjTfYwI0exMZX
         LPe+vT37kqqSJF2HfvEiCljoXoX+pMwg4MQs3OleLLoN15WniSBRFH0kbo2rKwCTH4s1
         6wf5I8DWJFv2E3lGjjMZW3OdSJB04WUmcVsMtU5VQOzA2sNEIEQu6+H087AKAmO2VEW0
         wo6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737774; x=1797342574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lkmPq/afRiqazex5tyZ97JoaRpSTJMMoYBIZ4qKGYWc=;
        b=cE7sInVCoRI1MZU9JmYJv31swsfpBPwrVWQohg5GjqCVIWf6Ux+9Eg2Nto1to8NOJz
         fOHmodftnjHh0yN7XR1y3zOF6vhKz+EvArd/YwKvP0r9ITPVtYRM4SJBWA/2g6XTef56
         wvx98vISIb8FssO/FIIXx5VbIE6QjlcnBPVuGTJdlYRb7hxkQuTUkJHo9kFpzr0fr7pl
         eN6nBAiTYFKhHnIF+tgkp65nd+4gTmpIz/ag320nv9Hnh3qQnNv2VkhvZP1juJilTp88
         oKwBxN96Wet2pQJpkhLTjba8wKfeu6U9BOi0ADGtzIyRRpUcQeEFShdDyoD/MOee44Ni
         xySA==
X-Forwarded-Encrypted: i=1; AL+hErH8NpirWVB/jcyjNx+gtApu7/dQPpM8nT+uKo37N/s+lt9c5R6CD1sytF9+MGG5VWMG9/3q@lists.linux.dev
X-Gm-Message-State: APuU4Z+JRyvtRmydxhrmUi1m7vxWFGtuIfXo4AFhPnx+y04OvMjoOjp2
	cchp0lqZxg5rhmT+OAtFqg3M7PtIMNmd39o1PkNhp9tMJ1c+FWy4vCbE
X-Gm-Gg: AZFdTZcRa7fTdlIiKMDuPDhZk2Q6Gqx9TMs2S/2uIAZIpqKkMkP3/D5TeuEbGByVVxo
	p8+t6vMBIY01IXF5p+UKHs2aSMWpvaG1X1o90yQtuS77OSy4apZVoUhdK/DK2bjW/aB5LlQftqm
	OOzR59FT5KSIVJWyyoppezjM1NEcpmnfcTx9VGAjivjr/2PD6gLmg2VulCRSscpkLVjA7oHDrSA
	MYbpRO3i0lSTFZdZSCTccf9GaBt+YRbpw+UJfAFKKy3kVhOCYlvc6BII5ReSWxXwlUa/UIrTgTd
	sA0obEU8BkeMbTxJagSZ8ZMVk0JWgFU1KaSRJ77DrmmY8wZMuz0LMg3/AQkKSzP13INQpjp8SHw
	TqltFybO4vI4phdyjSN/m8RGibm4MiPB3nwRzBtCE4PWUUPyoT9rJgLt8cntbRNVFeaP62up7FW
	irgzuS+bIougKxiduv2PqB4MjQktCduYtpEVsPKhVrfol1sQl/OySEuqHLrdcH00FJbrE1iBnQF
	/xwNqvCJ5Kv5vv3t6W18b7YCDtgH0LV5fp9WzoNprSXnML9xBuWXAt1b8n7jt5RNORgjwUj7epK
	2oIybYbgYSgmjgwKYvXMB0mZ0aho1cl7fX0doqpenmpepjIJEhs3/z5GJjdubMh+nUNrfKtnCYx
	FMp41jxP3eqCOAiFnOA==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr263516715e9.7.1796737774018;
        Tue, 08 Dec 2026 05:49:34 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:33 -0800 (PST)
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
Subject: [PATCH net-next v24 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Tue,  8 Dec 2026 14:48:55 +0100
Message-ID: <20261208134922.236684-2-ansuelsmth@gmail.com>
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
index 030330a5c373..b2cef28367b1 100644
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

