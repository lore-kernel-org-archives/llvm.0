Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914957;
	b=JItiYszt64kU+d0JY29efecjHQXzNoXELoIIf8OH5Ryl/b6camkgQzssR89aPSN06iGy
	 r5+fpv87C0dr07UAwwjoI2P+U3JrNJTVYOWpnJF/X2leZCsjGkwggCIcWBiQZR7U1U23K
	 MIqw6WHfr2zpEv3TFBfVsYiJhhIKapZIBDR3HLHwdrkZaAkz0wTWMKaMF02LEq+gTpZGk
	 WPVg4lAjK0fZM6ZwbEJ7g34gCbzztwYfyNrlihnO7Cw8u5ZFaH6T1mueTjIZzURSXAvKT
	 DtOcleP6sDT0feahwF7ZFzyU1stcTbGuO5NuUVYlymEEX4zOleYDkFb/0ElSvj65GSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914957;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ss4XiwO0H/neXdA/9iiYh0vLLgobCYjvxsGADZbIvy4=;
	b=cXAriKzz/fG/K8F2/H0BX/8QVsKniRDBGKTIebLN6Oe8HDhcei8pCMLEbgFn94gIyBpZ
	 kh98Z8SoFP6742jtdYldzqloI3GV3FDo41cXcsR8PnH5EK3ycjC3isl7KdXIv6JqRiFJU
	 /MfonFOkqXxPwkUVjJewssIGaCBIhj03tibt397Bq7T2DHcSYmriTu77G3cYpcIHesxk4
	 bUM/CruPdP6dECZKYDyakD3oa5a04EhKl+0g8GIP3C+HMz6MS6830r1EEuPS0nNZzOrAq
	 SaKLpLqYxDdd9+DVhN1xsuDth6QYyqTVOJCuWoh+pi8uRHqLzMVtdnnDDFZIYyY2GYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TELStsKC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE1E606A31F;
	Sat,  2 Jan 2027 18:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TELStsKC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D851F000E6;
	Sat,  2 Jan 2027 18:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914957;
	bh=Ss4XiwO0H/neXdA/9iiYh0vLLgobCYjvxsGADZbIvy4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TELStsKC/uNhHiZ0CltJUe20VBiehgGAeIrprSUw/QnSUWEXNFaMyLHcMkb6umA7Z
	 xV9D54bBz1JIMzgej8nqUGNTvl/vtC1pKRGETgBRFlTzHqrpUUQIpAs2PsUTsCmlaG
	 hq0/DW44f8d/UED1uiYFFDXD4UZovnUeEN3RqJ8UNhUoSRSm1LZRNu2ozcGUwl0XlT
	 3YZQSzY5iF+zRJuq1D3ajfaQY5Tc/vvwaMhhQLAxWaIHgsGDfFZhYYjWdLh7kLPrZ/
	 MgFngfqa0e0KjC9BqH9yeEmSuOHDpeSoVYwyZu28SDXgP5evkRrR84YBbppFHkGjPh
	 HIx+LCSRybfGQ==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:36 -0500
Subject: [PATCH 17/27] NFSD: Annotate the copy-notify revoke helpers with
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
Message-Id: <20270102-nfsd-must-hold-v1-17-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2098; i=cel@kernel.org;
 h=from:subject:message-id; bh=aVU4oKCkxa9u7wwZ3qNZXWaCDwHW1RtAXfMF51aL+eY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwy/icasijaPInzsKwfnsGJC5F9xDXbg1vA
 QNxyvCdb5uJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l+jrD/9RNDUXKRasVHuuYrgtC32hX3ZEN9m1uPWlsO6CAmwQc89ZJsdlDZ1zSK19/LdKRXpYifr
 nqCs9acwUjxHqjS/i037a/x8ulJuGj9yslNJwPPQY+zDCt1PCiW4K/Olru7gZmoVNEefKKqwhW3
 a9vLDEIEHpL3ZG/uwVABHcwoqYAJHSFuAffZZ0M+RWuCH0/IVWTF9lcIByGB5qKgKD/Snf2W5XO
 rKQFEMjvGDo7P7+S36hOmKg5RtLUayi+PvlZG23qPHXlvMIc3Hwbkx8kRZZaGAQ9cppvYn0MbLW
 ahZPhiTODvR8cspJm7t9oeKCBpFsyJRGvK7D4LBiLVQDizKY30NkqIGqKIOp64cYINLp5jxYU/0
 0sFmp+WvSaCoq9M1JiLT2M6UbF8osy2thBkhjB/S6WDKWFJ3+TYFdW8sQmIK8c4AkWlXpqWfULW
 OK9G6Cl0rQDMIQg/SQfiOEChCU0g1pWlxy+gJSEDL6BlX84Hk/ODkNnHO7gB5kMz9vE8ZIcCBO0
 MvwjY1u8uBojqG/UQHMDrjmBfn1TFoqjtu31wq0UZK5ln05/+b+T6BLnFjT2fshB715psnq19fs
 eqbs42g9NoBJlWDUsjISMjPZG4urNZNBxJt/yYN8391wxRwUzfi90LLELTo/GpEVj9p6ujG8sqA
 t351QRvbQcJfH/g==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

revoke_cpntf_state_locked() and _free_cpntf_state_locked() call
nfsd4_unhash_cpntf_state(), which requires nn->s2s_cp_lock. Both
helpers rely on their callers to hold that lock, but only a comment
records the requirement, so Clang's context analysis reports both
calls as made without the lock.

Annotate both helpers with __must_hold(&nn->s2s_cp_lock). Context
analysis then checks the requirement at their call sites instead.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 91fca75a8b89..fe8ee6d97763 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -91,7 +91,8 @@ bool nfsd_delegts_enabled __read_mostly = true;
 static bool check_for_locks(struct nfs4_file *fp, struct nfs4_lockowner *lowner);
 static void nfs4_free_ol_stateid(struct nfs4_stid *stid);
 static void nfsd4_end_grace(struct nfsd_net *nn);
-static void _free_cpntf_state_locked(struct nfsd_net *nn, struct nfs4_cpntf_state *cps);
+static void _free_cpntf_state_locked(struct nfsd_net *nn, struct nfs4_cpntf_state *cps)
+	__must_hold(&nn->s2s_cp_lock);
 static void nfsd4_file_hash_remove(struct nfs4_file *fi);
 static void deleg_reaper(struct nfsd_net *nn, unsigned long backlog);
 static void nfsd4_drop_revoked_stid(struct nfs4_stid *s)
@@ -1152,6 +1153,7 @@ static void nfsd4_unhash_cpntf_state(struct nfsd_net *nn, struct nfs4_cpntf_stat
  */
 static void revoke_cpntf_state_locked(struct nfsd_net *nn,
 				      struct nfs4_cpntf_state *cps)
+	__must_hold(&nn->s2s_cp_lock)
 {
 	nfsd4_unhash_cpntf_state(nn, cps);
 	put_cpntf_state_unlinked_locked(cps);
@@ -8732,6 +8734,7 @@ nfs4_check_file(struct svc_rqst *rqstp, struct svc_fh *fhp, struct nfs4_stid *s,
 }
 
 static void _free_cpntf_state_locked(struct nfsd_net *nn, struct nfs4_cpntf_state *cps)
+	__must_hold(&nn->s2s_cp_lock)
 {
 	WARN_ON_ONCE(cps->cp_stateid.cs_type != NFS4_COPYNOTIFY_STID);
 	if (refcount_dec_and_test(&cps->cp_stateid.cs_count)) {

-- 
2.98.0

