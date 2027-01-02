Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914943;
	b=QvX/xCSWBm7c+3ajxwPr7H5HehbDfRIBbtN8RXjFOaD5EuT9BhLVh8AEDHzQEo8OONp6
	 GTu3tsO4BiavfacHwWcBffx6ED7LVE2HS4qP1dAQ+Ba8zQwnRtDYIXfVvpVVNkgUmCmL6
	 4HCNd2bWlUqyBCWdBNE147h7Lj1VchcXv3WwuFwzIcsvzni/WRqIHXCaNFHKaytc/ziY6
	 4qW8toCXavuefjaPb4dB95qkjqRDLQfDaZNFNYU8daNGnNTqHewH33JgiCDF4DIrKhtze
	 P4V/p1C8+noX2rflU2/2W5/1XO6xADWEmtRtnzgfh9XlQjLRskdeCbTx5AK25U3q4cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914943;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MdusfJ1BFbLpD+BkF8OGUsqDwtq1N2CpE7O3mrxUjco=;
	b=5qgrV0qMw44H7dA43/xWWHqpRCEs5w0Ylzvr2akYriCbl/QTuFifwarogtln2iEZYOt1
	 r5YwExiIao0TpcHTpCnVq5JSf5geq0XHMq11HJ2fsWogVCNDkV5ur2FuM3U7GFEPTzDQ+
	 A3BocHT/W7uTQoEOBdyhJF8DW+4rqF/ga4A3laWeaWpPwbUjB/+M/9NOxjbIutW5DZGpI
	 R4MuF/zz//jhvkSKruCw321y4kNRBk1nidDF7aE60DkNHraAF1omlqbZuuOTmmBUM0r/Z
	 jVkY1gmlp3w5jTsHYB/tU45A/P+//PZQr1Si62rXelqHQH0zvt0BefAoqEE1mwSsUGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuawwym1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623B8606A31F;
	Sat,  2 Jan 2027 18:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuawwym1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DC0B1F000C4;
	Sat,  2 Jan 2027 18:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914942;
	bh=MdusfJ1BFbLpD+BkF8OGUsqDwtq1N2CpE7O3mrxUjco=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cuawwym1ZTtsQCCV4RafYKKfyHog2a3n4cicM5lBVv5meJm5IRkDZtxnd2USUkXn6
	 JyVMG+AifxlWZTb7BDs3cz10S2KlKOw62YGJfZjp3mbVbEENmmS7nUldeRdOMzWo2a
	 mKJj3u1GdK4XtTJU+gYXA90GVFiksPiuk3Pf9nZt90iFnk0WWtpRfUylktQwEGQc6k
	 yBI6x1lNMWnC+OM9tVVRnonpY0FKM/D85xIt+RzDq7tQOan+9fNDfdGDEr+z1Br1/+
	 mycuIt+x2601CN8msnFoB+f+0vMbg9arBK/rGXfjK/5QFZ+DzBY+RJ8x+wZnarKc5w
	 6X3wHHabRc5PQ==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:26 -0500
Subject: [PATCH 07/27] NFSD: Annotate the fi_lock helpers in nfs4state.c
 with __must_hold()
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
Message-Id: <20270102-nfsd-must-hold-v1-7-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3303; i=cel@kernel.org;
 h=from:subject:message-id; bh=lszALwslKP4jAkBDDXdE9iaSJKWDW9ZXNKqt6Uku11k=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwi9MVmNWS6BmBpuflzD8Rzhr571JTb0LVB
 ogFL6RteACJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l/iAD/9oZ/4WShkpU546bq56lfqNCuMSHspELzZtBQjR87GlMkfX/LUjC8sDOGEGQYLGUS1st6K
 TI+B+wbWV73tmLo/2AwwBOGpDvopUlbt+MBeD9PFE2i05Z5xhjw/lW52PguFaJDAaT8SKg3dZvR
 oFQgxSo9uG8ZIiuBwNVJaqyhu/HEm07ny8VgYImotWPZXPKU68q2MoQi3SuOwb0g6e1FcPOpSeR
 kiZL6L8720LzO0HH4K2iinZI2hM5w/wYdpT1In43WdNqhY++6CPs9IycyCOTtiD81GsztS2u1KM
 ovfM9v15AHrfu94rOJANC+qFkWY8IWX70SSgBytnBpFZztBnfbODUF1WNbxKZVfcotlWjloXLEZ
 moBw7GdFAJLSUkLuWjU1IP7nu9JXu2AwpLKea7Av6s+raf4kesJcwPr8KNgiLtJHoEiaeLFiBR9
 UKFoPU6XHTY4Dan/zfZKrU25FgblTvA7EHr85IGnQ/Jz4z2a9Un6Iz2hDSgBl45FdvHVkcVhyFs
 w6jnheXc7uLYNSfIO1QGQfQ8lA2652m6w41syZz3SzcjVlTPLFT7rIvmOWKhivI+v6AMpeeEtq1
 X+r/rCfQCMqjKGDejcS6Pl1e3GkqhracQ3CQChLZxnCg4pO6SoK3TLjBmokCJSLkEEzCdoUSx/w
 2osuf0Mlg43wVXw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The helpers in nfs4state.c that need the fi_lock of the nfs4_file
passed to them assert with lockdep that the caller holds that lock.
Lockdep checks the assertion only on a kernel built with
CONFIG_LOCKDEP, and only at call sites that run. Clang's context
analysis can check every call site at build time, but only for a
function annotated with __must_hold().

Add the annotation to each of these helpers. Keep the lockdep
assertions, which still cover builds that do not run context
analysis.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4state.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index b71593037a2e..8484c41d4b96 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -628,6 +628,7 @@ put_nfs4_file(struct nfs4_file *fi)
 
 static struct nfsd_file *
 find_writeable_file_locked(struct nfs4_file *f)
+	__must_hold(&f->fi_lock)
 {
 	struct nfsd_file *ret;
 
@@ -653,6 +654,7 @@ find_writeable_file(struct nfs4_file *f)
 
 static struct nfsd_file *
 find_readable_file_locked(struct nfs4_file *f)
+	__must_hold(&f->fi_lock)
 {
 	struct nfsd_file *ret;
 
@@ -695,6 +697,7 @@ find_any_file(struct nfs4_file *f)
 }
 
 static struct nfsd_file *find_any_file_locked(struct nfs4_file *f)
+	__must_hold(&f->fi_lock)
 {
 	lockdep_assert_held(&f->fi_lock);
 
@@ -761,6 +764,7 @@ static const struct rhashtable_params nfs4_file_rhash_params = {
 static bool
 nfs4_resolve_deny_conflicts_locked(struct nfs4_file *fp, bool new_stp,
 		struct nfs4_ol_stateid *stp, u32 access, bool share_access)
+	__must_hold(&fp->fi_lock)
 {
 	struct nfs4_ol_stateid *st;
 	bool resolvable = true;
@@ -795,6 +799,7 @@ nfs4_resolve_deny_conflicts_locked(struct nfs4_file *fp, bool new_stp,
 
 static void
 __nfs4_file_get_access(struct nfs4_file *fp, u32 access)
+	__must_hold(&fp->fi_lock)
 {
 	lockdep_assert_held(&fp->fi_lock);
 
@@ -806,6 +811,7 @@ __nfs4_file_get_access(struct nfs4_file *fp, u32 access)
 
 static __be32
 nfs4_file_get_access(struct nfs4_file *fp, u32 access)
+	__must_hold(&fp->fi_lock)
 {
 	lockdep_assert_held(&fp->fi_lock);
 
@@ -1578,6 +1584,7 @@ static void destroy_unhashed_deleg(struct nfs4_delegation *dp)
 
 static struct nfs4_delegation *
 nfs4_delegation_exists(struct nfs4_client *clp, struct nfs4_file *fp)
+	__must_hold(&fp->fi_lock)
 {
 	struct nfs4_delegation *searchdp = NULL;
 	struct nfs4_client *searchclp = NULL;
@@ -1610,6 +1617,7 @@ nfs4_delegation_exists(struct nfs4_client *clp, struct nfs4_file *fp)
 
 static int
 hash_delegation_locked(struct nfs4_delegation *dp, struct nfs4_file *fp)
+	__must_hold(&fp->fi_lock)
 {
 	struct nfs4_client *clp = dp->dl_stid.sc_client;
 	struct nfsd_net *nn = net_generic(clp->net, nfsd_net_id);
@@ -5948,6 +5956,7 @@ static const struct nfs4_stateowner_operations openowner_ops = {
 
 static struct nfs4_ol_stateid *
 nfsd4_find_existing_open(struct nfs4_file *fp, struct nfsd4_open *open)
+	__must_hold(&fp->fi_lock)
 {
 	struct nfs4_ol_stateid *local, *ret = NULL;
 	struct nfs4_openowner *oo = open->op_openowner;

-- 
2.98.0

