Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171926;
	b=Her9rw3R1BZqALIhth8jUtvfHQsKlTpKF0MWQOW/GeZdb6FIPxpHk33kIDML0vs1oX8k
	 hgTzuZvTBTQiAn4DQg+x71lUfPXtXUm+GQnRptu6G+shgjzp0QUJKkF/d+LSyikWeblxn
	 gIqLjMMrLnPeYtiiz+JfsR0VsgjM8WmNPfPN30Zr4AKO7qBkv1ipg4mGj7sVo071sz0G8
	 NlyaDIx6psSivCpbQgIL0Rqa6qCXMZTh00TKYfblAX4x0hrFliekphOuwZOtCXXs+KV44
	 uCuC+bW+mhIbAgWSbWNK8+5KGaHGXxnaabOBI85vvQgRL8Wp5792759vwsogs/zaipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
	b=rWwVBeo8XYpoECdcZBzEeGzviKP+k3nvLBQc0ijYkIFHElOTNnDGUt42clW14S2K9vu8
	 Zof4MeRUMxeJv2VKiVntCKMF+kIVAYlv/XZfpyh6QFElBl/19HhlAqBCj4VVdx0d0JbIV
	 fPZ41EoW52iaK1MLVUJNTQ3MwKVFcqrwtq+cYW+CmJmrPUNJAA8Tz+VDyjDDEXwuI0PMC
	 5tAcFH/2wu8rEMcUMueYS3oANgm9TRn4cynZ/lhITa7Xs8QDjmMQRycCl8VR4D0JlziIO
	 FGHUvAwJ0w7tJz5WLH2ynUTuMHv2AMWBxkGFsIb/kwB/vHmQ0Jrj6JMXAOhqt3lYOqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5T+U6Cu;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CE3606A323
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 00:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CE3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X5T+U6Cu
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so14866734eec.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 16:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171925; x=1796776725; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=X5T+U6CuBG2e23OUbDcUvYLG8OA3GZhYCwEJfOUfn/0iB9VtEcI6N1AelVWnZo+aau
         v5WRe5hp/g2KkOpVGLnR4dHIpTDqhlmNP3N1DFeG9Fn2Lw/tvYyIdcD6KykXlxaad5N2
         KxkOmsdmKKsESD/F8SCB/8wR9nmiB2VgWgWxaL7zpltDuymJN1fdPwthSGvNO9TbB9Wg
         SMum+wPwhL13vqPn+lXBppeRi7eyqQp0+dRmVr3FcaKbIVF6unexAEf3v5qsti7Q1Qb1
         IfeA16TARnp1iNdg1aNUWVj2NlrD2UXgpt99bgEG6L/jEsuo6HueJluT3g136y++bit1
         oaRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171925; x=1796776725;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=xpEqB7QqGdRCZY3KX1xSe4EAhOrF6R7dUtjscJk82Zc1quGNh1iULosNLlXPcqD0qK
         qOrGppujqRWvI1Le5gxKlNxQu/QToNjMzfhcynRS+EvFRXzEQl3D7MxFIRHCsJgcJ+Cx
         DFaxGKtj2LjceqYERdr8Pgm7Ydtukd9qucgyRReYj/Idxq+OJgGKzfhopTLanXsfHUlM
         ClYUIZ2nlLoXqmwGi3HzfeLoqhHv424Y+fHxFsR6QnKTqp50zOT4/M5qs9J3OF9J87vx
         qF62ozDAGHMVVXmBkuGO3arAOaj/Cb7FtTNJNzGVubJIb8V+evyNkTGyDEi7+r618IvR
         P0pg==
X-Forwarded-Encrypted: i=1; AL+hErFyb5tno1aiPXPbApEUQ5Driqs94zZvcj/alg7mEVWllBJ3UszgK006r+eiqMv/xcX/LiSk@lists.linux.dev
X-Gm-Message-State: APuU4Z+9WCVgFvc/Kn3A+nCt+T7kIMPrWieZZI3QDkRuSnRhh3gsMPOU
	pLtwcWBhMD/8k35ie4DfF38RbGZrPKwXGUGly8xv91Zz5OXtc87SIxKjHMBFj7HKhoC8BrCkh6e
	bzA==
X-Received: from dycmv8.prod.google.com ([2002:a05:693c:2808:b0:386:c2e4:36b6])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf1e:b0:36c:b138:651e
 with SMTP id 5a478bee46e88-3857093fd1cmr43853301eec.22.1796171924642; Tue, 01
 Dec 2026 16:38:44 -0800 (PST)
Date: Wed,  2 Dec 2026 00:38:10 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003810.3419327-1-elkin@google.com>
Subject: [PATCH v2] scsi: fcoe: Fix use-after-free after pskb_may_pull() in fcoe_rcv()
From: Elkin Cruz <elkin@google.com>
To: Hannes Reinecke <hare@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In fcoe_rcv(), eh = eth_hdr(skb) is cached before pskb_may_pull(). If
pskb_may_pull() reallocates skb->head, eh is left pointing to freed
memory when validating eh->h_dest against the FC frame header.

Re-evaluate eh = eth_hdr(skb) after pskb_may_pull() succeeds.

Fixes: 0ee31cb5df4b ("[SCSI] fcoe: Fix broken NPIV with correction to MAC validation")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move eh = eth_hdr(skb) right before the h_dest check and add a comment
  that skb->head may have been reallocated (thanks Hannes for the review).

v1: https://lore.kernel.org/r/20261125221921.1425747-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/scsi/fcoe/fcoe.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/fcoe/fcoe.c b/drivers/scsi/fcoe/fcoe.c
index a2cf65fac297..2ad52241f103 100644
--- a/drivers/scsi/fcoe/fcoe.c
+++ b/drivers/scsi/fcoe/fcoe.c
@@ -1368,6 +1368,8 @@ static int fcoe_rcv(struct sk_buff *skb, struct net_device *netdev,
 	skb_set_transport_header(skb, sizeof(struct fcoe_hdr));
 	fh = (struct fc_frame_header *) skb_transport_header(skb);
 
+	/* Re-fetch eh as pskb_may_pull() may have reallocated skb->head. */
+	eh = eth_hdr(skb);
 	if (ntoh24(&eh->h_dest[3]) != ntoh24(fh->fh_d_id)) {
 		FCOE_NETDEV_DBG(netdev, "FC frame d_id mismatch with MAC:%pM\n",
 				eh->h_dest);
-- 
2.56.1.911.g883d8bcb20-goog

