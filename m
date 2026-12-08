Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772782;
	b=R8QgMetb9IxUe/afQPrPIqjQSuPEed6M8GE8k5PcbVxajg5lUfx/QOxSan4XV3xMWQ1l
	 VbZGJJ5ifphyZGLVnYd3f2Vc2/oc9qTYEUVc5IoY9GsTdXH0men8vDGDfiHVxExqInFpC
	 IAZdEEAHBL6JUvU8gTPrqNdL8k5jUo86zSDvioK7YIJWvhhZrmgROd0jOupozLPo9jLUk
	 mJ5ogzU8i6mRRjbLGGvupZMtt8az8ZWcgWrPW62eWOF+L4kg6bnwFEHMugt1ClbeZyFvp
	 RILcmT13vip73AGqP579byT2+mEJDFTiKC/oGr7w6GNkcnrQafOzmgqSdk8VOEG41DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
	b=mddG3F3PLFMUchaO0G5BT1tFGS3rmToJE5w6kNJ0F+FF6cNrQmI5oQVXzXTOJV4iO+AC
	 7afK9S7geyebpXAeKkDR9ncLxxeRVA95P/fKa3VbQfezDuKNp9b15dM9OPwbaFE/yvzX+
	 elyDFTX5e1Ml7AhdizxDebvedMNzrBqXjmlrSDhxFQZMILUlQfYkBRQMv2PsAGX77+d7X
	 saeIiWqzNgrawbN1oK4ZDyVAam489O61bQx0KSUBDNtpojnP4D4sOR1Qdhm9SREmFKke2
	 RCFKTy1Jc8Dd1RF/1k26kzFcuOQQlaDAreSCwUgzgwaKUZufTFdyuGZt60dQD4xHTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="G/Q54Zxt";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E49606A682
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E49606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G/Q54Zxt
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387568f8f14so429798eec.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772781; x=1797377581; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
        b=G/Q54ZxtJarvTROb9JObQMT2d3HNA1m/JkzN+Ktp2KTgdnif7tD3THU5SGtVivvFHK
         hStwfSoK/UiuE7PL7G4vA4CCfbUc2g6O4VPsLODu4SIW90XwylwIlHZNW3wFuLvN+I1w
         /ySN7hTn7hOf5ZV46vBHj0dd0Oq6lnyxGcKcp5zF2554uaQm5neoWnqSmjB98Y5JbKB6
         i/4iHkl0avDxduN3qJeOP3/0ZYWSF+UzrG06kHfbB492/UY3WV5B3eMinlpBngLJ7+WR
         Od3iAOIesGRSWOoyPEF0R/a7ATkZzkFiMCNI6MH5RPOXOW4nH7sibbFYtcJdrhYAZtQ5
         /ZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772781; x=1797377581;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
        b=dYT1xTZOAzWtIvbrL7FTbXOAMGcz+W7EGJ6KXjLpSMeHWC7CM3uTFkuW1Djb4AQLGi
         vWJPQTVy00JMUwRF3KqvHJpXWAF1ms4m5Mt/OJJwReSiHvw1st3vflYzXlAFsL2vgrwt
         gfQqYEhOs+5cWd3tMdYuJ51xH2tZaOwaaFBSsxAgI+o2lGhpFk8iZQbh3t6pE7Td2Uip
         5xqLO8QyNtY20WILA9ArWZScZVnEYOsCqrn/0iW7DAw81TBzwlBmANAZYGqOLwIN9+r9
         7ISIyfSI5PSqWykO9g15HUi05fqp015uVpomadrd6mg6X1dtp9mVEcVq9uUs2XOYeDDj
         LIaA==
X-Forwarded-Encrypted: i=1; AL+hErE+tmXC6D/Em2iSp8VGj5A7ktT7sLbEMifZ4Pq86Gkz71kXYrEUQGOiN47q+RuPMbX5PujA@lists.linux.dev
X-Gm-Message-State: AB4q+uGUkQZxTU37V4iMrDoh91oVUqOAiR0VkoZFtYtQ7MsTeC2+ruzX
	IYvHwFcgqwCcSl3gSrOQrydXl8VWcrXz7rgwmGj4fczo5o9zed+cVDMvaEnTJ8DwHInXIDxETIC
	ouA==
X-Received: from dybmn5.prod.google.com ([2002:a05:7300:d205:b0:387:484b:dc7d])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ea16:b0:386:5adb:ac29
 with SMTP id 5a478bee46e88-389bc360596mr934074eec.7.1796772780637; Tue, 08
 Dec 2026 15:33:00 -0800 (PST)
Date: Tue,  8 Dec 2026 23:32:54 +0000
In-Reply-To: <20261208233254.1891985-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208233254.1891985-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208233254.1891985-3-elkin@google.com>
Subject: [PATCH v2 2/2] media: s2255: advance marker pointer and use unaligned
 reads in save_frame
From: Elkin Cruz <elkin@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In save_frame(), pdword was initialized once from transfer_buffer before
the marker-search loop and never updated as jj incremented, repeatedly
inspecting offset 0 instead of scanning through the transfer buffer.

Derive pdata from pipe_info->transfer_buffer + jj on each iteration and
read the 32-bit little-endian marker and header fields via get_unaligned()
and get_unaligned_le32() since jj advances one byte at a time.

Fixes: 3fa0060526ea ("V4L/DVB: s2255drv: fixes for big endian arch")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/usb/s2255/s2255drv.c | 32 ++++++++++++++++--------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/media/usb/s2255/s2255drv.c b/drivers/media/usb/s2255/s2255drv.c
index 9efe368b7015..f191cf35d66f 100644
--- a/drivers/media/usb/s2255/s2255drv.c
+++ b/drivers/media/usb/s2255/s2255drv.c
@@ -31,6 +31,7 @@
 #include <linux/videodev2.h>
 #include <linux/mm.h>
 #include <linux/vmalloc.h>
+#include <linux/unaligned.h>
 #include <linux/usb.h>
 #include <media/videobuf2-v4l2.h>
 #include <media/videobuf2-vmalloc.h>
@@ -1721,7 +1722,6 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 	if (frm->state == S2255_READ_IDLE) {
 		u32 jj, max_jj;
 		unsigned int cc;
-		__le32 *pdword; /*data from dsp is little endian */
 		u32 payload;
 
 		if (pipe_info->cur_transfer_size < S2255_MARKER_HDR_SIZE)
@@ -1729,16 +1729,18 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 
 		max_jj = pipe_info->cur_transfer_size - S2255_MARKER_HDR_SIZE;
 		/* search for marker codes */
-		pdata = pipe_info->transfer_buffer;
-		pdword = (__le32 *)pdata;
 		for (jj = 0; jj <= max_jj; jj++) {
-			switch (*pdword) {
+			__le32 marker, resp;
+
+			pdata = pipe_info->transfer_buffer + jj;
+			marker = get_unaligned((__le32 *)pdata);
+			switch (marker) {
 			case S2255_MARKER_FRAME:
 				dprintk(dev, 4, "marker @ offset: %u [%x %x]\n",
 					jj, pdata[0], pdata[1]);
 				offset = jj + PREFIX_SIZE;
 				bframe = 1;
-				cc = le32_to_cpu(pdword[1]);
+				cc = get_unaligned_le32(pdata + 4);
 				if (cc >= MAX_CHANNELS) {
 					dprintk(dev, 0,
 						"bad channel\n");
@@ -1747,7 +1749,7 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 				/* reverse it */
 				dev->cc = G_chnmap[cc];
 				vc = &dev->vc[dev->cc];
-				payload = le32_to_cpu(pdword[3]);
+				payload = get_unaligned_le32(pdata + 12);
 				if (payload < PREFIX_SIZE ||
 				    payload > vc->req_image_size) {
 					vc->bad_payload++;
@@ -1755,21 +1757,22 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 					return -EINVAL;
 				}
 				vc->pkt_size = payload;
-				vc->jpg_size = le32_to_cpu(pdword[4]);
+				vc->jpg_size = get_unaligned_le32(pdata + 16);
 				break;
 			case S2255_MARKER_RESPONSE:
 				if (max_jj - jj < DEF_USB_BLOCK)
 					jj = max_jj;
 				else
 					jj += DEF_USB_BLOCK;
-				pdata = pipe_info->transfer_buffer + jj;
-				if (le32_to_cpu(pdword[1]) >= MAX_CHANNELS)
+				cc = get_unaligned_le32(pdata + 4);
+				if (cc >= MAX_CHANNELS)
 					break;
-				cc = G_chnmap[le32_to_cpu(pdword[1])];
+				cc = G_chnmap[cc];
 				if (cc >= MAX_CHANNELS)
 					break;
 				vc = &dev->vc[cc];
-				switch (pdword[2]) {
+				resp = get_unaligned((__le32 *)(pdata + 8));
+				switch (resp) {
 				case S2255_RESPONSE_SETMODE:
 					/* check if channel valid */
 					/* set mode ready */
@@ -1788,19 +1791,18 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 					wake_up(&dev->fw_data->wait_fw);
 					break;
 				case S2255_RESPONSE_STATUS:
-					vc->vidstatus = le32_to_cpu(pdword[3]);
+					vc->vidstatus =
+						get_unaligned_le32(pdata + 12);
 					vc->vidstatus_ready = 1;
 					wake_up(&vc->wait_vidstatus);
 					dprintk(dev, 5, "vstat %x chan %d\n",
-						le32_to_cpu(pdword[3]), cc);
+						vc->vidstatus, cc);
 					break;
 				default:
 					pr_info("s2255 unknown resp\n");
 				}
-				pdata++;
 				break;
 			default:
-				pdata++;
 				break;
 			}
 			if (bframe)
-- 
2.56.1.987.g2ec0ab4260-goog

