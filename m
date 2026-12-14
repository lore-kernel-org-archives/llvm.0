Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271947;
	b=2ntsfU5MLr/ZRqO08iXAboE77eAHX4pCoyRu3/+JCJ/LdHvs9SI/hHHr0xAvvNT7Irxt
	 UOjilTygO3U7Vay6Zf6qieerlouNZc9wylgCBeYlrvqXpifm3k2fX9cGBDJf+oXUAscDR
	 FFzyQtjYhAxM/AG7wT7MxXiMd/wUx14BTghk7JToR5D+FgYY+kM9pA5uA13KVi6yo0mUn
	 qBjFNJcGEdFoOM+qGFCDeoPdxA9+TL0adrGua4EIn43RSb7XVS4jLFxeM6AezpUrhPx+b
	 iEvkS+ksMwXZ0IBLdu4mspzVC+l/z9yuGCRXE/3RqtkeuvZmUJiuXf8E4BSuedjr3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
	b=TKD4wWFRpwnhb2a1V2uivFh0DkPEkB2zWDX5iEfGKj5N0A9XGXlQj1JOkhiCaOc4rjGv
	 TWiGLLWg3ODu5Nxsa/2MgN5MnPQTYTceQ5QFHI0mEUkSfbHlDl5pTOKLQNdZEU56qnuhW
	 V4m2Pe7PAcExDb99ffEJ+NkKP35j9glG82hOo2wgobuGa1OD2mPrMKaG8iEUMVYx1GJ3F
	 J7XozrpIwxptEaX03ngFhNZRj42w3AXwLZzGCfhIwM6AKlJa8heX2V7tLYiijwQFCD7jj
	 32kTeXCYhxKosE4+55OxkIXzoXGfjrh+LuwMkJiOKS9v8YN4tyVshCNIN+AIdWT+aZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fq119fMu;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4F9606A324
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 18:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4F9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fq119fMu
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5803382c147so488514b6e.1
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 10:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271946; x=1797876746; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=Fq119fMuL6v9E+QtK9ZpfGF6z5pt8GYKFq3H2FW1UDeUpKSmgGIFy8Kj7dGrx3YpAu
         8QjMT3d74UXNidqt71wpTz8yQJZWiTqzayygfQRv7AavjtgTy3T/o5wMG9iQBJIc7aI0
         SSe+JLdYE1WcYSW3W4EqgyS6XZmwgHQAqwPQluxhgXup+WjCGXMRM6rh0kiX8IROBxzj
         NdwPYqvy6I5G6978XW7lIzckWQvaJ5FKACo+rQ4IbK/37IvykkP9ULj3WEga+KdfHsid
         zRs3LGJH7xQiPpxIVJn5DI/nJUeixXPUdKD7hGURwWf/8N5hXbLOIsRHYW/9Gz0tuqun
         Mdlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271946; x=1797876746;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=kyHcJnu4i8azdoocDx8DCKX+sYUFivlQ/Yorbfl3ADdHBysO+jnPkZ9H4kSKwwUYCB
         G4mRshKwSRSvC2ayi94np+9bB0v7NmO6BihgGWzHVI8pMX2Nx1jhwB9wJrt2+tXW+Hbo
         TU16sIx5GMK8pItGU0YEDbQqHYFe5BtC/gkg8F6iy1fP5TgmTPY5wMZs6RcFOXRJQraU
         tdgrkanzNIjV87aFK6mB7+ZXnuAuZypy+0tEcWec4CizCEAdlW8KeU+PMctY+Erlu+Eh
         TGWrozEwMNTAJVmpBzhOKJtwBPhU1pO9yeldYzzufGgTAboe6s14e6PsEoQM0miBZINr
         HtWw==
X-Gm-Message-State: APuU4Z/QTz2s9yK3Pes4jcmERNSa93iHmxOmqqVmqdwZl3eKAcGLzlOM
	KDm5+j95h2IA0dKK/aMAiXT9sv+qBpUh9NvoKUw5Q+Yzv8cIIit/3f1Ci0YB816tjW5J7C2dvgm
	Bri1RHC/JGw==
X-Received: from oaus7-n1.prod.google.com ([2002:a05:6870:4347:10b0:44a:e407:f031])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:15a9:b0:4f4:6421:5efe
 with SMTP id 5614622812f47-57fedcc2bc3mr8320071b6e.36.1797271945625; Mon, 14
 Dec 2026 10:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:19 -0800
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
Message-ID: <20261214181219.525367-1-irogers@google.com>
Subject: [PATCH iwl-net] ice: fix stack-use-after-scope of temp in ice_sched_add_nodes_to_layer()
From: Ian Rogers <irogers@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: llvm@lists.linux.dev, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In ice_sched_add_nodes_to_layer(), `u32 temp` is declared inside the
`while (*num_nodes_added < num_nodes)` loop body, but its address is
stored in the outer-scope `first_teid_ptr` when advancing to a sibling
parent node:

    if (num_added)
        first_teid_ptr = &temp;

At the end of the loop iteration, `temp`'s lifetime ends, so on the
next iteration ice_sched_add_nodes_to_hw_layer() ->
ice_sched_add_elems() writes through `first_teid_ptr` to an out-of-scope
stack object, which is undefined behavior under C object lifetime rules.

Hoist `u32 temp;` out of the `while` loop so its lifetime covers all
iterations of the loop.

This issue was discovered by Clang's -Wlifetime-safety-use-after-scope
warning on an x86_64 allyesconfig build (audited with AI assistance).
Intel E800 hardware is not available, so it was validated in QEMU
(x86_64 + KASAN/UBSAN, with ice_sched.o built with
-fsanitize-address-use-after-scope) using a temporary KUnit harness
that mocks AQ add/query helpers to exercise the sibling-parent spill
path: disassembly confirmed `temp` was 0xf8-poisoned at loop-body exit
before the patch and stays live across all iterations after the patch,
with multi-parent node addition passing cleanly (no kernel selftests
cover this driver path).

Fixes: 7fb09a737536 ("ice: Modify recursive way of adding nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the warning and draft the patch.

 drivers/net/ethernet/intel/ice/ice_sched.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
index a5c7a4e1ceba..befca4e49377 100644
--- a/drivers/net/ethernet/intel/ice/ice_sched.c
+++ b/drivers/net/ethernet/intel/ice/ice_sched.c
@@ -1069,11 +1069,11 @@ ice_sched_add_nodes_to_layer(struct ice_port_info *pi,
 	u32 *first_teid_ptr = first_node_teid;
 	u16 new_num_nodes = num_nodes;
 	int status = 0;
+	u32 temp;
 
 	*num_nodes_added = 0;
 	while (*num_nodes_added < num_nodes) {
 		u16 max_child_nodes, num_added = 0;
-		u32 temp;
 
 		status = ice_sched_add_nodes_to_hw_layer(pi, tc_node, parent,
 							 layer,	new_num_nodes,
-- 
2.56.1.987.g2ec0ab4260-goog

