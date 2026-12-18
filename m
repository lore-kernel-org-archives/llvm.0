Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618614;
	b=otk6hQoEVC4rlF0YTZhaItwayVIXEapcr0pH1EYUP8LDHXkMi/Fm3gJVKoCqSP0+6Epr
	 AO3p8YfcxsSDgO94OU8Z2ckF8wdBRO+gsYUe2t2dUZECH+JL4irpL4THe40havKEVqke0
	 QYJzq3/aBMN9Qtmtk8c8cLeLbeuEb0TqgwwS6CR4A05DXOl/4uT4gpa7NS3l0bIIr3z29
	 TXrBuNrc4y5yvkWpUyaU8TJVY9BI8vRmr7Et3vlWvbr60zTo4sPkdJ5KOPxKwwoNH33VH
	 Z2PhyGg4F62eStmHAsMsah8Q8Wlfdx2RvH3ckAAuAN4WjJHF9G6iyot9VgjZJU2fpRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618614;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=atk1B5L9J9QsNKvxXZdMvIIeHYggswrH1naBzJuHAR8=;
	b=nAudyp/B5O9uA+SJQfBQGiSP5hOlP9QghUCeHX/KxnlTH9J6x/pY8s/9skRo+VJBSKZa
	 azsOSJ2bwN1i0G/cm9XHe5EwNw665gfMY5u50d80A/eSvBwbUFZm5JCjSVuEnldwrNFrW
	 hAdgdll502fHR1wDTLOUSqfFigDKMClgB28q2VIZvjzJG9dwEPTgoInkLFf4SDDioaxZH
	 o390UvxvCGb8c/FfeRGNOp8EIvYOw5SwzGcBs402bVXKelQkGwKnC3fTdHR4koBe1yYUM
	 bhp+HD/t00nTnVQMI8CYppQMluYEVtCrMS9CKrVFa0KdsEGHk5qObiGxRbmqy/qAutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EmHE+fCU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CED1606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 18:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CED1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EmHE+fCU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 013DA1A1B3D;
	Fri, 18 Dec 2026 18:30:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C6C276044E;
	Fri, 18 Dec 2026 18:30:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CB94F103C1A89;
	Fri, 18 Dec 2026 19:30:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618610; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=atk1B5L9J9QsNKvxXZdMvIIeHYggswrH1naBzJuHAR8=;
	b=EmHE+fCUCK+qSnLrwXBotAprHC4RE0QfrOfIK9rtkl35zsFA1ng9j6qx1GnAsTI9zFI+8A
	nEicmefpTy70j8RGNM/raX8t29qHZlaBd1G95AN29OSNJYndVSmTFJU0INTUuQvVZl7WjR
	cRhBrC4HgSviPivDvgmjWRcovmteOWFc8UlEHwfqTGe1EWfderMlxxw51uxCGuNSG0wzuM
	VCEnGs7t9KmUhqDUL5dI8IAMRfF2r+eXsZB7uIU0kLVdGon+mlgvV/N3diqhYNOpDN6PQU
	zyRG+L6/CADxoyVwU/0HfW83jvLnNpKj54DXK4L9GYOocW8fDjx2R7UfQXSEKQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:03 +0100
Subject: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0 for
 debug
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito@redhat.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=801;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=Eka4pxx4LbPZCTqRRY0lq1Uu7CqnMvejZ2Ab3FpglQs=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs3svnZgr4lsihT91kVZ5zyQYT4Ft//yfuiz
 3ss6Fv+PLGJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOItCg//WPyVFJp5dPNWigWOFA1nhSQIs2tw2Nv
 KC82iGj+rLKw46qwqFGW5w5izR/cUnsiwojlwY8cSc1cWO9L/Ahf4DNgHfAulXsZp4eGCelWzOZ
 +TyJ4Y7LCKxurwiPNOazch9/huEjXWxidT3NHmYYpoxylQl0LGb4+AJF0R9nyo4viUl/0H1sb8u
 dTlHf5WMYk//8M2nJpbHCQqMnvZme7lPJaTwMWoel6//jGddmApwDhep0JvchCfU4FFAAdbDfhM
 esIF6nONlJMcp/FqKZQbbwR435YGpcHBfqPwngynWu+BLlhMejpQyFQMewLwOtG0Al/lMk1+L/F
 jLaQ72E2juJpM5rVX8lgwnV7mm8w0mJtBQRuxuWkxmKljU0LkuTVaFnVMPBiWmorDUn+axKPVaQ
 3miNxixV9pQNHuH2ARPYw7h9IkOJUjXOjBcoL4iOmS92xh9YCDgjFg6y3Z9vWHM4ErRplQYKUCB
 8owvIw0K9yCPN2cNn15/+3R7jvXVhuDQdaKzwnEadhZO4pR6yERMxj4RsUcemq8D3/tgz8FYcUa
 Q9nyf53J1Uta1QmIp1Gb/WjsuCJneqA/ETxE+HOhrqJj2WcZJ7DQWELWk/vO7N2qWJvQMDWVp7g
 1WsaOC5L+1rJ0fGCKeJXr4Xg2quHUw9h7FMBlKglBP4kQP5U/Z5E=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

Debug information are mainly read by human, so display human
readable values.

Reviewed-by: José Expósito <jose.exposito@redhat.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_config.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index cccb5e0dc800..84574bfef38d 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 
 #include <linux/slab.h>
+#include <linux/string_choices.h>
 
 #include <drm/drm_connector.h>
 #include <drm/drm_print.h>

-- 
2.56.0

