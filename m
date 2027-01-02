Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914962;
	b=k3e+1ityku15dcQon/aJuB97MAZ/q8tbeqZoo8YsTBdPHYQi4C02cHGYF+sn7WV2ZOyn
	 LKBZqLRVsr7IgT6UCTYkEoQxbFmhRhoX//RN2I/f1OVMrJ3hyDXeJVju0JIZlZrXoBk0j
	 gK/O/CXYG5T43mKVDrzPxDUw2Trv0spFyDTBZlUOgkAgLhPtWRtfaPqndYoaTFzij6MFo
	 JWwohQKPiRSEa6SJJAFCnQ8o4U15UzhrPcySICZ6p3Ifpwwosdg+r+DLQdsoPqZoXSRka
	 EZNjIrqAoFWaYDVmJVUwdN8LiQbB3DA3Hqz5lPgbUTedox5pJ3Pdk4rzWETV78M3JWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914962;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mHk4+t1RY6HBQQeOwz5VmuPS9vfmZrgzq8md1A1O0C0=;
	b=h5ftAEnjHsQoEfUIGjaantBs2wP09QoDaX1zQewEt7EgBxOyjSOhG8vUfitBX6BVOcWt
	 6r3uX2oOqW9IdOTo7GIG44NTxKRSfDvMOQBCsaM5dzx7atmtvk7TQJP9a0Smc9iVzS2jN
	 +wZsBd/IqiWdWmrVQxjD4IKSr82a32e6ZGqqYt1nufc1nr+kuA9ZGL492bjoVyMaikRNz
	 DpY54up2esWMxZqjbuPl5F0JppqRB0vhOJqDntlQgiXEJ30APlT2imBlIPgoHzkZuT0PO
	 qGP27hkg1/g2EgL/Mz4dJW7vmlNpL696QuYnL+29P7UARdR8PCNfgn3CaJRUfRwp/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c16Vgvfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B9F606A31F;
	Sat,  2 Jan 2027 18:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c16Vgvfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D661F000D0;
	Sat,  2 Jan 2027 18:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914962;
	bh=mHk4+t1RY6HBQQeOwz5VmuPS9vfmZrgzq8md1A1O0C0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c16VgvfhEQqISU675aSbOWr3KUMiVhVLZWHcaBA0b3ove+yExcsSjq8uPa9WIB+3k
	 q6Tf4joB3epiyvn2+SWlnzsVbyMcL81MENETNvTheNr3uMnLeRZmHaMLcYSsx5hTAO
	 MAzSyX1g35fPDT6N1Vu2mnfciFQFeqN6qWTt9aeZdSgE/BtiLlWCHRhg0l9IQYRSuY
	 JMLRmd+g9DmNIpIZJh+zeKl6b9FHgW9C1/IB9xIbLrnHb3fXmisElvEseGokiMbtRb
	 IAyKlL/RFHuMPr/+LU3KkRqwlDRQIbBR/kAUxC6fgsmTYbqeJ5GW0HWQGxwrTyMzjm
	 nBVpRnpUKjkuA==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:39 -0500
Subject: [PATCH 20/27] NFSD: Remove the RCU annotations from
 nfsd_net_try_get() and nfsd_net_put()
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
Message-Id: <20270102-nfsd-must-hold-v1-20-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1710; i=cel@kernel.org;
 h=from:subject:message-id; bh=jw2IOcj4/YQiRStQnvqImY2qTLxaZc7uqS6dbl4JRUA=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNw2vs4zH+8mnt7e7aLf6w2CdYsszyYvgsBU
 vJLmEZrk8yJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 lx5vEAC20BB+V6OJ2sx5C/e8iSKISe1CCpscXE9RlUw+iRLws5j+Gf5BNEaU5yzsI8nv2L5d8FW
 RnXlmv9w/fXfctrcTs9iras3uiAmzlzR9duNeyR6HykVuwXkLaZr4ApM4LQTWkmqC5+h9XX5F+O
 y9hqHtXafcrhtc9ZTl6fVqDOXenTfPzoXVz/+eGUCNnO7/vTZjY6aTsaULAotaO/qxThBQDdXw+
 Tqm+CVHqE9LAXBQBdE0xXv87ZhBblM7JKPdARJYVNXxy38z3H/WGAdQmsDxcFwNtoHStJ2tjD1F
 uENe0b75IXcmzG6z48Amggd85z0i+3TKjZxjkbFjtx9O83mGwtVx76rLjTzbJV/wsB4MNzVkPQd
 iz8vUnmJRhz9TTcqq61nNmWmqmxE9aagwJ+FmhXYfzijX49RvKRmxXEWddJ2M1021bK8doAu3g5
 CBqMhd2yAl+bUFLohSSY1xikKCwGKG7832rUhLJYtKLnzXInEU5OAHDjYsA16gPAyI72ssBKplV
 b4vOjdu/uIIaudmDX+V/VC6upV/jQPlwka5O8iadHE+RYg7GrePpPh8tXzmtzotVfH9taNb+s+H
 Ua28xKuvxLAFDZLADmH+AJmwT3vTpQSMPgB4JUPEbfKdtSFsdvjdIOgfhkXpLJQSp4RGn72ezSw
 dc2SDUo6B2M0Tgw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd_net_try_get() and nfsd_net_put() are annotated with
__must_hold(rcu). The context lock for RCU is named RCU, so Clang's
context analysis fails to compile nfssvc.c with "use of undeclared
identifier 'rcu'". A build without context analysis discards the
argument, so nothing has reported the mistake.

Correcting the name does not make the annotations true.
Commit 65f2a5c36635 ("nfs_common: fix race in NFS calls to
nfsd_file_put_local() and nfsd_serv_put()") added them for the NFS
client, which calls both functions through nfs_to and holds the RCU
read lock so that the nfsd module cannot be unloaded before the
call returns. nfsd_open_local_fh() also calls both functions, from
inside NFSD, and does not hold the RCU read lock.

Remove both annotations. nfs_open_local_fh() and
nfs_to_nfsd_net_put() already take the RCU read lock on the NFS
client's side of the call.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfssvc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfssvc.c b/fs/nfsd/nfssvc.c
index d4cbb6e04c6e..65b3c402a020 100644
--- a/fs/nfsd/nfssvc.c
+++ b/fs/nfsd/nfssvc.c
@@ -215,14 +215,14 @@ bool nfsd_v4client(struct svc_rqst *rqstp)
 	return rqstp && rqstp->rq_prog == NFS_PROGRAM && rqstp->rq_vers == 4;
 }
 
-bool nfsd_net_try_get(struct net *net) __must_hold(rcu)
+bool nfsd_net_try_get(struct net *net)
 {
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 
 	return (nn && percpu_ref_tryget_live(&nn->nfsd_net_ref));
 }
 
-void nfsd_net_put(struct net *net) __must_hold(rcu)
+void nfsd_net_put(struct net *net)
 {
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
 

-- 
2.98.0

