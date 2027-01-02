Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914971;
	b=E8A7gVkX9s7lgUYQU5pA59q61xDvBSuJz2RLM/CTyYin3Ays4lbiWAWnM2mTyZ6R41ki
	 /JapmUiLfghht9iNtm8S2+z0YJoTeDmp66zinHAqdoHZCrk3A77ah8FI7wJQNdfHI7T6U
	 Ncwz8ZanWyBXMZO0DMhoq+yX8Sym9n+kJTtMiz49a6SBjBEMQJNPCLSvE9C72vqHijakW
	 wSsrB2spo5RLA52tZwPdZF0TgXtt6zyXFOiZa0jDPUAfUz2DI2xTyXfPh4Ae21G7ynvqb
	 LIGynnSNS6ny/0bdAMJjJE7opbpU/1+gt3zWOTrW7Nt2cH1DlhoPTlegtMSzp4FiovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914971;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hWWDkjBizXoOn1duRrBX7Fw0FYetQay6TRTOdbqPcKQ=;
	b=VGKMUIxFAtpWpBIsiECcjoGgrIDwB7v2VBEEL/OwCw1qTaimgqJnAaEkWFOC6Y35BClW
	 vi15V8hTyZGDto7v79YZaL+Mijbvp4rSKZNLvikagQAVWyy5NQokCGyNj2oIm2gqy99Hk
	 eQ33pNT9SeLaeG0uXejgRC+TyT6zORpfkMmgNn5ezp8Egn2kNodJ4xWf6MViS3IeMlNXJ
	 nvnYw+Jp1Ge+264R//HsngDAnnrtUS+bMxneC9v01lVKHnwBW/1sprhdCx5LDVIfjhvco
	 cs5c7B4T4t+3MXt97vKok2NgyVe9Gh6RwwXPgKet2stOBRVNS9jT+jvin4jfbly3G8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3W8DRJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A2F606A31F;
	Sat,  2 Jan 2027 18:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3W8DRJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7A0E1F000D0;
	Sat,  2 Jan 2027 18:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798914970;
	bh=hWWDkjBizXoOn1duRrBX7Fw0FYetQay6TRTOdbqPcKQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n3W8DRJ28Z5TdoET6PjJTWjIzLkadvuoSv5eUSJ3AEcvP5VEJkEUC66XCBhozjaCd
	 dGxldCludz26cc0MVIedo4Q3a3rK69BhA1/XjVt1G3HI3EyaPlPrelOhBzxNnRzahu
	 RSzPIj53YbJ+YktaCGNsq8R2trXR1SjjPaRbbRTmqlMkQU9FLjAeo+9ImDkVKHU7z0
	 oIBp8DsqBr+B1l20OYcBoNWKBfYExBDU0bppstN4/grGK+pd3LzREBlelAURGx27aI
	 dCApq4z+oSBClloKKROWEe0IEEwIij16aUP8/2m27lSwLHbE0zPX7tXT3KTwAxNHcl
	 LqTnqNIAGK0cw==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 02 Jan 2027 13:35:45 -0500
Subject: [PATCH 26/27] NFSD: Tell context analysis about the nfsd_mutex
 hand-off in nfsd()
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
Message-Id: <20270102-nfsd-must-hold-v1-26-10e1aa1d514f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1328; i=cel@kernel.org;
 h=from:subject:message-id; bh=Y1FLgYF1ve6z9UWrmDbijqh+n7cU/X2Ug91aCGynJ1c=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrOUNwtfApidXxIq9iqlvDqaMZNYL3QbhoiPIcs
 1TCYZ26gDaJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazlDcAAKCRAzarMzb2Z/
 l5f2EACbXQSZaCuHKM+H4ZDuyg9gcnm2ByQEPKKrFsN2AiyXCcabGLmHEhJYGue4CcEXiLC7dRZ
 P/TCzbzMz++E0eDDQjyy6Nx0VX8QQFSbruRNCkNnR1FtpDTk97BtVna0l5Jv0cR6dvKerLzWX9C
 B08Doxks9Pl9ukFZBUq7dSJTUzkuEQolbc/FC4V2Yu+NSpDs84dAFVydWJjIJDkmiLmDT6IaqAt
 YPXR8AI551gBvrJSuUYUSRUacEoDM8Z3nepJQhAlfWSHsXY35WbwDo7wglOBOJL9Lj38xD+nWkb
 uJBY8qhBM6PH8grYidjzWtbQ6qRxYZXQdUktC60EIeOnctDJ+LMvpIZl78kF6g4NR83W40SDJZS
 l6EzqdB2q7GevaDGcYU9ODhlMK4SFgouPlqeAaFvpgcgTa4N13Iy5xl8CbsWH6F86CkgZYCAEhi
 PCA5RqVqdXBCfOqnG/U5IX6A97VTj8hFHT8CN47uXgi0qcd8+lz9lrZtY9+Fs6G6fta74ddLAQv
 jEG+SqEl+AikZ9oIpNrIv0QTDJn3s/mj1YuCrQ0/X+SjdzlwD9gn2doC6dYJRj63uCRXig6Za/E
 nULA9Jd8icstpnVPtho55oEzZ03t5LpgAgUTOP9J0FEPD/szRhHjZva2xXfPuhYnE7MfXC25mig
 I3DHUp0MdMmrwLA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

An nfsd thread that decides to exit takes nfsd_mutex in the request
loop, records that in have_mutex, and releases the mutex after
svc_exit_thread(). Clang's context analysis does not follow a lock
whose state is kept in a flag. It reports nfsd_mutex as held on
only some paths out of the switch, and the final mutex_unlock() as
releasing a mutex that is not held.

Mark the hand-off with __release() where nfsd() sets have_mutex and
with __acquire() where nfsd() tests it. Both compile to nothing.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfssvc.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/nfsd/nfssvc.c b/fs/nfsd/nfssvc.c
index 65b3c402a020..68ca50d80ca8 100644
--- a/fs/nfsd/nfssvc.c
+++ b/fs/nfsd/nfssvc.c
@@ -1023,6 +1023,8 @@ nfsd(void *vrqstp)
 					trace_nfsd_dynthread_kill(net, pool);
 					set_bit(RQ_VICTIM, &rqstp->rq_flags);
 					have_mutex = true;
+					/* Released after svc_exit_thread() */
+					__release(&nn->nfsd_mutex);
 				} else {
 					mutex_unlock(&nn->nfsd_mutex);
 				}
@@ -1060,8 +1062,10 @@ nfsd(void *vrqstp)
 
 	/* Release the thread */
 	svc_exit_thread(rqstp);
-	if (have_mutex)
+	if (have_mutex) {
+		__acquire(&nn->nfsd_mutex);
 		mutex_unlock(&nn->nfsd_mutex);
+	}
 	return 0;
 }
 

-- 
2.98.0

