Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737796;
	b=ujYk/5F5s1LC3wkcs9pIy4MOBT+P1toBqWoi0rAedwTuaXzDVtLAcRn9xFzgKKLQQzYn
	 mIlOh8nZJdR8x/nQt8MwoLPZ4su/eSd6cEl9bqmvwyE7N7Kn1YWk9X5Rif4IK5SvU0+0o
	 MsI5nX8UYbVWcGrV+mNBh5mAGJPOu+PIES9NiWODlElryhPFLpK2wZqdueh2ArP7jngxm
	 6rXfoE31RT0ci6wJob2Ns0G4cjj92GcZtrKKrnGlvoUG4wzeglnJFQuaOQEYBApGBdp5o
	 QYom36ti2vVmbWP8r077FbVygglKFj1/UYru9og9Xob49i8wv9mbjk4iZMq7WA0A6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
	b=F2FgC0qxP8c9fwTueHrUSXxmFBCZLNQeSaaOBjj4+LfERTh+a9wMkBdLg8feluA3wm98
	 38Zj3Pfd0U9fauUhhTqi8w7x3arJ9Cmr4W3FB5bWEpa+D7StQ8zZOP1/w13BX5X6iicac
	 w7gTzTlPX4FDimazCLr3mbv0GNavq6yT2sgqRN+z4kFT7R+9W8Gq9dIayEqpotjkbkKdh
	 A6KQ+X2ylGJHHSNLiGaJZiAO1Ml/l2MshnCO1LH8RK0mC398VZzia/1asYP19oFyMhQqz
	 joLBKFM5fann+rvn5o5pEEYCMAFYtrbN0VwGoR/HUuOepCi9jt0gAL89Ln00D1ziowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuPDNMiO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D527160A261E
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 13:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D527160A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuPDNMiO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso38569735e9.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 05:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737794; x=1797342594; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=zuPDNMiOv1iJVe+alx/gF3J6s3mNnBbkKGG4xExW8DxZRnFvMSrGFWz286CIiTiwfb
         NWHoyu4K9MaR/v9j77tsBX1r9pwWTeFaHSdCpPK0cKfsaYEAtA0Lff6g8X2HRruY7Xjz
         i/8VN0/1CU8i21fPpm8p71ns2lnHc76ELesPgbZlEARiWbLgZPPT55e4dD4tSEkr4LlE
         +2RGiyRhAOTsFi2AutX6PzEUk/ljqaMMAbt0LGhEcPnuJH2pxvD6PFI0E8TwaJhWqKik
         l68MTtfeRhotiha0iXibElf7jJ9PRSomfQ0SNMtqE/8UhNlugS4xax8N1LSrLMmduRdP
         JEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737794; x=1797342594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=fiQXomxHGCgpLk5wV2ecoO07/kuFP0LShQ50oeYRyfqslQE9NApapSLQmJ2Pei4HVO
         vSQcIvY35vMF37l0tPUnWhRVVAtuImvfccyy1rbml6XWEv/W1odgXjP6JNVImDQcGxQQ
         8ecyVbcJbgIA/rtmxa873mz+GTk0RRDGwN1VShb6ygaXzz4sPxoQwYQz4Cu0EF3CE2sJ
         P3oWjWQi5Npb97UrAAGb9AF7QQLzOYF/eLNu493qN81u45cFIzGjfEi5np62kw2Z/BkW
         YS4W6AVG0LjHeTAARLOaktr0vjaSK6WbyFZSzpAaSjZelRm2Mcbe2U1jIHa+ISwOkB1P
         yQIw==
X-Forwarded-Encrypted: i=1; AL+hErEIQ6niydB+PvqWilMG7NbPhUnO9IPH1YWRXenZdWb/gJz/MCD2QKzRYs3bmQq2bZ9bfs28@lists.linux.dev
X-Gm-Message-State: APuU4Z+DRRiUYvZ+MO+Oa4jwo6+wtIdh6Y/S+d1lfuRM7PnOp2DjuPSv
	3D2w0kRdTyNbGI5BUkJJnxF1Pib5poqT1kbfSaGKHbjo2Rv4LQ7+5MQm
X-Gm-Gg: AZFdTZdFmwM51wEzJSDRxvETMpvXvLlK7uIoamz3PQgoR8m9Fpji/tV/tW5kVERrvsj
	QWrbj3RI2L7h0dkVNOE26acnCk53Ape+7IKfv//RvoPyyXZd/rzn1mzky2G+S0S+tHFUS8AeQMk
	l810WFT0lRB5LfOJqJkkUVjKACkbMkaNuj2Yf3S35DiPvijS7zLO0OfxfS62lLqPVmakXH35SIN
	qTPBt0W/cXJOvjbJhIj1wQF3EYDCxGpDVT+PBw/PqcDtZ2KAvYlbookoPqoHlWRcHRbj4rYU0sd
	6xqDtrG2cKJ1MCS7/U1kz4lzKGyP5voBMepEtfH935raY83qM8fnFl1NY0W6GgYR6v91EtD+/ID
	XQAuTtony1uBGnTj9ZA7amyYxmsAyW6XfHFyeYkq3aM7ZFCzJSZt30F7aDIop1h+UrfPMMHx3LH
	vgXaqAheP3WdWbCpqHEa/24O/13itV8Rj89+NyYW8XHVWDWAtsqhtZp9huwn9d3WzAKP29iqJ5G
	EOf78JzWe/F0ojdfXZwp+rOcr8mEkOVjsToRg/WBvBr9yda4qezGR7bFsq50HxEjc/hOxW0YobU
	Xw3q3Z5D3dbksJLK9d8pyB/oVwB8XngYjrzUGSWyp0/8ObPMLLqSiN+6KE4KC+evrWLjbqrgHPq
	jJQaP6FiQP67XA0gIjas=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr278124595e9.23.1796737794315;
        Tue, 08 Dec 2026 05:49:54 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:53 -0800 (PST)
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
Subject: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Tue,  8 Dec 2026 14:49:06 +0100
Message-ID: <20261208134922.236684-13-ansuelsmth@gmail.com>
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
index 1a0fa33c4368..a1bca2b1d087 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1382,6 +1382,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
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
@@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
 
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

