Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914946;
	b=0YThLB+urqicp7l1RpAMaqMcwvkEvNMb/k7CY1ZUrlhTPpSpkNWF0wnhhTRZp47piQLK
	 sSyc9NKZhI3I0SJJdp8/6FW9B1dPMviS5uAWq2Tpn9q0xWhNfKYAGIwecLrxPTbRmIpAc
	 rxp1jgCVlqwbQp9Hyc+6tvZDMnOy0lJeH0MzvtKVeFGr14DZWFT7I5O3Bs+JUQwYFnAHY
	 vR4Wfx7q2d0QHC7TwztaHRHa54nogJvTul+J1tTFyCXXe4MR5eOJ0Z/i+u66b5d16yQ/M
	 45ciH44tTChUrg4WieQFi4+/5B664wtmmptAZM9yD3N3ZWK/hzDi3gR/a9fbK8BJY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914946;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0mHR0WcxfCRMTIi6qGlmVlSMpKMxS8ocw7X8QieFF6E=;
	b=jJRGa3Q9Zh0Y1zF/L9nFr6lxBbes65ErRp3CXjsUl8onAt3HlOP8Jcew4ktHe7vNYAd/
	 Y/LxRhM8N9NzTodK9B5DTIuqhLsIX8ZedX1YIKu/bTj4XNwzJpBf4ZS4MOSXecpS0F/7i
	 cnWuRDlFDvgdv+l7rcnOWmud36HWmRmtzUB/3FneTJQyFmwhWBHVPlMowTaljSUu2bova
	 zGKmFsKZ00ekilP0eJsdlLjnHtQNUzNS+1D9YbYXgdLJehVYZbw75HmpAjDbCGDJ51YBY
	 ru8g09F+stVhijQ3UktccmMzZT79d7oo8eMV4Tl1X0bDKcvyOutnQv1WMEG8STz5aUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmemhUjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5051F606A31F;
	Sat,  2 Jan 2027 18:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmemhUjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198D01F000CA;
	Sat,  2 Jan 2027 18:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914946;
	bh=0mHR0WcxfCRMTIi6qGlmVlSMpKMxS8ocw7X8QieFF6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MmemhUjMKmTrGw+BGfwZCB1vJIa6KqWADOFmnkk3FwhnrDdvk4+2CtckhasD1RwpB
	 4jxeO+Ag2hWGGR1Rbu+TratDSXwOg9osCu796VmPvVcE6z8Pl0dzy7Y4qjRi4WxeVr
	 cZIMX0oFEmX5Xy2rHjP1Tekp60zgMJoExopmodTF2m/+cZw9SZF5ElHQouh0Dt4LvI
	 zlvSx+6VUa5YmaglMR41Q74zAMNk2hmuL3CllRtEN80uN8lTeg/lElI3UdjnpFF1S9
	 IzQrNOFYrjOPrsxa2d+h4vn4jfIXcbPI6OruS2I4TKOlwsScqS8UwHVY6hrwK0TPKD
	 yAslVFhlG3F+w==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:28 -0500
Subject: [PATCH 09/27] NFSD: Annotate the stateowner hash helpers with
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
Message-Id: <20270102-nfsd-must-hold-v1-9-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1869; i=cel@kernel.org;
 h=from:subject:message-id; bh=x9aEE0gygNnxmCUAoxmty9k72nBdne6oHGtFYxrL6AE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNw7iMWltjX0M7VuZw0EstkkvrayEhLqqpi0
 EQEZMP7WQmJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l3HsD/9ufPr4ySScHRNgYtAdp9nF03zIOrkGfYx5i9i297q7agA+FQjZ9m2ydaF33WYmTekpGnh
 JkQI9eYTLU0JrOW/9pM8ArpFdG25e48hCk2+THA32yrH3Ggy+g7nmhBChcB9ipV+RfCMlVrUOW8
 Iek8ENDPgL8iTILF3lN+rywmsQpXxUnkSwWsvjBu3OxZ2SzIoo0uFiXnTHLn+Aobc4frBnUC6yb
 3Z8zeJ73K6Glct6yusfPYspq0WzvgUbAd7ccJOmygN3osGmGz98QTJB4VhlOh+tyxBcxVr1P6nR
 EQ2Tz4VTZBdY6L8ii9bpizBtgoH3OqPl9u9YYNw26RoKOG1G90H0IslevnveVW+HUeF9c/Nn9GO
 SOLRZEt8cTPdrGmdph6+sserj2/fEp2BSRwFEIDtEETdH3EI4p2PrzOOvflDUdMaXGWkwXGFqpD
 iVfjj8lXYAsJlZjNhYnu10o6Ut6FaYDh3KXYSvGlWlo0RBIWHHrhlyBJWCQF/qkH//EHt/byyK9
 Ml19+XqlKwLnSS8fON+OxndhwaktPBKS5dud94woLjqyGHrNmetaJR2emrHGpz7dh+5rVEz1/j+
 BalMBtSkHBkMezTuMFbq6npKj/5E2DQrz3dRwZC/sHW9Ku321Kmr30zmHlV6LNY9GwHdCqJsVhC
 Wt+HAYHK2MPHAeQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

find_openstateowner_str(), hash_openowner(), and
find_lockowner_str_locked() assert with lockdep that the caller
holds the cl_lock of the nfs4_client passed to them. Lockdep checks
the assertion only on a kernel built with CONFIG_LOCKDEP, and only
at call sites that run. Clang's context analysis can check every
call site at build time, but only for a function annotated with
__must_hold().

Add the annotation to each of the three helpers. Keep the lockdep
assertions, which still cover builds that do not run context
analysis.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index f5bc70a563fc..8f338db34bf8 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -587,6 +587,7 @@ same_owner_str(struct nfs4_stateowner *sop, struct xdr_netobj *owner)
 static struct nfs4_openowner *
 find_openstateowner_str(unsigned int hashval, struct nfsd4_open *open,
 			struct nfs4_client *clp)
+	__must_hold(&clp->cl_lock)
 {
 	struct nfs4_stateowner *so;
 
@@ -5933,6 +5934,7 @@ static inline void *alloc_stateowner(struct kmem_cache *slab, struct xdr_netobj
 }
 
 static void hash_openowner(struct nfs4_openowner *oo, struct nfs4_client *clp, unsigned int strhashval)
+	__must_hold(&clp->cl_lock)
 {
 	lockdep_assert_held(&clp->cl_lock);
 
@@ -9468,6 +9470,7 @@ nfs4_set_lock_denied(struct file_lock *fl, struct nfs4_client *clp,
 
 static struct nfs4_lockowner *
 find_lockowner_str_locked(struct nfs4_client *clp, struct xdr_netobj *owner)
+	__must_hold(&clp->cl_lock)
 {
 	unsigned int strhashval = ownerstr_hashval(owner);
 	struct nfs4_stateowner *so;

-- 
2.98.0

