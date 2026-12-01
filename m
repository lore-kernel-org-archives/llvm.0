Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147063;
	b=c6s1gDoKuYjrQavN/Uqx03X5k58wuSbilZz4AzrXQW/hUzS5FfR7bqQtJ4abtmrcAODk
	 m+KhHCmtTCJPxM9bbgNelp8YEZeEMTkNrg3D4M0KERWaUIdLRyJvY5J3IGay3zEP7uSV+
	 bPlw+HJ++qfMN9ErrqUVXwKdKgmfPZw38KDM5B3f/KVI05ElLBtBUH22YPvb/YCKchr7i
	 7rqfWf+TrjIS7CR7ONMzffEWqQFqOrCHH3Nd/Yk5rN+Yd3PIlmzpsN92MIZswBJafuBk7
	 NNoIdPRXA6QrXf6i1WYIJdDaN9E7bCSfbZISE8zEOmkJM6vM7NkpJPt6AkdBDqD2EeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NhjSNVKbD5dktwTyRpn/qk0mjBa+Cwbh5qlsqTgRxNk=;
	b=wHxyGjGdvXOZ0SnP4wEIbUy7rPBkVw49xUbY+2CPiciB/4QjVsMv+777ouW7pbMmLb42
	 tGjoua8Q6tuKaOTfbY7ns9dpbaTWXdAPn4n56FLkfOABmqwTW4EwCAsUbTl73s7uVl6Xq
	 DhZran64Tj2+aB+oV0LmJ5qnU/2zE76THkOi7RgBD0fC/Wj4jrw/rfUqp9QSe6eFJ9RdE
	 /+WBJYwj2eJX99IJcUEVtlwJXpSMcC4oiBL9TC3CejFfVxAqq7Jtnp+ocBG3ogvbxl8pJ
	 TJhgQeNmxeaRGUs0pzO5VwQ151nqIt66bTrNzG9RFzDfRj0hZrJo9kQKttiKbvc+ZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BM7ZrCY4;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6FE606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D6FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BM7ZrCY4
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b592e9841bso11117264c88.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796147062; x=1796751862; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NhjSNVKbD5dktwTyRpn/qk0mjBa+Cwbh5qlsqTgRxNk=;
        b=BM7ZrCY4ANtzVs9bn/ORq7RUofxjC7yDERrJk0HyPA9qP5XNIrbJaI/xorZTX5DMCg
         Xi4z6RH9qU1+z6v2iwm6c3UhWpZqWhbpIg40+OZiX9TcSpzr5HCoB/k7WPvxKyQyUbK/
         q4kfLGwxYuOb1j1kzUIcyILU5inh1vRTcCFdo1w5/WA+qiEm3TfO4toJlUvrV9v9jr8b
         dr9yT+rmmG7QC7GnLvZxU+1dKXvA44tYapPdLv0617PvNSo0UmncjhGbtT55lL6AFJu8
         wsTp9Mog4qfCP1JxJR+7B/XtpO3zruJglzdRyAi/AMKJZkGQP33sxD51LLUux6ri1ek8
         2FPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147062; x=1796751862;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhjSNVKbD5dktwTyRpn/qk0mjBa+Cwbh5qlsqTgRxNk=;
        b=w1aZnkncS0ENWvLQ2ODomWYMnuL8PpSSi6JhlmPS2xuVt7OF98DzOMdY4jsnWIiSuA
         GIXqoekkVrj23oxvQX4zKIDNr9Hfnl2zwIOgGAo1LF6RHvAJ5Eoy1V4YmpKu8C34urWw
         TneSAGg/yFXkSQo/viafxYbX+AplOFAURutVOBbp5DpL7edAIGGIe7lMMKOggdu4STQR
         2PcGg8HWfvOl1tfOIadE6RengahOl2PYQYQxLsOljL1dcMwECKBRG1BCUGopuIpHlA09
         3Crt47sBSyEt1346FtbtV7XiI1KAo09mkQ3+zrUE6dO3lvzuVZRK2EkSG/Nm2gysWTO5
         1+Ww==
X-Forwarded-Encrypted: i=1; AL+hErHouFtAMHXJAk/fMuRiRaUj2hy6iH/mX9r7TOt06t1OjsbpCWwppxlN66Osq7D49n0Mdjm7@lists.linux.dev
X-Gm-Message-State: APuU4Z9H8CYWEgJj8VuTB+2MscJPccPUilkaRfiUbOg/ryuq4wYIc5Dq
	7/2yHwxEOHVeCGgt9tFAud/xIMDWHJxHy0wEQC+HzRx+iVudBnEb42MYMzCZCAgfSQ+zck9Unbl
	qZSpnV58l7w==
X-Received: from dlgw6-n2.prod.google.com ([2002:a05:701a:cc86:20b0:1b2:5589:f43a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:1103:b0:1b3:b3de:9232
 with SMTP id a92af1059eb24-1b5568a15aamr32026577c88.9.1796147061944; Tue, 01
 Dec 2026 09:44:21 -0800 (PST)
Date: Tue,  1 Dec 2026 09:43:25 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201174325.1434854-1-irogers@google.com>
Subject: [PATCH net v2] net: lan966x: Free skb when PTP TX timestamp request
 fails in xmit
From: Ian Rogers <irogers@google.com>
To: Horatiu Vultur <horatiu.vultur@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When all LAN966X_MAX_PTP_ID timestamp slots are in flight,
lan966x_ptp_txtstamp_request() returns -EBUSY without queuing or freeing
skb, and lan966x_port_xmit() returns that negative errno directly from
.ndo_start_xmit. Because dev_xmit_complete() treats negative return
values (< NET_XMIT_MASK) as packets already consumed by the driver, skb
is never freed or requeued, leaking the sk_buff and its socket
sk_wmem_alloc accounting (which can eventually stall the sending PTP
socket once its send buffer fills).

Free skb with dev_kfree_skb_any(), account the drop with
dev_core_stats_tx_dropped_inc(dev), and return NETDEV_TX_OK on failure.
Using dev_core_stats_tx_dropped_inc() ensures the software drop is
included by dev_get_stats() alongside lan966x_stats_get(), which reads
hardware counters only and ignores dev->stats.

Discovered by compiling an x86_64 allyesconfig kernel with Clang's
-Wimplicit-int-enum-cast and verified by code inspection of
lan966x_ptp_txtstamp_request(), lan966x_port_xmit(), and
dev_xmit_complete(); Gemini assisted with auditing the warning and
drafting the patch and commit message. The issue was not triggered at
runtime and the fix is compile-tested only (LLVM=1 W=1 -Werror) because
Microchip LAN966x hardware is not available.

Fixes: 77eecf25bd9d ("net: lan966x: Update extraction/injection for timestamping")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Use dev_core_stats_tx_dropped_inc(dev) instead of
        dev->stats.tx_dropped++ so software drops are visible alongside
        lan966x_stats_get() (Sashiko AI review, Daniel Machon).
      - Drop the netdev_tx_t ret cleanup for fdma_xmit/lan966x_port_ifh_xmit
        so Daniel can carry it in his upcoming PTP TX series (Daniel Machon).
    
    v1: https://lore.kernel.org/r/20261119170729.1524516-1-irogers@google.com

 drivers/net/ethernet/microchip/lan966x/lan966x_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
index b8696fc7e9b9..d0cc10cc0507 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
@@ -404,8 +404,11 @@ static netdev_tx_t lan966x_port_xmit(struct sk_buff *skb,
 
 	if (port->lan966x->ptp && skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP) {
 		err = lan966x_ptp_txtstamp_request(port, skb);
-		if (err)
-			return err;
+		if (err) {
+			dev_kfree_skb_any(skb);
+			dev_core_stats_tx_dropped_inc(dev);
+			return NETDEV_TX_OK;
+		}
 
 		lan966x_ifh_set_rew_op(ifh, LAN966X_SKB_CB(skb)->rew_op);
 		lan966x_ifh_set_oam_type(ifh, LAN966X_SKB_CB(skb)->pdu_type);
-- 
2.56.1.839.g22a8290db9-goog

