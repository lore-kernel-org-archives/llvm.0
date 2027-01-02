Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914934;
	b=htOJQwV4sNsgSPgDrTtoptmBpSZhaQ51cbWfas/dIxDAv0Dz5xjznenMSspojLjAeokT
	 eE7oSohlhxBV+bhG6tgYXuz1B88OYX9KNKKRjd/T6QLiGOd1gBsy+fyOoRhSwdhGKFVPj
	 45QKMFBDEOdHwaZsOi7Z8rnJ3e7b/F6U601F4FZLA5e+i3I43MO/eNv/pSYC1PMD6aOph
	 KxxgMilgWkoPnD8slfPZ2IpzwuxuhqFo4AynojE248AUrjzUKJas8iyMj8hX+e8x/KQMi
	 WdR4MFe+qX5gKDJC/FJ20wmbwcui4XjQzM11W2TcEfmJOERfRQuuKKMinwZLgK8FIDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914934;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vkW/fklJwbwX0JOI/vxflKo2viw5N1waoGnqtfP5flw=;
	b=2xjCcl0b4tDjIG32ybhaJGoL3Os3nUEVfxAs0v/ksSS/34vCa1Vd05ojTvTNa1z2qbSr
	 EGqT9ovhqYlG5Vwh3/LPa3WHyMVQ80woog/lsKYo/UqEZbAJHTlwOo2031iCgCCOI7YGy
	 5gBTksOqMLgu328NHilQPQPHkiB7aHVK9jhx4+CWaaJ5xjClw9kYys4eYQxLqYvUWJ7jf
	 RkoNlz/mJqPWsZj9bBBp0BB8kHVQU87wcXcJsXLs/u7aifNsDEv0hVMVizj+3b/mwXqcv
	 mGD2nr+HUxfVk+nfb2ZHdIkVFzK5w4Umx8CouoelHqFsc0ggY6wh5MH/93vvEP+MPwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsKUCi87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4E2606A31F;
	Sat,  2 Jan 2027 18:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsKUCi87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7AB1F000C4;
	Sat,  2 Jan 2027 18:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914934;
	bh=vkW/fklJwbwX0JOI/vxflKo2viw5N1waoGnqtfP5flw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EsKUCi87RhBgCnhw2bSzvoMURlgAgM7KElmzMH9df2JOOsNdTvbFDUMHHYb+gr0t4
	 aEvoSexFBFyxeM5iorbNHjTHweYcHjonM7oCsMwDAeT1elrjR1mWCXrmPKE1rGl9EK
	 dGRsJCMrL08cEhx33aTKwOp1bgOsURdEad9Mn+TGjbiWHefIr5PaTFsxUVnylNpHbH
	 KHaeE6NwbX3B40i8QbUWTIn5dJAhqohb3zaG0FMfndRBCVazp2WhZj0IyWyrxA/lx2
	 6fJYkPuKpWLosO6sKnCUYpkilEIfhLROrrswtZXREr0GRPy+j4TFCehUjQWj2xUpaO
	 lMjMcmWin0gVA==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:21 -0500
Subject: [PATCH 02/27] NFSD: Annotate nfsd_nl_listener_set_msgsize() with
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
Message-Id: <20270102-nfsd-must-hold-v1-2-10e1aa1d514f@kernel.org>
References: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
In-Reply-To: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-nfs@vger.kernel.org, llvm@lists.linux.dev, 
 kernel test robot <lkp@intel.com>, Julia Lawall <julia.lawall@inria.fr>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1209; i=cel@kernel.org;
 h=from:subject:message-id; bh=7Fp68XrFocrfWR1t5LGhM0+HOOXA+LPUxtmdmnFuOXQ=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNw8pkXdpEoia/B/GKMI+OJuyKN5otvWmc/b
 OCVjDgEIPyJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l4MiEACQFcVuMe1+y/I+ikmMBnwuxYtNZS88GiuoYSTj+dw9zeyiFSZFBXrER65rJyRBFUrgqdf
 I9T1gi1/2ZsR9sB+JQo0AJ4BzTkprYZqqCRqQDIOs7QIKD9GlfAKYZocQRJkjPI1fMSpuqWOtsp
 NZZ70jkC3w0Y4ChhHuEKk5P259C3TYVqkvlakS2xsRiSwqqWCAcE9mXB1gCHz2GcoPfCoc0uhJP
 8bsUn8reS7VSttA6Z/zNUp7uWLGZVOuAG2V2Xwrg62japC4dHEmX7rm0V7bIJhFYj4bjAOF9sce
 Nn0Hm3R2tqKDFrNTbHCnW2CE7czEtms0rd+eCYY1UrUa19DdIpj0BXFmp60vGfLhLdmfoNC7YmP
 OU8FwhfL0ud4HvAE5gVRRLUazViQhMKFko3xI6EhCgDImRtaRwhdMgfQtzX3lWxtJllYvZkajMn
 i3iDzElImD70HczAUMiA60sfHpap114ZBi9R3UL6LIj1bQYeJDrskJhzwvfNcTQjpcFH2SxUZM1
 4ad4D6vRURwSQQmgY4rXjYNtlDPe1EdWl9dvXel3JvKupXrmDQTKz4kf9KgwyN2om6hF/xYs802
 i71jX1ohYmJzYzJ87IK69KbBJUdHDbapzPYgoOtpQwgJxA254CaQEs0VDRXae45v9LeIaBdVe6E
 PQGA0c2qddstlfA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd_nl_listener_set_msgsize() asserts with lockdep that its caller
holds nn->nfsd_mutex. Lockdep checks the assertion only on a kernel
built with CONFIG_LOCKDEP, and only at call sites that run. Clang's
context analysis can check every call site at build time, but only
for a function annotated with __must_hold().

Add the annotation. Keep the lockdep assertion, which still covers
builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Closes: https://lore.kernel.org/r/20261229071255.l0PMALfp-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfsctl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 1cf598edd05a..da7ab01afc1d 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -2024,6 +2024,7 @@ static int nfsd_nl_validate_listeners(struct genl_info *info)
 
 static size_t nfsd_nl_listener_set_msgsize(struct nfsd_net *nn,
 					   struct svc_serv *serv)
+	__must_hold(&nn->nfsd_mutex)
 {
 	size_t size = GENL_HDRLEN +		    /* genlmsg_iput() */
 		      nla_total_size(0);	    /* userspace-rpcbind */

-- 
2.98.0

