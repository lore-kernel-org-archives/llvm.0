Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288127;
	b=skSOSHoUjo6EfM3oja+vRhIQcPlwnTfn7wakyBlZTiDSfvEII5lGhezZny+naCBXE7t5
	 f7XQUbxO4+98Tw57G+Ee1/8PQOftqrPpMsUkQb0fi2l5ZOqECIo3p6uNifuyJsyBmIWJu
	 jLD6Ra103877+wzbg8PUAHi3Zka4lg92xDUcqGR2EPOXWN4ZIIbpo05E7dZCF9MqBCbZS
	 8bSFF4+uT3OeIMQ6tX0/b5AftgEub+e7542KkVf+7kzsYbMd+hHO4waZhV97Yt4VrX+HW
	 y/1I/stFlU9+wCw8wgXVVchLpBr8bpDDQar+ieHrdx08DTTlh+YdgrReAOdRNQROWZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=80TpdvwMnHJW6efZTSWUyMKWAetynMD2frUZ0MYE3wk=;
	b=szme+cq066hhlcZ98rc+G1r5yv67Iy5GfpeoSFsTejIyqZ0SYN/x574ApR8C+drcp1IP
	 SZd1FiqzX4OgN5hMixsQ5R/ZaetlnEKLhKeRAqbCLwcVRwIv0JS/7r0wUCVxGv/KcP1Ub
	 V4pG6wLrcgpbGZ/lRozdFWwHoLWK+uosbJRzTzqxDO9tvQm8Z+PYv3pzbGcu+1QIj6GYP
	 y+9I0aMZ95OxcDSlU1vIHzHA1ZyJocHzZPw7b9fNY5mMuauZhllpjVVpvvu64s1TkpyCg
	 k5xedEU5sz08pFPA4agg1Csp3pl6lSh90RmLjIswkkJJVqH+5xkn96o4S0uCF7fRRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W+CdNeKp;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EBA606A33B
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62EBA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W+CdNeKp
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-6dd94f8fa25so194597eaf.2
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288124; x=1797892924; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80TpdvwMnHJW6efZTSWUyMKWAetynMD2frUZ0MYE3wk=;
        b=W+CdNeKpAzEAmZmYJ2xfVqSZX1VXsi6Gh6bg5QsNstbX+n7fXJ5leF1Q23x17KpSOK
         82a3PNOMnAm896mlwCw6bLiwjVxI/EDzRqyLmVBHRk3l7sWwpL3fKmgoy5ADvwYwaf2x
         Dw9FxERsOPNymJKNYj2Pkr3Tn57z25kC8XcbiUvX4MG/aeDxVA1TDqtEgbqyED0oxO6j
         0TGCB8zzuW0Ssa7088vsVitVRbBuqEgkpLcfeOZNLESDRQK9pABUvy37cqJU/HYIM6n5
         yzfmsG7ZtQFJd97+vU27u2khrHNwZ5FzL3coymAF5B3MVnN8qsAGlW+oPluw/bGGWZS0
         005w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288124; x=1797892924;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80TpdvwMnHJW6efZTSWUyMKWAetynMD2frUZ0MYE3wk=;
        b=j50Nl8FiuX5ehsrfSfC9q6XSkaMIENLRWqgJbWwklKaDVVv4I1qrt16sjFvuIa2pNk
         mpZtBb8HPx64MSMibTEqKOc9I1oYRZayPM3fg1+t+6L50gglC0YKYgNYeshgzRndFOoZ
         Wtd8i2JI3v1krMer8jr2Rt2HHC8o5MRsWLRW98ZoWmMxuON1WedVPOj0a4QpsGkKjZ77
         hzgYq1LT2YiBd7Os+sE9YTdTYjvnkVo5OQqmNc3XY/J9ldN4bYzJoTSKXJ5hitsMSTEu
         DE99SqS9wo/6r+i4G9zkOLUmqTd81tSALZA+SqQjn9OCuZIiziGcatElOKUFDirncEjt
         R2KQ==
X-Forwarded-Encrypted: i=1; AL+hErGIgtJH7PNeF+6ksEjR2tPC3hDG/UpbmXoLL8DoVOe2dD7lN2V0vosn3YyYAnwiZpsum4nQ@lists.linux.dev
X-Gm-Message-State: APuU4Z8fAHDuwaRjAUHGT43Q45kUhbdHRrl7kTWHWw5rsxYsRaziAZp8
	OFxLkQjJLXEzqAHGnpB7Brw6d0S/F+IRxs4PnVH8ikzxo01ieDAKddMXe1eiAkyWnOyjLFV5RXP
	zEQ==
X-Received: from oobgt6.prod.google.com ([2002:a05:6820:5606:b0:71c:6a0c:944c])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c2c1:10b0:6da:9dae:a2a
 with SMTP id 006d021491bc7-71dfa1b1b77mr104245eaf.55.1797288124136; Mon, 14
 Dec 2026 14:42:04 -0800 (PST)
Date: Mon, 14 Dec 2026 22:41:58 +0000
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
Message-ID: <20261214224159.2498481-2-elkin@google.com>
Subject: [PATCH v3 1/2] usb: chipidea: udc: clean up bounce buffer and DMA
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

When hw_ep_prime() fails on a control RX endpoint after OP_ENDPTPRIME
completes, USBMODE_SLOM prevents hardware from auto-flushing EP0 RX on
SETUP arrival. Flush the endpoint with hw_ep_flush() before freeing
allocated TD nodes, unmapping the DMA buffer, and calling
sglist_do_debounce(hwreq, false), and return 0 directly at the done
label.

Fixes: edfcc455c85c ("usb: chipidea: udc: create bounce buffer for problem sglist entries if possible")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 98658b65b936..a99077434a29 100644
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
@@ -790,7 +790,25 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 
 	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
 			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
+	if (ret) {
+		hw_ep_flush(ci, hwep->num, hwep->dir);
+		goto err_unmap;
+	}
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

