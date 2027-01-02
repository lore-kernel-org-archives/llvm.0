Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914968;
	b=T51Y29w6Pb2FEE4SN+fv6FLK3BzNpw7Nm/G0MSaKOFou7Xj7SgR9fdivh/WblPiWBlQZ
	 5YJD5yAuWIS/JTICe/wkdrn6dONNsouBaVMsPbiqYztnAfPc5x2joFsgT7Uj+enu2l48T
	 BPZGkDlAZuvz2CPaBp6lvykJ9UYkeu/SBl+cHEvwXncvhvOwS4CFqdGlMJEztQ8T2f9rV
	 cQetyucqo8mDDm/CxuCJe5xsMEkGIvRRRtCHkj8noz4YAf+UPItHKFuCL7blySnWqftjO
	 g+UJfPuk3TnaySLla8Qg1y9bvWaLSaZHAVXePqzBE5qlMLsBXOWWEVsWinpgfA4qocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914968;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Cf80jmjPJfwud3cShAB/GV38Fz16dKV1eX3jmV0KMUM=;
	b=h5K133jTW1XRsxnbCFho8CQz2q/ecvZtZFkfqSgLmg38MM1aLjPOVIfKzWKcO25TBros
	 FtWLz7Z30Mc2Fxy9bg7OOf/25yn4QtdrqFy08ZOe94Bp+seP7h1xthK8i6XSuyLBHR6sk
	 8mW0SAdUSa2N55vbMHVBOjtf4SrQRe9hP3hI0Qs87Es81TH9n2T0ub60yrWCygETNXT0i
	 d8uwMLH2wEJLFadVXSe6pWGiLsr2nSe8JQiQceVmwwTmBMLIV0urf1uXAo6wFgVuoX/WF
	 BiXa438X12nKm6i8yzgr9EGBsdzZQCqLhU9Pm4w07Ax5DD70U8TTPb/rFcYNXaRIRIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gts3AHGr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F285606A683;
	Sat,  2 Jan 2027 18:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gts3AHGr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248B31F000D1;
	Sat,  2 Jan 2027 18:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914968;
	bh=Cf80jmjPJfwud3cShAB/GV38Fz16dKV1eX3jmV0KMUM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gts3AHGrC53wKJvMX3OH94q0u/0ZONTzlR3uVZ9dtqrSuu/sPX2+pMfveRHjMrlK9
	 TqAStEEJxa7ipGvgeD5AtssmskQzUQExKGfXxaGVVFinlvusew1y66oeaesMnGJ9BW
	 ZJZN9k50/nXTwBnyYzi34U2kQ+IMabnIMG7i3LUXwt80eAiO1MOHd5YOEe5Ru2NGhO
	 Fu1nlksPDOHr7FjnTPNj5dllP5KrHJam7qRIyt0odx4DWPJlhrjUxj/vDdeku/ZW58
	 KbH+SnXxIOWiHjuDFsURnjnDdXJOa7WI60caVBuX0nmnGf22Xi9FED9Lqk0sovBD/+
	 D2x4BXO052cLQ==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:43 -0500
Subject: [PATCH 24/27] NFSD: Annotate the functions that return with
 st_mutex held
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
Message-Id: <20270102-nfsd-must-hold-v1-24-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3633; i=cel@kernel.org;
 h=from:subject:message-id; bh=6OpC2UtWJv5u2nuIh9Cm1i8ROMdRf0SutZKX+Z5beWo=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwOJHDIdHWquZzkZNyoN81xX4E7zF6wLOHe
 V5HOkR+nKiJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l1wrEACg5M/8/TxuqjpT5hk18RFH1A71anzfugo3zhT5YUno14uMJZYydYA65scsmVpFRGyuNJ+
 32WINJ3g04ASK9X15SvKHf1T2HUz5kxs2vJiFVMbNVze3ONy5CQxsSdPgmJ0WjfL1c0/Qt6G55l
 bvrwyhyiMAqi4AnUKYhabodu/pw2EcpxDoMSKhZLfRQKBX/C5BBs8mU/l/XgSxNt+1vMe/nOQkT
 eQqpujhQyAF9nYToRCllsNoIlKZHY2zmAe5iuKoZL8g1AzRW4sDWnyHkADsuAG//oQYJAPFyTQl
 StDsSOMGv9Ze7sO2D12lY3y/8GlqjRWx/DD/mSvu289GIXJ+1lfovKVqmFtH0zsb4kMBIpSh1kI
 His7akNlu9gM/Ccm/58ItSRVI+l5kuiPYSa3PT4OTCMW2j4sdhD8gR3xI9mWcuY3wwKhb7wCqbq
 4iSQFxBxDpy0wf6B/3p3iN6qDEwDEt8rgLD9wzDDTqWHwc6BANvARFcCcKTOPjTw4owb2N+CigX
 cOd5ItJVGRyZYafLcCqPHA4DSKAo3BZrPtcctkwR/rEwwwvnVQdq68k1oM+7vLKAu7PMeK4WoJn
 3bnCo2lmdxDP3y4iozPC+rrz/4lG6JafQ7J7Q//fiXbWC+3NatO1NnRl0G51EYT57suu04DsZS+
 gZu4FB2xdeLtS5g==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_lock_ol_stateid() and the functions built on it return with
an open or lock stateid's st_mutex held, and their callers release
the mutex. No annotation records that. Clang's context analysis
therefore reports each caller's mutex_unlock() as releasing a mutex
that is not held.

Annotate the functions that return a status with __cond_acquires().
init_open_stateid() and init_lock_stateid() return the locked
stateid itself, and the stateid they lock is not always the one
they were passed, so mark them __acquires_ret, which exempts their
bodies from context analysis. nfsd4_process_open2() gets its
stateid, already locked, from nfsd4_find_and_lock_existing_open()
or init_open_stateid(). Neither function tells context analysis
that st_mutex is held, so add an __acquire() to
nfsd4_process_open2().

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 67649ea4eacb..93171a787fe8 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -6120,6 +6120,7 @@ nfsd4_verify_open_stid(struct nfs4_stid *s)
 /* Lock the stateid st_mutex, and deal with races with CLOSE */
 static __be32
 nfsd4_lock_ol_stateid(struct nfs4_ol_stateid *stp)
+	__cond_acquires(0, &stp->st_mutex)
 {
 	__be32 ret;
 
@@ -6195,6 +6196,7 @@ find_or_alloc_open_stateowner(unsigned int strhashval, struct nfsd4_open *open,
 
 static struct nfs4_ol_stateid *
 init_open_stateid(struct nfs4_file *fp, struct nfsd4_open *open)
+	__acquires_ret
 {
 
 	struct nfs4_openowner *oo = open->op_openowner;
@@ -7718,6 +7720,7 @@ nfsd4_process_open2(struct svc_rqst *rqstp, struct svc_fh *current_fh, struct nf
 	 *
 	 * stp is already locked.
 	 */
+	__acquire(&stp->st_mutex);
 	if (!new_stp) {
 		/* Stateid was found, this is an OPEN upgrade */
 		status = nfs4_upgrade_open(rqstp, fp, current_fh, stp, open);
@@ -9038,6 +9041,7 @@ setlkflg (int type)
 }
 
 static __be32 nfs4_seqid_op_checks(struct nfsd4_compound_state *cstate, stateid_t *stateid, u32 seqid, struct nfs4_ol_stateid *stp)
+	__cond_acquires(0, &stp->st_mutex)
 {
 	struct svc_fh *current_fh = &cstate->current_fh;
 	struct nfs4_stateowner *sop = stp->st_stateowner;
@@ -9077,6 +9081,7 @@ nfs4_preprocess_seqid_op(struct nfsd4_compound_state *cstate, u32 seqid,
 			 unsigned short typemask, unsigned short statusmask,
 			 struct nfs4_ol_stateid **stpp,
 			 struct nfsd_net *nn)
+	__cond_acquires(0, &(*stpp)->st_mutex)
 {
 	__be32 status;
 	struct nfs4_stid *s;
@@ -9106,6 +9111,7 @@ nfs4_preprocess_seqid_op(struct nfsd4_compound_state *cstate, u32 seqid,
 
 static __be32 nfs4_preprocess_confirmed_seqid_op(struct nfsd4_compound_state *cstate, u32 seqid,
 						 stateid_t *stateid, struct nfs4_ol_stateid **stpp, struct nfsd_net *nn)
+	__cond_acquires(0, &(*stpp)->st_mutex)
 {
 	__be32 status;
 	struct nfs4_openowner *oo;
@@ -9604,6 +9610,7 @@ static struct nfs4_ol_stateid *
 init_lock_stateid(struct nfs4_ol_stateid *stp, struct nfs4_lockowner *lo,
 		  struct nfs4_file *fp, struct inode *inode,
 		  struct nfs4_ol_stateid *open_stp)
+	__acquires_ret
 {
 	struct nfs4_client *clp = lo->lo_owner.so_client;
 	struct nfs4_ol_stateid *retstp;
@@ -9707,6 +9714,7 @@ lookup_or_create_lock_state(struct nfsd4_compound_state *cstate,
 			    struct nfs4_ol_stateid *ost,
 			    struct nfsd4_lock *lock,
 			    struct nfs4_ol_stateid **plst, bool *new)
+	__cond_acquires(0, &(*plst)->st_mutex)
 {
 	__be32 status;
 	struct nfs4_file *fi = ost->st_stid.sc_file;

-- 
2.98.0

