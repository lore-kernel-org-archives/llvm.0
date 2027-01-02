Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914967;
	b=u9ptAbr6bgvyHsHavG32g36RDZS5SzHHoV9PCH3t8QHp5zB6LCrDIt7E2p4DrESWAxqE
	 m+s55oW/UgSIvG0pNk8O3GLgQCxAFW3hSg1hSVPDS5O4R3rMhWr5ZsKpIKngVBcBbL+79
	 3RsFGYi0btrzyV3UyPsB+8T2llB4s0LZ9WXXQ5uOZJDX1fAtSeOAq5lshsZeZoCzJh0AA
	 1Wm/ujVf9qYlZ7Y2OiNdkPwfOMhXPqlY2qSG8q89OdgKVOw2jo60NqY+ygTYO3n9sCbr4
	 2kDoW/mFodH0WMMCupw5MkDhp1/cAYDiEbZ/8uSYiCxzpxy9Y2uURnNBnTnvmQ6ZuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914967;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=r2oRkMKbFN6W/2gmQ5NIteKesZhow2GaVbw0eFCRsLo=;
	b=NTNECB/a3jkEMNsNohWaEgl0bpOpnSv23lpKYDp/OhTHzrR8KQZacqRO6mkYp7/OkSFZ
	 ji4UNjmhVYQhI66RqveFOo+vrk6qBYGyUKLdM0Y8nuly5P3b4QhztEJ8+rvff2RYpVlWl
	 2rsh7vgGaLfnUez7uBa7juZ0w9XPlDVcbrD444DVGdy0JzWTRcg3384WVVD41fxEX3zf0
	 3zq2suYRiaxYjceVBnwgljDqd3oZa9lnqVAxppUxLJ6teUP+b3zq0H6rZV8ZZSgRNmhqu
	 MNvPSCoyfIb1PRYKyt2h5dNf6QUEPwijomQGle6vLOeXInBaz44Hx39KzPxJJCi7TFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlXK6jku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27A8606A683;
	Sat,  2 Jan 2027 18:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlXK6jku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F621F000E1;
	Sat,  2 Jan 2027 18:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914966;
	bh=r2oRkMKbFN6W/2gmQ5NIteKesZhow2GaVbw0eFCRsLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MlXK6jkuRWlUAuPPfaodKDipkVogGJq+S7hpC3RUF3DrFP9MRhodq8BQzy0zZwL0h
	 5qUaxFBq+2fQw69oZkimdB/dQCtCorzeIzoBL4fR/CUV4ZtLFChd3vjMAND4zGzfLP
	 yckh03xqJFNRXbAvoAfpXzQ+w6l0/3s3Y+7BlN54rNPMJ2nreQhDSwJ/S5l1IrWRo4
	 /rG6beyItfpszZdWptX7BtAlHwoScZJCVCxUN9YxDMGVpnetBjv/J1YB8pJAHd7o4Y
	 v+kCjOfBNiDSPTRXCD3DZBic8mL3H09NgBaSN7abwV5Jj5AjGqUOrVJ82ttI/BgdPc
	 Zion1dwu2Xz/Q==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:42 -0500
Subject: [PATCH 23/27] NFSD: Pass the nfs4_client to
 nfsd4_drop_revoked_stid()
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
Message-Id: <20270102-nfsd-must-hold-v1-23-10e1aa1d514f@kernel.org>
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
 h=from:subject:message-id; bh=c9jj65CKbmmJVVr49+AJx/IT/2yjWuMPlTz/diXsF24=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwQZEbBeXOp+rZVZxRKetCfN1KZqFZOpuo+
 c7+EdJMRv6JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 lzrBEAC8zNze+FdVGJgY3zqAr3ZFMwndcRPw5c9pNZ/0eoI/ueEn/EfbfF2HRuSCYrkvL4hVVUa
 adV/RfeUCXx8UxzuohYNB8FyjtoVs8vngpbvpdU0Z/KucjysIjlJXTkYaV3YTF2JvZ/VYD5IeQP
 +868Za9kTVjLGd+0ADM2EzF5f3nEP++nW38tpv9JrF3JjXlp8Oc9XY5cegHTXflc63M6oHbf5n4
 BlIOMiG6CzQPdhn2+L2Vf00VIQCEqQgK7JGiz44e3766kMBDbw8MWVAodpCCUtzwOPUcMIufUeG
 Pqbz+JI/9EUsNGeickPF/83DAzr8RrKhzFoXIMrsziArvEx8/RQ1PANaXXDKEKW29FGb3seNZAq
 /2idJe6oOYdMhKaFANf0epTOoaRUNzpavb2wlT5Y7d5AmpOCnNvC8WMIXZYI+gT4aTTcmtz/MKm
 Jug/J83/iMeRFllvXNX79wDy2c5pp8WoX42PwVpsH/TN8re077qYVoOGibU5XF3jRSulRzZmJ6l
 Jg3kNTSSAy0Mzn6eizsnCph+VcKCVV/mCzi+DZwv2t90r3aU6nBttJQu1nq5qzenRao7M5ia6Qu
 VQzWZEDRJImfDwNaiMyAozf9gwED+fBIQdV9Qh8TusGGGddaPre93LIh5acmZZm2je3JKqBasu1
 0kWigy1frJJtscg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_drop_revoked_stid() releases the cl_lock its caller took, and
is annotated with __releases(&s->sc_client->cl_lock). Each caller
takes the lock through its own nfs4_client pointer. Clang's context
analysis compares the two lock expressions structurally, so it
does not match the release to the caller's spin_lock() and warns at
all five call sites.

Pass the nfs4_client to nfsd4_drop_revoked_stid() and name cl_lock
through that parameter. Each caller passes the client that owns the
stateid.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 0c3f3c9b625a..67649ea4eacb 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -95,8 +95,9 @@ static void _free_cpntf_state_locked(struct nfsd_net *nn, struct nfs4_cpntf_stat
 	__must_hold(&nn->s2s_cp_lock);
 static void nfsd4_file_hash_remove(struct nfs4_file *fi);
 static void deleg_reaper(struct nfsd_net *nn, unsigned long backlog);
-static void nfsd4_drop_revoked_stid(struct nfs4_stid *s)
-	__releases(&s->sc_client->cl_lock);
+static void nfsd4_drop_revoked_stid(struct nfs4_client *cl,
+				    struct nfs4_stid *s)
+	__releases(&cl->cl_lock);
 
 static const struct lease_manager_operations nfsd_lease_mng_ops;
 
@@ -3000,7 +3001,7 @@ __destroy_client(struct nfs4_client *clp)
 	while (!list_empty(&clp->cl_revoked)) {
 		dp = list_entry(clp->cl_revoked.next, struct nfs4_delegation, dl_recall_lru);
 		/* this function drops ->cl_lock */
-		nfsd4_drop_revoked_stid(&dp->dl_stid);
+		nfsd4_drop_revoked_stid(clp, &dp->dl_stid);
 		spin_lock(&clp->cl_lock);
 	}
 	spin_unlock(&clp->cl_lock);
@@ -6013,10 +6014,10 @@ nfsd4_find_existing_open(struct nfs4_file *fp, struct nfsd4_open *open)
 	return ret;
 }
 
-static void nfsd4_drop_revoked_stid(struct nfs4_stid *s)
-	__releases(&s->sc_client->cl_lock)
+static void nfsd4_drop_revoked_stid(struct nfs4_client *cl,
+				    struct nfs4_stid *s)
+	__releases(&cl->cl_lock)
 {
-	struct nfs4_client *cl = s->sc_client;
 	LIST_HEAD(reaplist);
 	struct nfs4_layout_stateid *ls;
 	struct nfs4_ol_stateid *stp;
@@ -6096,7 +6097,7 @@ static void nfsd40_drop_revoked_stid(struct nfs4_client *cl,
 		spin_lock(&cl->cl_lock);
 		st = find_stateid_locked(cl, stid);
 		if (st)
-			nfsd4_drop_revoked_stid(st);
+			nfsd4_drop_revoked_stid(cl, st);
 		else
 			spin_unlock(&cl->cl_lock);
 	}
@@ -6547,7 +6548,7 @@ static void nfsd4_deleg_recall_rejected(struct nfs4_delegation *dp)
 	if (dp->dl_stid.sc_status & SC_STATUS_FREEABLE) {
 		dp->dl_stid.sc_status |= SC_STATUS_CLOSED;
 		/* this function drops ->cl_lock */
-		nfsd4_drop_revoked_stid(&dp->dl_stid);
+		nfsd4_drop_revoked_stid(clp, &dp->dl_stid);
 		return;
 	}
 	dp->dl_recall_rejected = true;
@@ -8168,7 +8169,7 @@ static void nfs40_clean_admin_revoked(struct nfsd_net *nn,
 				atomic_inc(&clp->cl_rpc_users);
 				spin_unlock(&nn->client_lock);
 				/* this function drops ->cl_lock */
-				nfsd4_drop_revoked_stid(stid);
+				nfsd4_drop_revoked_stid(clp, stid);
 				nfs4_put_stid(stid);
 				spin_lock(&nn->client_lock);
 				put_client_no_renew_locked(nn, clp);
@@ -8988,7 +8989,7 @@ nfsd4_free_stateid(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 	if (!s || s->sc_status & (SC_STATUS_CLOSED | SC_STATUS_FREED))
 		goto out_unlock;
 	if (s->sc_status & SC_STATUS_ADMIN_REVOKED) {
-		nfsd4_drop_revoked_stid(s);
+		nfsd4_drop_revoked_stid(cl, s);
 		ret = nfs_ok;
 		goto out;
 	}

-- 
2.98.0

