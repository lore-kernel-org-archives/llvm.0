Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914931;
	b=MjGdgXz+Y2oAQlrVs8qiWWL1j/tdzsPZHG4zBkxXs2Gb3C8iWndPZeCP8DjHWxsRvZlz
	 0Iyg/H3W7dZhHBa97p0CunNrko9XvL8Xaz2TZoWTpRLfIFjkhdGKs6Xx6vnt/LzsnGAwr
	 Qu7DWfUo6qjBRbxelY76MPQtR971GXmN06aTUgdw06WiZNNE9TajC5pYCa0KAKTsbI5Iz
	 g6VrVlfeRuvuuY0eVU3/eX2h4tb4Dbx8r2jg+r/IFD3gmvqGf3EFvElm4pqQW+wFwSHLR
	 BUAwg+7/ZkA6q4utD78gTkP8GvVw4GvDUR0OhvjqsnWQKIvVoDZyr6uDgetiJgqeo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914931;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xHS7mYZeXAS0ur3Y6FDtm+zih0KmkPfYvOuP7Tdatos=;
	b=iVBIguwiffcbPyDyzfTrMefzejs7geoqXn1S/OhPUt/2KQb1FM5iMaLS2S8j0sPy5G96
	 /aCXitv0m5LWdLlmrU89XTI0PyuJTF/14UbJckjWkktiJRBqQ5wyBoylZ2ZwN8/9JR6PQ
	 rhKu8aKeaV9tG4CNFzj7u4fnjTvngxukSDjgQdSRauY42f1jnGSW/nlP/WC+dAyEqAGRx
	 xEXcHc3Q8v3gdgunPU7dNniLZKwvR3anCu4ub9NmZkZbvKoSYWmU5Kze0G3Ay6MNDWkfR
	 jqm529k+a/PTyPOlL9Q0bGeuKnU6hwT9eFdEYsLQiLuQR9zRle3aiqkfynmAZZsAgSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEe43WEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AFD606A31F;
	Sat,  2 Jan 2027 18:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEe43WEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FDA41F000C4;
	Sat,  2 Jan 2027 18:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914931;
	bh=xHS7mYZeXAS0ur3Y6FDtm+zih0KmkPfYvOuP7Tdatos=;
	h=From:Subject:Date:To:Cc;
	b=eEe43WEYR2qP9axdQy7Q/uzfB9gY+hP6nehLC+wD40IKNoE+ZRjpHfeObA4bszdv7
	 VLfMY1cUsP7cG//fDISlGYNYztM6OFJZrd0DVX1sihNy2SBZxptg7akYjaHIbuyEtE
	 uML9yqnh+xmyDmDpWXRSoseqckjmc/Lq4T2zOyHoa1y+PQQgAz1UraLK8EOLG0kNkr
	 UtnBb798mjgsBXT5O76EqCEEMyI9cskSsDH2hBqNuaP+gKCmr3dG15aIcA2Q47+9XO
	 Fd//nTW6mxX6mxVsW7wW+nU0K3ygTGKv9ZHJ0AIvgDsRNA52tME4Pgz0DLPc0UaIMg
	 aJTHYuH4l07mg==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH 00/27] NFSD: Enable Clang's context analysis in fs/nfsd/
Date: Sat, 02 Jan 2027 13:35:19 -0500
Message-Id: <20270102-nfsd-must-hold-v1-0-10e1aa1d514f@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMywrDIBCF4VeRWUeq9pLiq5QuvEzilNQEx5RCy
 LsX0+X5OXwbMBZCBis2KPghpjmDFboTEJLLI0qKYAUYZXqllZF54CjfK1eZ5inKqw7nW4x3Zfo
 LdAKWggN9D/Dx/G9e/QtDbUp7eMcofXE5pJYCTqfDrMiV8gj7/gPCB8SnlQAAAA==
X-Change-ID: 20270102-nfsd-must-hold-51c36dd80274
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: linux-nfs@vger.kernel.org, llvm@lists.linux.dev, 
 kernel test robot <lkp@intel.com>, Julia Lawall <julia.lawall@inria.fr>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4549; i=cel@kernel.org;
 h=from:subject:message-id; bh=ARdtzlta4f9ztixkd6kAYBWql34/Mi7BfjFDkRR0BGI=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNpIiWYEuHjWCxsRywddqKK4lBQf4H0rj+kA
 Aya821UKGaJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDaQAKCRAzarMzb2Z/
 l9q9D/4riiHVnF9mDXZgqFuJrAKpgGGVRWQNZfWUNB5SnlVptNiGMddBrWhKoVl1+7QMD75o23f
 1FWlWr7ZI0esUbMkbMYXNZYfH9Lo+Dbhor2mRkQvdMwSC81LdWjTH4Lgvew4ib6UE/cuz+6Wk1Y
 cxC5bfODCQg1y14kitT1xIZLBQiApeRcCXatPJrYUHz5OyeCG9Ug2NI8fZ8PmvHnkVvudVasb5K
 sG8gUWOgYN21yf9D8eCUA7P12L5n00Cb13dzoHal+oP2uJjc35Xxrqhm7P2f2EtHSlUh+Atp3DE
 9mUwTJS/f5IIbRSy7GXb9xqSYExPlKWzql0kmh2J07nR6UPxguimkjPgdb3uvs9LbSUeqqDRKn4
 HEClWEhdcNKMIfb8n+uklXtkLD18j1ss5TfdG4Xc+hIwTMSnYLJrvTbKbUPyWKur4kWAxIKQ9MX
 l2Tc0aeTxMUTGJmgoXJVpR7hbGukM67UM9Q8gEg+J28lmWHMZ9DfraZoaG7+o3U5Vik7yPJbuMN
 lI+znuOizsDfREyWzpBazJRtxKozE0Lya077/HjLxR5l5ex9JX1rAzPqdX9ySKuCv6B5jcPulyY
 S5xoiQsiTIxqyetVrSfU+DmeX49F07nuA0wRF9Pim2ye+kgsWgGB2QBROdIgZ7EAOtYgtRNjwiX
 7GEXziSKFYAPvrg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The kernel test robot reports NFSD functions that assert a lock
with lockdep_assert_held() but carry no __must_hold() annotation.
Lockdep checks an assertion only at call sites that run, on a
kernel built with CONFIG_LOCKDEP. Clang's context analysis checks
every call site at build time, but only for an annotated function.
fs/nfsd does not enable context analysis today, so the compiler
has never evaluated the annotations NFSD already carries, and some
of them do not compile once it does (patches 18-20).

Clang compares the lock expression in a __must_hold() annotation
with the caller's lock expression structurally, and the annotation
can name only a parameter or a global. A helper that finds its lock
through a pointer chain or through net_generic() therefore cannot
be annotated in a form its callers satisfy. After this series, such
a helper takes the lock's owner as a parameter (patches 13-16).
Each caller passes the object that the helper derived before.

nfsd_net_try_get() and nfsd_net_put() lose their RCU annotations
instead of gaining corrected ones (patch 20), because
nfsd_open_local_fh() calls both functions without holding the RCU
read lock.

Context analysis does not follow a lock that one function takes
and its caller releases unless the hand-off is annotated. Most
such functions in NFSD return a status and take __cond_acquires().
init_open_stateid() and init_lock_stateid() return the locked
stateid instead, so their bodies are exempt from analysis (patch
24). Only nfsd4_lock() changes its control flow (patch 25).

The last patch sets CONTEXT_ANALYSIS in fs/nfsd/Makefile, and the
patches before it exist to make that build clean. However,
fh_fill_pre_attrs() stays unannotated. Its callers take the
inode's i_rwsem with inode_lock(), start_creating(),
start_removing(), or start_renaming(), and none of those VFS
helpers is annotated, so context analysis would warn at every call
site.

The series was created and reviewed by LLM agents. After this series
is applied, fs/nfsd/ builds on arm64 with clang 23.1.8 and
CONFIG_WARN_CONTEXT_ANALYSIS=y without a warning.

---
Chuck Lever (27):
      NFSD: Annotate nfsd_file_dispose_list_delayed() with __must_hold()
      NFSD: Annotate nfsd_nl_listener_set_msgsize() with __must_hold()
      NFSD: Annotate __nfsd_startup_generic() with __must_hold()
      NFSD: Annotate nfsd4_unhash_cpntf_state() with __must_hold()
      NFSD: Annotate nfsd4_recall_file_layout_locked() with __must_hold()
      NFSD: Annotate nfsd4_fence_backoff() with __must_hold()
      NFSD: Annotate the fi_lock helpers in nfs4state.c with __must_hold()
      NFSD: Annotate the client lookup helpers with __must_hold()
      NFSD: Annotate the stateowner hash helpers with __must_hold()
      NFSD: Annotate revoke_ol_stid() with __must_hold()
      NFSD: Annotate the state revocation entry points with __must_hold()
      NFSD: Annotate the clientid assignment helpers with __must_hold()
      NFSD: Pass the nfs4_client to helpers that need its cl_lock
      NFSD: Pass the nfsd_net to helpers that need client_lock
      NFSD: Pass the nfs4_file to two helpers that need its fi_lock
      NFSD: Pass the nfsd_net to helpers that need deleg_lock
      NFSD: Annotate the copy-notify revoke helpers with __must_hold()
      NFSD: Name the seq_file in the states_start() lock annotations
      NFSD: Annotate nfsd_file_cond_queue() as holding RCU shared
      NFSD: Remove the RCU annotations from nfsd_net_try_get() and nfsd_net_put()
      NFSD: Annotate nfsd_file_lookup_locked() with __must_hold_shared()
      NFSD: Annotate nfsd4_preprocess_layout_stateid() with __cond_acquires()
      NFSD: Pass the nfs4_client to nfsd4_drop_revoked_stid()
      NFSD: Annotate the functions that return with st_mutex held
      NFSD: Leave nfsd4_lock() early when there is no lock stateid
      NFSD: Tell context analysis about the nfsd_mutex hand-off in nfsd()
      NFSD: Enable context analysis

 fs/nfsd/Makefile      |   2 +
 fs/nfsd/filecache.c   |   4 +-
 fs/nfsd/nfs4layouts.c |   2 +
 fs/nfsd/nfs4state.c   | 414 +++++++++++++++++++++++++++++---------------------
 fs/nfsd/nfsctl.c      |   1 +
 fs/nfsd/nfssvc.c      |  11 +-
 fs/nfsd/pnfs.h        |   3 +-
 fs/nfsd/state.h       |  13 +-
 8 files changed, 264 insertions(+), 186 deletions(-)
---
base-commit: c3895162afa51010800d513bc0a2b77b2914f943
change-id: 20270102-nfsd-must-hold-51c36dd80274

Best regards,
--  
Chuck Lever <cel@kernel.org>

