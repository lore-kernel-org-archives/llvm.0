Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288127;
	b=oYfqF0YWAlNBrzH/FQpj0b7tQe2zKUaOzZ2wUbMa/WwDuGjeekWqITzHHRATJLRui6Kv
	 sdTK+MNK+y5LcGrNX4EsnQKXam/Mfaiia6VTk+XtQ4liRArStRbBT+hoWgnZDTeFPL0JC
	 NYgS4LeMc3FtzgzGnFmwTd9vxEq4ZYSIfz2frK0PvKTtzVGeaBdFX8zX5BldZSHNPAQ4t
	 TmiC/r7FfLFg1vaKy/cGcydwY0tVUr18SKdsYmJJ7XJfYydmPXKk5FRzdJTargyUeL7qP
	 uvNcdcicmzN2Gr5gliZ8V4AXyi3tHCrzroKjL+n9CitU1K3AnKAf3rmvL9lIhnKRvsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u+GTqmbKxiRExCgWcHPvNWUKFN6Qplg5r4WC19j5E1Y=;
	b=QwedD3MmR2jotL6pV9iJCAwGU2xCIvxmEG+Md5u22waTeC6oEJuA782/OlOcOedUsayl
	 pWjhKepKvvB6NnVyJ+k4r/EM9bd6118+CFblJs9Cm+0LwfiXkkVm5XjoAyIBoQo794RW7
	 XTYkGcvnK3w1EumuuByRmRy21rn0OGGPZF4OnKOkmqzdfJJzyJI0AHeD4ILyPP5/eQo1R
	 5yhACMqi7QqpybE0vKJgtdGlyjH+6glNJVOqnMxlXWbLOvh1u3kEi4Gi1mbLtz18kvE6p
	 xT9UYHU6vZuh2y6ZtA5YoU1X91G0RnLtlfO3Hovnh8DX46kWcpoT7KVE40xljd583Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Fm/Zzrd1";
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DCE606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fm/Zzrd1
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45e83fd0663so31773fac.1
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288126; x=1797892926; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+GTqmbKxiRExCgWcHPvNWUKFN6Qplg5r4WC19j5E1Y=;
        b=Fm/Zzrd1oXaNH8mZD0/B4GlFFayrPhvJjMmRc16Uqyo3cMiDd6Sbpam+rI+y4NOYJY
         LICMq8JaxWfwWfX0EpuQxN5LRGqEnO6XwOkRyKYg56a9axOyoc0tFJztQQhD8rpXOrPT
         NxV1IcanUdetpLnHQ3jf2kZnbxh8/xpt7mJLpc0JVP8glHFJf3pyLgprUbwnl15uWrqS
         wPYkGSl9TJljWxAWVsJx2InsZbBBrX4ny+o4thNil+Z3mfScFqq+U31rXpCX6/CKVZxc
         O5AxEAzds5sMU7C1Uuda/ga9uXPM2P5l2H0KXT260GeCTFYU+24rHeoYNCJtbW0T/Pr8
         mWgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288126; x=1797892926;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u+GTqmbKxiRExCgWcHPvNWUKFN6Qplg5r4WC19j5E1Y=;
        b=QIujpsTVNrZCZco2o1jjlDpeic7GOrHG+G5rsDQE3c26QJWWziFaP2U6yrpi6bKV1J
         F7qebcDWZRsq+0joetvQVKibYrpfqbQ2S18QlzbtvhR8G1+T6Yr/gbBS5dalQeHY+pDE
         4JLQWLzdI7vkxqbCegBxXVJv+i9Ur4rFxquLGwoqf1BLfAZWmJ6yHD9IIBP3Kals5QEN
         awBQmsqvDy7CXNGlmPndfxHSskxalSpTNuMz/e7+ygSKJyQ8w86BX+BCRwOCugqje0f3
         3eF+zhXF+wJmjIsnuO3+CQuqgahYocmuQuuoZVQWmvdBbzJFBuR48YBwCUweMj/lNtKy
         jIXA==
X-Forwarded-Encrypted: i=1; AL+hErFQZrplHMMOU4dHz+lxyf0Oj45fyTdg2b48Id5+tKuiyuzyJS3ohf2KyEx4V179+glyqlQQ@lists.linux.dev
X-Gm-Message-State: APuU4Z9dS3pZGDGzwWVst7ntjaoaRSGk8ZWoCcjmk+p/g44sIVM1Nq87
	1kDg3mzainhpCR15V1HmEbzQngt74LAFTqUwYePsJwWfagPS9QuLHWxFLEYBr68IVhtvph1BHlW
	74w==
X-Received: from oadwi27-n1.prod.google.com ([2002:a05:687c:235b:10b0:4a7:2515:da19])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:b2c:b0:4dd:fd92:72b7
 with SMTP id 586e51a60fabf-4fef3831cb1mr7484628fac.37.1797288125935; Mon, 14
 Dec 2026 14:42:05 -0800 (PST)
Date: Mon, 14 Dec 2026 22:41:59 +0000
In-Reply-To: <20261214224159.2498481-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214224159.2498481-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214224159.2498481-3-elkin@google.com>
Subject: [PATCH v3 2/2] usb: chipidea: udc: factor out free_req_tds() helper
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
index a99077434a29..c5f553a28d36 100644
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
@@ -798,12 +810,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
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
@@ -935,7 +942,6 @@ static int _ep_nuke(struct ci_hw_ep *hwep)
 __releases(hwep->lock)
 __acquires(hwep->lock)
 {
-	struct td_node *node, *tmpnode;
 	if (hwep == NULL)
 		return -EINVAL;
 
@@ -947,12 +953,7 @@ __acquires(hwep->lock)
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
@@ -1689,7 +1690,6 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 {
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
-	struct td_node *node, *tmpnode;
 	unsigned long flags;
 
 	if (ep == NULL || req == NULL) {
@@ -1701,12 +1701,7 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 
 	spin_lock_irqsave(hwep->lock, flags);
 
-	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-		list_del_init(&node->td);
-		node->ptr = NULL;
-		kfree(node);
-	}
+	free_req_tds(hwep, hwreq);
 
 	kfree(hwreq);
 
@@ -1748,7 +1743,6 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
 	unsigned long flags;
-	struct td_node *node, *tmpnode;
 
 	if (ep == NULL || req == NULL || hwreq->req.status != -EALREADY ||
 		hwep->ep.desc == NULL || list_empty(&hwreq->queue) ||
@@ -1759,11 +1753,7 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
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

