Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771873;
	b=bTDAHDlTs2dQOwTedc8eDzEnrTTCCY9X6of3cteUr3/v3X+bBk+dFGx7GIbTYa+9czz0
	 vKJhKmTzBDbSCeT2+S4tBsal0omGOy96IChwZXAmcEoswdWTxUVJxK08JSxZcAd6riTrG
	 EL7uSW8jgB3o0/BnZljsAtGg1H2GLC7pUAJwTDsvS3/ZlshWFgs2+K12qRrjVjg8yGmY7
	 I/DromNDek9bnesEUZlF8wpVPz8rpR6caWKrNUVjGAFsv65To0AFbTKeLumBnvLJTgCUC
	 1tv1KTc/GUBiKiWBXmBYQ/NXSDD2ITXrvnjvoN5lr49wez+1Mq1G748hhyILMnj0DhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
	b=SqF5e3Hocf2C7MLrYgBExlYM30lsjQyJowmK28jRHtJJHt4+9f+KIdskQtXL9V5HWeTZ
	 R3YmfQXmEGQN5pFmLuyAGonTIxENsvXrjmFesCsw73PyNup3HotJqNcX4gY5DegfQhqfi
	 5yfaIusUYxq04v0nh72PX26kIs1kjOs42zzQTrTuRuGOFSg9XQ3G6Hl6EMeJ8OKgjw+KQ
	 /BkgmOiyVB8NqFHlSDI/lY6K4/Lauwrt0eaRNHcw2iZUcoiep9i0VhI724N5XJ0KxRxBs
	 95StO6noej/QC2IBHkBuQWPcfqiHjcYbGiJ/qcN3OOlzhBG9lUYXUYcCNCd/jVfG69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N8cyCqss;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C34606A692
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C34606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N8cyCqss
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71c22aea877so441915eaf.0
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771871; x=1797376671; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
        b=N8cyCqssF0C6+mqbFySReREHp/t+vYKg4npTW6guJPIy+JKCuZQZixHJTA/BELnGwS
         /0/5IJ4h4G9gnbjFwJIxJysa+Fm/02jHeiCF7m/ES5qqIDzVb3N+5pZ5pYelVsm2mNFT
         9BkmxJyo0tgmsWRkZFXCplnu7hbWhdMaEQC9VCStMmUi9JgqtLPE+CgvCRYXyObtZz1r
         fod+SecsEqoH6enlRsUrbXBaxxZTKxuOiTdl3ZjBi667weySYV8FaX8LgH5vxGEqjVhY
         ieds7uBKD2VFU+fqBchd4/GMXdfcF7IOqVqyONSzM/RitNxTeZotUaXlMJw1JvVXYK6d
         1x2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771871; x=1797376671;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
        b=FAakcVE8O1rnere2Ks+zMsc1fkpRr4pc/fwoNCTGl0FGoieqzh5GaGsJFExK+TQ3bt
         pjwU1pag3mGTImv5K9+9LBY8LchXt9CSplooz+vv9HYJWvkrvVtFWXmdPX/Pn1PbbtL8
         0VJUa9XbuSZ568xP2V9yY1eWUsGEDfblf7uKFt5TQCtUhzy/yAqsE24NVenoPauRckgG
         R3MGfk4e8SrrRG+cNpnmnmmKxlT976Fk/mLovgSQyo5mOnz1zZ4LCCZZMBe2HMYEKc85
         XyBpCHR65E/OoM2jXF34sCedmHBwj2HxsSfUKNa0qzh33RGeSqdmppp3GcR1ZSsfZrNx
         jhQw==
X-Forwarded-Encrypted: i=1; AL+hErFfJOmsSUEQWlWGblLuMo5i5syIY3JhiIK95SS6Bdvq1O8D0sGrKGMj4u45Cof61LnWhrv/@lists.linux.dev
X-Gm-Message-State: APuU4Z/sm1p+EVpR0bsxMLBD4JABeaOoxlTwOlBkFio+x6fvcxWQiNQm
	WW/g8C4G04gwyg9G3Ggkq0D74TUsdi8mWGHAsTK+K48Nq74jMMQ1OaqR6K5gtle93fDQcwDv7BS
	u/w==
X-Received: from oabsq3.prod.google.com ([2002:a05:6871:8283:b0:4ad:8f23:4d1b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:8183:b0:71a:ee31:7b5b
 with SMTP id 006d021491bc7-71c1ae8a80fmr2897849eaf.3.1796771870791; Tue, 08
 Dec 2026 15:17:50 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:41 +0000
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
Message-ID: <20261208231741.1857255-3-elkin@google.com>
Subject: [PATCH v2 2/2] usb: chipidea: udc: factor out free_req_tds() helper
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

_hardware_enqueue(), _ep_nuke(), ep_free_request(), and ep_dequeue() all
open-code the same list_for_each_entry_safe() loop to free every td_node
in hwreq->tds via dma_pool_free() and kfree().

Factor this loop into a shared free_req_tds() helper (using
list_del_init() and clearing node->ptr consistently) and remove the now
unused local iterators.

No functional change intended.

Suggested-by: Xu Yang <xu.yang_2@oss.nxp.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 42 +++++++++++++++-----------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 91caaf83eea7..5ece754fe6f4 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -669,6 +669,18 @@ static void sglist_do_debounce(struct ci_hw_req *hwreq, bool copy)
 	sg_free_table(&hwreq->sgt);
 }
 
+static void free_req_tds(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
+{
+	struct td_node *node, *tmpnode;
+
+	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
+		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
+		list_del_init(&node->td);
+		node->ptr = NULL;
+		kfree(node);
+	}
+}
+
 /**
  * _hardware_enqueue: configures a request at hardware level
  * @hwep:   endpoint
@@ -796,12 +808,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 	return 0;
 
 err_unmap:
-	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
-		list_del_init(&firstnode->td);
-		firstnode->ptr = NULL;
-		kfree(firstnode);
-	}
+	free_req_tds(hwep, hwreq);
 	usb_gadget_unmap_request_by_dev(ci->dev->parent,
 					&hwreq->req, hwep->dir);
 err_debounce:
@@ -933,7 +940,6 @@ static int _ep_nuke(struct ci_hw_ep *hwep)
 __releases(hwep->lock)
 __acquires(hwep->lock)
 {
-	struct td_node *node, *tmpnode;
 	if (hwep == NULL)
 		return -EINVAL;
 
@@ -945,12 +951,7 @@ __acquires(hwep->lock)
 		struct ci_hw_req *hwreq = list_entry(hwep->qh.queue.next,
 						     struct ci_hw_req, queue);
 
-		list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-			dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-			list_del_init(&node->td);
-			node->ptr = NULL;
-			kfree(node);
-		}
+		free_req_tds(hwep, hwreq);
 
 		list_del_init(&hwreq->queue);
 		hwreq->req.status = -ESHUTDOWN;
@@ -1687,7 +1688,6 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 {
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
-	struct td_node *node, *tmpnode;
 	unsigned long flags;
 
 	if (ep == NULL || req == NULL) {
@@ -1699,12 +1699,7 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 
 	spin_lock_irqsave(hwep->lock, flags);
 
-	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-		list_del_init(&node->td);
-		node->ptr = NULL;
-		kfree(node);
-	}
+	free_req_tds(hwep, hwreq);
 
 	kfree(hwreq);
 
@@ -1746,7 +1741,6 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
 	unsigned long flags;
-	struct td_node *node, *tmpnode;
 
 	if (ep == NULL || req == NULL || hwreq->req.status != -EALREADY ||
 		hwep->ep.desc == NULL || list_empty(&hwreq->queue) ||
@@ -1757,11 +1751,7 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	if (hwep->ci->gadget.speed != USB_SPEED_UNKNOWN)
 		hw_ep_flush(hwep->ci, hwep->num, hwep->dir);
 
-	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-		list_del(&node->td);
-		kfree(node);
-	}
+	free_req_tds(hwep, hwreq);
 
 	/* pop request */
 	list_del_init(&hwreq->queue);
-- 
2.56.1.987.g2ec0ab4260-goog

