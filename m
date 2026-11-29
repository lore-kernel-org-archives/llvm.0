Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993608;
	b=tIOO16R2PJRS7oyb4HdEUrvNJz9ME8fo3w2b5VPo73zIIeC/43O2Slj8dX1gan4FCggK
	 jEx6sz+JkLXGBdZU6cGyA4qqPPn9AZX4K3d6dE38FFtq/kGKYw/pPe6so0MNjE/IBjq1N
	 kVdd6FOTforbqb3CbPNKybBsmbjLE96zP/ufhclMxJL3LpGnZ8HAsfK1WNGUkbnhOtbGv
	 UKfvLNISNB+jHhhV/8EnEmJowfWgUofRMDkCEyzWatnW308nVTTd0/N/y+48RZEZARkRZ
	 OzYF5oujVxYWE3nbWOmRo1Nr+jXSj1L9qhg5E3SskvSZRz6fpvqTLoiIM1E9qjqIYzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YzYkLmaKyXv95/SyuafeQe35PB5D6aeGsF3IsAY2Lg=;
	b=wRPlujNGTL3HTBzBfG9AJkVQF/0vnH/pelONJ1Sd7NnTQZm6EfPWNz8x12OoMMXFZGJg
	 WZ2IokR/7I6UzKtDB34KqNS9cSGeZzwuV8tSXYMv2kDii9MELby5u0GAE2LfrSLyDDRCd
	 4oRKJ7IdrL06z31SM0ayw3zBMgi4lL2BvqxIkwnZjb9P4/ALrs2HFin3T/QIeNcI3TWpM
	 5FcFi84KqIL76hjLXAlDQ2Xk7dv+EL9aUnVPI5xWASVi92Xb3fimV04hHqMu1+IIZsJgZ
	 Qdo4GhLGs1853EPHwiV5NKy+u0BIQFpnWfPkAny1u7zLroNnYkwLh27gMCCx0KO4ncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8FkLC+9;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2E4606A32A
	for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 23:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2E4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8FkLC+9
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so125106075e9.1
        for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 15:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993606; x=1796598406; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7YzYkLmaKyXv95/SyuafeQe35PB5D6aeGsF3IsAY2Lg=;
        b=G8FkLC+9SF+CNEQr77e47jLgM6t3OKdmwk+jqFQPO0Cuaat4b/r6lvDFeVcmWmDhow
         WSBUnUuwLk0FHIs/CR2n8QU8i2zC+p7DljC8KcHoXAOt8X0d1tr4w61v/DHeH6/tN5Rb
         MpS+h7PvAdhCYnjBeb+XXuzxjRzUJ7O6vdIhUYhTclUf9AqK0ettd00sCFyjKHloh/FO
         GvvSMz8+H2E59vdgOk3vxo7ULBh4tpHluaLJb67s2ZYwHe2ccxf1dH3D/7oBiV/fO7Ib
         LX9ZUJHVsKb5p2kg3vGIJ5u1KV9LaMQWjoPOVJ74heDBBCMIkc8FoC98NSx67Y/5K9TN
         05SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993606; x=1796598406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7YzYkLmaKyXv95/SyuafeQe35PB5D6aeGsF3IsAY2Lg=;
        b=qjBpvK49d/drOc/MJqfP90z/Up3TGI5g4jTDbbtnlKvveI8dqzGk1Py8InY6hhwtFD
         7H7Ny5rLI7YneQ9jPL/WC4/a53mMBMAKlIinQYZHzzsdbz0bXIMtywDnvijZpaYITgBB
         np9waMRm88iE9PPgT0YEPO+ePHJIpL1js/xmgZNjm4Y5fqnG2sDRjLtoeDM4hFOTwg28
         Sc9wMuovzhgT8w48E06MbLumLjEslYVj8mHnenyzbjiZDKFI2o85Yl/x7GGQZQ2Ka4fR
         Qy4FOfB7sqa/Rc1WIoY01QFcZuKzs7KCcUjOu/GX2IgZRuW7S7GJYKuYX4NB7epS2zcB
         G0Mg==
X-Forwarded-Encrypted: i=1; AL+hErEOpP0KFMaR++oSupP1ZC/dDZbGd+Gci310es73NcytvL5iAgGoYCAi5HC53dZZt0zi6OIR@lists.linux.dev
X-Gm-Message-State: APuU4Z/t4lmJ6S5OJUqjsWTKtPAyipgGgS57pYHr9dicDb0b38NOhEXv
	3ay3OF+JE2ifyeHIcZ8CzTcCEFl7WvixqShmFZXA8TN0uzAztciFrbMT
X-Gm-Gg: AZFdTZeMpOUHtp4DGfw2evEM062CY/lde8kb9kwwXVeHUPQ0kDElHyUgU74mzIdHw7n
	GXmaRx3uKf0rWe7Ig4YDHxnnE/oGZtMspczuK4lyQZCuE28mtpybsDAt66W8z79u14pxMIRjNVs
	pfwKd2Cp1PXYFZ+Ds4VQ1Fl1R6oWFN6kPAwDoDaQ29jtTl/V+oXWmgnrBr9xxzKNkwpBoYPuQRE
	hbG6csGnbCBHPd8oZ0/Nh2DysvspwbjrjO+s8R0aWgw9kbdCmaspPSz/bAHH+ZbfRAe6NRuPDCe
	kAWk+R4O4drBgbgP294Fv+cOp2jEOq0Nnv4I0v+dq+T0PZJTZQpfizawSPrZJUJk3Ltz8PLYeam
	hd/zeCyiL6xjngiy3brjsxuwkVFer3jopUKhiPDqPjIjYUpwnc4+8xoq6p6ebdOpARe8sWvRa+0
	oJwwgRNAzkH1RtHKdnE+UI3OBbt1Yc1HlhclyKiSfRyMOopTnmiQwV+hHUwR/j1UumB6Q2zRiDE
	mSMVxwsyZoDW2bfgbNpYf9Ot/A2y8I2IsR31+Od67WtkL8aWh0GhovtX9gHDKGKBT0TZYYjnZtZ
	BzYUl92eyAER2tRKzQuBByI61XxJQJeYi8ynr6atPboddtAh94RJ2uAYA97VQwknydBjNM2ApCM
	bfrSWcrYzWcqyrmifEk3xdTGqOgMtWTkpsB7E7mQ=
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr131773475e9.7.1795993606219;
        Sun, 29 Nov 2026 15:06:46 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:45 -0800 (PST)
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
Subject: [PATCH net-next v23 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Mon, 30 Nov 2026 00:05:42 +0100
Message-ID: <20261129230558.612526-13-ansuelsmth@gmail.com>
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
index 3471ba8d5ba6..b57a7de058b8 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1163,6 +1163,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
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
@@ -1889,6 +1895,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 9ce66b034437..d53319e67f77 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -531,6 +531,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -558,6 +559,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -693,6 +695,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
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

