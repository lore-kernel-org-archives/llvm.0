Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417520;
	b=m0oOhL0vMDBshWdDJAT/0pIZ5B7xJI9Kr7b64Yni83AFiCR5areZPp1+m6QvqgxS42Dc
	 1W4lF7eo0zZ6GsA6vKG1OLywSDakiZnGAyxtQY3VGEzqzihaIdKFRVFlfjxunLQSULu5x
	 eyAqNrD9twUF3UFWpc1naV3OK5MTTq34hrv2Y4ANeIFeK0FNI30xfpfAnHiLZIAng+AbW
	 42PiAW6PaLveHL+/n84s715OISxYbgOijXqkWoo2Zid+tn6Y3Bit8tMqZ082s09TnTBW6
	 v5cWscgIm/AJ6ZokVjlm3jOq0QrpwcBH5m7RUq1Usz5Py0rQXREA6nVeFv8kNKP2x9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
	b=wqrwRxJ4TEW4y+LCpkVLofTa65WyO9zXhTYF9QRlVxtENp//YQgdtuH0QpXy72FaS/SE
	 VYUDwMPnRhX36ATl3S2xpbnlejd/PQ5StdNlVGkpudpX20ivpDJO36ARa1iSgpoIji9+X
	 HkewJ/JnWrRCGe5v2fesebICYY9zWY5DtamKDsVBvD+TUvyXH/izQ28fj2biK20jQhDe8
	 xa2+xKCiYPmPflEPymXnjmCM4uapgncRGGg4eF89a3leiYJCVFm5KPpMPRA6Mdq1YIuvp
	 j45S63FHRpetqtGNgurjmRf7MXrnE0QCBEzeZPZsWMNiwG9SltDbl8aZhkGPGhpX1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Eb9/D65w";
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC287606A33A
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC287606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Eb9/D65w
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1772681c88.1
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417519; x=1797022319; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=Eb9/D65wKU8zf7TPbHrLwj0EbwZhMIT4GMX0fHw/tDj9H/4O5/UhH9El7Ik6twqdZT
         SJCGPkJEmKXZ5alqR1eyqUzUpXBv2BpOjffbynPWa8VqiEDSSMR0+Q904U4/tidSbPEI
         qwyhrVWbk5G42d2AqLHKqxLes1DvVNX6/Y31aN4L5QNKpS2Vc/V425l6iQ4O9V0B3T9K
         uJ7LvNykEcsIJdkapdFR12ci0xsDMb5ZV/Q/UnF9rP/w2DasMG9ZY2YicGx0Ym2VxtOU
         yv/AhBoP939DxNtiaI2bKFkg401nbxkulOGLtZAemvXHgOFzZYI7wWumck81vgtcsrgg
         wxiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417519; x=1797022319;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD6ahG9ce/jS87T2pBoASAzJ5yjbjs6PGFvUhsDtVMs=;
        b=LQePC1R5jcBgQHdNewuFCDbOWngQn8TcxbDycf2AsIDf8pucGwK36sm3qACBVLDDYW
         i5ZaMIKPAovglaPp5PwYna1UXc6Dj3PUZtjglounz/iEP7SuJ4iwwnR1JeY7KojvJ+Bj
         QFbDphrPXbjz3Ca6fRqsc6i1NU+qdXbKOTiV89rEIzHVdu1bGQEJVeUp15R3pPekOXZw
         QoJvdqMuwvT3eyYra7o/3M3vhKwtjdjanjWkWnJqgf4ZvKXlX+aAA2JgyifeCodKAd08
         9zmCcK29sFk4EYd3xaad7/5NPSMclJDIuKRxfEgdiKeQTjp/qQQfj3ubvKKaVhbrVG7/
         PIBQ==
X-Forwarded-Encrypted: i=1; AL+hErHLASL44CFZr8/sieedCIGZeOUrnE2/5FJMMeoO9ZvKH7RrwFWLXJfZOhh9yuuvkj+VugaA@lists.linux.dev
X-Gm-Message-State: APuU4Z/pU5lN1b914oFKaBda6+Ae15wOyPo2wNXMd+c82lo3pKE7FyIs
	McqQFaT6IjBKcgPzxlQzjMiYBSpqqtOT2qx4YC31W8ODPpgypMhA2joFgddyK523ImQvIUwuGQS
	7/w==
X-Received: from dlboy11.prod.google.com ([2002:a05:7022:128b:b0:1b5:9bda:4c97])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b
 with SMTP id a92af1059eb24-1b5d71035b9mr2631603c88.10.1796417518769; Fri, 04
 Dec 2026 12:51:58 -0800 (PST)
Date: Fri,  4 Dec 2026 20:51:37 +0000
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
Message-ID: <20261204205138.874599-2-elkin@google.com>
Subject: [PATCH v2 1/2] usb: misc: usbio: stop resubmitting bulk IN URB on
 fatal status
From: Elkin Cruz <elkin@google.com>
To: Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Antti Laakso <antti.laakso@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

usbio_bulk_recv() unconditionally resubmits usbio->urb in softirq
completion context regardless of urb->status. When the bulk IN endpoint
encounters a terminal status such as -EPIPE, -ESHUTDOWN, -ENODEV,
-ECONNRESET, or -ENOENT (for example on endpoint stall, disconnect, or
usb_kill_urb()), resubmitting the URB causes either a tight softirq
resubmission loop on persistent errors or a wasted submission against a
terminating URB, and zero-length completions also inspect stale
bpkt->header.flags bytes.

Return without resubmitting on -ENOENT, -ECONNRESET, -ENODEV, -ESHUTDOWN,
and -EPIPE (matching usb-ljca), verify urb->actual_length covers the
packet header before checking USBIO_PKTFLAG_RSP, and log unexpected
usb_submit_urb() errors.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/misc/usbio.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index 7b5f8669aee3..6142a32c18a9 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -239,17 +239,31 @@ static void usbio_bulk_recv(struct urb *urb)
 {
 	struct usbio_bulk_packet *bpkt = urb->transfer_buffer;
 	struct usbio_device *usbio = urb->context;
+	int ret;
 
-	if (!urb->status) {
-		if (bpkt->header.flags & USBIO_PKTFLAG_RSP) {
+	switch (urb->status) {
+	case 0:
+		if (urb->actual_length >= sizeof(bpkt->header) &&
+		    (bpkt->header.flags & USBIO_PKTFLAG_RSP)) {
 			usbio->rxdat_len = urb->actual_length;
 			complete(&usbio->done);
 		}
-	} else if (urb->status != -ENOENT) {
+		break;
+	case -ENOENT:
+	case -ECONNRESET:
+	case -ENODEV:
+	case -ESHUTDOWN:
+	case -EPIPE:
+		dev_dbg(usbio->dev, "Bulk in urb terminated: %d\n", urb->status);
+		return;
+	default:
 		dev_err(usbio->dev, "Bulk in error %d\n", urb->status);
+		break;
 	}
 
-	usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	ret = usb_submit_urb(usbio->urb, GFP_ATOMIC);
+	if (ret && ret != -EPERM)
+		dev_err(usbio->dev, "Submit bulk in urb error %d\n", ret);
 }
 
 int usbio_bulk_msg(struct auxiliary_device *adev, u8 type, u8 cmd, bool last,
-- 
2.56.1.987.g2ec0ab4260-goog

