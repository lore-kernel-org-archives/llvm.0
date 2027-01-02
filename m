Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914956;
	b=ImQ8VIEMScrpewPe9Z4+XniIT0gz5wB9dQuLtW/F0RwEgs7SW1TGY+RABgoUtYgYGMTz
	 z/TpBhJzs/vyj3OXiL3UNJnZtPmHPHeMMp1PtS2AJvOVjbhCsIM4tskiP4S96JZVEEMkY
	 u4WpBXrz+civbxjA7lR+61EgiQKM9SNggMDtIACRV/qjoUaR9dwTrhx/p12KSG80Z20km
	 YeWLuhh461BT6hEas1dUEcmjZaisSARApOGbrWRbwEzHU4JWlHI0vIEL/C1+UtyJHKLT6
	 Dl2UcDsJ7FL1A2vkIZqgema0SzgTlbRp6OuSHiCSqCDLGn93s/FpfA7wjes3Cp463MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914956;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cZi5h5f7q1iluR9SN6K7kmVHBfyc8gyA8AHlsNomlP0=;
	b=unSHfvFExcUKiFZGcBxT3NDud21RdQIcuFpkJZjPeX+9nHVAZA1E6hUERhN5pvyFT9lP
	 qaEoy1xRca5sBBDr6E19yaRywFwhEbSptMFPcbe3gs7E/gGfevw8fY30y6wC4LiIN//jf
	 XvfCeRHenKeDTMlt5yVtpHxA7zcu02injvsJnMbqustGkfUA6OMPHMb8sLoDJ+v9CeB5S
	 3iywKhaGVt+h5gU/U/ihqURTJ/WtQQ1fJp97T9LbCBLGQci4ECwL8kMQW0QZrpBZQ6+a5
	 Ww5ONTqVC/vOAoKhqo6dEtjYrHMZfHa8PixdvTLUEmdWa/teXWigHL6Fbht56y4jwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWAdyxPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA89606A31F;
	Sat,  2 Jan 2027 18:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWAdyxPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949CA1F000C4;
	Sat,  2 Jan 2027 18:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914956;
	bh=cZi5h5f7q1iluR9SN6K7kmVHBfyc8gyA8AHlsNomlP0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bWAdyxPzjws+x1c5SNOoCmZqqyhq00up1FXJ4e3PSjILbYktZ+mbH5zM5d30j/BOy
	 GOo3sKrmB/bgGqgXXRb5jAZrjepw7RI9ti8a+asLPFWrMXAv6P2m69Gz+Oh9ODBMmy
	 8/Yl9S903OelTlRGjc+jsSL70fkj88m39lhyT8yDINSq3PdUl37OfzdrbF6onNuOC2
	 qlsVuv4IEMXdcJTgdF7HYtbhWZAwnqodNPT/0tEdt4RmOV2iqb3Cnf9KXTzimkVMnX
	 szIC6kwQmnbxVhn0fuJeFEcMG6+4ltafjgbb+UUAZ/3Vcj1iCXL6HpiYsLUGsn2LD5
	 ZY1V5FcV6w5pg==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:35 -0500
Subject: [PATCH 16/27] NFSD: Pass the nfsd_net to helpers that need
 deleg_lock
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
Message-Id: <20270102-nfsd-must-hold-v1-16-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7480; i=cel@kernel.org;
 h=from:subject:message-id; bh=ix6Qw6FMvzOJnaIKcxC5zK6k/vDZsLezCxD3R0R5BJE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwN34xiYRxRlyNdgs0OKy63cN/lYnDcT0tH
 zTHLX6romCJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l87/EACzqSBcxaQcftO8f0TTZTF4dgLG5rrp64i6i5t62LuwoaJtwGsIIYadH5KLt6qPrkpQSfL
 q1ajV5na2brfewjZ+JePt5T2I7THlhv7vjpvBh9N/XHuQ7KLk3NwN22l++Mttqzv2ixCGzujYAy
 h53Mq4TalXw4EQ8JWniwpvduHRlfeIl2qfbGDYeunVV+8jx8CtQ+/JPH+WI3XZ2ibV0RB1n1A0c
 4ISE10G8KBjVh5mWDK2JkakvWsXegwKtdn771wSFjJ7DGJfwhmixwpjqxAxmWgKUF8h8RmlfMjM
 pEpC0qSjW6mczcd64af07XaHOR81mF81EQ4HYTEDmdDnxV2B9AKbEH3rMnEvX7FxGP5MxY+l9ss
 c/U/azdid5X9nuEGI75+0c8+olbuNxDLGxVeWtWWnSJXaCPEYnww3bD8HFNmbiaqx7d0kQn5uA/
 akBK3rmgc2wSpzopsqAfd5MYmFKtgZ3bSBuFfRkdX9Cy3fZ94eN98lA0zWlXoXC/adH7ZgbsqjC
 kDLnVWE/yd9r/evz3P2WTaDwlaAvhEaVU8WSFZjRHW5FfLPiBBILcCAPkgU7ZP2uZ81GmyXO2YT
 S/EmUcfy04l1v5t6rQYN1AXagpFMx5Vjv+J2NlAOjNAqozJUR/dizYtqTGK85SO6VwwrtjcxgHb
 sMNTJFb7nWlokhg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfs4_delegation_exists(), hash_delegation_locked(), and
unhash_delegation_locked() look up the nfsd_net with net_generic()
and then assert with lockdep that the caller holds nn->deleg_lock.
hash_delegation_locked() also asserts the cl_lock of an nfs4_client
it reaches through the delegation. Lockdep checks the assertion
only on a kernel built with CONFIG_LOCKDEP, and only at call sites
that run. Clang's context analysis can check every call site at
build time, but only for a function annotated with __must_hold().

A __must_hold() argument cannot name a local variable, and an
annotation that repeats the lookup does not work. Context analysis
compares lock expressions, and it cannot tell that the lookup
returns the nfsd_net or nfs4_client whose lock the caller took.

Pass the nfsd_net to all three helpers, and the nfs4_client to
hash_delegation_locked(). Annotate each helper with __must_hold()
for every lock it asserts.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 44 ++++++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 7a37a2aaef2d..91fca75a8b89 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1575,6 +1575,7 @@ static void destroy_unhashed_deleg(struct nfs4_delegation *dp)
 
 /**
  * nfs4_delegation_exists - Discover if this delegation already exists
+ * @nn:      a pointer to the nfsd_net that @clp belongs to
  * @clp:     a pointer to the nfs4_client we're granting a delegation to
  * @fp:      a pointer to the nfs4_file we're granting a delegation on
  *
@@ -1585,12 +1586,13 @@ static void destroy_unhashed_deleg(struct nfs4_delegation *dp)
  */
 
 static struct nfs4_delegation *
-nfs4_delegation_exists(struct nfs4_client *clp, struct nfs4_file *fp)
+nfs4_delegation_exists(struct nfsd_net *nn, struct nfs4_client *clp,
+		       struct nfs4_file *fp)
+	__must_hold(&nn->deleg_lock)
 	__must_hold(&fp->fi_lock)
 {
 	struct nfs4_delegation *searchdp = NULL;
 	struct nfs4_client *searchclp = NULL;
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
 
 	lockdep_assert_held(&nn->deleg_lock);
 	lockdep_assert_held(&fp->fi_lock);
@@ -1606,6 +1608,8 @@ nfs4_delegation_exists(struct nfs4_client *clp, struct nfs4_file *fp)
 
 /**
  * hash_delegation_locked - Add a delegation to the appropriate lists
+ * @nn:     a pointer to the nfsd_net that @clp belongs to
+ * @clp:    a pointer to the nfs4_client we're granting a delegation to
  * @dp:     a pointer to the nfs4_delegation we are adding.
  * @fp:     a pointer to the nfs4_file we're granting a delegation on
  *
@@ -1618,17 +1622,17 @@ nfs4_delegation_exists(struct nfs4_client *clp, struct nfs4_file *fp)
  */
 
 static int
-hash_delegation_locked(struct nfs4_delegation *dp, struct nfs4_file *fp)
+hash_delegation_locked(struct nfsd_net *nn, struct nfs4_client *clp,
+		       struct nfs4_delegation *dp, struct nfs4_file *fp)
+	__must_hold(&nn->deleg_lock)
+	__must_hold(&clp->cl_lock)
 	__must_hold(&fp->fi_lock)
 {
-	struct nfs4_client *clp = dp->dl_stid.sc_client;
-	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
-
 	lockdep_assert_held(&nn->deleg_lock);
 	lockdep_assert_held(&fp->fi_lock);
 	lockdep_assert_held(&clp->cl_lock);
 
-	if (nfs4_delegation_exists(clp, fp))
+	if (nfs4_delegation_exists(nn, clp, fp))
 		return -EEXIST;
 	refcount_inc(&dp->dl_stid.sc_count);
 	dp->dl_stid.sc_type = SC_TYPE_DELEG;
@@ -1644,11 +1648,11 @@ static bool delegation_hashed(struct nfs4_delegation *dp)
 }
 
 static bool
-unhash_delegation_locked(struct nfs4_delegation *dp, unsigned short statusmask)
+unhash_delegation_locked(struct nfsd_net *nn, struct nfs4_delegation *dp,
+			 unsigned short statusmask)
+	__must_hold(&nn->deleg_lock)
 {
 	struct nfs4_file *fp = dp->dl_stid.sc_file;
-	struct nfsd_net *nn = net_generic(dp->dl_stid.sc_client->net,
-					  nfsd_net_id);
 
 	lockdep_assert_held(&nn->deleg_lock);
 
@@ -1680,7 +1684,7 @@ static void destroy_delegation(struct nfs4_delegation *dp, bool may_wait)
 					  nfsd_net_id);
 
 	spin_lock(&nn->deleg_lock);
-	unhashed = unhash_delegation_locked(dp, SC_STATUS_CLOSED);
+	unhashed = unhash_delegation_locked(nn, dp, SC_STATUS_CLOSED);
 	spin_unlock(&nn->deleg_lock);
 	if (unhashed)
 		__destroy_unhashed_deleg(dp, may_wait);
@@ -2190,7 +2194,7 @@ static void revoke_one_stid(struct nfsd_net *nn, struct nfs4_client *clp,
 		refcount_inc(&stid->sc_count);
 		dp = delegstateid(stid);
 		spin_lock(&nn->deleg_lock);
-		if (!unhash_delegation_locked(dp, SC_STATUS_ADMIN_REVOKED))
+		if (!unhash_delegation_locked(nn, dp, SC_STATUS_ADMIN_REVOKED))
 			dp = NULL;
 		spin_unlock(&nn->deleg_lock);
 		if (dp)
@@ -2977,7 +2981,7 @@ __destroy_client(struct nfs4_client *clp)
 	spin_lock(&nn->deleg_lock);
 	while (!list_empty(&clp->cl_delegations)) {
 		dp = list_entry(clp->cl_delegations.next, struct nfs4_delegation, dl_perclnt);
-		unhash_delegation_locked(dp, SC_STATUS_CLOSED);
+		unhash_delegation_locked(nn, dp, SC_STATUS_CLOSED);
 		list_add(&dp->dl_recall_lru, &reaplist);
 	}
 	spin_unlock(&nn->deleg_lock);
@@ -7303,7 +7307,7 @@ nfs4_set_delegation(struct nfsd4_open *open,
 
 	spin_lock(&nn->deleg_lock);
 	spin_lock(&fp->fi_lock);
-	held = nfs4_delegation_exists(clp, fp);
+	held = nfs4_delegation_exists(nn, clp, fp);
 	if (held) {
 		*held_type = held->dl_type;
 		status = -EEXIST;
@@ -7408,9 +7412,9 @@ nfs4_set_delegation(struct nfsd4_open *open,
 	if (fp->fi_had_conflict)
 		status = -EAGAIN;
 	else
-		status = hash_delegation_locked(dp, fp);
+		status = hash_delegation_locked(nn, clp, dp, fp);
 	if (status == -EEXIST) {
-		held = nfs4_delegation_exists(clp, fp);
+		held = nfs4_delegation_exists(nn, clp, fp);
 		*held_type = held->dl_type;
 	}
 	spin_unlock(&fp->fi_lock);
@@ -8229,7 +8233,7 @@ nfs4_laundromat(struct nfsd_net *nn)
 		atomic_inc(&clp->cl_rpc_users);
 		spin_unlock(&nn->client_lock);
 		refcount_inc(&dp->dl_stid.sc_count);
-		unhash_delegation_locked(dp, SC_STATUS_REVOKED);
+		unhash_delegation_locked(nn, dp, SC_STATUS_REVOKED);
 		list_add(&dp->dl_recall_lru, &reaplist);
 	}
 	spin_unlock(&nn->deleg_lock);
@@ -10634,7 +10638,7 @@ nfs4_state_shutdown_net(struct net *net)
 	spin_lock(&nn->deleg_lock);
 	list_for_each_safe(pos, next, &nn->del_recall_lru) {
 		dp = list_entry (pos, struct nfs4_delegation, dl_recall_lru);
-		unhash_delegation_locked(dp, SC_STATUS_CLOSED);
+		unhash_delegation_locked(nn, dp, SC_STATUS_CLOSED);
 		list_add(&dp->dl_recall_lru, &reaplist);
 	}
 	spin_unlock(&nn->deleg_lock);
@@ -11155,7 +11159,7 @@ nfsd_get_dir_deleg(struct nfsd4_compound_state *cstate,
 	spin_lock(&nn->deleg_lock);
 	spin_lock(&fp->fi_lock);
 	/* existing delegation? */
-	if (nfs4_delegation_exists(clp, fp)) {
+	if (nfs4_delegation_exists(nn, clp, fp)) {
 		status = -EEXIST;
 	} else if (!rcu_dereference_protected(fp->fi_deleg_file,
 					      lockdep_is_held(&fp->fi_lock))) {
@@ -11211,7 +11215,7 @@ nfsd_get_dir_deleg(struct nfsd4_compound_state *cstate,
 	spin_lock(&nn->deleg_lock);
 	spin_lock(&clp->cl_lock);
 	spin_lock(&fp->fi_lock);
-	status = hash_delegation_locked(dp, fp);
+	status = hash_delegation_locked(nn, clp, dp, fp);
 	spin_unlock(&fp->fi_lock);
 	spin_unlock(&clp->cl_lock);
 	spin_unlock(&nn->deleg_lock);

-- 
2.98.0

