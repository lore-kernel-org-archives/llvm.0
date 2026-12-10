Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906119;
	b=2ug3gnZOIgXTn+2uASeQ4QkxLAaj6hLxAcGpJV08FpI2NvfYk5xkCWUO/CnrjinlLQHa
	 4WqSJH7cIO1CQO/GotuAFZiTDfRUSvt6GkcuSCHB5cZv8ZTXNSc7TzLIqP9WP3MNmiMLu
	 MGw9emUjdGfyfqRCbJBs9wRxnkKi62YRtm5XBpmZWhJYDRoAlTNiA+VRa1wvtreAZVWNa
	 yxS+Bm4oLptCSTglBA1J55ogeqWxw/aNRSj/CfCIrNkNCgbeYgnHczF7zgR9Ui95UThjp
	 UMYRHcu/tPTJQSg+2RWTYb1HAZhV2tNIDnvVmESzBYvpvxV7/ikQA5NRyRqIsDBxfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=LJ/ZWV0dTbRiVATWRUvVLh9OgQLRqj7ycTqRow7/4m52PWjo1+rss2yz6BrFmYHULaZV
	 LZ4WJeIHprfR12iRrBSJc6qS6El5SRkJfpSMyCLhGcdFage5aeyiAZUGZbYMInZMDMweO
	 dMLkCj2L59P/+B5Fwa2Lqn0lwBTxOTfEp5t/vqo8uJIGdAqJw9gE5hFQC1sBmYOefIY+s
	 Z8UI5thm+KUr6nqY8I+V4P7e7A0iugnnfAvViP7TjcozuIr1RcHovQn5LGHEGlFQTmGBk
	 zjZS5p7STKf/eiypMBZwm1CGTDsTX+YR8Q0/rzWRUqXueJPR/zdDWtkt37SuSmBk+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlzz7WrQ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5C060A263B
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5C060A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlzz7WrQ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so15390545e9.2
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906117; x=1797510917; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=rlzz7WrQXvHOixfh3vF8psusj/EDiH3i/pL2mL1ccPoGy48RVzUXOHL+V8w7CMd8ru
         OL6B61k9ZwJyrFSKnZPlRUvjMVNLWkLMN4Zx7mwjr6B2aczF5AybdVl2CAcYyBfSb0J7
         bogLxJjAwZgnVZz0TRYDncCSsUuT5rTNB7aBMj6pKMeaMjbf0yhftLL4h3agKboW1esZ
         IX1kGZuATtYovlI2ZYAKmqHQZh+xt1JAvV6kndlUZkCN54bp2ty1rQi+bQ3ScGHnBMhb
         8Q3NeCmqbhajLKW1RaCrlHK1HJaO38XzhgZd1w2J7RuzbbBloU4AaRUnOMx0BEIwh9zZ
         ky0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906117; x=1797510917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=QHTVVGFpF21X+xGDatfsMx7TzDLUeteRMgpyhmbX1RuZdwN7lr5XJBWPQV6gh62xcr
         Q3Hg17hgLTdKR1hjwBd+T67AOh2bAlE2kByukaEatqeLi/S+mtlkG27OmK8PqmTm6k6I
         UI3hr5s3NH05HdViPCvKE9BTRSrCgb+y0S/AHvqCzM/KqcUJJg8xP6eVTWu/NKTgY4PP
         i3DCtipXWMfeMSmwzXLjCWMKG/wlTtnAjEVFb1owCFg1bXfb5in4d7M7Vcwql9nUW1Em
         Lx9xneY7XeAjpbRhLLtD/kNNTmHF4xXBEPbjXo4yN5TcCZJV8ZOs8PO5CUreKx5Dt2qa
         a14w==
X-Forwarded-Encrypted: i=1; AL+hErFEyPDd13f2XEcVDqMZEVL4cj8J89bvhRrxEqwCBbquVpCUC7BRuWG6Obsk+9a+sO/H4Aw4@lists.linux.dev
X-Gm-Message-State: APuU4Z/9ZncUS0GTp6PaqqDAghBuM5mTlIQs02yFkuQZVCseRlvsu1I4
	Jxmu+1bEb53QlRYY4Rr/xHp3F1zz6hfkf+u5jK+ROsxHFySb8nY7jAAK
X-Gm-Gg: AZFdTZfFZs0B5ob487vwcmBKKbAktzx2a1N2NI/60Ns4ZBJMES2ypC7ktL6qs5F6ISQ
	1IAdLiVQ7gdXKiEfrnc3Ys5pRuuXDx55ZUXGOE7RIot8NKP8EzL+gQBTNWxPJaVZfnWID4Tyng3
	BNYyeayVssJ5eu9MU6m22Goq42Y99dp5rkC2my5jLSybnr/d4drloA6P57QKlT6EOY5zSak+lWC
	LLor7aIpi1pwA08qxcvqMSzs4/YtnmG6TmKcF7mP2BWvUaTa6/07xnvD+kfu+Znswla7TXoSRDu
	ujphKq9acx4hjOX3126DVA0PqbAkvJ97j8VWUDggRQXHwhWSaYmJnh2cQatY5CqwIKo3IIHwwS8
	N5lT6RG9Vn4hDm1vlzGh881y2FCSs46ZyDJC7ZkRlSBuIyVidichg2BKCDAgLpwrOuVU9YOYwZF
	Hc4UesINjL8p+eytHsoZEPAymVj7kRsP0A7daju8kssaQALsGQbq0+Us/USTnEtVNp6a6un1tsj
	dm1ZE6apOZh5P4iyQA0AY1qUL9OoMiz+YdcMmC7XqzqNt5kOtj6+k9IMMTJb36bsu3QEiA1kwDE
	2g1/KzhV10IuLfymgZ7AKZACrhBQx0hyNRjRBNv1tlGXQQ/zY5lIWOmLm07SRVd7l7oQ/148V1y
	ngMA7Kb1Vhi2Wp/8t3zlRGD+zxnfVEsYcBA==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr103785085e9.5.1796906116974;
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:16 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Thu, 10 Dec 2026 13:34:39 +0100
Message-ID: <20261210123444.1105789-13-ansuelsmth@gmail.com>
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

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index e5483d3d72b2..031a63e9054d 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0

