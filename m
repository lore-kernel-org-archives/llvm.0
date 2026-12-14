Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272017;
	b=lRLXLCabQc0ZbVq1N33WfE74aFth9v9BuDzp/5V73p+RPVg+4j1A0thGLwEm6NGBIdpB
	 0fbrd+heVmquK4Dguowtos1mIqvRCK34DEwghgdm/PzH4hoR5McZ5EotIEfRafscOXiRI
	 3HzyYr44F646crWQ3mpDuzTiIuXde0jWZAirgEKEk3EsKdjQu+S00mTG0lNTGGXqegnhT
	 j2WWU5o4DtAG0Im0M+GYKBeVztL4MBxVIqHQnj5BTRFcF5QCZP6HggQlLqjXbUiBcFRto
	 YqrAaVdbGgr5OvPmUsp+QSB+lrhlho1SIhE0Rb3QwVvl/E6rE5TXa3N8S1PB+hwqEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EO0Bd8E8j0+97jvzbo70quhrADsBJ7PCT8WqR0wA7uI=;
	b=eSM3VCfVGhrrRH9r+bVZpiOVC+/sqMJpk2uEBeCNHdQQcjqOuOVUE+Fj9G3rhrc16gbK
	 yH9yPgdUbmHhF02S3dQjGNSF7fVxOv233PMzrdMzym4qlvy+oWvMohMQ1pVCtdFgXjAH8
	 If5igZfuv/ymaxqnY+GRr0w2mdBrav1BmhiZL4i0jd6KH9LeIYUZmNb9x5KewyXX58QNd
	 xjnVFhNmvOG4V1+XBkLrX1IrLQz2aUPhIN2sPiCv9t5xoVQbOeNSmuPaWtDVQo5ExYaYg
	 VUULyzRuRljflbEXFcXY/kuT7Bi/iLHn+6FUT6Ct6Z8dhZZUlvg37LKh/jRwfQxTqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a9hmFOHN;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7061606A336
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 18:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7061606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a9hmFOHN
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8615cc92488so4342577a34.2
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 10:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272016; x=1797876816; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EO0Bd8E8j0+97jvzbo70quhrADsBJ7PCT8WqR0wA7uI=;
        b=a9hmFOHN+MtmQmASPHWY+2cR3QQOC3HQF9d525/ZpOcAJ+qSMI+pr8L0vHHbBaY+Xr
         mrSjurP60i5B3Zf5cmkn5myJyg/70I4MG4VE/IleU1T00aTErmphJreDfmYADwfA23Px
         qiVunMITPOcVD3ATdgXBWqwUvJC9kNJ1aHxqQqT6f6G10KujxI08vBspHWtbumKO/wsD
         0oxa1SMylscMnfI5SxznX92La8eTgGbp4jmkUuzSq5pBYmtf0IH4IVZ7g0xpIOsjCtn1
         hYX4hULE+gtGoIsm5jD8izlkXaH8LPJcQVazlfd61Klp7389iiV3vQT/GYCPkKEfMBMA
         hSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272016; x=1797876816;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EO0Bd8E8j0+97jvzbo70quhrADsBJ7PCT8WqR0wA7uI=;
        b=ZvaJQR9wrc2SJ/bhB6uD1PwmFjvVOvVoYf8WVpmOa2xqBCoGYAsGaSoYmqYv2367GW
         jGTBJEfQ1MNxShl0z8k+Pa9jpP4mSoSWP1Z74Z8zP2LPjHflbv0AM9lxnqUE1tyEhJz9
         MH9ocm9RMUJqDoXehrrGAgHxbGPsUEwmgUO5Z2MWHAzi5ADS38F2r6nE8WBYbDzezoD/
         vI1WrEuAr6tY0QWLHyNbzLFTCtbq/i91ZxlpmMc67sMof925ItPC2b/y1dZUumGSerjD
         5GfkA+fjOCVJ+7gDUVuATyLC7y7xMyIEWt/Mrhlm65FhJIIEB9ceYT7pL14LYh+7bxT5
         C3Gg==
X-Forwarded-Encrypted: i=1; AL+hErFJXKUQZfVgiw4xNjxuiCozMOnT9Zuc3AjSwp4tHSkNX14Jk4JiV0LbiEKsTPvzeYZ88lN/@lists.linux.dev
X-Gm-Message-State: APuU4Z/y3KBjJtSSer30u8nOu0Ceimtj7H3f/yLQldHcDqobBl4RzquF
	/G/0Y61VcBVuYFQx0jdTDfFss82/qpafBDChDYB7awhGsA6ltTU0XypLqxNB03JN7QlhyY5LVAX
	HmBDFoKgx3A==
X-Received: from oaciv30.prod.google.com ([2002:a05:6871:cd1e:b0:4dc:6ca2:5869])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1787:b0:71b:b200:2532
 with SMTP id 006d021491bc7-71c5fc1644dmr6845289eaf.81.1797272015483; Mon, 14
 Dec 2026 10:13:35 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:32 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181332.532193-1-irogers@google.com>
Subject: [PATCH net] mptcp: fix 32-bit jiffies wraparound in mptcp_reset_tout_timer()
From: Ian Rogers <irogers@google.com>
To: Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Geliang Tang <geliang@kernel.org>, Simon Horman <horms@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, llvm@lists.linux.dev, netdev@vger.kernel.org, 
	mptcp@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In mptcp_reset_tout_timer(), `icsk_mtup.probe_timestamp` stores a 32-bit
`tcp_jiffies32` timestamp (often in the past, e.g. set via
`tcp_jiffies32 - (mptcp_close_timeout(sk) + 1)`). Commit b169e76ebad2
("mptcp: fix possible integer overflow in mptcp_reset_tout_timer") added
an `(unsigned long)` cast to fix the non-wrapping case on 64-bit kernels:

  close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
                  tcp_jiffies32;
  close_timeout += jiffies + mptcp_close_timeout(sk);

However, promoting `probe_timestamp` to `unsigned long` before
subtracting `tcp_jiffies32` still breaks whenever `probe_timestamp` and
`tcp_jiffies32` straddle a 32-bit jiffies wraparound (which first
happens 5 minutes after boot due to `INITIAL_JIFFIES`, and every ~49.7
days thereafter at HZ=1000). When `probe_timestamp` is just below 2^32
and `tcp_jiffies32` has wrapped past 0,
`(unsigned long)probe_timestamp - tcp_jiffies32` evaluates to a positive
value near 2^32 instead of a small negative delta, arming
`mptcp_tout_timer` ~49.7 days in the future.

Read `jiffies` once into `now` inside the `probe_ts` branch, compute the
signed 32-bit difference `(s32)(probe_ts - (u32)now)`, and sign-extend
it to `long` before adding to `now + mptcp_close_timeout(sk)`. This also
avoids two separate volatile reads of `jiffies` and skips reading
`jiffies` and calling mptcp_close_timeout() when `probe_timestamp` is 0.

This issue was discovered by manual code inspection while auditing
Clang's -Wunsequenced diagnostic on `jiffies` in
mptcp_reset_tout_timer() (with AI assistance). It was reproduced and
tested in QEMU (x86_64 + KASAN/UBSAN) via a temporary debugfs harness
calling mptcp_reset_tout_timer() before and after the natural 300s
INITIAL_JIFFIES 32-bit wraparound (at uptime 361s, jiffies=0x10000e4e0,
probe_ts=0xfffffa7f): before the patch, mptcp_tout_timer was armed
4,294,967,295 jiffies (~49.7 days) in the future; after the patch, it
expires immediately (delta=-1 jiffies), matching pre-wrap behavior.
MPTCP kernel selftests were not run against this change.

Fixes: 76a13b315709 ("mptcp: invoke MP_FAIL response when needed")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the arithmetic and draft the patch.

 net/mptcp/protocol.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index cef861ea026e..12ef18ac4734 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3123,19 +3123,23 @@ clear_scheduled:
 void mptcp_reset_tout_timer(struct mptcp_sock *msk, unsigned long fail_tout)
 {
 	struct sock *sk = (struct sock *)msk;
-	unsigned long timeout, close_timeout;
+	u32 probe_ts = READ_ONCE(inet_csk(sk)->icsk_mtup.probe_timestamp);
+	unsigned long timeout;
 
-	if (!fail_tout && !inet_csk(sk)->icsk_mtup.probe_timestamp)
+	if (!fail_tout && !probe_ts)
 		return;
 
-	close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
-			tcp_jiffies32;
-	close_timeout += jiffies + mptcp_close_timeout(sk);
-
 	/* the close timeout takes precedence on the fail one, and here at least one of
 	 * them is active
 	 */
-	timeout = inet_csk(sk)->icsk_mtup.probe_timestamp ? close_timeout : fail_tout;
+	if (probe_ts) {
+		unsigned long now = jiffies;
+
+		timeout = now + (long)(s32)(probe_ts - (u32)now) +
+			  mptcp_close_timeout(sk);
+	} else {
+		timeout = fail_tout;
+	}
 
 	sk_reset_timer(sk, &inet_csk(sk)->mptcp_tout_timer, timeout);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

