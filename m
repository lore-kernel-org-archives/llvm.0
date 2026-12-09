Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844438;
	b=a3U4tCCaj04shp0QnDD4n8sDx8USNosAMLcdJatLFY7sSzbZM18IXxnLzVei8FBSNCRE
	 8H5EdIQvrqBDY8W8nvnqCcRj0zVl7vb9H+pROZ+1I/R6X+T9esurAPMIz5yug1qELV7BW
	 MyPUfe3KPP/UoRGuce1EbXohU5FVlLHlaZ7VV2HqjqjrWu0loWfyctIaepLQFyTN3FyVx
	 +rEm4tOWofsqx6cjJEYlOb/5fHMG6rYP6kSWmU5EE8miZroYduRzd+kZBrWhJ3tciYNG4
	 UP8j7MGfY4Gs3BGPC7UYwE+H+xTrOW3HprMcZ5GLOqNVOw0Ykb0C1A/kcBXoRzZgCaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
	b=1pbLtNR6wBPaQEDhUOC1skEtcze9F5cqDFfrtniy3QHdRLOi0dP1blCFBgXszRSRBQOx
	 FY31ScqGSg7ys5xpwzIsv0/RQIhHUp/XuHp4WjcvGfWSI1oEfCs7TafKLE8l6A5PTVyx3
	 6yx0y/sOlVHbu+omYDCowZSYJvvdyjN9vtNh1Nvy2lMfIuWq5zSW47OEoFCVloAsooClQ
	 gnybrH56QvHJMOQ8Zr0OmQzxK82nqUCMhYug4lvUmCq63KngJmhkcEUkd5sElU3IONVZ7
	 XHMAa7KO0vo4eLBUemIoaRGfnhBM6SlirwLIh5TuW84u8FRLgnIw84b6dnxboHtDknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ud7p/IA0";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6015C60A6F59
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 19:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6015C60A6F59
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud7p/IA0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb61185057so8790675e9.1
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 11:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844437; x=1797449237; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=Ud7p/IA03uoHByCbwlyaT94vsfot98fHJbAOXesLDNt1Les12ekL+HPJTBb+c7S36v
         H4Y4ptuuP3EcUEBSopz22dweov/v3xY/Iw5eNNgBUal7r/kFF7U921FYFCtVLfF4PhM3
         0S/Q1X9yJTJPE3bgHKWJElMNdjJYOVPal/oRx+KWXpH2ON6VJiWFF98sOUPjr2ucmeVg
         LT/KObJQnwfww92Gez7CqA0F5GJJp4+htyF7POLT7/Sxo30xMHj08/kwbNjeMrIH9z0E
         +25VIKVIdFMsTuI3sucWeK2aaPqEkcPNgLL6uSpFlLuZK8gLYjGiqajz7LFQmtxSXeyE
         9qqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844437; x=1797449237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eD9b1WoRqoQ5dd9REAQ74RPjbsc6/0+Jua3USI9il+A=;
        b=iSHun077gf0Hiw4eY+z2MeR+X7wcaEdeAo4QniM+TwqyY2D95sUvG4R/JWIZ2TIXOC
         C+QVQ6IPi1LZpo3+jujMjw+H+hyDY8V3lBS6xlw16xeza/4ymUukUBLX6pZWYWmYiGYG
         YzOeQo37Q2df01/AgNrdmXY0Rt5Ruu0uBzkQu8PatnzrCfPfZLMNCmnE33+GFvVcnLG1
         PAcpgUVfnAtTF4g7xqdT/BnMMJB+pQErUvJpNyYOpIrHukES7yhQSmKjmKPhtObZka0K
         /qcb/uhAoIvr5F30fwrhuN3JAGAYNfe+NM8Ns3LlTXF/RAOFj3xPLWPA6VQFcYdnJ1Nq
         cpNQ==
X-Forwarded-Encrypted: i=1; AL+hErEOvoK8tcdfkdpEev1VDGA7VHFZibEJdQwhJY/0zItzb0xnqYviWxQqFgdHLIH9TGSLVftQ@lists.linux.dev
X-Gm-Message-State: APuU4Z+IBmu0B0Ias8KtIYhZd5wBvhaPN2vfpVF34n7PvlRah7Oafshr
	22bUim+A/eMy4sRQ7TKtDeBeBHr/jBwiFAdH3OOuDBgxpil2OrYsTgeZ
X-Gm-Gg: AZFdTZdAb0Y4jYmNJupigEvDY55UpIWEAoHDmIvcynEMZ5ZqnEjkPiEXF6vtW/zaAUf
	OBVAPwd0/LENT+ojQdQ6fPO2GGTeiCgByQlvTyXgc2+NmEk6pJBmyUdlcXZU51HW+mCAaPghqdP
	QGyh/MAcjxowaFbD/KDFVhIIdsVN8Df7k61YctgBjxSIaZQhHEaDclRNo//B/Bcyp5Slueuv4Xp
	i9ppCz+sw+T+9HW7+qjcyZyICnm9z2jOyeavD+TKjk/3N0vmIOrsp+bbA8mjWZ/Zbqo3Hd7tCJr
	qeaTkWk6QP6QvkSDJioPASXLyZwLzmUZK6LqeKVRnTFMoCmwaehozKBULLigq5kQApsHFGxoVNs
	oIEI8wfxPMmBpfbOM0cTEqz/A96k2lo4/+JzvHCXNRoq2wxtSi8WoP51/NUiJPOuojmpjGnx929
	x7QItrvgvTqYJeLJGg5XJaJlnva3bBw8OBlKEDWJ4vXTZh98c9qPRSS/VzSXoRSq644bDJRnhD0
	LLrPfI9GGUr3jDXC7dbE37qqMWELNbuTv1VWwEBL39vtj/7ILMi1o2PslSy2A/j9yJt6ncU6kRd
	sJIJeb+hIyyXj5a9XO1Tj3V+k4CgWO6nhfnhF4IhKj+CeNRneZ1jG0EWChLJF/Y+HS3bNNiKWvd
	WDfiC4xL427uHLd69f7e3hI9h6Wnc69BT4Ud+Ku+YP2S4bb/5nK9G3WE=
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc0ed3d1e2mr71380555e9.23.1796844436753;
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:16 -0800 (PST)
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
Subject: [PATCH net-next v25 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Wed,  9 Dec 2026 20:26:36 +0100
Message-ID: <20261209192644.816952-13-ansuelsmth@gmail.com>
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

