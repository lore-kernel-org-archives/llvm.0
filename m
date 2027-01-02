Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914947;
	b=i7VnFNs7eGl+ECRvqOglPK3Un8jf1iNEgIz9hk0un2TgLsNrTy/vhqZ8YzrtyAuU5ZW2
	 j9KbeQ1/jkCElpxEB0OIgjdbUx1Xac6GU5QaEx2++yXB2OlFjipLarYPj1A/AVbd+aPo/
	 bXnBhdgZz21Q1AKUBWrUgKTV4pJECwOel8iahs8mv87TGik1AWLql08EvNOS44ArHtjg0
	 YO8/ABNRpJGqwN0/kWFgjK+OmPyvxM0UQfW3rpJMjGlb68q12DEKAq7ByucZVHDTxXw9U
	 /nzRD3jSLL/765HhvejNE7j1QGgVxJTWAfyTJQPZeDaBgNg5RM/82LiwNmrD3EiT4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914947;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jVEW8DiQjxTNaRs4ITIpR8iuUqevQMv6hU7rQrM2hRs=;
	b=tZmB1K9YP3Gk0Z7zZQ59LiB573DS3SETF/hh2IwHsUC9kuP9PJoH6jN9AvsKwypLlzhe
	 aOkvqdgxXdU/WrDF1vRHNGsu817UOwQEZoNFaH7bzbzzFGQDlR1ppTnJ1yG6nKwyRG8PE
	 /+rdjkvm3fk+zRvm4mOvq5es+sV6GIq+/Z3JmBgn7PliSnzuDvWtrF6gKFjjzaZnXp3ya
	 v2I1dUl/Y/pGU2IVFwU3o5EaHm1XMAQm782M2NgeBniw0zSMroLp//qHAHUzT4q+BS2PU
	 BDswim5PNLx9jk+A/LQTa7xnmLIVJs/ZRpCEkBXsoet57UYoKiiXH25Ha8XoGn9ZI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/OjxTwo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BB4606A31F;
	Sat,  2 Jan 2027 18:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/OjxTwo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74CA11F000C4;
	Sat,  2 Jan 2027 18:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914947;
	bh=jVEW8DiQjxTNaRs4ITIpR8iuUqevQMv6hU7rQrM2hRs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N/OjxTwoxv/fPVzZuPTCsf/nBgX3DqQ8+gxUrZZmSCoA+e4im0tbi7LlsL7gK62sw
	 P5OSItwwjcsdWVe5qExvhkRitWzE9CoRV98ainK1svaC1hKmKGdvvd/0RHTo8+g7SB
	 R8Vwt/P/gi3PHpVdzU7uzwm9xbGWHAhHmIMMxu2tVsjaaEXx1GpTgwc7O7whI1anc6
	 qbeF3mbtkV0gV4PE9AQ8MeWmEWAkddx0gv9kaWVadE19MCvBJrM2hwPfywOUhTtzV7
	 Xsm5+N8ELgSRJnQYXbHo6xI7k1P7+Mw4tOQGcoxVKvb+7gfPVSPFXLUNnyrmUvsh42
	 g9uvRqiLybZqg==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:29 -0500
Subject: [PATCH 10/27] NFSD: Annotate revoke_ol_stid() with __must_hold()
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
Message-Id: <20270102-nfsd-must-hold-v1-10-10e1aa1d514f@kernel.org>
References: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
In-Reply-To: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-nfs@vger.kernel.org, llvm@lists.linux.dev, 
 kernel test robot <lkp@intel.com>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1083; i=cel@kernel.org;
 h=from:subject:message-id; bh=uvRl4YE0+v1fS9iCEN3SWujtg9IDxmmVenBqtz7ZmSs=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwb9vw/dv7/Euy7Zu5rcuQABBirMCUyauIQ
 kniSYMdqaCJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l4H6EACyTS59CbMAOacxrzq6Jc/Gl0Jxud7ZRwfvsIkDki8OR+/nZtVrHeHyhF/y86TWcf10GMh
 41/PTw0JAqWEA1dt/HjvL7+nXTPa6JAJx5xoNaDLHhuvlthcj0na6Bxypuiyid+BsvylZGkYNfl
 YPm9rPh3Oy0sptsfJ7xPvVWIwg0Djad2He0Nc6bhSfxX/ptJq3kPqwvWTLSCn1noSKWa6szVrSF
 Wi4c88rsEyjPyyGAm1p5tTagSQoF4TNxokGL5O8d6aan5uxueWEfWkaa3TRSI2ndnTPLlIRYU3x
 Zr3bMDqdY7xuY6//VYHtPGpYPvdfj4JF4D8kk0RXLnae3RVtKd84VVWwQbjbRJqnMa/MXbIrN+t
 oxlxrq66MOdgr1QHznAuwlYm/gypTFS11YWLxbtPjDyRy5BD0QWaVZrIK1yg7Fvi4FPAQ9HDTS9
 sZa+BujJFkEOKTILIO8OQe+4MP94YhilBMxZ6IXceiHlpZclGYT3kD/DvEK4r7MjE7kGJi3zQTl
 yoRT9Dh+2/fWLQ/ufPrF1I+gSJi4S9eHNqoW16s8jvZ/BQvnPeHDi0PDgd/42ep8PLpLFwDEZ6e
 evIdzxn4srXwKyMq63Bt67NwvXXrIfU70Gw+0Qlmsk070s4840TXgBkKOYJS0/YFLMm9q8B7Ubq
 7lNC38jOGovGMbA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

revoke_ol_stid() asserts with lockdep that its caller holds
stp->st_mutex. Lockdep checks the assertion only on a kernel built
with CONFIG_LOCKDEP, and only at call sites that run. Clang's
context analysis can check every call site at build time, but only
for a function annotated with __must_hold().

Add the annotation. Keep the lockdep assertion, which still covers
builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 8f338db34bf8..92a4b83a2288 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -2123,6 +2123,7 @@ static void drop_stid_export(struct nfs4_client *clp,
 
 static void revoke_ol_stid(struct nfs4_client *clp,
 			   struct nfs4_ol_stateid *stp)
+	__must_hold(&stp->st_mutex)
 {
 	struct nfs4_stid *stid = &stp->st_stid;
 

-- 
2.98.0

