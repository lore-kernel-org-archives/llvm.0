Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914969;
	b=ZaNhzFkIEVFLoxdgBQIcbA4dJFjULCn4/j1ZyuOflQSRIqs4zSLIhI/g4RK2aXVhuw1g
	 LTdR21Qlt6BV8yagUnlFZhr2Q5x4+AFwF85oMD3dbf+kmHQorKwzcszRaWaidiHUtwqNd
	 MxpaFdXFqRcmT3LyE1T9+pCm1zcgBmkLHtDkNSgwHlkAv7PWG9H8F+9keRE0MeLBBU/6m
	 62eRMZctEnFngWY8olNMTlxh7VxOdDSn/ylQGcqIbg7Zu10fpWwIAT5VVjxczK2F8wBi+
	 ze5zHP/ABJkr28AWwimpDRxw0W9dSecaRqotWHGc2sjtKLwAfsbUGn6FnPnVJxfiG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914969;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7yGZm2Lm5VCrk4q1z+qkUCuE/zBAN67NWvKfot/qSMk=;
	b=sJnNWWh9YeA0UztG1U2brKtuRgzGoEfkv9nBwYmBS/doulYTvhgZqc4Tz00PtrUJecFf
	 S4YBuuOOEVEc0uxwFtrLNywMZ/Xhnpg11RFlTxqgCRJYdQ8+Gi+DIM94JybzTy3sRv35I
	 2g3izuPdD7zAwNscwSvXESqv7PPzlk5znSsp4iSuVvi4cU/ivf/DkoycjZK8P8vBqpALJ
	 Z6D7Kq586ozBV90P5QFYBSxHjaLja3hzmVlQCn/q5JOYNfAICU54pTlvGq5SsHQ2jrI9h
	 WNJk4WMWZGErBypAkKgICYge2uzOVCytjC4oxlf+YHcksg425ZTgn8BpBk7vTUFyQ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM9cto49;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8326606A683;
	Sat,  2 Jan 2027 18:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM9cto49
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779611F000CA;
	Sat,  2 Jan 2027 18:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914969;
	bh=7yGZm2Lm5VCrk4q1z+qkUCuE/zBAN67NWvKfot/qSMk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KM9cto49XNsf/BC17s2SoK1F5rnrinOeQrBTmw91RggjeNvma5zgo8y22tnFbZyee
	 grHGNwd6ZrKZUAmhDHPgNv1rT8CczTI6xcQxo+QS8euj2T2x5TTy1Cmmo/yPs+D19S
	 fryT364V3PfamWXW382Ob79gqnIqOiSvwNo3GOUYj1Cm6XI1g2ZAnTp9vtq6TPIeXd
	 eM4R493qT8OSPJ1hSgkerZjBvT/UwEk27MmyZZZSvhdWMQDNbbXt6ZhNHZ5jekoCu9
	 vpwUhfwgrYcPqYfLX71BCM72SB0AMOO5HjrBUlUk0me5vHQ79vhXgxGR/nQbEHuLyV
	 vHr23XXgGcElQ==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:44 -0500
Subject: [PATCH 25/27] NFSD: Leave nfsd4_lock() early when there is no lock
 stateid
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
Message-Id: <20270102-nfsd-must-hold-v1-25-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3533; i=cel@kernel.org;
 h=from:subject:message-id; bh=mOZSjEISkVYU2Wuf7PJXtCu2GZltibdpy5MlpslGZJc=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwQvPqQk4wUst1NnLq/l8w4Qc9Rf3DZdO9b
 fDq/TU3BVqJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l/J/EACo1HgyOVK0ZMHmh+XWYhuH/UXNL7QDrJVe6IFAHVpo+z8xf1Ty9jj8Ea24U+/MsVxUTqe
 QWeZPJ0/83NZ2aGuLZ9nWv2NPSdOeajE5EL/MG1xz2mG3QICTwgJ1eQEw9XhYlo3jQAcaTX+f/S
 cbdzF6aJ7FXQo2/nLWBitGZWTVfSpVPFxzZ3E2XOSWK3qymcxkFICvkNcbtv7dI30FsuMnwFQkx
 73ILJfX+VeZX/WHBrAvvrHeb71YwXf1phRrEesU/VY4iwmqSjSMR0Q3Rj93OfxPiWGeTl+CG4cU
 NiUy+IcsYD1rXEocYk9/6SGVN7Ef742ek4z9tTrvUxKMGE8QXJ2hpDmSHpYUr5S9vr8AEX8qvDT
 q5tVOK/o56uBNsoJcIt1kmtWRd0uUp8xUDqHr89I+Vbj/sRcMHKLSkA212oXoSBSAc5iWtbTVfk
 erAEOn2WI2zVyv197T7cieLZgAfmXKrca0kfV3T8ILqABuW+UuiW+3aMu4SguPK8UTJ3Xj3koZi
 ChAoJ6LrY0VqO4K7ulIKRqPXnwpn8fbd5uch+pm4RbGZ/Nq4dXMTfWJW4YllaO2UOrihwaWb004
 Zunf1tEX3yvxTI1SsI3vtPpTX0uKDExMxuz5qu7CORv2ahGK0LbX+yz+kU5dN5eaDhHk8LACdwb
 /6QyjJhHZZ4Y4vA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_lock() sends every error to one exit label, where it tests
lock_stp to decide whether to release st_mutex. Clang's context
analysis cannot relate a non-NULL lock_stp to a held mutex. It also
loses the result of a conditional acquire when the status is tested
after the if/else that made the call. Context analysis therefore
reports the mutex_unlock() in the exit path as releasing a mutex
that is not held.

Test the status in each branch, and send the exits taken before
lock_stp is set to a new label below the unlock. nfsd4_lock() sets
nbl and nf only after lock_stp, so those exits skip nothing that
they ran before.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 42 ++++++++++++++++++++++--------------------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 93171a787fe8..3eb07d40313c 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -9790,7 +9790,7 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		return status;
 	if (exportfs_cannot_lock(cstate->current_fh.fh_dentry->d_sb->s_export_op)) {
 		status = nfserr_notsupp;
-		goto out;
+		goto out_put_open;
 	}
 
 	if (lock->lk_is_new) {
@@ -9806,24 +9806,26 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		                        &lock->lk_new_open_stateid,
 					&open_stp, nn);
 		if (status)
-			goto out;
+			goto out_put_open;
 		mutex_unlock(&open_stp->st_mutex);
 		open_sop = openowner(open_stp->st_stateowner);
 		status = nfserr_bad_stateid;
 		if (!same_clid(&open_sop->oo_owner.so_client->cl_clientid,
 						&lock->lk_new_clientid))
-			goto out;
+			goto out_put_open;
 		status = lookup_or_create_lock_state(cstate, open_stp, lock,
 							&lock_stp, &new);
+		if (status)
+			goto out_put_open;
 	} else {
 		status = nfs4_preprocess_seqid_op(cstate,
 						  lock->lk_old_lock_seqid,
 						  &lock->lk_old_lock_stateid,
 						  SC_TYPE_LOCK, 0, &lock_stp,
 						  nn);
+		if (status)
+			goto out_put_open;
 	}
-	if (status)
-		goto out;
 	lock_sop = lockowner(lock_stp->st_stateowner);
 
 	lkflg = setlkflg(lock->lk_type);
@@ -9961,24 +9963,24 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	}
 	if (nf)
 		nfsd_file_put(nf);
-	if (lock_stp) {
-		/* Bump seqid manually if the 4.0 replay owner is openowner */
-		if (cstate->replay_owner &&
-		    cstate->replay_owner != &lock_sop->lo_owner &&
-		    seqid_mutating_err(ntohl(status)))
-			lock_sop->lo_owner.so_seqid++;
 
-		/*
-		 * If this is a new, never-before-used stateid, and we are
-		 * returning an error, then just go ahead and release it.
-		 */
-		if (status && new)
-			release_lock_stateid(lock_stp);
+	/* Bump seqid manually if the 4.0 replay owner is openowner */
+	if (cstate->replay_owner &&
+	    cstate->replay_owner != &lock_sop->lo_owner &&
+	    seqid_mutating_err(ntohl(status)))
+		lock_sop->lo_owner.so_seqid++;
 
-		mutex_unlock(&lock_stp->st_mutex);
+	/*
+	 * If this is a new, never-before-used stateid, and we are
+	 * returning an error, then just go ahead and release it.
+	 */
+	if (status && new)
+		release_lock_stateid(lock_stp);
 
-		nfs4_put_stid(&lock_stp->st_stid);
-	}
+	mutex_unlock(&lock_stp->st_mutex);
+
+	nfs4_put_stid(&lock_stp->st_stid);
+out_put_open:
 	if (open_stp)
 		nfs4_put_stid(&open_stp->st_stid);
 	nfsd4_bump_seqid(cstate, status);

-- 
2.98.0

