Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408485;
	b=SagqEKtsRhheg38NjisVVweP9bhHeh133Fetgdo8+2hdFkQHr3JHVOT3fw1Z3M1517PP
	 +svOCl3j6XfESgDMV6OZ66NMM7JWsQGEYBegbqCx8gwKdDiOuxeFjd+R30+1ZxSwx/HPV
	 Lh4VE9OCcn7MN6AAROhDoHMsTjQltKeFppCYntd60PyaFewjsFnJDgbEeC4YITsKB1u8j
	 T/1+2IaFlc+SDza8KV/dGcbI1A2rg9vHR5jDxXGvFO2PGrNHG2MpvOPL/UR+n9ReBEa4n
	 kUCLYTVNeTuOEsJ+WSwlRjbpspKbrBEF8hwwp3VjV/Wzq/aljZ5+4dxBKhiz4B8OqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XZQaGrw4njhmLVEL5oDNoWSUeDzRCOO6LsO2nrpWQuc=;
	b=Rty1eNpqsmz5Eau0Z2s8IHzW8ZuuCHsaR935zJojSLhlLWatGFMEYFSW4RRZHdzPaSBv
	 KRIWOclZKN+7Lie0ti/hEb+BVR58uAbTOvQHEC1TbsgKVJm9FvF70lQE8f7GV89xK2g+0
	 eNJdUmBCWtOgLfjc07DmkSmjV618gtijaZs7UZe+GY6isI2i6+ZLS/tw+S+XvEQVg/OQh
	 9GyL1fEKqKxIwvJMg//VSFKRbfZ+uZTWsAVP+pu0Gu53LuqMrgh+xk/hqXCoSWMkYI/z7
	 ovLcxEcgiShKuZPt/xax9LneY/drBSB+M9+aFWfVC6c4YWBJfd35FZ/lzDGs8Gp1B0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEP+n7Ih;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1241606A334
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 18:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1241606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEP+n7Ih
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1838713eec.1
        for <llvm@lists.linux.dev>; Fri, 04 Dec 2026 10:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796408484; x=1797013284; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZQaGrw4njhmLVEL5oDNoWSUeDzRCOO6LsO2nrpWQuc=;
        b=eEP+n7Ih0ZhMR1Orv0uq4pHcl7Nyg4RJg+ec3aXfyTikZ22FXRYXRNEVyOnFLjr8dE
         bZ0RTsf8J1oij8rsxzzw3ljPAljC8dEosstnxivg/DTFQ5LrSvt/EVXn33wtsLxgV4OV
         VfL0DG/1gwLcsDCNE6hz8F0hX98QLm4mZYxFMEabUWCpCoeX3q+XjfxnkfpnguzAZaA+
         RPieGJA2AzZNqAOeiKBS4immDhS/GJyux/DsXjvWRJUNPzct7TFwSHs9qKMOKn4EnTBq
         KNv74gr7iiEJzPXNgPdsBJnCpVgaXS9CkmFTkIM2OhI9xB1jXJqMRBJaJ3XKTi9/lbVj
         PeCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408484; x=1797013284;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZQaGrw4njhmLVEL5oDNoWSUeDzRCOO6LsO2nrpWQuc=;
        b=KhKnzex0elz8VBMvFPfn/JK+vrpl5iFXp605NPVmFOH+H/fAJTOwqij76g0bDGUgTf
         i322whQeoInk1EuH21scx1UAprCPnb0LF3sZRsLa3+I4mPFsLyK6PBs/5gBKPbm1Kho7
         Dn5fD0/HFeZ+uhd03w3bLaYYZCFuEwHid88HtJ+ttAT8zBrBxeOgq9T1bi011/lPXQX3
         RC0cZ6ND9/YOtcsYLtnhelJk0qks/Qsj4FY8DTBL8lcOy1HKte64db/BLqh+LlMGSzJ1
         B8v0fBQ5eCIWH9WuvtKJeFNgA57kSaJvmyDSy2V0yms4MnykU/dGI49rvPAHDB003J50
         XYzg==
X-Forwarded-Encrypted: i=1; AL+hErFBOVcZUQvZ+oy1S5WBXYkHd5tnAaXPQoDQE2RwG/xgnLO1rYl+WXA0X/GwNhW9ZzFBrB1H@lists.linux.dev
X-Gm-Message-State: AB4q+uFaUTj+VFIDIHGEliCYR6hjY+/K5hMT+rZxYiHP8ycMVdAmnctd
	JGQLfbW7LDbOlYoHy4G0nPp8FiwhdLlTKQlz8ka8xChj72pq+fQ3FgqSs+3AccpK33c4aDu9e9A
	h7Q==
X-Received: from dydl6.prod.google.com ([2002:a05:7300:7486:b0:342:c2e6:20f7])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69d9:b0:387:3b28:1b4d
 with SMTP id 5a478bee46e88-387521619f6mr2259407eec.9.1796408483482; Fri, 04
 Dec 2026 10:21:23 -0800 (PST)
Date: Fri,  4 Dec 2026 18:20:33 +0000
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
Message-ID: <20261204182035.364657-1-elkin@google.com>
Subject: [PATCH net v2 0/2] nfp: fix double-free and UAF in CCM mailbox error paths
From: Elkin Cruz <elkin@google.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>
Cc: Simon Horman <horms@kernel.org>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes two skb lifetime bugs in the nfp CCM mailbox error
paths (both introduced in d3e4dfe060cc):

1. A double-free on timeout in __nfp_ccm_mbox_communicate() when an
   in-progress skb completes with a non-zero cb->err, already freed by
   nfp_ccm_mbox_skb_return().
2. A use-after-free in nfp_ccm_mbox_skb_return() where cb->err is read
   after dev_kfree_skb_any(skb).

Changes in v2:
- Add patch 1/2 fixing the pre-existing double-free, flagged by netdev's
  Sashiko.
- Patch 2/2 is unchanged from v1.

v1: https://lore.kernel.org/r/20261125221658.1420387-1-elkin@google.com

Both findings were triaged/fixed and commit descriptions were drafted
with the help of AI, then verified by code inspection and compile-tested
(W=1) against linux-next (not reproduced and not runtime-tested on
hardware).

Thanks,
Elkin

Elkin Cruz (2):
  nfp: fix double-free on timeout in __nfp_ccm_mbox_communicate()
  nfp: fix use-after-free in nfp_ccm_mbox_skb_return()

 drivers/net/ethernet/netronome/nfp/ccm_mbox.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

