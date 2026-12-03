Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317176;
	b=jzELFucnzyOHWupwQLn9TOsySd8NqW8nCENG5UI4Qbcr3jhPi5hnwFaeIslOydoqW6x6
	 tuDIRgcAPiy4mvMY4Vcyu6zdmV5WbneXweIlkLuq2ulSKFNILhphH+cuwg6pS6BKIy6Yq
	 NZnG3bJ4oOttewu6xs62kxKZBjyhpMFbEDit+uJQo4dDC5O6/ZOOaKtQHm2vL7q9gN5sf
	 mZmOU7YwbmXPTsI7SExtUZi48vmbMAEUwaqLSwfyCloQAE3qqlOAnduI+Hm4MgsJx+wnX
	 8njZlsgarySg290hfkCvEOrdg6t+GSuQOKrcPViWyyIlqiu/eO+U6OaZQ8KYObYosiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lFx++ui8TqwA+J9uJARKS1H78lHSD2u0EiLmb39DSbo=;
	b=lPUM6iT0kZw1EKAxk1STu6YageAbW2/5wSBxPWtXjV4ZZ+jZ+z0d2wjLOsCzZfVGJq7D
	 fmduY9aJ1tpxtuSdl5oOcIpsznzZORWWIk1iDExCYdgIZ7eQF8yqZbsiJhjR/t420Q6n9
	 3Dilv54Cuu9Yh684j4Mqoa5iB7XyVyGSWP2XW7PfQBvc7kBfYu3/+BGXAtEqrLd7Jydo2
	 FztqcET/zBMoc1Wvzs5f3xcBCt/eWrdH5ZYZ7JHtWFSfpcl3kn8BsNaqc5yZc9q95jCMc
	 Asa7rfzZcm0vvChrwDle5M0lMFNkXUNuS559y5li44YMzzIg79d9YPRZNEOB4MRrjOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bCGZd+l5;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2306B606A32D
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 16:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2306B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bCGZd+l5
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b588e4bd7fso10615139c88.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 08:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796317175; x=1796921975; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFx++ui8TqwA+J9uJARKS1H78lHSD2u0EiLmb39DSbo=;
        b=bCGZd+l5+kOxqKCC503LT1ZmoFyiz35cNec9RM/9qbWu8Fd9valXondXQRdnLaj+a7
         WcoO8tngHefn1pXv1I+tEPcf0ZtbFMn8+ZoCwed2q2zwEgg2HxdXpSwG4Y5+qjSZhbnq
         E7PupLuPrTcM0y+pMcrHvh3tREOw+xOQieBie5QNWGC3/askzGMcSEx0EPnsP5fLqUWQ
         nXe1ou3qn0Lev1kN3zz474ppj/NTvrDI1M8lWpufrX8odtfD1hdxQq09XeoqUHMSDrpI
         pAk/6CIaQNuFO/YbVMVIqjrjXj/QrfdV1hEppSkg9c4YgJDmKX3uOOaK9glOTb+s60sX
         BtDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317175; x=1796921975;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lFx++ui8TqwA+J9uJARKS1H78lHSD2u0EiLmb39DSbo=;
        b=bXHzYngsPDsavBgVR2ECxOIZY/pSovCl+AUvhhbTTTq9wLH1GJQB6AExoIHHBK5AH9
         LURZEG+NlZvGwCEELMfPCFoa0lSU3BiryyXKMEZLsZbyszbvm25LIvRG5Fs4aC0lHDop
         s2jWLE0kWbbWOtLJa61NCC3cPgoqZ7MepE6OzGg1koHdqWgl4/+spTVcANPrnQZNlQQW
         uN5pjXzo18tiYkwMwn7TNJQYW4mHfp9XSeWOPMaSJ5vEj/WB/CFaqvgHSQ39A4P2yHs9
         CWbeDIYCNNMMklM7edG7DMD3X5tIl+EIO/R/U2b8rY1LuWNCsZvz1z5FOMRKlKUYWRRI
         zrEg==
X-Forwarded-Encrypted: i=1; AL+hErFDec4XStjvcS1CtT9u5t2PXompF+hlT8Wn2BfjnLNTlaxfObMLi4noZ0ktVFC3TqfToq/n@lists.linux.dev
X-Gm-Message-State: APuU4Z/b0x4ynZ7PvpFxRa0l04guOaAOI999cCZSs2IBBWgTx9GfWD4e
	ULy1X2eOUWbhd0knUDPCSWBfWa0DVq2PVuG8/+rkp04WyY2momqn7Rlw8kjICb+EFEPjc/VJbPS
	F9waBkMk8sQ==
X-Received: from dlbrc1-n1.prod.google.com ([2002:a05:7022:ea81:10b0:1b2:649c:7a14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b155:20b0:1b5:d170:5f01
 with SMTP id a92af1059eb24-1b5d17087a5mr1432547c88.35.1796317174780; Thu, 03
 Dec 2026 08:59:34 -0800 (PST)
Date: Thu,  3 Dec 2026 08:59:30 -0800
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
Message-ID: <20261203165930.404266-1-irogers@google.com>
Subject: [PATCH net v2] tipc: validate peer address attributes in tipc_nl_peer_rm()
From: Ian Rogers <irogers@google.com>
To: Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen <tung.quang.nguyen@est.tech>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	tipc-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

tipc_nl_peer_rm() documents TIPC_NLA_NET_ADDR and TIPC_NLA_NET_NODEID as
mutually exclusive ways to identify the peer to remove, but checks them
in two independent if-blocks with no fallback. If a TIPC_NL_PEER_REMOVE
netlink request contains an empty nested TIPC_NLA_NET attribute (or only
unrelated TIPC_NLA_NET_* attributes), 'addr' stays uninitialized on the
stack and is passed to in_own_node() and tipc_node_find(). If both
attributes are present, TIPC_NLA_NET_NODEID silently overwrites the
address parsed from TIPC_NLA_NET_ADDR.

Return -EINVAL when both attributes are supplied or when neither is
present.

Found with Clang's -Wconditional-uninitialized on an x86_64 allyesconfig
build; Gemini helped review the code path, draft the patch and commit
message, and write the QEMU netlink test script. Without this patch on
an unmodified kernel booted in QEMU (built with
CONFIG_INIT_STACK_NONE=y, no kernel modifications or error injection),
sending a TIPCv2 generic netlink TIPC_NL_PEER_REMOVE message with an
empty nested TIPC_NLA_NET, with only TIPC_NLA_NET_ID, or with both
TIPC_NLA_NET_ADDR and TIPC_NLA_NET_NODEID all fell through to
tipc_node_find() and returned -ENXIO instead of -EINVAL.

Build-tested with LLVM=1 W=1 (-Werror) and -Wconditional-uninitialized.
Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=y,
CONFIG_KCSAN_STRICT=y, and CONFIG_PROVE_LOCKING=y: all three malformed
requests (plus zero TIPC_NLA_NET_ADDR and TIPC_NLA_NET_NODEID without
TIPC_NLA_NET_NODEID_W1) return -EINVAL, unknown valid addresses/node IDs
return -ENXIO, and live peer discovery plus offline peer removal
('tipc peer remove address 1.1.2') over a veth pair between two network
namespaces succeeds with no KCSAN or lockdep reports. No TIPC selftest
exists under tools/testing/selftests/net/.

Fixes: 43fcd906d9c1 ("tipc: support 128bit node identity for peer removing")
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Reproduced the unpatched behavior and runtime-tested the fix in QEMU
        over TIPCv2 generic netlink and live veth/netns peer removal
        (Paolo Abeni).
      - Carried Reviewed-by from Tung Nguyen (code unchanged from v1).
    
    v1: https://lore.kernel.org/r/20261119170556.1518068-1-irogers@google.com

 net/tipc/node.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/tipc/node.c b/net/tipc/node.c
index 53b0993c2c23..d19ed94b8f41 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -2277,18 +2277,21 @@ int tipc_nl_peer_rm(struct sk_buff *skb, struct genl_info *info)
 	/* attrs[TIPC_NLA_NET_NODEID] and attrs[TIPC_NLA_NET_ADDR] are
 	 * mutually exclusive cases
 	 */
+	if (attrs[TIPC_NLA_NET_ADDR] && attrs[TIPC_NLA_NET_NODEID])
+		return -EINVAL;
+
 	if (attrs[TIPC_NLA_NET_ADDR]) {
 		addr = nla_get_u32(attrs[TIPC_NLA_NET_ADDR]);
 		if (!addr)
 			return -EINVAL;
-	}
-
-	if (attrs[TIPC_NLA_NET_NODEID]) {
+	} else if (attrs[TIPC_NLA_NET_NODEID]) {
 		if (!attrs[TIPC_NLA_NET_NODEID_W1])
 			return -EINVAL;
 		*w0 = nla_get_u64(attrs[TIPC_NLA_NET_NODEID]);
 		*w1 = nla_get_u64(attrs[TIPC_NLA_NET_NODEID_W1]);
 		addr = hash128to32(node_id);
+	} else {
+		return -EINVAL;
 	}
 
 	if (in_own_node(net, addr))
-- 
2.56.1.911.g883d8bcb20-goog

