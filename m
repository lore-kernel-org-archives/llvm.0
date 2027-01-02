Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914945;
	b=ASAMItT20DWQolfRyxmLmoZTyadDW0v+q9WYcLKZUFqomY5yXuc9HdsAMkRYhXBAoHWN
	 ENa9/+JUTqvz935kd/diDz0Dh8nrmbSgVOcqVaxnK247io8Gc6+fmTsPHRQc+ALElKEg1
	 ZONUIW7Xfm0TaSbo0eja0GVa8Ah867C3lv2exPf/OAgSqtF99BPA7RI6BPfAoeE/mM564
	 sj2wOSb+z0a9FTA+pInC2EUa7HnGFEFYSzNl344UWjTyBJ96YOkYNPvsENsPaX9qkqMGA
	 cpQVD6mkcZCnYsw1LNuhpA9H2T/8DKlD/R6pxlJ5DRMa+emEOcLQvouzaBiw6U8pZKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914945;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6OG6CurEVV6jww+ylHTtTxzzgwAS02XanZ1PqXD3LhE=;
	b=jZjIWxiOBd0xXTLgks0HS2yRQ0u3OTslIzuduT2xxjFMrwUvbttIUpMINqjeXobOaNii
	 N44w6Q6ZT6gSSiFZxGulrBTzB2ma4I8rBm9JH3PKBIlhwZ/eBw3e0EdAsKfnMDDsIvDsg
	 d5zS00R+SewC6210XAbA0gv74iT2nVvXF4z9aHxsOIjN550wP88a0WbcHaHyErj009h1Z
	 UpvF4WuLxlGQ6QADxdYlsWW0IA1Psldp+kIvr3gMlcJDb4Ggytur0nl1g8osDLIC1Pp7q
	 FJMQCmuJEg8FgnJOmRdq1uhiu2IFlIeV2iHFqJ7Ieob0aNsdskNHQW2ZNtz7APpYPHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fqpq/9zY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0F0606A31F;
	Sat,  2 Jan 2027 18:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fqpq/9zY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7EB1F000E1;
	Sat,  2 Jan 2027 18:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914944;
	bh=6OG6CurEVV6jww+ylHTtTxzzgwAS02XanZ1PqXD3LhE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Fqpq/9zYS1E0y4MMnWmiRzjlDhzdGTPOA53h9N7FnsK5TyvVhsBKSflIXDFFsqeQ4
	 Vt+yTAOZuf1VKw5IARuvy7V8NQiL2gO28jLQWu42dwzH9bzJoE8QsRthPK2x6XHucv
	 TgI5hXPft5GHibl7KijqZXuLiRJCQndkpXQ1Hvpdg8yFbAF8Y6VtujHD2avCwdgXZn
	 8DRRscBEs0dyl/tjykQ+y1KjOuwtuKsbN2fc3d6kjaCrnVZ5k8ZxjD86/4brhmcro5
	 PwCCsCdf8DeQlWHkRXDoJtjGkaDIhfcQERE03OywvAH31iKypbqQ6Mr9R71BFdeirK
	 DFyjTgRRb/w1g==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:27 -0500
Subject: [PATCH 08/27] NFSD: Annotate the client lookup helpers with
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
Message-Id: <20270102-nfsd-must-hold-v1-8-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2215; i=cel@kernel.org;
 h=from:subject:message-id; bh=wl2BJihfJeHHdotQDylOlPIo98jY5Vy/o13LHYZp+UM=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNweVTTTIKDyF5gLdMC0Kcu/QSMXpi+9qjtD
 I6s7u6XAV2JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l54JEAC4UNbqwW6hRWv2w2V1FkydzN/zy+7B9TkiPZ9Y9gvOE7LVxoyLdmuDuwufLCxANFKNQvw
 EjLZnLXAMP7iyxyjVVUBg2PDm9cq5B+0RDf1WVDd1lPnxWbUp/8U5jDvy8/7SXTaFH9TBjS3vzN
 qqJWFvSZe/OqL9g9AZLDmSJK34ysQIn2YS4UaxRTWoTFRr3cye7f6jXTB/DRlj1jdvSUevXKqrj
 d/drF7wu2VzVb0M6VpUmt6esYbgIGExK/kbQXZIkmKw81L/Q5z+rBsjWp99WZgFKTUnnzG6/VgS
 F89e/v7TNGkEV6jqj2n1lZOJYomDNfUV10I8hii8j8vbhrAsK7PpIxX5IQXXumTkvDm2pXrt+5u
 C/Wh2uak/xIQEYFxq8zNprLaJpZRflyS6A0REZgq3nOo/ojCxeiFs9cwuxqEW3+BeyRDn38J8Sb
 cS1Bnd60ySIweDxxdlC8quCffirD3VkFy6Y8x0duIFyEF4JZpUy7PkDIyVqeza+i4bCCs874Ruc
 h5LRZjLJGwtaCeoDv2Qvp96hfWiKT193wgzlLXcxN0IMTu0xBws3R4hx1GmdxvYr2APYDeLwGIK
 +VYjemLGX+QTPHzUdv8lB83VMy3uuLFw4fRth7efaoVNb8hHc6vXpxurex0pKHIVmc5up6Eounl
 UXl/cANjF5CM3AA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

find_confirmed_client(), find_unconfirmed_client(), and their
by-name variants assert with lockdep that the caller holds
nn->client_lock. Lockdep checks the assertion only on a kernel
built with CONFIG_LOCKDEP, and only at call sites that run. Clang's
context analysis can check every call site at build time, but only
for a function annotated with __must_hold().

Add the annotation to each of the four helpers. Keep the lockdep
assertions, which still cover builds that do not run context
analysis.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 8484c41d4b96..f5bc70a563fc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -4208,6 +4208,7 @@ find_client_in_id_table(struct list_head *tbl, clientid_t *clid, bool sessions)
 
 static struct nfs4_client *
 find_confirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
+	__must_hold(&nn->client_lock)
 {
 	struct list_head *tbl = nn->conf_id_hashtbl;
 
@@ -4217,6 +4218,7 @@ find_confirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
 
 static struct nfs4_client *
 find_unconfirmed_client(clientid_t *clid, bool sessions, struct nfsd_net *nn)
+	__must_hold(&nn->client_lock)
 {
 	struct list_head *tbl = nn->unconf_id_hashtbl;
 
@@ -4231,6 +4233,7 @@ static bool clp_used_exchangeid(struct nfs4_client *clp)
 
 static struct nfs4_client *
 find_confirmed_client_by_name(struct xdr_netobj *name, struct nfsd_net *nn)
+	__must_hold(&nn->client_lock)
 {
 	lockdep_assert_held(&nn->client_lock);
 	return find_clp_in_name_tree(name, &nn->conf_name_tree);
@@ -4238,6 +4241,7 @@ find_confirmed_client_by_name(struct xdr_netobj *name, struct nfsd_net *nn)
 
 static struct nfs4_client *
 find_unconfirmed_client_by_name(struct xdr_netobj *name, struct nfsd_net *nn)
+	__must_hold(&nn->client_lock)
 {
 	lockdep_assert_held(&nn->client_lock);
 	return find_clp_in_name_tree(name, &nn->unconf_name_tree);

-- 
2.98.0

