Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914963;
	b=nBBSMIGzsxUlaQz2L/kqBh6cGXU4CiEU6U3lAqDQSDntvnxIWIK2Iww95EZ7d4v5vOj1
	 u/HJRS0EFS/C/ybcQlTMRTWZ8uH3h8O3YqaRgYwMVQeaqZ+WLPoDLAU+z3eUEV7OCyhHq
	 AUrLpDNVg+20dkL6cKT57B73oCrCHEiSmI5lcAqJmubK2cH8/P1TN04D741hb79e02yZD
	 0bF+3iNl1Oh+GM8Mmio5z8kuT6MA+b/YtjHEAUIRLmIV6kcNk+wmZ7R39gSjP6FM6eWuE
	 i8U2h4u1JvMBZJXNv6Hlp0Ys5DcmdnN3ktnadSOfenWsPXAH4bGQrKPpt2OEugSPkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914963;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yzJRLWQxMutdQTx1CscGcNRkdPHS98hMHCzykX57spM=;
	b=dUd5l7RMrwfdqJ+pziJ0fQN1geobWKw6Br/nvUIQ3DUlmHP5I1om5q/UUNiBMCAf+ErH
	 9BgG3eE2zWA+bqCBINCwNSNdAD6JFFk/XOqaOk5joF9HqknNZVCNRpSJ9C9l7+vEfMsE+
	 n5a78JdeYujAm7lVJx70mj8STrg9bJDSkZBgwbBvo7anXc5JhrfMtayeBvP8/ZPBEfzUi
	 oryvR43oOc+l+sRfUohs+oOqcsEtUMLkDFa1afpfT7UhpN4cA6DLiN/hUR1A6rpNn3KCt
	 SFWbyDafTaHgP3oNy070CXtVj/Rso5A1hFgo+PIF8Oet/5og7VWp8r444cLvM+MrQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6j4Qaod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD14B606A31F;
	Sat,  2 Jan 2027 18:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6j4Qaod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568441F000D2;
	Sat,  2 Jan 2027 18:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914963;
	bh=yzJRLWQxMutdQTx1CscGcNRkdPHS98hMHCzykX57spM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=X6j4QaodTARlr4TItshRd7Tdl89leq0PQ0PuW6wT148r+y9qLqnlmAxh3PsW6tOB5
	 uv7kMI0o6vtOdYLoYavZe8NJx4asAnu781Xh9elV6/NiE5umPCQXx2l5e18PsFVMXx
	 rNsyu1nyUTvUK3CZhvSu7sv6CMtwPKRY1q7w536E1HyNQu06CrJSZ1oMvHKWHhcjes
	 cceg4DinyA0ChzkPTkG6U2juzmvOGvGjkBkOSKbhJi7B+GCIRB1vkrajd0WpkBc4A3
	 jYPu98ZBm1fjE50gfmHFTXTKwi/3zoceJWKJ60O1QN98ELuvL0kLl0zRZIQ2L94YUz
	 Oqhbw2EuaZH1A==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:40 -0500
Subject: [PATCH 21/27] NFSD: Annotate nfsd_file_lookup_locked() with
 __must_hold_shared()
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-nfsd-must-hold-v1-21-10e1aa1d514f@kernel.org>
References: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
In-Reply-To: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-nfs@vger.kernel.org, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1017; i=cel@kernel.org;
 h=from:subject:message-id; bh=bZ2jxz0FpzknJTS5xv8zKl/G1JeMuhQCfDuUVw6RdQo=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwYZ2yfsm1xLs53NVDNc4vxaNoxSfROSA0f
 OIh+Ly68feJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l4hPD/sFFU4qjoNv/nWe7xyKV+AbFMFW+qYLC0+OBgWyh6g5g6BSCD9BZbSfCfPIDTuMSU5Lx+Y
 Het31Aah2p+OFcwAs7NKgZ+pLNp9uAxLVFbrGiOTPm10B/x/cYKWwSh2g9bd4w06TYIPwKhlNRI
 7W2UWcluf4Qyx1JR9EfKBGWwdNEHW/rPqcljRFp4YQDGp8zjcbLmaFaQtbcjwk6gBZZkC4QW7iV
 6hatvuzssDaGffQLXHtbXbNlzdcnLafwe6q9/tDygGxl87p9EpP+/w1JZ1xNTOBUjmRzpyn/NO+
 BCHyD1nhQLAXHBxKyTkJsEAIggeDX3NaearrKmBpKCc6F+oCvn7tc29SOHk3IONUe3zpWq/Hf5Y
 cvYsGplZq+U3JjMSa1z2Jo20lQzKp8dyq5eX2/GiXaG4OjCKCYyXWfpjHJm00Aa186oUa+qZ7cb
 PJoegNljZdz4j5+UzIaBVs81tsa+KTf53eSk/zm3A+Rmh6DJct6qy+mPPCbMsOtMTQWwmAdtqM7
 wsovtQcvvWE0HbJ0t/AKKWt9QeJGIlsdY8llVEbBd38OFIIvkPVvay63J2rg4CuDL/RSl9bd5he
 LCNB+zpIzT1/6IWDIcw4c0vaZJFxgNenHybQC+RsJkh6NMlVwJnPZtDBOJaRAc4Wc1X4CHduQOZ
 c7/yNoQGSnqNsZg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd_file_lookup_locked() calls rhltable_lookup() and walks the
result with rhl_for_each_entry_rcu(), so its callers must hold the
RCU read lock. Both callers do, but nothing on the function records
the requirement, and Clang's context analysis reports the
rhltable_lookup() call as made without RCU held.

Annotate nfsd_file_lookup_locked() with __must_hold_shared(RCU).
Context analysis then checks the requirement at the two call sites
instead.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/filecache.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 8b5a1e31b9ba..3c24099c2669 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -1108,6 +1108,7 @@ static struct nfsd_file *
 nfsd_file_lookup_locked(const struct net *net, const struct cred *cred,
 			struct inode *inode, unsigned char need,
 			bool want_gc)
+	__must_hold_shared(RCU)
 {
 	struct rhlist_head *tmp, *list;
 	struct nfsd_file *nf;

-- 
2.98.0

