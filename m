Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914949;
	b=CNRMaRrOHQiTKF4qlmeoqab6ygd2aPl5eSDAh7zLz9Ct68I8IxODRRfOLYnHUoGJjf6g
	 FdzZr836vii30ecVd3N2ArPz2G6Ra87QbErqN5BPh5VC8NbvpB98PjewM70PD1yPeKjl0
	 ooKy+bQAJbpG9DPyxjaH1c2yyLLD6zjIbDK9NfDbX2qFmh8+x/b4erjGD2H5fnfRg3u5P
	 vGDsDum6dLNFErTdAT3bpmfI9sWubGTSJNwQWOa6Gcymah0d+ttNcJk4lKhAJjo/glmQz
	 l1RydB7fxugjCODbaY++oPfx7x3Sg6jv/74ekLkEDQ/qEuRM5msYmdlI9z1hwriUzhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914949;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=37gXZcMhZxlDeFpYw7Xy7H846uYKQxHEZNXEeJwsQLA=;
	b=K/0y9mVRQA0r7CWFIhIXD4ZkOUrvdvGWOD4w0oJwltc4I1pSBIaGkYBMI2owyq4bpPvU
	 RgDF8Lk9n/12WJnfejny0taOTgQGqthH3Ko/U645Se2ZbxwLn8IkvZeTcqe+ECBfIBKwN
	 nS8eciafXzd7LzUbYPIEJyqqtq9jZH2868wjnVbaji152vpXqXaKu1TjxLN3xCg01+sG5
	 mH5dwuq4ngnXxoOt/ZhFcZY5pQMeQxnxdSRD51mK2d2Hwqn/NHgIUnF2KYeORmRzIWlys
	 bHFmWf3U3YJ7KEfPFM8piPRyHzumomYYueCRNp/snelAPFT5UqHicY3h+Svq/ob538w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHOH9TtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F57606A31F;
	Sat,  2 Jan 2027 18:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHOH9TtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDDAF1F000CA;
	Sat,  2 Jan 2027 18:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914949;
	bh=37gXZcMhZxlDeFpYw7Xy7H846uYKQxHEZNXEeJwsQLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dHOH9TtHiwe676oqS7ACtHb0PBcQRX4YsRGFwPXJqxXNZ1l5TujuZx3hzCzMJBn7n
	 aqAfQyu7KNeB2Ranz2rjzglPgMts9+xNq6gJT/YTenYeqYham2pvEIFWD0TgfrnDXT
	 JNGJmG6ufMKvu7o50+A+FAEUFcFdL8TvKIEECtR1k1dh/2OJ2vWfjhKA0pmyCL87xA
	 1NxX20XVZX0rTHXUsMa7+f6tKcZXuggMTzwaPzpj3HRvjOYi3LywVJMzcr5si2+YF9
	 yx9Qsn3MgnEfdlpx4yNAQ9t2xW36Sl4KI3ONSjR5domAMsN7nndpM+geewCsU5uLuO
	 KGfdEHIOyEQbw==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:30 -0500
Subject: [PATCH 11/27] NFSD: Annotate the state revocation entry points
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
Message-Id: <20270102-nfsd-must-hold-v1-11-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1904; i=cel@kernel.org;
 h=from:subject:message-id; bh=7GyehgipRzyYkRLO/9ApbjJGFQ04hh0ME7SD+3sAU5U=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwIeAbboUWmGUVJEMwc8q1OBOlKgHrgKO9L
 9fjZK2DQCGJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 lymCEAC6l/jrXbFxHCYBZybckCgI+bzmoPGouutHi0kK+Whs/lAgtviCg/h5igCMyyoGU0Qieax
 k1313gZcAcash0x2MRLclPdkvAq95l8BU7Pg5P0S6/KOmNNma5Opk2w63QSY2UObdYLxzOHhhDJ
 Oa43eT/VyffxxgmFV/KRb0uOW5YPQPJZ5PDT6ER2OZHnPWtD9/YnFn0KncAdJEzKza5VeqxMAP2
 LAYXpVWAYnmGV1Te3sXuhbT0C5OdvUMYCq0E8qyAGN/QapHDxD0BXT2kL02FCMtpylU0AKS1TQR
 3BH8frXx2NH/21vsqa192e++TtPFN9PbtHlheCiAblhAoRR1G9j5eDikWw1Sc/Bcg/ZNeX67iv1
 FBOAaSa6qsUkXWA2+xvZwj5dB17POvk8NJdnqkRXTy5n7r3BhRwImQMlt7UJ30AQEEBp7ch1Ry6
 8s4ZqYZFtSOsH0z9QrKLKPGzfbAx+99RBjMbQTFM1WOL2nLIdwTL9cCuCwYSovdKk9OOlvy+dh8
 qGva3so+CfU88LLo+MgD/FameAi1u3e0P17RijqougPzxW+Xy2TRkUB0LQAUy5TlPkDLdTiOlvZ
 St3hhZdFhUYtvsrRae9nk92DKoCXLPhxgomUP7t7kycXLU0oUMSpfiTQBBxg3Uy/0A59RkVic2R
 +W76qAcEkehEXKQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfsd4_revoke_states() and nfsd4_revoke_export_states() assert with
lockdep that the caller holds nn->nfsd_mutex. Lockdep checks the
assertion only on a kernel built with CONFIG_LOCKDEP, and only at
call sites that run. Clang's context analysis can check every call
site at build time, but only for a function annotated with
__must_hold().

Add the annotation to both prototypes in state.h, where the callers
in nfsctl.c see it. The annotation dereferences struct nfsd_net, so
include netns.h in state.h to make that type complete there. Keep
the lockdep assertions for builds that do not run context analysis.

Reported-by: kernel test robot <lkp@intel.com>
Link: https://lore.kernel.org/oe-kbuild-all/20261231222310.krc0NxJh-lkp@intel.com/
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/state.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index baa92aad7e4f..6bf1355e1f72 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -43,6 +43,7 @@
 
 #include "nfsfh.h"
 #include "nfsd.h"
+#include "netns.h"
 
 /*
  * Before processing a COMPOUND operation, we have to check that there
@@ -1030,8 +1031,10 @@ static inline void get_nfs4_file(struct nfs4_file *fi)
 struct nfsd_file *find_any_file(struct nfs4_file *f);
 
 #ifdef CONFIG_NFSD_V4
-void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb);
-void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path);
+void nfsd4_revoke_states(struct nfsd_net *nn, struct super_block *sb)
+	__must_hold(&nn->nfsd_mutex);
+void nfsd4_revoke_export_states(struct nfsd_net *nn, const struct path *path)
+	__must_hold(&nn->nfsd_mutex);
 void nfsd4_cancel_copy_by_sb(struct net *net, struct super_block *sb);
 int nfsd_net_cb_init(struct nfsd_net *nn);
 void nfsd_net_cb_shutdown(struct nfsd_net *nn);

-- 
2.98.0

