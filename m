Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771872;
	b=pe8K6l+CnX6gqye77Lj5jidgZtzqhooY+Qzo7HYm44mnnSje6l7J1CWl8YaVVi7aCpNS
	 CND0TzshSJs+fnvtahot8BvV9RGQXlwQG2zd4wOAM3JAdocqOCJduHx9pfZDT1hfZZptu
	 pf4PjQdljFwqNrLiwRDR1K/lWtr4vZY3SMQFh+EHKf9g7AySbyHnw3yNfbBe00LwHzYhx
	 Pz2pBBOcBTVNXmugaWrdioAJuN9HVYwD2rrCokRWjNOE2l79WkRGGqWB/7ANmlA4kD5Sw
	 9DsSB/ti1gVrMc6zPLyPufzwWh4CXvqIbZ7xQt9E2AcvDBYSuFJ3hEPc3yXNCTZRNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
	b=Xqtt9FnML4iH3/4jQeTDWS2aRj5axlTzfDy2piuoacnoDU5y76u4L2+WVuAL6LSlFZ5T
	 R6zj/QUJw8LmubAoCqNi4v18p0qcImzQdQuqfdhgqOc0M1ErlX57Drrmen/9ERYcO5aPR
	 iVcm10/HLJ5DDaZm5GgL7tkM/Ok69Hl9dJWa/aEwxeFfGRyWHUpkRi6a/4u8hVCdLejjS
	 S+doYN0rWgF1wtbgvDrppRBQgCUhurZqNVI78HMQkqjpgnt6DNqcP0DJ00zU9/+fAyT5o
	 bWPRAoIRvRLFCYIUcEVg0vmC+VB+w0N4AEY5YDQH4dIG91pOdw1ljBye9h9UKlIvTpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Md7TpaYB;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8DA606A680
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8DA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Md7TpaYB
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so593834eec.0
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771869; x=1797376669; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
        b=Md7TpaYBMzDhz8yIzJJOJ2Cv33l5Uf4icC6KWzCl9AQGJu0KK8N2HgD8EkKA/IsLAI
         m4beoBZl+ls+r66Ne31Yz71VFgR67CELXNlgussRgrZplIyvTZiHI4lwjcRtJXNsSYyl
         2UgG2IyGuhf7oy94taePkwY4YvfsxW/+UAdZiEboAqbOI3HqQTPUmIDkbVjTiYiYF2Ah
         5AC4TyenPLQ4iAFage25yYnft7/mY/6CdVQcyuY20WwDT3bOj9qPMY2v8tpqTMCO3Vaz
         +7D7UpD21ChdD572m5x/OTdVbE1GRqPBJ/cmgRpKunRD5czyfZu8Dgu8n3HUqdrQSMFg
         MgTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771869; x=1797376669;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
        b=QsZg3d52FXhjop37C14iI9w2ZiiTmTP6L7utZWdNm7yYU+8/gC7XsXu07BwlN0nEsU
         PUlBNWFJ0nLY9Jab9HTWHgnxWlSZ6Ngtp9jgTEVGWXBrKpLFBQElfK8wpO9ylh+eRb9c
         xAcCECfcDPh5qZPvpDNSlmThItbQAQ3m5Agn0YnL1/JslyR/ZwanHqwkZHcLqoKOLOtb
         oA1TPZ+vGFTz91BcmEGcuF5llFOATnY1Wa0j1n7sJBzgA56NTzflj5eTAvCSBgA6DDn6
         CP9iFu5s6AYg9hE74v+kFNdr9PoclLV8OWJjNCaySmKNAN6EK29N1OWD0d+zkHJajlUV
         YnwQ==
X-Forwarded-Encrypted: i=1; AL+hErHd9W1ila7D4M6b8Ox/Z+BoDTFJxN6yY+1Pjno2XgBUaX654H1TbhzgpDoA12bBAmjSagu6@lists.linux.dev
X-Gm-Message-State: AB4q+uHGrNrY3v2Tb37AxBmeONc0GjixYDxZTofLHUykV6BWMEGfOaUk
	sI2atYs1ymNX/oibMcKIuyhNrG1gTJyMSg6okm05rTUBEB6Z4etVAxpX9lU/SMbNL9RIOTN3TgI
	WBQ==
X-Received: from dyboy14.prod.google.com ([2002:a05:7300:ed0e:b0:386:b9bf:ecab])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69c5:b0:386:d2a2:135b
 with SMTP id 5a478bee46e88-389bc40ca7fmr857989eec.39.1796771868873; Tue, 08
 Dec 2026 15:17:48 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:40 +0000
In-Reply-To: <20261208231741.1857255-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208231741.1857255-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208231741.1857255-2-elkin@google.com>
Subject: [PATCH v2 1/2] usb: chipidea: udc: clean up bounce buffer and DMA
 mapping on enqueue error
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In _hardware_enqueue(), sglist_do_bounce() allocates a bounce buffer and
scatterlist table in hwreq->sgt and swaps hwreq->req.sg and
hwreq->req.num_sgs to point at the bounce table. If
usb_gadget_map_request_by_dev(), prepare_td_for_sg() /
prepare_td_for_non_sg(), or hw_ep_prime() subsequently fails,
_hardware_enqueue() returned without unwinding the bounce table, DMA
mapping, or allocated TD nodes. Because failed requests are never added
to hwep->qh.queue, _hardware_dequeue() and _ep_nuke() never clean them
up, leaking the bounce buffer and leaving hwreq->req.sg corrupted.

Unwind allocated TD nodes, the DMA mapping, and the bounce table via
sglist_do_debounce(hwreq, false) on error, and return 0 directly at the
done label. No endpoint flush is needed when hw_ep_prime() fails: it
only returns -EAGAIN on a control RX endpoint when ENDPTSETUPSTAT is
set, and _ep_queue() already nukes any prior control request beforehand.

Fixes: edfcc455c85c ("usb: chipidea: udc: create bounce buffer for problem sglist entries if possible")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 98658b65b936..91caaf83eea7 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -705,7 +705,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 	ret = usb_gadget_map_request_by_dev(ci->dev->parent,
 					    &hwreq->req, hwep->dir);
 	if (ret)
-		return ret;
+		goto err_debounce;
 
 	if (hwreq->sgt.sgl) {
 		/* We've mapped a bigger buffer, now recover the actual size */
@@ -719,7 +719,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 		ret = prepare_td_for_non_sg(hwep, hwreq);
 
 	if (ret)
-		return ret;
+		goto err_unmap;
 
 	lastnode = list_entry(hwreq->tds.prev,
 		struct td_node, td);
@@ -790,7 +790,23 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 
 	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
 			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
+	if (ret)
+		goto err_unmap;
 done:
+	return 0;
+
+err_unmap:
+	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
+		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
+		list_del_init(&firstnode->td);
+		firstnode->ptr = NULL;
+		kfree(firstnode);
+	}
+	usb_gadget_unmap_request_by_dev(ci->dev->parent,
+					&hwreq->req, hwep->dir);
+err_debounce:
+	if (hwreq->sgt.sgl)
+		sglist_do_debounce(hwreq, false);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

