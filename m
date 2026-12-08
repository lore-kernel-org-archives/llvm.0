Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772753;
	b=j++8L/8NPT6EyQbl8CwciTjzGF5c6jKia9XC0elXHEOSD1YvIEbG5Oni9juEDdOp7W28
	 vJOOBkDT79Rg/qrOt+Ojb+/PK39sQAKCsKNXQoSPnYhel2aotAtzX8sDLPzohG4XZSwgF
	 OUigKk4vvK3mlC8RnUwAxecJmRyfQj6P3hgzzbiCbxTq7odgUsntGI1+m97fSMTJsnjkP
	 Ak3BhZC5QmWGNtbHuWVDYRh4YqaZMbBLSITpOEet9zGeOqhf1HS5feo61claFPj0cX+kV
	 4wtv/YL6MBcJZsiIE4dfWThNxVZtPUaYQIklH25fDaWJ+kSMeNti84zqV92rpxcN/oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
	b=RAs0qLk40GX2AtA1oOSajobZv2Vl0C9ChXAWtWJgQP8nro36OiWW50lCUE8LHXFGdeCa
	 WSSfZe9HsWE1FxXDvpBAeeKkwg+dIUq2KeIMc/bg1J3Ubc9qcHl6ASjGljKoxMlZDGg/x
	 6lRZumQMgRBhmJ/vWn4wj7n1TcA5YG6+05Lxzt09FmBzIyMMIG3U2flBxefC8mISkY7Zb
	 P7gIVex/EPQ0iTRYjZYYjfbDSjonFWIud9S1upmIsnj8BmpEc1eTy20DF69Kz+1SpTgjG
	 GkSPvOKJaJZPZsmc9Tf9EWYGr9uu0ODSrxMwrZh5sTCzsHIdtk7h7Er46ZrIzv4gPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h+IlGs9E;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951D3606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h+IlGs9E
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso490417eec.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772752; x=1797377552; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
        b=h+IlGs9E2pNEjb/jy2tepXM8Kuoc8FtUvyxyzI7cys/tdG+WsVq4c2ysj8TfshOS9w
         4LeBzPianFXoCsTQbE59mIeiriIlnPL2ypfGE8UW8pPv0i7rHdIbYIoeXyr5iN8pGqgE
         /ciIHGR01Mm9feovhFgHEjr1eYydFzzscTIFzU/kQAjNEv5I5l1m42w5W1IkjYj+I/WQ
         Y0Q0u9El1HhpSNf1gs+ZGIxN9WndOHDA79TBC6bYxgk+90Squ7syZtrX1wrB23y6O939
         kWmlZ0eXdx5VQxg65UFrDI2zGcKlqEqASkEFYliNs0+HzAdl+QIPehPTsfSQ1vsG+JKO
         svBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772752; x=1797377552;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
        b=as9raJePymYHEUjbz0BSrw65SUVvdyyHzLOFQydlDc0hHlartsJfKCOW5oSc9kAZOf
         iMH42T/L+eD7SkuZrykRydP0rjrja5zkes+IMCQFpogHhHBiGp83vQrXrU3oaC9Ntp7K
         dW7qwd8tV0wK0i54DhQWVYAIyliyW4GCY+Ujsf5BkLsZPtDDNSw6MK2hfYNGCHW2xWhw
         FM8akqPLXzwoCnDDFIIKljPHADI4N0BsX2wOkMBJlZuTjCntv5/i1i3LnU/fqXStYMPW
         uTPqLqmmt9ibEQ1Y/HYxotct2weiz3IzIrz3rkz3XUC8wkTohJ6eh93Os54Dw/YZ0Iwa
         j47A==
X-Forwarded-Encrypted: i=1; AL+hErESB4ToS35zeoTk3IIz8J09T9IVgwngZPVuEZfrFdRJYSRlj68FANShhzKYBjF0/BfukFqM@lists.linux.dev
X-Gm-Message-State: AB4q+uH0lUV93bNwJnpMIUDZBZflm9kFRIm3E04l8SY+v5jgSYVjttT7
	UrarV3V54DF9F24YMfOVzzrYoZWAk2e79KQ5SCnO2JSnalXMZ4c4jneI9npBJ5p24n4UgGzixg5
	Y4Q==
X-Received: from dybts3.prod.google.com ([2002:a05:7300:f583:b0:387:491a:9d74])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220a:b0:386:b351:d5eb
 with SMTP id 5a478bee46e88-389bc55fad8mr1297070eec.7.1796772751434; Tue, 08
 Dec 2026 15:32:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:21:56 +0000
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
Message-ID: <20261208232156.1868706-1-elkin@google.com>
Subject: [PATCH] affs: preserve error code on write failure in affs_write_end_ofs()
From: Elkin Cruz <elkin@google.com>
To: David Sterba <dsterba@suse.com>
Cc: linux-fsdevel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When affs_getemptyblk_ino() or affs_bread_ino() returns an ERR_PTR in bh
and jumps to err_bh:, bh = prev_bh currently executes before
if (!written) written = PTR_ERR(bh);. When written == 0, prev_bh is either:
- NULL (when boff == 0 && bidx == 0), causing affs_write_end_ofs() to
  return 0 instead of the negative error code, which leaves
  generic_perform_write() retrying the same zero-progress write in an
  infinite livelock; or
- a valid buffer_head from affs_bread_ino(inode, bidx - 1, 0) (when
  boff == 0 && bidx > 0), causing PTR_ERR(prev_bh) to truncate a kernel
  pointer into int written and return a bogus value to
  generic_perform_write() (underflowing iov_iter_revert() or advancing
  file position past the copy length).

Swap the order at err_bh: so that the error code is extracted from bh
before restoring bh = prev_bh.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 fs/affs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..22f7ce88bf69 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -831,9 +831,9 @@ static int affs_write_end_ofs(const struct kiocb *iocb,
 	return written;
 
 err_bh:
-	bh = prev_bh;
 	if (!written)
 		written = PTR_ERR(bh);
+	bh = prev_bh;
 	goto done;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

