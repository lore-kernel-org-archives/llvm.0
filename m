Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914954;
	b=ZVbKZF7G6Ax546IZRgliWl7Oif2LiBIjg9sM5AUJAyUbRLQjLHYgXi4uyZu6uN2r05fz
	 417cGiKpUtFtKnJMb4LMMCU7JR8DRn28sE7tvQn2BbEIZZbaBgVlbUX3Q3vAx+VTSCVNV
	 PXmHAcHskMAbr/oMxWF0eMg0L693mRAiwJyAPHrMqrL8jk4fiNt4IS8oJCASRd0XKqnGH
	 mQ8sLpPyDSukVVyGSX8gEgHR5AXWA2Vik50SjNvoYWacH8cnjjeAA1IaiGJXjJ68YPaWX
	 IeybIzAQVZbQjqIDWPN+vTy0AXSkNRyK/ZfRhYIlZFGJy+fO1Jj4PSSCqlH4v5nJc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914954;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RUynaBG3EUYnUrP52O0LyVNfxGSYA0uRs2k+dvAjYgQ=;
	b=cPSLeeJSocMYXlwDe5hAe0/Dt4sfkItjd+5dp6W9aV0WVqV14xxNdjq/rn+22ZVutNG3
	 ZMC48v0NJbCMuLatEGJpCBsYNgDD0Zd23aGNr5GJ72aMexyHVC5HRJTlNoGQQpppn/cnQ
	 q/6n82XifmFSl6acghgxxA5omjvdvdlwzIsYGrZ6O7wQw4Hgdm0hYuityQnKM33rpL/Q5
	 gnLXPGdTm8l7oWOJVwY5CD2Cy4cacp5BAJeXfLVgyXn3RxVNpPy7A+hZf9+66iKjY/aMb
	 PPHXLkJPmuYNL149vTSnNVFny2Klll9quanwLvq0hbrj3woNBfehkAPr3uiw4Vielvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXonxESb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2CE606A31F;
	Sat,  2 Jan 2027 18:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXonxESb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535011F000D1;
	Sat,  2 Jan 2027 18:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914954;
	bh=RUynaBG3EUYnUrP52O0LyVNfxGSYA0uRs2k+dvAjYgQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iXonxESbDg6ljZ3HQ7VB2t2BIrtKqkwlaWs70yrRoXAz30y8b0HSzCbi6rC4qDJ1M
	 kjNQLlraYZ7rIbqU1Dw1Jek883ZfCk5KDSoTANZpQlXoKXhkFBnAibZ6bK1igDicOr
	 pniiLHeq86FRNzM+ONeu7umU+KqluiL3gS3syjObho0DYXLjkPkmLDuRhgepupArfW
	 FsbzdxIx83Vve31irJEI+cLGiIX5FWuYGrvoRHQHlguRAWqITNwSB98Bsq/l9sZaZP
	 DvLwj4Kba4rYDMi5+jc39M/ykC5dmImjVR1evJFFyN5f0cGZ5FVuB9Q46I2dGY66A9
	 wdyJkNkGFN9EA==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:33 -0500
Subject: [PATCH 14/27] NFSD: Pass the nfsd_net to helpers that need
 client_lock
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
Message-Id: <20270102-nfsd-must-hold-v1-14-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=17730; i=cel@kernel.org;
 h=from:subject:message-id; bh=F4Iy6HH6vwG3LCgZ/dxT/wdvZSU46alWd5qiviHe0R0=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwNa+G9tXx4mPQR29hTo5fuBi0w7Bl9PmNl
 hphYYXVlSqJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l5NEEAC8RYWr6WKx3odQeqquwy5hqNxzom59abS32xsCw2JPBzvq1QUnk3Sopc5/TJkKn8XbWoi
 7hJUYu7zYlrKSEfaJA0xXasli9u/DMTL5Y75FRX+GN7h33Xx8AoEy5shBrxk8KcC59q/hV9DGcE
 FvbcIgQhJj/09VBezzNdIfsAPByGZEFVVMoxIzQ8zqTUxEk4hPh5Nz5P5tBqI2FMp2KBF3T6Xu+
 Kq7lKtoAz0mA8WCwHo0mopeP8t+ScF42KvSGOK7DJ7n7Ad1PMXiTSmXLRgQVTrltCP+AHJ+ezpw
 Dhm55D8QCWddUUUs94Qa6EBLje/wOnrdHPSYqDPJrRyfNkW5dPF4ZLbD1CWsywnASjzqtkduGdl
 JJcDjJ/TZi1G5NKiZ6pfrBj30VhrGPU9AEBgZ0eqrRlSEV5nTYKe01/wAyv3CBa7GzPMCy4PH2Z
 XBWMr+AXKuIxb4uWIcMqju248R1lkB8dLRnRLENvvkpIIj1hAYTyrtiOv/taOtFMZ8Y1R4kDxss
 +Lu1EOhem2rjekCeGnuhKBUKfGWvXfoVwJLTQMQYxnkvSjy7oUtMbr5aXLyzzk2t9RotBk7AVUu
 AY6q02q5rLE7RiTEYbzp+wx4tgizx1mLi1xT/6VNAofHGU1OD2lwmhhOS4lWF6t32dsM3MBCygi
 DAuVI146XP9Ts8Q==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The helpers in nfs4state.c that put a client reference, unhash a
client or a session, or move a client between the confirmed and
unconfirmed tables look up the nfsd_net with net_generic() and then
assert with lockdep that the caller holds nn->client_lock. Lockdep
checks the assertion only on a kernel built with CONFIG_LOCKDEP,
and only at call sites that run. Clang's context analysis can check
every call site at build time, but only for a function annotated
with __must_hold().

A __must_hold() argument cannot name the local nn. An annotation
that repeats the net_generic() lookup does not work either. Context
analysis compares lock expressions, and it cannot tell that the
lookup returns the nfsd_net whose client_lock the caller took.

Pass the nfsd_net to each helper, and annotate the helper with
__must_hold(&nn->client_lock). nfsd4_get_session_locked(),
find_in_sessionid_hashtbl(), and mark_client_expired_locked() call
these helpers without asserting the lock themselves, so they get
the same parameter and annotation. nfsd4_assign_sessionid_locked()
keeps its struct net argument for the KUnit tests and gains a
lockdep assertion instead.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 138 +++++++++++++++++++++++++++-------------------------
 1 file changed, 72 insertions(+), 66 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 9bdac2fcb7f5..dfe9cfab91f0 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -177,10 +177,9 @@ static void nfsd4_dec_courtesy_client_count(struct nfsd_net *nn,
 		atomic_add_unless(&nn->nfsd_courtesy_clients, -1, 0);
 }
 
-static __be32 get_client_locked(struct nfs4_client *clp)
+static __be32 get_client_locked(struct nfsd_net *nn, struct nfs4_client *clp)
+	__must_hold(&nn->client_lock)
 {
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
-
 	lockdep_assert_held(&nn->client_lock);
 
 	if (is_client_expired(clp))
@@ -226,10 +225,10 @@ static void __put_client_locked(struct nfs4_client *clp, bool renew)
 		renew_client_locked(clp);
 }
 
-static void put_client_renew_locked(struct nfs4_client *clp)
+static void put_client_renew_locked(struct nfsd_net *nn,
+				    struct nfs4_client *clp)
+	__must_hold(&nn->client_lock)
 {
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
-
 	lockdep_assert_held(&nn->client_lock);
 
 	if (atomic_dec_and_test(&clp->cl_rpc_users))
@@ -246,10 +245,10 @@ static void put_client_renew(struct nfs4_client *clp)
 	spin_unlock(&nn->client_lock);
 }
 
-static void put_client_no_renew_locked(struct nfs4_client *clp)
+static void put_client_no_renew_locked(struct nfsd_net *nn,
+				       struct nfs4_client *clp)
+	__must_hold(&nn->client_lock)
 {
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
-
 	lockdep_assert_held(&nn->client_lock);
 
 	if (atomic_dec_and_test(&clp->cl_rpc_users))
@@ -266,29 +265,32 @@ static void put_client_no_renew(struct nfs4_client *clp)
 	spin_unlock(&nn->client_lock);
 }
 
-static __be32 nfsd4_get_session_locked(struct nfsd4_session *ses)
+static __be32 nfsd4_get_session_locked(struct nfsd_net *nn,
+				       struct nfsd4_session *ses)
+	__must_hold(&nn->client_lock)
 {
 	__be32 status;
 
 	if (is_session_dead(ses))
 		return nfserr_badsession;
-	status = get_client_locked(ses->se_client);
+	status = get_client_locked(nn, ses->se_client);
 	if (status)
 		return status;
 	atomic_inc(&ses->se_ref);
 	return nfs_ok;
 }
 
-static void nfsd4_put_session_locked(struct nfsd4_session *ses)
+static void nfsd4_put_session_locked(struct nfsd_net *nn,
+				     struct nfsd4_session *ses)
+	__must_hold(&nn->client_lock)
 {
 	struct nfs4_client *clp = ses->se_client;
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 
 	lockdep_assert_held(&nn->client_lock);
 
 	if (atomic_dec_and_test(&ses->se_ref) && is_session_dead(ses))
 		free_session(ses);
-	put_client_renew_locked(clp);
+	put_client_renew_locked(nn, clp);
 }
 
 static void nfsd4_put_session(struct nfsd4_session *ses)
@@ -297,7 +299,7 @@ static void nfsd4_put_session(struct nfsd4_session *ses)
 	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 
 	spin_lock(&nn->client_lock);
-	nfsd4_put_session_locked(ses);
+	nfsd4_put_session_locked(nn, ses);
 	spin_unlock(&nn->client_lock);
 }
 
@@ -2269,7 +2271,7 @@ void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
 					 */
 					nn->nfs40_last_revoke =
 						ktime_get_boottime_seconds();
-				put_client_no_renew_locked(clp);
+				put_client_no_renew_locked(nn, clp);
 				goto retry;
 			}
 		}
@@ -2347,7 +2349,7 @@ void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
 				if (clp->cl_minorversion == 0)
 					nn->nfs40_last_revoke =
 						ktime_get_boottime_seconds();
-				put_client_no_renew_locked(clp);
+				put_client_no_renew_locked(nn, clp);
 				goto retry;
 			}
 		}
@@ -2662,11 +2664,12 @@ static void init_session(struct svc_rqst *rqstp, struct nfsd4_session *new,
 
 /* caller must hold client_lock */
 static struct nfsd4_session *
-__find_in_sessionid_hashtbl(struct nfs4_sessionid *sessionid, struct net *net)
+__find_in_sessionid_hashtbl(struct nfs4_sessionid *sessionid,
+			    struct nfsd_net *nn)
+	__must_hold(&nn->client_lock)
 {
 	struct nfsd4_session *elem;
 	int idx;
-	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 
 	lockdep_assert_held(&nn->client_lock);
 
@@ -2691,14 +2694,17 @@ VISIBLE_IF_KUNIT __be32 nfsd4_assign_sessionid_locked(struct net *net,
 {
 	struct nfs4_sessionid candidate __aligned(4);
 	struct nfsd4_sessionid *sid = (struct nfsd4_sessionid *)candidate.data;
+	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 	int i;
 
+	lockdep_assert_held(&nn->client_lock);
+
 	sid->clientid = *clid;
 	for (i = 0; i < NFSD4_RANDOM_RETRIES; i++) {
 		u64 value = nfsd4_get_random_u64();
 
 		nfsd4_sessionid_set_rand(sid, value);
-		if (!__find_in_sessionid_hashtbl(&candidate, net)) {
+		if (!__find_in_sessionid_hashtbl(&candidate, nn)) {
 			*rand = value;
 			return nfs_ok;
 		}
@@ -2710,16 +2716,17 @@ VISIBLE_IF_KUNIT __be32 nfsd4_assign_sessionid_locked(struct net *net,
 EXPORT_SYMBOL_IF_KUNIT(nfsd4_assign_sessionid_locked);
 
 static struct nfsd4_session *
-find_in_sessionid_hashtbl(struct nfs4_sessionid *sessionid, struct net *net,
-		__be32 *ret)
+find_in_sessionid_hashtbl(struct nfs4_sessionid *sessionid,
+			  struct nfsd_net *nn, __be32 *ret)
+	__must_hold(&nn->client_lock)
 {
 	struct nfsd4_session *session;
 	__be32 status = nfserr_badsession;
 
-	session = __find_in_sessionid_hashtbl(sessionid, net);
+	session = __find_in_sessionid_hashtbl(sessionid, nn);
 	if (!session)
 		goto out;
-	status = nfsd4_get_session_locked(session);
+	status = nfsd4_get_session_locked(nn, session);
 	if (status)
 		session = NULL;
 out:
@@ -2729,11 +2736,9 @@ find_in_sessionid_hashtbl(struct nfs4_sessionid *sessionid, struct net *net,
 
 /* caller must hold client_lock */
 static void
-unhash_session(struct nfsd4_session *ses)
+unhash_session(struct nfsd_net *nn, struct nfsd4_session *ses)
+	__must_hold(&nn->client_lock)
 {
-	struct nfs4_client *clp = ses->se_client;
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
-
 	lockdep_assert_held(&nn->client_lock);
 
 	list_del(&ses->se_hash);
@@ -2913,9 +2918,9 @@ free_client(struct nfs4_client *clp)
 
 /* must be called under the client_lock */
 static void
-unhash_client_locked(struct nfs4_client *clp)
+unhash_client_locked(struct nfsd_net *nn, struct nfs4_client *clp)
+	__must_hold(&nn->client_lock)
 {
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 	struct nfsd4_session *ses;
 
 	lockdep_assert_held(&nn->client_lock);
@@ -2943,11 +2948,13 @@ unhash_client(struct nfs4_client *clp)
 	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 
 	spin_lock(&nn->client_lock);
-	unhash_client_locked(clp);
+	unhash_client_locked(nn, clp);
 	spin_unlock(&nn->client_lock);
 }
 
-static __be32 mark_client_expired_locked(struct nfs4_client *clp)
+static __be32 mark_client_expired_locked(struct nfsd_net *nn,
+					 struct nfs4_client *clp)
+	__must_hold(&nn->client_lock)
 {
 	int users = atomic_read(&clp->cl_rpc_users);
 
@@ -2955,7 +2962,7 @@ static __be32 mark_client_expired_locked(struct nfs4_client *clp)
 
 	if (users)
 		return nfserr_jukebox;
-	unhash_client_locked(clp);
+	unhash_client_locked(nn, clp);
 	return nfs_ok;
 }
 
@@ -3730,7 +3737,7 @@ static bool force_expire_client(struct nfs4_client *clp)
 	/* cl_lru is not empty while an unhashed client waits on a reaplist. */
 	already_expired = list_empty(&clp->cl_idhash);
 	if (!already_expired)
-		unhash_client_locked(clp);
+		unhash_client_locked(nn, clp);
 	spin_unlock(&nn->client_lock);
 	if (!already_expired)
 		expire_client(clp);
@@ -4173,10 +4180,10 @@ find_clp_in_name_tree(struct xdr_netobj *name, struct rb_root *root)
 }
 
 static void
-add_to_unconfirmed(struct nfs4_client *clp)
+add_to_unconfirmed(struct nfsd_net *nn, struct nfs4_client *clp)
+	__must_hold(&nn->client_lock)
 {
 	unsigned int idhashval;
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 
 	lockdep_assert_held(&nn->client_lock);
 
@@ -4188,10 +4195,10 @@ add_to_unconfirmed(struct nfs4_client *clp)
 }
 
 static void
-move_to_confirmed(struct nfs4_client *clp)
+move_to_confirmed(struct nfsd_net *nn, struct nfs4_client *clp)
+	__must_hold(&nn->client_lock)
 {
 	unsigned int idhashval = clientid_hashval(clp->cl_clientid.cl_id);
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 
 	lockdep_assert_held(&nn->client_lock);
 
@@ -4603,14 +4610,14 @@ nfsd4_exchange_id(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 
 	unconf = find_unconfirmed_client_by_name(&exid->clname, nn);
 	if (unconf) /* case 4, possible retry or client restart */
-		unhash_client_locked(unconf);
+		unhash_client_locked(nn, unconf);
 
 	/* case 1, new owner ID */
 	fresh = true;
 
 out_new:
 	if (conf) {
-		status = mark_client_expired_locked(conf);
+		status = mark_client_expired_locked(nn, conf);
 		if (status)
 			goto out;
 		trace_nfsd_clid_replaced(&conf->cl_clientid);
@@ -4622,7 +4629,7 @@ nfsd4_exchange_id(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	/* Contrived initial CREATE_SESSION response */
 	new->cl_cs_slot.sl_status = nfserr_seq_misordered;
 
-	add_to_unconfirmed(new);
+	add_to_unconfirmed(nn, new);
 	if (fresh)
 		trace_nfsd_clid_fresh(new);
 	swap(new, conf);
@@ -4903,12 +4910,12 @@ nfsd4_create_session(struct svc_rqst *rqstp,
 			goto out_cache_error;
 		old = find_confirmed_client_by_name(&unconf->cl_name, nn);
 		if (old) {
-			status = mark_client_expired_locked(old);
+			status = mark_client_expired_locked(nn, old);
 			if (status)
 				goto out_expired_error;
 			trace_nfsd_clid_replaced(&old->cl_clientid);
 		}
-		move_to_confirmed(unconf);
+		move_to_confirmed(nn, unconf);
 		conf = unconf;
 	}
 
@@ -4922,7 +4929,7 @@ nfsd4_create_session(struct svc_rqst *rqstp,
 	cr_ses->back_channel.maxreqs = new->se_cb_highest_slot + 1;
 
 	init_session(rqstp, new, conf, cr_ses, sessionid_rand);
-	nfsd4_get_session_locked(new);
+	nfsd4_get_session_locked(nn, new);
 
 	memcpy(cr_ses->sessionid.data, new->se_sessionid.data,
 	       NFS4_MAX_SESSIONID_LEN);
@@ -5052,7 +5059,7 @@ __be32 nfsd4_bind_conn_to_session(struct svc_rqst *rqstp,
 	if (!nfsd4_last_compound_op(rqstp))
 		return nfserr_not_only_op;
 	spin_lock(&nn->client_lock);
-	session = find_in_sessionid_hashtbl(&bcts->sessionid, net, &status);
+	session = find_in_sessionid_hashtbl(&bcts->sessionid, nn, &status);
 	spin_unlock(&nn->client_lock);
 	if (!session)
 		goto out_no_session;
@@ -5107,7 +5114,7 @@ nfsd4_destroy_session(struct svc_rqst *r, struct nfsd4_compound_state *cstate,
 	}
 	dump_sessionid(__func__, sessionid);
 	spin_lock(&nn->client_lock);
-	ses = find_in_sessionid_hashtbl(sessionid, net, &status);
+	ses = find_in_sessionid_hashtbl(sessionid, nn, &status);
 	if (!ses)
 		goto out_client_lock;
 	status = nfserr_wrong_cred;
@@ -5116,7 +5123,7 @@ nfsd4_destroy_session(struct svc_rqst *r, struct nfsd4_compound_state *cstate,
 	status = mark_session_dead_locked(ses, 1 + ref_held_by_me);
 	if (status)
 		goto out_put_session;
-	unhash_session(ses);
+	unhash_session(nn, ses);
 	spin_unlock(&nn->client_lock);
 
 	nfsd4_probe_callback_sync(ses->se_client);
@@ -5124,7 +5131,7 @@ nfsd4_destroy_session(struct svc_rqst *r, struct nfsd4_compound_state *cstate,
 	spin_lock(&nn->client_lock);
 	status = nfs_ok;
 out_put_session:
-	nfsd4_put_session_locked(ses);
+	nfsd4_put_session_locked(nn, ses);
 out_client_lock:
 	spin_unlock(&nn->client_lock);
 out:
@@ -5266,7 +5273,7 @@ nfsd4_sequence(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		return nfserr_jukebox;
 
 	spin_lock(&nn->client_lock);
-	session = find_in_sessionid_hashtbl(&seq->sessionid, net, &status);
+	session = find_in_sessionid_hashtbl(&seq->sessionid, nn, &status);
 	if (!session)
 		goto out_no_session;
 	clp = session->se_client;
@@ -5406,7 +5413,7 @@ nfsd4_sequence(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	spin_unlock(&nn->client_lock);
 	return status;
 out_put_session:
-	nfsd4_put_session_locked(session);
+	nfsd4_put_session_locked(nn, session);
 	goto out_no_session;
 }
 
@@ -5465,14 +5472,14 @@ nfsd4_destroy_clientid(struct svc_rqst *rqstp,
 	}
 	if (conf) {
 		/* Unhashes conf; expire_client() must follow */
-		status = mark_client_expired_locked(conf);
+		status = mark_client_expired_locked(nn, conf);
 		if (status) {
 			clp = NULL;
 			goto out;
 		}
 	}
 	trace_nfsd_clid_destroyed(&clp->cl_clientid);
-	unhash_client_locked(clp);
+	unhash_client_locked(nn, clp);
 out:
 	spin_unlock(&nn->client_lock);
 	if (clp)
@@ -5552,7 +5559,7 @@ nfsd4_setclientid(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	unconf = find_unconfirmed_client_by_name(&clname, nn);
 	if (unconf)
-		unhash_client_locked(unconf);
+		unhash_client_locked(nn, unconf);
 	if (conf) {
 		if (same_verf(&conf->cl_verifier, &clverifier)) {
 			copy_clid(new, conf);
@@ -5562,7 +5569,7 @@ nfsd4_setclientid(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 						      &clverifier);
 	}
 	new->cl_minorversion = 0;
-	add_to_unconfirmed(new);
+	add_to_unconfirmed(nn, new);
 	gen_callback(new, setclid, rqstp);
 	if (!conf)
 		trace_nfsd_clid_fresh(new);
@@ -5627,9 +5634,9 @@ nfsd4_setclientid_confirm(struct svc_rqst *rqstp,
 	}
 	status = nfs_ok;
 	if (conf) {
-		if (get_client_locked(conf) == nfs_ok) {
+		if (get_client_locked(nn, conf) == nfs_ok) {
 			old = unconf;
-			unhash_client_locked(old);
+			unhash_client_locked(nn, old);
 			nfsd4_change_callback(conf, &unconf->cl_cb_conn);
 		} else {
 			conf = NULL;
@@ -5646,19 +5653,19 @@ nfsd4_setclientid_confirm(struct svc_rqst *rqstp,
 				old = NULL;
 				goto out;
 			}
-			status = mark_client_expired_locked(old);
+			status = mark_client_expired_locked(nn, old);
 			if (status) {
 				old = NULL;
 				goto out;
 			}
 			trace_nfsd_clid_replaced(&old->cl_clientid);
 		}
-		status = get_client_locked(unconf);
+		status = get_client_locked(nn, unconf);
 		if (status != nfs_ok) {
 			old = NULL;
 			goto out;
 		}
-		move_to_confirmed(unconf);
+		move_to_confirmed(nn, unconf);
 		conf = unconf;
 	}
 	spin_unlock(&nn->client_lock);
@@ -5666,7 +5673,7 @@ nfsd4_setclientid_confirm(struct svc_rqst *rqstp,
 		fsnotify_dentry(conf->cl_nfsd_info_dentry, FS_MODIFY);
 	nfsd4_probe_callback(conf);
 	spin_lock(&nn->client_lock);
-	put_client_renew_locked(conf);
+	put_client_renew_locked(nn, conf);
 out:
 	spin_unlock(&nn->client_lock);
 	if (old)
@@ -6458,8 +6465,7 @@ static bool nfsd4_recall_grant_retired(struct nfs4_delegation *dp)
 	 * that compound is encoded.
 	 */
 	spin_lock(&nn->client_lock);
-	ses = __find_in_sessionid_hashtbl((struct nfs4_sessionid *)&sid,
-					  clp->net);
+	ses = __find_in_sessionid_hashtbl((struct nfs4_sessionid *)&sid, nn);
 	slot = ses ? xa_load(&ses->se_slots, dp->dl_recall_grant.slotid) : NULL;
 	if (slot)
 		retired = slot->sl_seqid != dp->dl_recall_grant.seqid;
@@ -8076,7 +8082,7 @@ nfs4_get_client_reaplist(struct nfsd_net *nn, struct list_head *reaplist,
 			if (reapcnt >= maxreap)
 				continue;
 exp_client:
-		if (!mark_client_expired_locked(clp)) {
+		if (!mark_client_expired_locked(nn, clp)) {
 			list_add(&clp->cl_lru, reaplist);
 			reapcnt++;
 		}
@@ -8102,7 +8108,7 @@ nfs4_get_courtesy_client_reaplist(struct nfsd_net *nn,
 			break;
 		if (reapcnt >= maxreap)
 			break;
-		if (!mark_client_expired_locked(clp)) {
+		if (!mark_client_expired_locked(nn, clp)) {
 			list_add(&clp->cl_lru, reaplist);
 			reapcnt++;
 		}
@@ -8160,7 +8166,7 @@ static void nfs40_clean_admin_revoked(struct nfsd_net *nn,
 				nfsd4_drop_revoked_stid(stid);
 				nfs4_put_stid(stid);
 				spin_lock(&nn->client_lock);
-				put_client_no_renew_locked(clp);
+				put_client_no_renew_locked(nn, clp);
 				goto retry;
 			}
 		spin_unlock(&clp->cl_lock);
@@ -8253,7 +8259,7 @@ nfs4_laundromat(struct nfsd_net *nn)
 		spin_unlock(&nn->client_lock);
 		nfs4_put_stid(&stp->st_stid);
 		spin_lock(&nn->client_lock);
-		put_client_no_renew_locked(clp);
+		put_client_no_renew_locked(nn, clp);
 	}
 	spin_unlock(&nn->client_lock);
 

-- 
2.98.0

