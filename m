Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914939;
	b=R0wCbvYjLA2JuY6WjiHxkm9evQLQXrGZ23r29kx8GmhqswdiSUfwG0zKtb74P+E1mlRq
	 1dX1BXf10SFJBHZHi8UfsMJ0lI1LhTiG0IfN3lnjwvwH5/b+adf7WZjB7MnNw7/zTjw4n
	 yJ22Z6pFtFlavHKoBqKxZvzirg3vCWnrP7xxVriq2q0fAI69uk/l0tG8lY87D6e5KuRyv
	 qJCXJCj16CrCkc3hBAHKW6+PYNoeql/Ur3WLNVobL2UiGh5c761L4BdPstGfX86C1SSek
	 XDaoW9V/xzU4l95Dtpb/XalfQqlkGOZUhuuKhm/lUqYJBN6JqLHstM9/jvslGo5/ZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914939;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gClgpBGgSG2C8QJqt0+xg5YwqTKru9wjD496XmUiOVQ=;
	b=vZrNHAqBovgBI6OYkK6Les8k3UJ4nKzB7h9nbdWWYPtQXQJJFelBl+WhRJxvtX22lyS1
	 Sg7XUMnY5P2zBROXWFc2+iKNJD2G/cDlT0tlza5lFMUzFFhGaWDnSm3NJUlxYAuH8LP8U
	 TRZ3CNTZ29Z2qe/DhsXPB4hl7GkXczG+4lw+q9EC93XGD0FHtry2ubALBlv/wb72y8kQh
	 DTaf9zcpzYjpjfdxtvoBu4o9gW0K93iCWNVmMmtphJPtbh7OQS5agl+rF3FZ1Rba/0tgK
	 pnyp5Zde4xFjAPG6LByn85SonUCeFsWLEk4dguYbKH+tEiDQn3IqXT0AWWqAMMPR5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=levPapis;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28265606A31F;
	Sat,  2 Jan 2027 18:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=levPapis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2B361F000EE;
	Sat,  2 Jan 2027 18:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914939;
	bh=gClgpBGgSG2C8QJqt0+xg5YwqTKru9wjD496XmUiOVQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=levPapis9F/DKZilOdscLZWRycRHgDRxTZJI4ZxFEJimoHZpE0TqCmQ3nRZt6Fytq
	 AqI0ex6sZaBdtgSpHj5Ml/rdsbeP3NEbTSu52lGChAKB5uZdRMHLKVQtE3cdQb5c2P
	 bZXIAHtxAMwBfZnh6baDUJEz+CGf7UroTShjo4+s3sjC8xnoOHSJTSlL1Uk/3d8zlp
	 cf8k0aVDV7nKZuHy3G4v91i1sTy/KziiBeVRCFTRdH6rDmKNPRlkiIkOYe7aLFCENN
	 hdTAOslEPoSm6A8DCAstszsgAf4OXuH7MP9xYSNMEQYuadzrS7ee8GXJxuo+Ztf5OR
	 QZ0CLXEVfp7bw==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:24 -0500
Subject: [PATCH 05/27] NFSD: Annotate nfsd4_recall_file_layout_locked()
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
Message-Id: <20270102-nfsd-must-hold-v1-5-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1092; i=cel@kernel.org;
 h=from:subject:message-id; bh=U+4h775FPgsc/RqLoGxeJML3WS8Ukde1CTNTnwAb1KY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwluWqHtBzFT3pLZxMQb6WkJw+2s3riFfEp
 GhYyRdKJ52JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l/9lEACY8l5G+6CJgK+/Txi2suhOnz+cyiQSbQUdhTuqDyW6NHX1Mo4b0xZAO9PWq6cFkeA3Dxe
 PCm2cD0YwW7ZYmqb+vUznEOrLr7IY2toMPu9Y9D+zIS78MqeruoRhBZYZhcrHwbtdcTR2/Hoqm2
 Mqqeg4ikRVaVLEE63NuQyomA11/cPmFY98uaJ0s53TplUhZbWui9HiI5OwL1302lmE1P9EwGCAO
 aCqFJZNiViO/nm3dSAesSBPMbvI7AhkaI+/HB/ulXc4U7Dqel5dGSwOffGvnTcWylXg2/2KQHCq
 UjjnCIy1dCxYEwmwCpBbM1SJF2+qhvQWVtBTz18Ysyq0Wh604OAy6UdMdaeaXobbbkD8Ioywfc9
 c/4uFC+VgeF14C2NMeUN5TM/QNwg83++XNAlqcTL0FIA3MFysK92WL1u38AeyM9fyONKaqIsnco
 CBFHeJhJICC7As8h1D5o505WAMS8k7VodWRPPFq9maCTYRMlM/jaNe44GB6kL7V8Yn+4aQZ43Hk
 oghqxjvSv6pc7eOmuUfHE/Ecn3AhGu/4IsJNjUz0Xpiq7HTAY+1C3QJHjnqvuTsKfZli0/cjf8j
 ky8lfwI6fUJPo45WmFE1XlWVTD8enY7PaEXslMUjJdSzvw0e1ipQOjtx8eu9UORAwr9sTSWtFe5
 83EokVM/hFjcbhA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_recall_file_layout_locked() asserts with lockdep that its
caller holds ls->ls_lock. Lockdep checks the assertion only on a
kernel built with CONFIG_LOCKDEP, and only at call sites that run.
Clang's context analysis can check every call site at build time,
but only for a function annotated with __must_hold().

Add the annotation. Keep the lockdep assertion, which still covers
builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20270101001818.5OsZYrkm-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4layouts.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfsd/nfs4layouts.c b/fs/nfsd/nfs4layouts.c
index 13133215e75b..a48fc7aedef1 100644
--- a/fs/nfsd/nfs4layouts.c
+++ b/fs/nfsd/nfs4layouts.c
@@ -492,6 +492,7 @@ nfsd4_preprocess_layout_stateid(struct svc_rqst *rqstp,
 
 static void
 nfsd4_recall_file_layout_locked(struct nfs4_layout_stateid *ls)
+	__must_hold(&ls->ls_lock)
 {
 	lockdep_assert_held(&ls->ls_lock);
 

-- 
2.98.0

