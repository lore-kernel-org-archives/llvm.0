Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417522;
	b=zowQG5VnG2R5t3s5T7YAUte0tc7N9MdE7soaNZsCj0RPwx2t7bnrvoQdtFuIugAfqMlR
	 JXEWrNnO9OtBpKRqDE3u4x2dM6VRVsfAfxU1q60dZqYKUOb7aa1wszFHp0W7zwIbfIV9y
	 8Sel85XZuDE25zh+xN+MqJR1hNfFyb3e13/tFfid80UpktN5I2vZGIwB/krXuseVTcF93
	 7ChF3yVjvvJ6k/3nPM9tsbz+KTFZZDcGPKJ2INFXF6T4VzaxcrGE5+DDt4qDhb3xZPiqF
	 fZikoeaRj5eQeTrZwrc1diF+ywsn8T88xwWds2hJxNeRH7WoQy2ToDaRCJSQQO0iRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
	b=uDoSv4rhp8Kf2x7hO5Tk2JDPEnqrxt9cFzfMJKDNWNHjoglu+IRkx7lbAjVo5zFMBaiP
	 c5hcJyM1H/XK1IqEa43oJgtjaLtV9z8lrtUzYr31JCuwvRdW1pJU/NCnpbPRoYsODtUH8
	 lHZpkJoYcHfLaPey/sFLEma8eG97IISACYNTyphk+j+VVK9hyZ8276SompbBcuNwaWGUo
	 0lKOX98tmjcjoD7+8Ajke+KaZKiqy87m4bjfwbfUO0Ws3iCujfxPnBDLc0H6OLLw4aSkN
	 AnwoMvzDK97FlbtddLbSuvU0CYKClfQm9TyklCLcsAec328FEtuZbse1jFTGFDRq5SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="E52idZX/";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021C4606A690
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 20:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021C4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E52idZX/
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2395024eec.0
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 12:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417521; x=1797022321; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=E52idZX/wXqbkazKSU6kneIOKOGnT43O4RgsTJZZJ+D44BgZ7NZAD/0cF5MqkF7XpX
         bNhtVCXChIXSc+7CVLjUROAfmRRmPQ232ac8zqTV/3HanzCHOoFwVn332q/qO+CP/Gvz
         KOEjEAQZCuFuiHUjzvO5ctM3Y+G1Un5SdKUbl75Xacu9sl+SI4fSAw9MlMfI8VPmJT8h
         JFMLOYFTbM5cBkNMzvg8h2kZIH53d4wp7de4sQaPqGJVi463VdmVUTMgeUNeyI4ibR6c
         NwovE6+OII64W3NwhK5IhY9WTf71L3Q7NzCSh7if6zKgajPN0Yy05gYagdlg0Ikp8MrN
         BkXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417521; x=1797022321;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CKqdSK1ma0cssLxo7AC15Q7SA0E+531Y27eEQYI+kK4=;
        b=qnQQ9f9Ume71XaepgZ3jD0M5zBX6FqDrZBYZmNEdWTqVIj4CtxjHz/1lEIvCT2KW64
         F5YurmHZHpn0KbvF4UqtKWskasnqdMsij0/s1VbYdgsjAdA0NXSm6ZL/pRzFFFY4JYZI
         vL7N3t6CX7RXGmmXFCAOQI9M63IG85Iyf1HrsAoTQp3JuadQ2W+mrXcHmcCZpGXrH/Ip
         g0PMZV5UVjfrFopZgc1/PNmFTjaE9ijbcuAx8tAHkgK5VQRKirZ5ejqTsJvsDGWBtfIo
         mrEnlFjfSK6zrG+1KYydJFhiNnMMWE4jkcEpP5D7HeRE4Du/cB+cpEMCL5g9VWCsr+Ev
         4GLA==
X-Forwarded-Encrypted: i=1; AL+hErG+GV3XPxrOdAq7w+G8IWCbkknGsNqb2F1PSQVhhCMZZpJ+pDgTENVaI2/SGnlR4W2LRxhw@lists.linux.dev
X-Gm-Message-State: AB4q+uHIzqvFvmcrOlOS1r/VRSOZA9ivpM5QZcl8n8Ep9j0+eRRPDSug
	KKlexKdVwFMlyBrS2u90fBUu7NqzrCXu1jQfscpy/6sbV1CarFxkcMGqOpsnjQQfpIjRotsLn+a
	QwA==
X-Received: from dybnj2.prod.google.com ([2002:a05:7300:d082:b0:386:a9a2:8073])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f797:b0:386:636f:c25e
 with SMTP id 5a478bee46e88-3875215507bmr2909874eec.12.1796417520791; Fri, 04
 Dec 2026 12:52:00 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:38 +0000
In-Reply-To: <20261204205138.874599-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261204205138.874599-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204205138.874599-3-elkin@google.com>
Subject: [PATCH v2 2/2] usb: misc: usbio: validate endpoint maxpacket sizes in usbio_probe()
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_probe() allocates ctrlbuf, txbuf, and rxbuf directly from the
USB descriptor maxpacket sizes without verifying that each buffer can
hold its packet header. A malformed USB descriptor with a smaller
maxpacket size causes unsigned underflow in length checks and buffer
overflows in usbio_ctrl_msg() and usbio_bulk_msg().

Reject devices with -EIO when control or bulk endpoint maxpacket sizes
are smaller than sizeof(struct usbio_ctrl_packet) or
sizeof(struct usbio_bulk_packet), respectively.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 6142a32c18a9..0d08d75139de 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -591,6 +591,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 
 	usbio->ctrl_pipe = usb_endpoint_num(&udev->ep0.desc);
 	usbio->ctrlbuf_len = usb_maxpacket(udev, usbio->ctrl_pipe);
+	if (usbio->ctrlbuf_len < sizeof(struct usbio_ctrl_packet))
+		return -EIO;
 	usbio->ctrlbuf = devm_kzalloc(dev, usbio->ctrlbuf_len, GFP_KERNEL);
 	if (!usbio->ctrlbuf)
 		return -ENOMEM;
@@ -609,6 +611,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->txbuf_len = 63;
 	else
 		usbio->txbuf_len = usb_endpoint_maxp(ep_out);
+	if (usbio->txbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->txbuf = devm_kzalloc(dev, usbio->txbuf_len, GFP_KERNEL);
 	if (!usbio->txbuf)
@@ -620,6 +624,8 @@ static int usbio_probe(struct usb_interface *intf, const struct usb_device_id *i
 		usbio->rxbuf_len = 63;
 	else
 		usbio->rxbuf_len = usb_endpoint_maxp(ep_in);
+	if (usbio->rxbuf_len < sizeof(struct usbio_bulk_packet))
+		return -EIO;
 
 	usbio->rxbuf = devm_kzalloc(dev, usbio->rxbuf_len, GFP_KERNEL);
 	if (!usbio->rxbuf)
-- 
2.56.1.987.g2ec0ab4260-goog

