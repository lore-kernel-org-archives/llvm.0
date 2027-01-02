Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914955;
	b=bx5MsH0OgW4TZhA42Mlu7kdiWSg8fZSAiS/ijOVnfgF4GpfCpMhvdYeDt7qcb9EylPtQ
	 y9jCcpE3NNAHaqV/cKlkQyHpTTZfIhlZ45BYnwD7OALeALQA5W9IX69EHOTXOzSC1H9We
	 pvPntJ1+SkUMCvBwNW9mH0fMDhS8sNueY7OYUiLmpnYd6MeMieoHat3KRL20h3HDrGwa4
	 jQG0nYoUhVWI+kYl+LbQrU0n0s6J3s6JVKK9+OZM3FAucrqfF2wnICOePjyJiJkxoqJWp
	 dW/R1rMFDA4sS6K44MswGa+u6aBJJwE/Aw9THFzzZ+zl2J0nRFSt+vtaH0zPa1tiIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914955;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EeqXNDEKUIP4iFZeTL+1q6fO6CM178fvFXGUhDddeQE=;
	b=hDEC5KdAk5Xc0Fmo6dAtFllv/ETW8yhRXEhNomryPdGxBeX1DS8jJV+cca97whaYrIfa
	 HtcZaAUj6Sd/6v9sfph6CqVRzxRdL5weAVgTprS6Cku1kU7Yii31fF24wNRG0w6vuHbVa
	 2iQCWAe4gRjUiM9RLtycVK/veRiJdQXo6or1EaXsnhFoxWdpRnoM0/2Hf8HFSX1j4raRg
	 uH72yM6BmsjtRjSIdaJCKudkb6OTRFtRkoQqmhjzc+oHHyV6Cf6t4amJDSyEX9PBeUiAc
	 t+oEW95cp2DWDQN7DWGM/L0QzNMGUvcxRc6Okcz++qizTRFoQb1wVVv/xrWX01quO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWkBnxa0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8021E606A31F;
	Sat,  2 Jan 2027 18:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWkBnxa0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745C91F000E0;
	Sat,  2 Jan 2027 18:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914955;
	bh=EeqXNDEKUIP4iFZeTL+1q6fO6CM178fvFXGUhDddeQE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RWkBnxa0ET9GfZPT0IXXziE5KLzV+yoakVWaqqSnsVqDPhUoTawTta1+HCvgv/P/N
	 t7fpdsV6vbeHOMtRMwimSPPEoqnAUKVd5HxNIEBAjiOVxBAHDJGnVUiy4ZqbjkM/RE
	 yR8vbpf/GrrQ8qeetIfvK7cQz6FAVxS9T8nRu2jANtSiehAcCrw8Dcb9LgnGCNq/DX
	 WIfKZZLNJPJHo58TkK8FgX8I7AaX2bVSko3TuutktUP4xVKJiFANzQVDkLGHH3N54y
	 G+iTePPfGXvr9lZR7dUBeiUuYexG6M8r0BaPEVEDFgCagipJtBE2immE6QUpfuRv7Q
	 EW3jE7xjk3DeQ==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:34 -0500
Subject: [PATCH 15/27] NFSD: Pass the nfs4_file to two helpers that need
 its fi_lock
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
Message-Id: <20270102-nfsd-must-hold-v1-15-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2830; i=cel@kernel.org;
 h=from:subject:message-id; bh=1Cw5XJ9nq8O6mMnftQJHfTrkrsnHXkhpeeLzsxcgwmE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwPYtNuWonZ1SeWX71qoGFMWoT8wRiktBuJ
 we2EqzR50SJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l/u5D/wNgP8FOYXCvFbnQVz4Sm519DWt/ttcVygayc/y4qjI2RRU6sW369Fswk9eiMnriV6AjHA
 8BV5iTzzvms3fpzp0Zfdku2tTQNCHXZAdCWj+WqKG5jZj1E3S4WLrx8ZbIwFwZ6swa1ubiSF+Hz
 RN1Clf4LbSnwdJ3HJ4Hi6UIrxcgZPINR+15ZK9n+2gxqe+eKUEloH9AmEXebflMeaH4R3hE7/8l
 +AQIMbV1/swFXigotFrHFo7MLI0TgcELzgkCb5VWC2ooTxKuNsvN4uqhzIiTqvswtihZBCyYXX7
 5PkLite4h4/wvMuA08Lz61maEIjmbGUe10fZGPFPQaAPY6Y2OBMPPZEb2bZmvo1H9AZVM8oqTwE
 wqH7cqSVimBt5NOHuzVXcPcR1JiO7lzXDP4GHPjowQljXqT+b8vDybaGlgb1q3Rgc3wRVHprnBQ
 Vpnv3jUi8rKyIioGZ0o8+fnMsAdAA/pOezU0WJVvE+QFYy0AT4vLFAoBLoDe9Hc30DaIL9dYsDy
 mz3Fq5eF411BxHEv5Nn8cp9awCjX74JTv4h1ORkuVXZopGjJta2boNZbTmw7BJvAi33NLriDAhj
 fB1pXhkGm+n6q6+M2ICOw0GDiNMgwtAl6n3nmU+/NE8S0PRK2nDP5ljRUQDoS01K1onfllCDsh+
 tbUGPmF5TEQk0EQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

hash_clnt_odstate_locked() and get_lock_access() assert with
lockdep that the caller holds the fi_lock of an nfs4_file they
reach through their argument. Lockdep checks the assertion only on
a kernel built with CONFIG_LOCKDEP, and only at call sites that
run. Clang's context analysis can check every call site at build
time, but only for a function annotated with __must_hold().

An annotation written through the argument does not work. Context
analysis compares lock expressions, and it cannot tell that
co->co_file->fi_lock is the fp->fi_lock the caller took.

Pass the nfs4_file to both helpers, and annotate them with
__must_hold(&fp->fi_lock).

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index dfe9cfab91f0..7a37a2aaef2d 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -902,10 +902,9 @@ alloc_clnt_odstate(struct nfs4_client *clp)
 }
 
 static void
-hash_clnt_odstate_locked(struct nfs4_clnt_odstate *co)
+hash_clnt_odstate_locked(struct nfs4_file *fp, struct nfs4_clnt_odstate *co)
+	__must_hold(&fp->fi_lock)
 {
-	struct nfs4_file *fp = co->co_file;
-
 	lockdep_assert_held(&fp->fi_lock);
 	list_add(&co->co_perfile, &fp->fi_clnt_odstate);
 }
@@ -955,7 +954,7 @@ find_or_hash_clnt_odstate(struct nfs4_file *fp, struct nfs4_clnt_odstate *new)
 	}
 	co = new;
 	co->co_file = fp;
-	hash_clnt_odstate_locked(new);
+	hash_clnt_odstate_locked(fp, new);
 out:
 	spin_unlock(&fp->fi_lock);
 	return co;
@@ -9683,10 +9682,10 @@ check_lock_length(u64 offset, u64 length)
 		(length > ~offset)));
 }
 
-static void get_lock_access(struct nfs4_ol_stateid *lock_stp, u32 access)
+static void get_lock_access(struct nfs4_file *fp,
+			    struct nfs4_ol_stateid *lock_stp, u32 access)
+	__must_hold(&fp->fi_lock)
 {
-	struct nfs4_file *fp = lock_stp->st_stid.sc_file;
-
 	lockdep_assert_held(&fp->fi_lock);
 
 	if (test_access(access, lock_stp))
@@ -9837,7 +9836,8 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 			spin_lock(&fp->fi_lock);
 			nf = find_readable_file_locked(fp);
 			if (nf)
-				get_lock_access(lock_stp, NFS4_SHARE_ACCESS_READ);
+				get_lock_access(fp, lock_stp,
+						NFS4_SHARE_ACCESS_READ);
 			spin_unlock(&fp->fi_lock);
 			type = F_RDLCK;
 			break;
@@ -9847,7 +9847,8 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 			spin_lock(&fp->fi_lock);
 			nf = find_writeable_file_locked(fp);
 			if (nf)
-				get_lock_access(lock_stp, NFS4_SHARE_ACCESS_WRITE);
+				get_lock_access(fp, lock_stp,
+						NFS4_SHARE_ACCESS_WRITE);
 			spin_unlock(&fp->fi_lock);
 			type = F_WRLCK;
 			break;

-- 
2.98.0

