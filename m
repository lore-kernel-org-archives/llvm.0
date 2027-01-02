Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914953;
	b=LDqqQON8Zkra1Ql3cf6fOV3tDnUDLhOsPdzM6916ikw1kflHTqBbvY59C9vffMbTgSEl
	 WO4Fy95+eyv+/IfJOecAkFfMofN25qjXJ1ej7BYnQ6N3THqxZShOxADI2WIZk/tIwuE68
	 B5sxdmOIi3Gl182EJdAHRHx8VBfi8ojbaxO9waL2GFz8ICfDkuLF2mgwPyZf/E90CRNPo
	 VW1O7JJ7GdBGlxV4NzgwH11wuj9e+Mh3oAWxXZeBz9nj3KpkR/xzhTms1wB1BIn4eDhxV
	 /WM2o2WI+du9B7TbTguUpfakPJPsp0dfjHNZEfIa+U+eBQK6NSCk9NDm2VFGF4UpQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914953;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0AJYzRZGO47R2p0bfDznpD0ikLtlK+mhWseO/Ia67s8=;
	b=xe3jY9NUaFacnCHKxAiTxHBpQ1rqz5pA2RhQXxd/43rhW1BOWJpvZMlOgYHc089mcbs+
	 YYAoKsG696UB3h1+ZILPeAvnDqQ/aFHvQPueiJxJ6fOW2uG3RLFOZUTQsr38aYi+9wpob
	 qAr2YREHvjucpCEEwqRHtyx8Y9i8pwzrgYtXxPhb+L+ugaArizPSCcAcNNkQ2SOr3T6El
	 oi5CQvJIXPaAPKVz6c3dSZpNh934KU3yQqcT5v/HjEe27/J/rncL14VT8mI3wXW4kuxj/
	 15BS99NYyTk+ELUXl5BPNgmYZVlUQgejhZVdQY2jw7czXmJGuvppafiyIpHBnsC8Ifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHAc380I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEE6606A31F;
	Sat,  2 Jan 2027 18:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHAc380I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235211F000D0;
	Sat,  2 Jan 2027 18:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914953;
	bh=0AJYzRZGO47R2p0bfDznpD0ikLtlK+mhWseO/Ia67s8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DHAc380IsIohgCUIGSrN+EP42UZxuZdmvOZCjIaS9iIvSBCtvDqqqzKraYEFYsKd5
	 4z6FJZOPmb7yrjt6awSJeYzyH1ZPphrA+nJ2O87VCemyAMHWIjFHZ1Fdsvb8OJNohw
	 cM038CCfdI+ptRtANd0Lc5HV9ESxwxVn96nZQUAYbTBLSKiSWGCRznIaQbKSukphmJ
	 O2ZLA05p7zKyO+/3d9vWHSxZvfhywYyGBiW0PzoHpNAkKHFCrg63qWgITOg1c51rKa
	 FyJH7M5HXzW6VOYt2eKvH+TNczt4n2zXTIQ0dgkxQWJf1c0iiNlIMAAag42n4n4g2M
	 jN6x+rna1D5Pg==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:32 -0500
Subject: [PATCH 13/27] NFSD: Pass the nfs4_client to helpers that need its
 cl_lock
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
Message-Id: <20270102-nfsd-must-hold-v1-13-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11868; i=cel@kernel.org;
 h=from:subject:message-id; bh=C76WROZCbXIiyGj/HvZcs1neNOFPfAkTI8ZGSHgzImo=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwgu0og5OkQ9X+GfjA3HpNkEe743hkw6gxS
 2tMuS/bffKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l6HjD/9qNZdBH+KjKA0kA1rgTj6z56jQ8UHUjoon8OVqnwoPAOXeBKY3tfnyv2XIbiA8Qe/b0Cz
 1eNoGFLOquifxDkQ2UVnwvNzHZJg0TWmn2MBBiKjVZ4xbH0555Uop7ed+6uGK7B6n16gmZ+qwQi
 lr/RrcRSLYd04A3ixG2XHeHLYpadQQ9sD7qXZEXbQBolk59vGdLiYj7XmkbWIVJrOE7BNRMs+W1
 uQiJMkQdqi8u3XvND3/9caIuimyS2AZHI6L5m58wbtI9Ver3M/tbjp5DbqkEEH/Hhdxbl3MJ2Je
 wCzekqAl07GrfJ+F/+V5xmn/iD7+HbxQ1EW5E3/aNGGEndwxlMssjniTqOhx8eU6i3fa5bVz5tk
 o3X0p4PuFqSryy1qaxnrJOHCzGdNu6ZOCx0VnVPAmVOThzqRsr5ps09daEmyLzNCht0cQLoDKyc
 KLmplKM/LPVOb4TdqEWitHQCuO0npMYfiwSUlre/h49XFHsUACVwmlYXzCBIJ8aDa38MpgcQuer
 T2iQ0adKaPBVauvVj1RY/Vu8f6FC380HQ+C8E268guonNQ/Pxomy2VMo+YNlOjfyauM0qjLwOMC
 IhBFBuR8GJh9+r7RqMfgajYnXdIg6xm35oG7PVhtSBuzrDWg6qwSdwK/eebCzRFbN+IX83xpWgB
 Ldwo0ANJs6YS1Og==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The helpers in nfs4state.c that unhash or look up an open stateid,
a lock stateid, or a stateowner assert with lockdep that the caller
holds the cl_lock of the owning nfs4_client. Lockdep checks the
assertion only on a kernel built with CONFIG_LOCKDEP, and only at
call sites that run. Clang's context analysis can check every call
site at build time, but only for a function annotated with
__must_hold().

These helpers reach the nfs4_client through the stateid or the
stateowner, and an annotation written the same way does not work.
Context analysis compares lock expressions. It cannot tell that
stp->st_stid.sc_client->cl_lock is the clp->cl_lock the caller
took, so it warns at every call site.

Pass the nfs4_client to each helper, and annotate the helper with
__must_hold(&clp->cl_lock). The so_unhash callbacks receive only
the stateowner, so annotate them through so_client.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 113 +++++++++++++++++++++++++++++-----------------------
 1 file changed, 64 insertions(+), 49 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 25bb41fb439b..9bdac2fcb7f5 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1857,11 +1857,13 @@ nfs4_ol_stateid_unhashed(const struct nfs4_ol_stateid *stp)
 	return list_empty(&stp->st_perfile);
 }
 
-static bool unhash_ol_stateid(struct nfs4_ol_stateid *stp)
+static bool unhash_ol_stateid(struct nfs4_client *clp,
+			      struct nfs4_ol_stateid *stp)
+	__must_hold(&clp->cl_lock)
 {
 	struct nfs4_file *fp = stp->st_stid.sc_file;
 
-	lockdep_assert_held(&stp->st_stateowner->so_client->cl_lock);
+	lockdep_assert_held(&clp->cl_lock);
 
 	if (list_empty(&stp->st_perfile))
 		return false;
@@ -1909,11 +1911,12 @@ static void nfs4_free_lock_stateid(struct nfs4_stid *stid)
  * holding the cl_lock. If it's the last reference, then put it onto the
  * reaplist for later destruction.
  */
-static void put_ol_stateid_locked(struct nfs4_ol_stateid *stp,
-				       struct list_head *reaplist)
+static void put_ol_stateid_locked(struct nfs4_client *clp,
+				  struct nfs4_ol_stateid *stp,
+				  struct list_head *reaplist)
+	__must_hold(&clp->cl_lock)
 {
 	struct nfs4_stid *s = &stp->st_stid;
-	struct nfs4_client *clp = s->sc_client;
 
 	lockdep_assert_held(&clp->cl_lock);
 
@@ -1930,11 +1933,13 @@ static void put_ol_stateid_locked(struct nfs4_ol_stateid *stp,
 	list_add(&stp->st_locks, reaplist);
 }
 
-static bool unhash_lock_stateid(struct nfs4_ol_stateid *stp)
+static bool unhash_lock_stateid(struct nfs4_client *clp,
+				struct nfs4_ol_stateid *stp)
+	__must_hold(&clp->cl_lock)
 {
-	lockdep_assert_held(&stp->st_stid.sc_client->cl_lock);
+	lockdep_assert_held(&clp->cl_lock);
 
-	if (!unhash_ol_stateid(stp))
+	if (!unhash_ol_stateid(clp, stp))
 		return false;
 	list_del_init(&stp->st_locks);
 	stp->st_stid.sc_status |= SC_STATUS_CLOSED;
@@ -1947,16 +1952,16 @@ static void release_lock_stateid(struct nfs4_ol_stateid *stp)
 	bool unhashed;
 
 	spin_lock(&clp->cl_lock);
-	unhashed = unhash_lock_stateid(stp);
+	unhashed = unhash_lock_stateid(clp, stp);
 	spin_unlock(&clp->cl_lock);
 	if (unhashed)
 		nfs4_put_stid(&stp->st_stid);
 }
 
-static void unhash_lockowner_locked(struct nfs4_lockowner *lo)
+static void unhash_lockowner_locked(struct nfs4_client *clp,
+				    struct nfs4_lockowner *lo)
+	__must_hold(&clp->cl_lock)
 {
-	struct nfs4_client *clp = lo->lo_owner.so_client;
-
 	lockdep_assert_held(&clp->cl_lock);
 
 	list_del_init(&lo->lo_owner.so_strhash);
@@ -1989,56 +1994,63 @@ free_ol_stateid_reaplist(struct list_head *reaplist)
 	}
 }
 
-static void release_open_stateid_locks(struct nfs4_ol_stateid *open_stp,
+static void release_open_stateid_locks(struct nfs4_client *clp,
+				       struct nfs4_ol_stateid *open_stp,
 				       struct list_head *reaplist)
+	__must_hold(&clp->cl_lock)
 {
 	struct nfs4_ol_stateid *stp;
 
-	lockdep_assert_held(&open_stp->st_stid.sc_client->cl_lock);
+	lockdep_assert_held(&clp->cl_lock);
 
 	while (!list_empty(&open_stp->st_locks)) {
 		stp = list_entry(open_stp->st_locks.next,
 				struct nfs4_ol_stateid, st_locks);
-		unhash_lock_stateid(stp);
-		put_ol_stateid_locked(stp, reaplist);
+		unhash_lock_stateid(clp, stp);
+		put_ol_stateid_locked(clp, stp, reaplist);
 	}
 }
 
-static bool unhash_open_stateid(struct nfs4_ol_stateid *stp,
+static bool unhash_open_stateid(struct nfs4_client *clp,
+				struct nfs4_ol_stateid *stp,
 				struct list_head *reaplist)
+	__must_hold(&clp->cl_lock)
 {
-	lockdep_assert_held(&stp->st_stid.sc_client->cl_lock);
+	lockdep_assert_held(&clp->cl_lock);
 
-	if (!unhash_ol_stateid(stp))
+	if (!unhash_ol_stateid(clp, stp))
 		return false;
-	release_open_stateid_locks(stp, reaplist);
+	release_open_stateid_locks(clp, stp, reaplist);
 	return true;
 }
 
 static void release_open_stateid(struct nfs4_ol_stateid *stp)
 {
+	struct nfs4_client *clp = stp->st_stid.sc_client;
 	LIST_HEAD(reaplist);
 
-	spin_lock(&stp->st_stid.sc_client->cl_lock);
+	spin_lock(&clp->cl_lock);
 	stp->st_stid.sc_status |= SC_STATUS_CLOSED;
-	if (unhash_open_stateid(stp, &reaplist))
-		put_ol_stateid_locked(stp, &reaplist);
-	spin_unlock(&stp->st_stid.sc_client->cl_lock);
+	if (unhash_open_stateid(clp, stp, &reaplist))
+		put_ol_stateid_locked(clp, stp, &reaplist);
+	spin_unlock(&clp->cl_lock);
 	free_ol_stateid_reaplist(&reaplist);
 }
 
-static bool nfs4_openowner_unhashed(struct nfs4_openowner *oo)
+static bool nfs4_openowner_unhashed(struct nfs4_client *clp,
+				    struct nfs4_openowner *oo)
+	__must_hold(&clp->cl_lock)
 {
-	lockdep_assert_held(&oo->oo_owner.so_client->cl_lock);
+	lockdep_assert_held(&clp->cl_lock);
 
 	return list_empty(&oo->oo_owner.so_strhash) &&
 		list_empty(&oo->oo_perclient);
 }
 
-static void unhash_openowner_locked(struct nfs4_openowner *oo)
+static void unhash_openowner_locked(struct nfs4_client *clp,
+				    struct nfs4_openowner *oo)
+	__must_hold(&clp->cl_lock)
 {
-	struct nfs4_client *clp = oo->oo_owner.so_client;
-
 	lockdep_assert_held(&clp->cl_lock);
 
 	list_del_init(&oo->oo_owner.so_strhash);
@@ -2069,12 +2081,12 @@ static void release_openowner(struct nfs4_openowner *oo)
 	LIST_HEAD(reaplist);
 
 	spin_lock(&clp->cl_lock);
-	unhash_openowner_locked(oo);
+	unhash_openowner_locked(clp, oo);
 	while (!list_empty(&oo->oo_owner.so_stateids)) {
 		stp = list_first_entry(&oo->oo_owner.so_stateids,
 				struct nfs4_ol_stateid, st_perstateowner);
-		if (unhash_open_stateid(stp, &reaplist))
-			put_ol_stateid_locked(stp, &reaplist);
+		if (unhash_open_stateid(clp, stp, &reaplist))
+			put_ol_stateid_locked(clp, stp, &reaplist);
 	}
 	spin_unlock(&clp->cl_lock);
 	free_ol_stateid_reaplist(&reaplist);
@@ -2995,7 +3007,7 @@ __destroy_client(struct nfs4_client *clp)
 			/* Should be no openowners at this point */
 			WARN_ON_ONCE(so->so_is_open_owner);
 			nfs4_get_stateowner(so);
-			unhash_lockowner_locked(lockowner(so));
+			unhash_lockowner_locked(clp, lockowner(so));
 			spin_unlock(&clp->cl_lock);
 
 			remove_blocked_locks(lockowner(so));
@@ -5947,8 +5959,9 @@ static void hash_openowner(struct nfs4_openowner *oo, struct nfs4_client *clp, u
 }
 
 static void nfs4_unhash_openowner(struct nfs4_stateowner *so)
+	__must_hold(&so->so_client->cl_lock)
 {
-	unhash_openowner_locked(openowner(so));
+	unhash_openowner_locked(so->so_client, openowner(so));
 }
 
 static void nfs4_free_openowner(struct nfs4_stateowner *so)
@@ -6012,14 +6025,14 @@ static void nfsd4_drop_revoked_stid(struct nfs4_stid *s)
 	switch (s->sc_type) {
 	case SC_TYPE_OPEN:
 		stp = openlockstateid(s);
-		if (unhash_open_stateid(stp, &reaplist))
-			put_ol_stateid_locked(stp, &reaplist);
+		if (unhash_open_stateid(cl, stp, &reaplist))
+			put_ol_stateid_locked(cl, stp, &reaplist);
 		spin_unlock(&cl->cl_lock);
 		free_ol_stateid_reaplist(&reaplist);
 		break;
 	case SC_TYPE_LOCK:
 		stp = openlockstateid(s);
-		unhashed = unhash_lock_stateid(stp);
+		unhashed = unhash_lock_stateid(cl, stp);
 		spin_unlock(&cl->cl_lock);
 		if (unhashed)
 			nfs4_put_stid(s);
@@ -6184,7 +6197,7 @@ init_open_stateid(struct nfs4_file *fp, struct nfsd4_open *open)
 	spin_lock(&oo->oo_owner.so_client->cl_lock);
 	spin_lock(&fp->fi_lock);
 
-	if (nfs4_openowner_unhashed(oo)) {
+	if (nfs4_openowner_unhashed(oo->oo_owner.so_client, oo)) {
 		mutex_unlock(&stp->st_mutex);
 		stp = NULL;
 		goto out_unlock;
@@ -6275,7 +6288,7 @@ move_to_close_lru(struct nfs4_ol_stateid *s, struct net *net)
 	 * reaches close_lru entries only through cl_openowners.
 	 */
 	spin_lock(&clp->cl_lock);
-	unhashed = nfs4_openowner_unhashed(oo);
+	unhashed = nfs4_openowner_unhashed(clp, oo);
 	spin_unlock(&clp->cl_lock);
 	if (unhashed)
 		release_last_closed_stateid(oo);
@@ -9218,11 +9231,11 @@ static bool nfsd4_close_open_stateid(struct nfs4_ol_stateid *s)
 	struct nfs4_ol_stateid *stp;
 
 	spin_lock(&clp->cl_lock);
-	unhashed = unhash_open_stateid(s, &reaplist);
+	unhashed = unhash_open_stateid(clp, s, &reaplist);
 
 	if (clp->cl_minorversion) {
 		if (unhashed)
-			put_ol_stateid_locked(s, &reaplist);
+			put_ol_stateid_locked(clp, s, &reaplist);
 		spin_unlock(&clp->cl_lock);
 		list_for_each_entry(stp, &reaplist, st_locks)
 			nfs4_free_cpntf_statelist(clp->net, &stp->st_stid);
@@ -9502,8 +9515,9 @@ find_lockowner_str(struct nfs4_client *clp, struct xdr_netobj *owner)
 }
 
 static void nfs4_unhash_lockowner(struct nfs4_stateowner *sop)
+	__must_hold(&sop->so_client->cl_lock)
 {
-	unhash_lockowner_locked(lockowner(sop));
+	unhash_lockowner_locked(sop->so_client, lockowner(sop));
 }
 
 static void nfs4_free_lockowner(struct nfs4_stateowner *sop)
@@ -9554,12 +9568,13 @@ alloc_init_lock_stateowner(unsigned int strhashval, struct nfs4_client *clp,
 }
 
 static struct nfs4_ol_stateid *
-find_lock_stateid(const struct nfs4_lockowner *lo,
+find_lock_stateid(struct nfs4_client *clp, const struct nfs4_lockowner *lo,
 		  const struct nfs4_ol_stateid *ost)
+	__must_hold(&clp->cl_lock)
 {
 	struct nfs4_ol_stateid *lst;
 
-	lockdep_assert_held(&ost->st_stid.sc_client->cl_lock);
+	lockdep_assert_held(&clp->cl_lock);
 
 	/* If ost is not hashed, ost->st_locks will not be valid */
 	if (!nfs4_ol_stateid_unhashed(ost))
@@ -9586,7 +9601,7 @@ init_lock_stateid(struct nfs4_ol_stateid *stp, struct nfs4_lockowner *lo,
 	spin_lock(&clp->cl_lock);
 	if (nfs4_ol_stateid_unhashed(open_stp))
 		goto out_close;
-	retstp = find_lock_stateid(lo, open_stp);
+	retstp = find_lock_stateid(clp, lo, open_stp);
 	if (retstp)
 		goto out_found;
 	refcount_inc(&stp->st_stid.sc_count);
@@ -9635,7 +9650,7 @@ find_or_create_lock_stateid(struct nfs4_lockowner *lo, struct nfs4_file *fi,
 
 	*new = false;
 	spin_lock(&clp->cl_lock);
-	lst = find_lock_stateid(lo, ost);
+	lst = find_lock_stateid(clp, lo, ost);
 	spin_unlock(&clp->cl_lock);
 	if (lst != NULL) {
 		if (nfsd4_lock_ol_stateid(lst) == nfs_ok)
@@ -10236,13 +10251,13 @@ nfsd4_release_lockowner(struct svc_rqst *rqstp,
 			return nfserr_locks_held;
 		}
 	}
-	unhash_lockowner_locked(lo);
+	unhash_lockowner_locked(clp, lo);
 	while (!list_empty(&lo->lo_owner.so_stateids)) {
 		stp = list_first_entry(&lo->lo_owner.so_stateids,
 				       struct nfs4_ol_stateid,
 				       st_perstateowner);
-		unhash_lock_stateid(stp);
-		put_ol_stateid_locked(stp, &reaplist);
+		unhash_lock_stateid(clp, stp);
+		put_ol_stateid_locked(clp, stp, &reaplist);
 	}
 	spin_unlock(&clp->cl_lock);
 

-- 
2.98.0

