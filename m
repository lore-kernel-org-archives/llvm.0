Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914952;
	b=Fu7wtTlc23znte5DcC7ku1TGgrkInyiQRwhiGEVx12yFXsfsgsAurklasVQM9gdQIlVw
	 6YTbAsl94wZbRXIWjNbYHiiNzBaqa/h+gQNMTUbscIRPiY0C5PhPniqBx6SKzqSYYRk0S
	 hqd0Dp1bpUeQIeZ9oxIC0zIrlHcrdOixCXHkENEwvVVkZyioOJDxHZmV+mp3/tCJp0Kkj
	 rZPxE7buH2SdwyzeTMZsoDuW6cEakVS1dVTssgmz7qgeKzEkS1cv6aSZDzXQowK4K23my
	 TMH6iN/0OfvPp1fgeSUlwFnESDK0JGHrqe/8K322YZ6JMuUGfqYtHRB/n7//AkwhVOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914952;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=503eNEvgUoW5QxR3UChsK+D3GjgeMVhZyBwEepegjaM=;
	b=TZAgJIMyvxcqYaxJQzKNYvs/f+1ysmfNW1pDdQM9K+3Unn9+S6VltQ1PzTdauhyWEAuV
	 IzynYVhxmx1Tu4K8Y7xvg/gHZ91ieiaCXMRbnzk8DBXXtgMmMGPMFupt0kml/r+uTjXUq
	 rkkG2SVqfxXtIkH38hB0y+C6zGncpkheCrqpc/gU01WolINLa5iiTBBQaLwxFep526t2T
	 3mloPig5VPjGGy1zP0EvNT6ihcIOxGyokARn31hhO/UsCI7M3qt5JeUaegWkj0ZmuPQyR
	 5kPsBBTgvP89hZGzy20ON++wR3Wuczv6Iae96htO+A1cbw97rFpoouhoaqEBA4IzmDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJU0BbUJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E675606A31F;
	Sat,  2 Jan 2027 18:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJU0BbUJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70EF1F000E1;
	Sat,  2 Jan 2027 18:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914951;
	bh=503eNEvgUoW5QxR3UChsK+D3GjgeMVhZyBwEepegjaM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JJU0BbUJqI4bJq8Xu5kC0d3CVtIMXRl1MsvQ5XP0YoAADt9A9gy9tv8Qigt0096ux
	 f00J+slDvFpWutkd3rPsRX3W4GIcGWynLOV31OWRRLaqu09i1pcTMFWAnJATg5z4uq
	 d7n/SuD2rKRs5cw0kr+JFbcLRVEt0Q43JSJXjpAsTcSZ9AZAetVyO4f/VwlNNTtQaM
	 cRvHyhP1gSTdCtD4/4qntStCxp8hQevuhsIvj2xcgknmI96DcRsAjS6FXOhyh4171z
	 KyZ+a3uLg8iiSvbOtdvx6o3h2/IgtEmbmyLzaDYn0E3Tcy9xwmiPvtvvCGVMKW40o7
	 c9weQPdt9bKCg==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:31 -0500
Subject: [PATCH 12/27] NFSD: Annotate the clientid assignment helpers with
 __must_hold()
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
Message-Id: <20270102-nfsd-must-hold-v1-12-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2429; i=cel@kernel.org;
 h=from:subject:message-id; bh=nJv5tui8KVnQj/0XYrPyWeIPsxb6gQW8vb0/wYE/Lbo=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwHcfSqlzpBbGHbf2v4xq+PZoyfjKoBgkkm
 cC5c+0TJZKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l7pnD/wJ2us0ny+0dyOPQa4G0uvaZEPh0oa16K6Fpws9gsBZOhC4BLgwVCXUy+2MgfqtDOKLCMA
 sS13GDQAh4h8x+OfErOsX66A2WD+Lm6lhV97f0TXxfparmiOmbBd6IwffK3dVYyXIaBDpamUrkp
 Rs5MIaI5Lf91V6uV2pWv5pr+fgjadsA4WKJPup54L9+XDS3/QSTDwLEsvK830wAjnGRduUBflMS
 2R6KKUeydWxAAou1mdAvuT9yVeKuuCwgXxtByzXBsia4Mmv3B8w+bBPOqc9Mq6B1NvhTpyOS5Pb
 jidw+rUaBJ7ETr+mlODg9FUVIbjZeRzwB8kHoX1vRyNvn1T+VKcmPOAyFr4Sgf8xIHOJ8lpSlk/
 UcUaJ9dSth98exSHKYHbBWvFUk/7/AiOR+m3WUw13OE4jBZyvQPuJ+z6gpcNK9lXnC7cbfxyk8k
 lby3Lah5eCBR/qOmMvvZRiPBxRc0PkHZQWShhhu3Ofl74/SDKqKR9UjIoOmUbxk+xruF/v+nY/m
 J5N/Ieh9p7tQNn8rs2KrGwl2+Z2SK2B8bSIX1be49GWrjGexDazykD+IWIvvzb+dkQ/9mMCGr+S
 QZWSwOmJN3lVeA0+eEw0tFMXDs6VxWMRzHbKUeENYkQAXR/B4ljquNZKL+b69zDA1ZVCiZxFwQJ
 LsGNam7hDtM+RaA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

cl_id_in_use_locked() and nfsd4_assign_clid_locked() assert with
lockdep that the caller holds nn->client_lock. Lockdep checks the
assertion only on a kernel built with CONFIG_LOCKDEP, and only at
call sites that run. Clang's context analysis can check every call
site at build time, but only for a function annotated with
__must_hold().

Add the annotation to both definitions and to the prototypes in
state.h. Both helpers are static unless CONFIG_KUNIT is enabled, so
the definitions carry the annotation for the callers in
nfs4state.c, and the prototypes carry it for the KUnit tests. Keep
the lockdep assertions for builds that do not run context analysis.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 2 ++
 fs/nfsd/state.h     | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 92a4b83a2288..25bb41fb439b 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -3211,6 +3211,7 @@ static void gen_clid(struct nfs4_client *clp, struct nfsd_net *nn)
  * expired but not yet unhashed, is still a collision.
  */
 VISIBLE_IF_KUNIT bool cl_id_in_use_locked(struct nfsd_net *nn, u32 id)
+	__must_hold(&nn->client_lock)
 {
 	unsigned int idhashval = clientid_hashval(id);
 	struct nfs4_client *clp;
@@ -3238,6 +3239,7 @@ VISIBLE_IF_KUNIT __be32 nfsd4_assign_clid_locked(struct nfs4_client *clp,
 						 struct nfsd_net *nn,
 						 struct nfs4_client *conf,
 						 nfs4_verifier *verf)
+	__must_hold(&nn->client_lock)
 {
 	u32 id;
 	int i;
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 6bf1355e1f72..2f42dc5aeeda 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -1106,9 +1106,11 @@ int nfs4_init_cp_state(struct nfsd_net *nn, copy_stateid_t *stid,
 unsigned int clientid_hashval(u32 id);
 __be32 nfsd4_assign_sessionid_locked(struct net *net, const clientid_t *clid,
 				     u64 *rand);
-bool cl_id_in_use_locked(struct nfsd_net *nn, u32 id);
+bool cl_id_in_use_locked(struct nfsd_net *nn, u32 id)
+	__must_hold(&nn->client_lock);
 __be32 nfsd4_assign_clid_locked(struct nfs4_client *clp, struct nfsd_net *nn,
-				struct nfs4_client *conf, nfs4_verifier *verf);
+				struct nfs4_client *conf, nfs4_verifier *verf)
+	__must_hold(&nn->client_lock);
 time64_t nfsd4_next_boot_time(struct nfsd_net *nn);
 #endif
 #endif   /* NFSD4_STATE_H */

-- 
2.98.0

